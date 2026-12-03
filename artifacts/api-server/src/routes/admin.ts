import { Router, type IRouter } from "express";
import { asc, count, desc, eq } from "drizzle-orm";
import {
  db,
  gradesTable,
  subjectsTable,
  gradeSubjectsTable,
  partsTable,
  unitsTable,
  lessonsTable,
  lessonSectionsTable,
  lessonExamplesTable,
  lessonExercisesTable,
  usersTable,
  studentProgressTable,
  studentExerciseAttemptsTable,
  conversationsTable,
  systemSettingsTable,
  curriculumDocumentsTable,
  curriculumChunksTable,
} from "@workspace/db";
import { type AuthenticatedRequest, requireAdmin, requireAuth } from "../lib/auth";

const router: IRouter = Router();

// تطبيق الحماية: يجب أن يكون المستخدم مسؤولاً
router.use(requireAuth);
router.use(requireAdmin);

// ==========================================
// 1. إحصائيات عامة للمنصة
// ==========================================
router.get("/stats", async (_req, res, next): Promise<void> => {
  try {
    const [
      [totalStudents],
      [totalLessons],
      [totalExercises],
      [totalConversations],
      [totalAttempts],
      [completedLessonsCount],
    ] = await Promise.all([
      db.select({ value: count() }).from(usersTable).where(eq(usersTable.role, "student")),
      db.select({ value: count() }).from(lessonsTable),
      db.select({ value: count() }).from(lessonExercisesTable),
      db.select({ value: count() }).from(conversationsTable),
      db.select({ value: count() }).from(studentExerciseAttemptsTable),
      db.select({ value: count() }).from(studentProgressTable).where(eq(studentProgressTable.isCompleted, true)),
    ]);

    res.json({
      studentsCount: totalStudents?.value || 0,
      lessonsCount: totalLessons?.value || 0,
      exercisesCount: totalExercises?.value || 0,
      conversationsCount: totalConversations?.value || 0,
      exerciseAttemptsCount: totalAttempts?.value || 0,
      completedLessonsCount: completedLessonsCount?.value || 0,
    });
  } catch (error) {
    next(error);
  }
});

// ==========================================
// 2. إدارة الصفوف والمواد
// ==========================================
router.get("/curriculum-tree", async (_req, res, next): Promise<void> => {
  try {
    const grades = await db.select().from(gradesTable).orderBy(asc(gradesTable.sortOrder));
    const subjects = await db.select().from(subjectsTable).orderBy(asc(subjectsTable.sortOrder));
    const units = await db.select().from(unitsTable).orderBy(asc(unitsTable.sortOrder));
    const lessons = await db.select().from(lessonsTable).orderBy(asc(lessonsTable.sortOrder));

    res.json({ grades, subjects, units, lessons });
  } catch (error) {
    next(error);
  }
});

// إضافة أو تحديث درس
router.post("/lessons", async (req, res, next): Promise<void> => {
  try {
    const { unitId, title, learningObjectives, content, sortOrder, isPublished } = req.body;

    if (!unitId || !title) {
      res.status(400).json({ error: "معرف الوحدة وعنوان الدرس مطلوبان" });
      return;
    }

    const [lesson] = await db
      .insert(lessonsTable)
      .values({
        unitId: Number(unitId),
        title: title.trim(),
        learningObjectives: learningObjectives || null,
        content: content || null,
        sortOrder: sortOrder ? Number(sortOrder) : 1,
        isPublished: Boolean(isPublished),
      })
      .returning();

    res.status(201).json({ lesson });
  } catch (error) {
    next(error);
  }
});

router.put("/lessons/:id", async (req, res, next): Promise<void> => {
  try {
    const id = Number(req.params.id);
    const { title, learningObjectives, content, isPublished, sortOrder } = req.body;

    const [updated] = await db
      .update(lessonsTable)
      .set({
        title,
        learningObjectives,
        content,
        isPublished: isPublished !== undefined ? Boolean(isPublished) : undefined,
        sortOrder: sortOrder !== undefined ? Number(sortOrder) : undefined,
      })
      .where(eq(lessonsTable.id, id))
      .returning();

    res.json({ lesson: updated });
  } catch (error) {
    next(error);
  }
});

// إضافة تدريب جديد لدرس
router.post("/exercises", async (req, res, next): Promise<void> => {
  try {
    const { lessonId, questionType, question, choices, correctAnswer, explanation, difficulty, sortOrder, isActive } = req.body;

    if (!lessonId || !question || correctAnswer === undefined) {
      res.status(400).json({ error: "بيانات السؤال والإجابة الصحيحة مطلوبة" });
      return;
    }

    const [exercise] = await db
      .insert(lessonExercisesTable)
      .values({
        lessonId: Number(lessonId),
        questionType: questionType || "short_answer",
        question: question.trim(),
        choices: choices || null,
        correctAnswer,
        explanation: explanation || null,
        difficulty: difficulty || "medium",
        sortOrder: sortOrder ? Number(sortOrder) : 1,
        isActive: isActive !== undefined ? Boolean(isActive) : true,
      })
      .returning();

    res.status(201).json({ exercise });
  } catch (error) {
    next(error);
  }
});

// ==========================================
// 3. إدارة المستخدمين والطلاب
// ==========================================
router.get("/users", async (_req, res, next): Promise<void> => {
  try {
    const users = await db
      .select({
        id: usersTable.id,
        username: usersTable.username,
        fullName: usersTable.fullName,
        email: usersTable.email,
        role: usersTable.role,
        gradeId: usersTable.gradeId,
        createdAt: usersTable.createdAt,
      })
      .from(usersTable)
      .orderBy(desc(usersTable.createdAt))
      .limit(50);

    res.json({ users });
  } catch (error) {
    next(error);
  }
});

// ==========================================
// 4. إعدادات الذكاء الاصطناعي والنظام
// ==========================================
router.get("/settings", async (_req, res, next): Promise<void> => {
  try {
    const settings = await db.select().from(systemSettingsTable);
    const settingsMap: Record<string, string> = {};
    for (const s of settings) {
      settingsMap[s.key] = s.value;
    }
    res.json({ settings: settingsMap });
  } catch (error) {
    next(error);
  }
});

router.post("/settings", async (req, res, next): Promise<void> => {
  try {
    const { key, value, description } = req.body;
    if (!key || value === undefined) {
      res.status(400).json({ error: "المفتاح والقيمة مطلوبان" });
      return;
    }

    const [existing] = await db
      .select()
      .from(systemSettingsTable)
      .where(eq(systemSettingsTable.key, key))
      .limit(1);

    if (existing) {
      await db
        .update(systemSettingsTable)
        .set({ value: String(value), description: description || existing.description, updatedAt: new Date() })
        .where(eq(systemSettingsTable.id, existing.id));
    } else {
      await db.insert(systemSettingsTable).values({
        key,
        value: String(value),
        description,
      });
    }

    res.json({ message: "تم تحديث الإعدادات بنجاح" });
  } catch (error) {
    next(error);
  }
});

export default router;
