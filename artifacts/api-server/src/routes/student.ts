import { Router, type IRouter } from "express";
import { and, desc, eq } from "drizzle-orm";
import {
  db,
  studentProgressTable,
  studentExerciseAttemptsTable,
  lessonExercisesTable,
  lessonsTable,
  unitsTable,
  partsTable,
  gradeSubjectsTable,
  subjectsTable,
  usersTable,
} from "@workspace/db";
import { type AuthenticatedRequest, requireAuth } from "../lib/auth";

const router: IRouter = Router();

// GET /api/student/progress
router.get("/progress", requireAuth, async (req: AuthenticatedRequest, res, next): Promise<void> => {
  try {
    const userId = req.user!.userId;

    const progressList = await db
      .select({
        id: studentProgressTable.id,
        lessonId: studentProgressTable.lessonId,
        isCompleted: studentProgressTable.isCompleted,
        lastStep: studentProgressTable.lastStep,
        updatedAt: studentProgressTable.updatedAt,
        lessonTitle: lessonsTable.title,
      })
      .from(studentProgressTable)
      .leftJoin(lessonsTable, eq(studentProgressTable.lessonId, lessonsTable.id))
      .where(eq(studentProgressTable.userId, userId));

    const totalCompleted = progressList.filter((p) => p.isCompleted).length;

    // Fetch exercise stats with subject context
    const detailedAttempts = await db
      .select({
        id: studentExerciseAttemptsTable.id,
        isCorrect: studentExerciseAttemptsTable.isCorrect,
        exerciseId: studentExerciseAttemptsTable.exerciseId,
        selectedAnswer: studentExerciseAttemptsTable.selectedAnswer,
        attemptedAt: studentExerciseAttemptsTable.attemptedAt,
        question: lessonExercisesTable.question,
        lessonTitle: lessonsTable.title,
        subjectCode: subjectsTable.code,
        subjectName: subjectsTable.name,
      })
      .from(studentExerciseAttemptsTable)
      .innerJoin(lessonExercisesTable, eq(studentExerciseAttemptsTable.exerciseId, lessonExercisesTable.id))
      .innerJoin(lessonsTable, eq(lessonExercisesTable.lessonId, lessonsTable.id))
      .innerJoin(unitsTable, eq(lessonsTable.unitId, unitsTable.id))
      .innerJoin(partsTable, eq(unitsTable.partId, partsTable.id))
      .innerJoin(gradeSubjectsTable, eq(partsTable.gradeSubjectId, gradeSubjectsTable.id))
      .innerJoin(subjectsTable, eq(gradeSubjectsTable.subjectId, subjectsTable.id))
      .where(eq(studentExerciseAttemptsTable.userId, userId))
      .orderBy(desc(studentExerciseAttemptsTable.attemptedAt));

    const totalExercisesAttempted = detailedAttempts.length;
    const correctExercises = detailedAttempts.filter((a) => a.isCorrect).length;
    const accuracy = totalExercisesAttempted > 0
      ? Math.round((correctExercises / totalExercisesAttempted) * 100)
      : 0;

    // Calculate subject-level mastery breakdown
    const subjectStatsMap: Record<string, { code: string; name: string; attempted: number; correct: number }> = {
      math: { code: 'math', name: 'الرياضيات', attempted: 0, correct: 0 },
      science: { code: 'science', name: 'العلوم', attempted: 0, correct: 0 },
      arabic: { code: 'arabic', name: 'اللغة العربية', attempted: 0, correct: 0 },
      english: { code: 'english', name: 'اللغة الإنجليزية', attempted: 0, correct: 0 },
      quran: { code: 'quran', name: 'القرآن الكريم وعلومه', attempted: 0, correct: 0 },
      islamic: { code: 'islamic', name: 'التربية الإسلامية', attempted: 0, correct: 0 },
      history: { code: 'history', name: 'التاريخ', attempted: 0, correct: 0 },
      geography: { code: 'geography', name: 'الجغرافيا', attempted: 0, correct: 0 },
      national_edu: { code: 'national_edu', name: 'التربية الوطنية', attempted: 0, correct: 0 },
    };

    for (const att of detailedAttempts) {
      const code = att.subjectCode;
      if (subjectStatsMap[code]) {
        subjectStatsMap[code].attempted++;
        if (att.isCorrect) subjectStatsMap[code].correct++;
      }
    }

    const subjectBreakdown = Object.values(subjectStatsMap).map((s) => ({
      ...s,
      accuracy: s.attempted > 0 ? Math.round((s.correct / s.attempted) * 100) : 0,
    }));

    // Dynamic Achievements & Badges calculation
    const mathCorrect = subjectStatsMap.math.correct;
    const scienceCorrect = subjectStatsMap.science.correct;
    const arabicCorrect = subjectStatsMap.arabic.correct;
    const englishCorrect = subjectStatsMap.english.correct;
    const islamicAndQuranCorrect = subjectStatsMap.islamic.correct + subjectStatsMap.quran.correct;
    const socialCorrect = subjectStatsMap.history.correct + subjectStatsMap.geography.correct + subjectStatsMap.national_edu.correct;

    const badges = [
      {
        id: 'first_step',
        title: 'خطوة البداية',
        description: 'حل أول تمرين بنجاح في المنصة التعليمية',
        category: 'milestone',
        isUnlocked: correctExercises >= 1,
        progress: Math.min(correctExercises, 1),
        maxProgress: 1,
      },
      {
        id: 'math_hero',
        title: 'بطل الرياضيات',
        description: 'إتقان وحل ٥ تمارين صحيحة في الرياضيات',
        category: 'subject',
        isUnlocked: mathCorrect >= 5,
        progress: Math.min(mathCorrect, 5),
        maxProgress: 5,
      },
      {
        id: 'science_genius',
        title: 'عبقري العلوم',
        description: 'إتقان وحل ٥ تمارين صحيحة في العلوم العامة',
        category: 'subject',
        isUnlocked: scienceCorrect >= 5,
        progress: Math.min(scienceCorrect, 5),
        maxProgress: 5,
      },
      {
        id: 'arabic_knight',
        title: 'فارس لغة الضاد',
        description: 'إتقان وحل ٥ تمارين صحيحة في اللغة العربية',
        category: 'subject',
        isUnlocked: arabicCorrect >= 5,
        progress: Math.min(arabicCorrect, 5),
        maxProgress: 5,
      },
      {
        id: 'english_pioneer',
        title: 'رائد اللغة الإنجليزية',
        description: 'إتقان وحل ٥ تمارين صحيحة في اللغة الإنجليزية',
        category: 'subject',
        isUnlocked: englishCorrect >= 5,
        progress: Math.min(englishCorrect, 5),
        maxProgress: 5,
      },
      {
        id: 'quran_scholar',
        title: 'نور القرآن والإيمان',
        description: 'إتقان ٥ تمارين في القرآن الكريم والتربية الإسلامية',
        category: 'subject',
        isUnlocked: islamicAndQuranCorrect >= 5,
        progress: Math.min(islamicAndQuranCorrect, 5),
        maxProgress: 5,
      },
      {
        id: 'yemen_historian',
        title: 'مؤرخ وجغرافي اليمن',
        description: 'إتقان ٥ تمارين في التاريخ والجغرافيا والتربية الوطنية',
        category: 'subject',
        isUnlocked: socialCorrect >= 5,
        progress: Math.min(socialCorrect, 5),
        maxProgress: 5,
      },
      {
        id: 'perseverance',
        title: 'شعلة المواظبة والاجتهاد',
        description: 'إنجاز ١٠ تمارين تدريبية أو دروس مقررة',
        category: 'milestone',
        isUnlocked: totalExercisesAttempted >= 10,
        progress: Math.min(totalExercisesAttempted, 10),
        maxProgress: 10,
      },
      {
        id: 'excellence_medal',
        title: 'فارس الشهادة الأساسية',
        description: 'تحقيق نسبة إتقان عامة ٨٥٪ أو أكثر مع إنجاز ١٠ تمارين',
        category: 'milestone',
        isUnlocked: totalExercisesAttempted >= 10 && accuracy >= 85,
        progress: totalExercisesAttempted >= 10 && accuracy >= 85 ? 1 : 0,
        maxProgress: 1,
      },
    ];

    res.json({
      totalCompleted,
      totalExercisesAttempted,
      correctExercises,
      accuracy,
      subjectBreakdown,
      badges,
      unlockedBadgesCount: badges.filter((b) => b.isUnlocked).length,
      totalBadgesCount: badges.length,
      progress: progressList,
      recentHistory: detailedAttempts.slice(0, 15),
    });
  } catch (error) {
    next(error);
  }
});

// POST /api/student/progress
router.post("/progress", requireAuth, async (req: AuthenticatedRequest, res, next): Promise<void> => {
  try {
    const userId = req.user!.userId;
    const { lessonId, isCompleted, lastStep } = req.body;

    if (!lessonId) {
      res.status(400).json({ error: "معرّف الدرس مطلوب" });
      return;
    }

    const [existing] = await db
      .select()
      .from(studentProgressTable)
      .where(
        and(
          eq(studentProgressTable.userId, userId),
          eq(studentProgressTable.lessonId, Number(lessonId))
        )
      )
      .limit(1);

    if (existing) {
      const [updated] = await db
        .update(studentProgressTable)
        .set({
          isCompleted: isCompleted !== undefined ? Boolean(isCompleted) : existing.isCompleted,
          lastStep: lastStep !== undefined ? Number(lastStep) : existing.lastStep,
          updatedAt: new Date(),
        })
        .where(eq(studentProgressTable.id, existing.id))
        .returning();

      res.json({ progress: updated });
    } else {
      const [created] = await db
        .insert(studentProgressTable)
        .values({
          userId,
          lessonId: Number(lessonId),
          isCompleted: Boolean(isCompleted),
          lastStep: lastStep !== undefined ? Number(lastStep) : 1,
        })
        .returning();

      res.status(201).json({ progress: created });
    }
  } catch (error) {
    next(error);
  }
});

// POST /api/student/practice/submit
router.post("/practice/submit", async (req: AuthenticatedRequest, res, next): Promise<void> => {
  try {
    const { exerciseId, answer } = req.body;
    const userId = req.user?.userId;

    if (!exerciseId || answer === undefined) {
      res.status(400).json({ error: "معرف التمرين والإجابة مطلوبان" });
      return;
    }

    const [exercise] = await db
      .select()
      .from(lessonExercisesTable)
      .where(eq(lessonExercisesTable.id, Number(exerciseId)))
      .limit(1);

    if (!exercise) {
      res.status(404).json({ error: "التمرين غير موجود" });
      return;
    }

    // Evaluate answer
    // Supports choice id matching or string equality (normalized for Arabic digits, spaces, hamzas, etc.)
    const normalizeArabic = (s: string) => {
      let str = s.toString().trim();
      if ((str.startsWith('"') && str.endsWith('"')) || (str.startsWith("'") && str.endsWith("'"))) {
        str = str.slice(1, -1);
      }
      return str
        .replace(/[٠-٩]/g, (d) => "٠١٢٣٤٥٦٧٨٩".indexOf(d).toString())
        .replace(/[0-9]/g, (d) => d)
        .replace(/[إأآا]/g, "ا")
        .replace(/ة/g, "ه")
        .replace(/ى/g, "ي")
        .replace(/[\s\u200B-\u200D\uFEFF]/g, "")
        .replace(/["'؛;،,]/g, "")
        .toLowerCase();
    };

    let isCorrect = false;
    const rawCorrect = exercise.correctAnswer;

    if (typeof rawCorrect === "string" || typeof rawCorrect === "number") {
      isCorrect = normalizeArabic(String(answer)) === normalizeArabic(String(rawCorrect));
    } else if (typeof rawCorrect === "object" && rawCorrect !== null) {
      // Choice id or key-value
      const targetVal = (rawCorrect as Record<string, unknown>).value || (rawCorrect as Record<string, unknown>).id || rawCorrect;
      isCorrect = normalizeArabic(String(answer)) === normalizeArabic(String(targetVal));
    }

    // Save attempt if user is authenticated
    if (userId) {
      await db.insert(studentExerciseAttemptsTable).values({
        userId,
        exerciseId: exercise.id,
        selectedAnswer: String(answer),
        isCorrect,
        feedback: exercise.explanation || (isCorrect ? "إجابة صحيحة! أحسنت." : "إجابة غير صحيحة، حاول مجدداً."),
      });
    }

    res.json({
      exerciseId: exercise.id,
      isCorrect,
      explanation: exercise.explanation,
      correctAnswer: isCorrect ? undefined : exercise.correctAnswer,
      feedback: isCorrect
        ? "أحسنت! إجابتك صحيحة ودقيقة."
        : "إجابة غير صحيحة. اقرأ الشرح التوضيحي أدناه لفهم الخطوات الصحيحة.",
    });
  } catch (error) {
    next(error);
  }
});

// GET /api/student/practice/history
router.get("/practice/history", requireAuth, async (req: AuthenticatedRequest, res, next): Promise<void> => {
  try {
    const userId = req.user!.userId;

    const history = await db
      .select({
        id: studentExerciseAttemptsTable.id,
        exerciseId: studentExerciseAttemptsTable.exerciseId,
        selectedAnswer: studentExerciseAttemptsTable.selectedAnswer,
        isCorrect: studentExerciseAttemptsTable.isCorrect,
        feedback: studentExerciseAttemptsTable.feedback,
        attemptedAt: studentExerciseAttemptsTable.attemptedAt,
        question: lessonExercisesTable.question,
      })
      .from(studentExerciseAttemptsTable)
      .leftJoin(
        lessonExercisesTable,
        eq(studentExerciseAttemptsTable.exerciseId, lessonExercisesTable.id)
      )
      .where(eq(studentExerciseAttemptsTable.userId, userId))
      .orderBy(desc(studentExerciseAttemptsTable.attemptedAt))
      .limit(30);

    res.json({ history });
  } catch (error) {
    next(error);
  }
});

// PUT /api/student/profile
router.put("/profile", requireAuth, async (req: AuthenticatedRequest, res, next): Promise<void> => {
  try {
    const userId = req.user!.userId;
    const { fullName } = req.body;

    if (!fullName || !fullName.trim()) {
      res.status(400).json({ error: "الاسم الكامل مطلوب" });
      return;
    }

    const [updated] = await db
      .update(usersTable)
      .set({
        fullName: fullName.trim(),
        updatedAt: new Date(),
      })
      .where(eq(usersTable.id, userId))
      .returning({
        id: usersTable.id,
        username: usersTable.username,
        fullName: usersTable.fullName,
        role: usersTable.role,
        gradeId: usersTable.gradeId,
      });

    res.json({ message: "تم تحديث الملف الشخصي بنجاح", user: updated });
  } catch (error) {
    next(error);
  }
});

export default router;
