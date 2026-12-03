
import { Router, type IRouter } from "express";
import { and, asc, eq, inArray } from "drizzle-orm";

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
} from "@workspace/db";

const router: IRouter = Router();

// GET /api/lessons/:id
// جلب درس منشور ومحتوياته التعليمية.

/**
 * GET /api/lessons?unitId=1
 * جلب قائمة دروس وحدة محددة.
 */
router.get("/", async (req, res, next): Promise<void> => {
  const unitId = Number(req.query.unitId);

  if (!Number.isSafeInteger(unitId) || unitId <= 0) {
    res.status(400).json({
      error: "Invalid unit ID",
    });
    return;
  }

  const preview =
    process.env.NODE_ENV === "development" &&
    req.query.preview === "1";

  try {
    const condition = preview
      ? eq(lessonsTable.unitId, unitId)
      : and(
          eq(lessonsTable.unitId, unitId),
          eq(lessonsTable.isPublished, true)
        );

    const lessons = await db
      .select({
        id: lessonsTable.id,
        title: lessonsTable.title,
        sortOrder: lessonsTable.sortOrder,
      })
      .from(lessonsTable)
      .where(condition)
      .orderBy(asc(lessonsTable.sortOrder));

    res.json({ lessons });
  } catch (error) {
    next(error);
  }
});

/**
 * GET /api/lessons/unit-exercises?unitId=165
 * جلب جميع تدريبات دروس الوحدة المحددة للتدريب الشامل والمراجعة.
 */
router.get("/unit-exercises", async (req, res, next): Promise<void> => {
  const unitId = Number(req.query.unitId);

  if (!Number.isSafeInteger(unitId) || unitId <= 0) {
    res.status(400).json({
      error: "Invalid unit ID",
    });
    return;
  }

  const preview =
    process.env.NODE_ENV === "development" &&
    req.query.preview === "1";

  try {
    const exerciseCondition = preview
      ? eq(lessonsTable.unitId, unitId)
      : and(
          eq(lessonsTable.unitId, unitId),
          eq(lessonsTable.isPublished, true),
          eq(lessonExercisesTable.isActive, true)
        );

    const exercises = await db
      .select({
        id: lessonExercisesTable.id,
        lessonId: lessonExercisesTable.lessonId,
        lessonTitle: lessonsTable.title,
        questionType: lessonExercisesTable.questionType,
        question: lessonExercisesTable.question,
        choices: lessonExercisesTable.choices,
        difficulty: lessonExercisesTable.difficulty,
        sortOrder: lessonExercisesTable.sortOrder,
      })
      .from(lessonExercisesTable)
      .innerJoin(lessonsTable, eq(lessonExercisesTable.lessonId, lessonsTable.id))
      .where(exerciseCondition)
      .orderBy(asc(lessonsTable.sortOrder), asc(lessonExercisesTable.sortOrder));

    res.json({
      unitId,
      count: exercises.length,
      exercises,
    });
  } catch (error) {
    next(error);
  }
});

/**
 * GET /api/lessons/subject-exercises?subjectCode=mathematics&grade=9&part=all&limit=15
 * جلب أسئلة من المادة كاملة لصفحة "اختبر نفسك" دون تقييد بوحدة أو درس محدد.
 */
router.get("/subject-exercises", async (req, res, next): Promise<void> => {
  const subjectCode = String(req.query.subjectCode || "mathematics");
  const gradeId = Number(req.query.grade || 9);
  const partNumber = req.query.part ? Number(req.query.part) : null;
  const limit = Math.min(Math.max(Number(req.query.limit || 15), 1), 50);

  const preview =
    process.env.NODE_ENV === "development" &&
    req.query.preview === "1";

  try {
    const rawCodes =
      subjectCode === "mathematics" || subjectCode === "math"
        ? ["math", "mathematics"]
        : [subjectCode];

    // جلب المادة المطلوبة
    const subjectList = await db
      .select({ id: subjectsTable.id, code: subjectsTable.code, name: subjectsTable.name })
      .from(subjectsTable)
      .where(inArray(subjectsTable.code, rawCodes));

    if (subjectList.length === 0) {
      res.status(404).json({ error: "المادة غير موجودة" });
      return;
    }

    const subject = subjectList[0];

    // بناء شروط الاستعلام
    const conditions = [
      eq(gradeSubjectsTable.gradeId, gradeId),
      eq(gradeSubjectsTable.subjectId, subject.id),
      eq(lessonExercisesTable.isActive, true),
    ];

    if (!preview) {
      conditions.push(eq(lessonsTable.isPublished, true));
    }

    if (partNumber && [1, 2].includes(partNumber)) {
      conditions.push(eq(partsTable.partNumber, partNumber));
    }

    const allExercises = await db
      .select({
        id: lessonExercisesTable.id,
        lessonId: lessonExercisesTable.lessonId,
        lessonTitle: lessonsTable.title,
        unitId: lessonsTable.unitId,
        unitTitle: unitsTable.title,
        partNumber: partsTable.partNumber,
        subjectName: subjectsTable.name,
        questionType: lessonExercisesTable.questionType,
        question: lessonExercisesTable.question,
        choices: lessonExercisesTable.choices,
        difficulty: lessonExercisesTable.difficulty,
        sortOrder: lessonExercisesTable.sortOrder,
      })
      .from(lessonExercisesTable)
      .innerJoin(lessonsTable, eq(lessonExercisesTable.lessonId, lessonsTable.id))
      .innerJoin(unitsTable, eq(lessonsTable.unitId, unitsTable.id))
      .innerJoin(partsTable, eq(unitsTable.partId, partsTable.id))
      .innerJoin(gradeSubjectsTable, eq(partsTable.gradeSubjectId, gradeSubjectsTable.id))
      .innerJoin(subjectsTable, eq(gradeSubjectsTable.subjectId, subjectsTable.id))
      .where(and(...conditions));

    // خلط الأسئلة عشوائياً لمحاكاة الاختبار الوزاري الشامل
    const shuffled = [...allExercises].sort(() => 0.5 - Math.random());
    const selected = shuffled.slice(0, limit);

    res.json({
      subject: {
        code: subject.code,
        name: subject.name,
      },
      grade: gradeId,
      totalAvailable: allExercises.length,
      count: selected.length,
      exercises: selected,
    });
  } catch (error) {
    next(error);
  }
});

router.get("/:id", async (req, res, next): Promise<void> => {
  const lessonId = Number(req.params.id);

  if (!Number.isSafeInteger(lessonId) || lessonId <= 0) {
    res.status(400).json({
    error: "Invalid lesson ID",
    });
    return;
  }

  // السماح بمعاينة المسودات محليًا أثناء التطوير فقط.
  const preview =
    process.env.NODE_ENV === "development" &&
    req.query.preview === "1";

  try {
    const lessonCondition = preview
      ? eq(lessonsTable.id, lessonId)
      : and(
          eq(lessonsTable.id, lessonId),
          eq(lessonsTable.isPublished, true)
        );

    const [lesson] = await db
      .select({
        id: lessonsTable.id,
        unitId: lessonsTable.unitId,
        title: lessonsTable.title,
        learningObjectives: lessonsTable.learningObjectives,
        content: lessonsTable.content,
      })
      .from(lessonsTable)
      .where(lessonCondition)
      .limit(1);

    if (!lesson) {
        res.status(404).json({
        error: "Lesson not found",
        });
        return;
    }

    const sectionCondition = preview
      ? eq(lessonSectionsTable.lessonId, lessonId)
      : and(
          eq(lessonSectionsTable.lessonId, lessonId),
          eq(lessonSectionsTable.isPublished, true)
        );

    const exampleCondition = preview
      ? eq(lessonExamplesTable.lessonId, lessonId)
      : and(
          eq(lessonExamplesTable.lessonId, lessonId),
          eq(lessonExamplesTable.isPublished, true)
        );

    const exerciseCondition = preview
      ? eq(lessonExercisesTable.lessonId, lessonId)
      : and(
          eq(lessonExercisesTable.lessonId, lessonId),
          eq(lessonExercisesTable.isActive, true)
        );

    const [sections, examples, exercises] = await Promise.all([
      db
        .select({
          id: lessonSectionsTable.id,
          sectionType: lessonSectionsTable.sectionType,
          title: lessonSectionsTable.title,
          content: lessonSectionsTable.content,
          sortOrder: lessonSectionsTable.sortOrder,
        })
        .from(lessonSectionsTable)
        .where(sectionCondition)
        .orderBy(asc(lessonSectionsTable.sortOrder)),

      db
        .select({
          id: lessonExamplesTable.id,
          title: lessonExamplesTable.title,
          problem: lessonExamplesTable.problem,
          solution: lessonExamplesTable.solution,
          explanation: lessonExamplesTable.explanation,
          difficulty: lessonExamplesTable.difficulty,
          sortOrder: lessonExamplesTable.sortOrder,
        })
        .from(lessonExamplesTable)
        .where(exampleCondition)
        .orderBy(asc(lessonExamplesTable.sortOrder)),

      db
        .select({
          id: lessonExercisesTable.id,
          questionType: lessonExercisesTable.questionType,
          question: lessonExercisesTable.question,
          choices: lessonExercisesTable.choices,
          difficulty: lessonExercisesTable.difficulty,
          sortOrder: lessonExercisesTable.sortOrder,
        })
        .from(lessonExercisesTable)
        .where(exerciseCondition)
        .orderBy(asc(lessonExercisesTable.sortOrder)),
    ]);

res.json({
  lesson,
  sections,
  examples,
  exercises,
});
  } catch (error) {
    next(error);
  }
});

export default router;
