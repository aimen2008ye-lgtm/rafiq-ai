import { Router, type IRouter } from "express";
import { desc, eq } from "drizzle-orm";
import {
  db,
  conversationsTable,
  messagesTable,
  lessonsTable,
  systemSettingsTable,
} from "@workspace/db";
import { type AuthenticatedRequest } from "../lib/auth";
import { generateAIResponse } from "../lib/ai";

const router: IRouter = Router();

// GET /api/ai/config
router.get("/config", async (_req, res, next): Promise<void> => {
  try {
    const envKey = process.env.GEMINI_API_KEY || process.env.AI_API_KEY;

    let dbKey: string | null = null;
    const [setting] = await db
      .select()
      .from(systemSettingsTable)
      .where(eq(systemSettingsTable.key, "gemini_api_key"))
      .limit(1);

    if (setting?.value) {
      dbKey = setting.value;
    }

    const effectiveKey = envKey || dbKey;
    const hasApiKey = Boolean(effectiveKey && effectiveKey.trim().length > 10);
    const keyPreview = hasApiKey
      ? `${effectiveKey!.slice(0, 6)}...${effectiveKey!.slice(-4)}`
      : null;

    res.json({
      hasApiKey,
      isConfigured: hasApiKey,
      model: "gemini-1.5-flash",
      source: envKey ? "environment" : dbKey ? "database" : "none",
      keyPreview,
    });
  } catch (error) {
    next(error);
  }
});

// POST /api/ai/config
router.post("/config", async (req, res, next): Promise<void> => {
  try {
    const { apiKey } = req.body;

    if (!apiKey || typeof apiKey !== "string" || !apiKey.trim()) {
      await db
        .delete(systemSettingsTable)
        .where(eq(systemSettingsTable.key, "gemini_api_key"));

      res.json({
        success: true,
        message: "تمت إزالة مفتاح Gemini API. سيعمل رفيق الآن بالمحرك المحلي المدمج.",
        hasApiKey: false,
      });
      return;
    }

    const cleanKey = apiKey.trim();

    // التحقق من صلاحية المفتاح مع Google Gemini
    const testEndpoint = `https://generativelanguage.googleapis.com/v1beta/models/gemini-1.5-flash:generateContent?key=${cleanKey}`;
    try {
      const pingRes = await fetch(testEndpoint, {
        method: "POST",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify({
          contents: [{ parts: [{ text: "اختبار" }] }],
        }),
      });

      if (!pingRes.ok) {
        const errorData = await pingRes.json().catch(() => ({}));
        res.status(400).json({
          success: false,
          error: "مفتاح API غير صالح أو غير مفعل. يرجى التأكد من نسخه من Google AI Studio.",
          details: errorData,
        });
        return;
      }
    } catch (netErr) {
      console.warn("Could not verify key online:", netErr);
    }

    // حفظ المفتاح في إعدادات النظام
    const [existing] = await db
      .select()
      .from(systemSettingsTable)
      .where(eq(systemSettingsTable.key, "gemini_api_key"))
      .limit(1);

    if (existing) {
      await db
        .update(systemSettingsTable)
        .set({
          value: cleanKey,
          updatedAt: new Date(),
        })
        .where(eq(systemSettingsTable.id, existing.id));
    } else {
      await db.insert(systemSettingsTable).values({
        key: "gemini_api_key",
        value: cleanKey,
        description: "Google Gemini API Key for Rafiq AI Tutor",
      });
    }

    res.json({
      success: true,
      message: "تم التحقق من مفتاح Gemini 1.5 Flash بنجاح وتم تفعيل المعلم الذكي ✨",
      hasApiKey: true,
    });
  } catch (error) {
    next(error);
  }
});

// POST /api/ai/chat (اسأل رفيق + الشرح التفاعلي)
router.post("/chat", async (req: AuthenticatedRequest, res, next): Promise<void> => {
  try {
    const {
      message,
      imageBase64,
      imageMimeType,
      conversationId,
      lessonId,
      gradeId,
      subjectCode,
      subjectName,
      gradeName,
      mode = "ask",
    } = req.body;

    if (!message && !imageBase64) {
      res.status(400).json({ error: "يجب تقديم نص السؤال أو إرفاق صورة للمسألة" });
      return;
    }

    const userId = req.user?.userId;
    let activeConversationId = conversationId ? Number(conversationId) : null;
    let history: Array<{ role: "user" | "assistant" | "system"; content: string }> = [];

    // إذا كانت محادثة قائمة، استرجع الرسائل السابقة
    if (activeConversationId) {
      const pastMessages = await db
        .select()
        .from(messagesTable)
        .where(eq(messagesTable.conversationId, activeConversationId))
        .orderBy(messagesTable.createdAt)
        .limit(10);

      history = pastMessages.map((m) => ({
        role: m.role as "user" | "assistant" | "system",
        content: m.content,
      }));
    } else if (userId) {
      // إنشاء محادثة جديدة
      const titlePrompt = (message || "سؤال عبر صورة").slice(0, 45);
      const [newConv] = await db
        .insert(conversationsTable)
        .values({
          userId,
          title: titlePrompt,
          lessonId: lessonId ? Number(lessonId) : null,
          mode,
        })
        .returning();

      activeConversationId = newConv.id;
    }

    // إذا لم توجد رسائل سابقة في قاعدة البيانات، تحقق من السجل الممرر من الواجهة
    if (history.length === 0 && Array.isArray(req.body.conversationHistory) && req.body.conversationHistory.length > 0) {
      history = req.body.conversationHistory
        .filter((item: any) => item && (item.role === "user" || item.role === "assistant"))
        .map((item: any) => ({
          role: item.role as "user" | "assistant",
          content: String(item.content || ""),
        }))
        .slice(-10);
    }

    // استدعاء محرك الذكاء الاصطناعي اليمني
    const aiResult = await generateAIResponse({
      prompt: message || "قم بتحليل المسألة في الصورة وحلها خطوة بخطوة وفق المنهج اليمني.",
      imageBase64,
      imageMimeType,
      lessonId: lessonId ? Number(lessonId) : undefined,
      gradeId: gradeId ? Number(gradeId) : undefined,
      subjectCode: typeof subjectCode === "string" ? subjectCode : undefined,
      subjectName: typeof subjectName === "string" ? subjectName : undefined,
      gradeName: typeof gradeName === "string" ? gradeName : undefined,
      conversationHistory: history,
      mode,
    });

    // حفظ الرسائل إذا كانت هناك محادثة مسجلة
    if (activeConversationId) {
      await db.insert(messagesTable).values([
        {
          conversationId: activeConversationId,
          role: "user",
          content: message || "صورة مسألة",
          imageUrl: imageBase64 ? "data:image/jpeg;base64,..." : null,
        },
        {
          conversationId: activeConversationId,
          role: "assistant",
          content: aiResult.reply,
          metadata: { sources: aiResult.sources },
        },
      ]);
    }

    res.json({
      conversationId: activeConversationId,
      reply: aiResult.reply,
      sources: aiResult.sources,
      confidence: aiResult.confidence,
      suggestedActions: aiResult.suggestedActions || [],
    });
  } catch (error) {
    next(error);
  }
});

// GET /api/ai/conversations
router.get("/conversations", async (req: AuthenticatedRequest, res, next): Promise<void> => {
  try {
    const userId = req.user?.userId;
    if (!userId) {
      res.json({ conversations: [] });
      return;
    }

    const conversations = await db
      .select({
        id: conversationsTable.id,
        title: conversationsTable.title,
        mode: conversationsTable.mode,
        lessonId: conversationsTable.lessonId,
        createdAt: conversationsTable.createdAt,
        updatedAt: conversationsTable.updatedAt,
      })
      .from(conversationsTable)
      .where(eq(conversationsTable.userId, userId))
      .orderBy(desc(conversationsTable.updatedAt))
      .limit(20);

    res.json({ conversations });
  } catch (error) {
    next(error);
  }
});

// GET /api/ai/conversations/:id
router.get("/conversations/:id", async (req: AuthenticatedRequest, res, next): Promise<void> => {
  try {
    const convId = Number(req.params.id);
    if (!Number.isSafeInteger(convId) || convId <= 0) {
      res.status(400).json({ error: "معرف المحادثة غير صحيح" });
      return;
    }

    const [conversation] = await db
      .select()
      .from(conversationsTable)
      .where(eq(conversationsTable.id, convId))
      .limit(1);

    if (!conversation) {
      res.status(404).json({ error: "المحادثة غير موجودة" });
      return;
    }

    const messages = await db
      .select()
      .from(messagesTable)
      .where(eq(messagesTable.conversationId, convId))
      .orderBy(messagesTable.createdAt);

    res.json({ conversation, messages });
  } catch (error) {
    next(error);
  }
});

export default router;
