
import {
  pgTable,
  serial,
  text,
  integer,
  boolean,
  timestamp,
  uniqueIndex,
  jsonb,
} from "drizzle-orm/pg-core";

import { createInsertSchema } from "drizzle-zod";
import { z } from "zod/v4";

// ==========================================
// 1. الصفوف الدراسية
// ==========================================

export const gradesTable = pgTable("grades", {
  id: serial("id").primaryKey(),
  name: text("name").notNull(),
  sortOrder: integer("sort_order").notNull().unique(),
  createdAt: timestamp("created_at", { withTimezone: true })
    .defaultNow()
    .notNull(),
});

export const insertGradeSchema = createInsertSchema(gradesTable).omit({
  id: true,
  createdAt: true,
});

export type InsertGrade = z.infer<typeof insertGradeSchema>;
export type Grade = typeof gradesTable.$inferSelect;


// ==========================================
// 2. المواد الدراسية
// ==========================================

export const subjectsTable = pgTable("subjects", {
  id: serial("id").primaryKey(),
  name: text("name").notNull(),
  code: text("code").notNull().unique(),
  sortOrder: integer("sort_order").notNull().unique(),
  createdAt: timestamp("created_at", { withTimezone: true })
    .defaultNow()
    .notNull(),
});

export const insertSubjectSchema = createInsertSchema(subjectsTable).omit({
  id: true,
  createdAt: true,
});

export type InsertSubject = z.infer<typeof insertSubjectSchema>;
export type Subject = typeof subjectsTable.$inferSelect;


// ==========================================
// 3. ربط الصفوف بالمواد
// ==========================================

export const gradeSubjectsTable = pgTable(
  "grade_subjects",
  {
    id: serial("id").primaryKey(),

    gradeId: integer("grade_id")
      .notNull()
      .references(() => gradesTable.id, { onDelete: "cascade" }),

    subjectId: integer("subject_id")
      .notNull()
      .references(() => subjectsTable.id, { onDelete: "cascade" }),

    createdAt: timestamp("created_at", { withTimezone: true })
      .defaultNow()
      .notNull(),
  },
  (table) => [
    uniqueIndex("grade_subject_unique").on(
      table.gradeId,
      table.subjectId
    ),
  ]
);

export const insertGradeSubjectSchema =
  createInsertSchema(gradeSubjectsTable).omit({
    id: true,
    createdAt: true,
  });

export type InsertGradeSubject = z.infer<typeof insertGradeSubjectSchema>;
export type GradeSubject = typeof gradeSubjectsTable.$inferSelect;


// ==========================================
// 4. أجزاء المواد
// ==========================================

export const partsTable = pgTable(
  "parts",
  {
    id: serial("id").primaryKey(),

    gradeSubjectId: integer("grade_subject_id")
      .notNull()
      .references(() => gradeSubjectsTable.id, { onDelete: "cascade" }),

    partNumber: integer("part_number").notNull(),
    title: text("title").notNull(),

    createdAt: timestamp("created_at", { withTimezone: true })
      .defaultNow()
      .notNull(),
  },
  (table) => [
    uniqueIndex("part_number_unique").on(
      table.gradeSubjectId,
      table.partNumber
    ),
  ]
);

export const insertPartSchema = createInsertSchema(partsTable).omit({
  id: true,
  createdAt: true,
});

export type InsertPart = z.infer<typeof insertPartSchema>;
export type Part = typeof partsTable.$inferSelect;


// ==========================================
// 5. الوحدات الدراسية
// ==========================================

export const unitsTable = pgTable(
  "units",
  {
    id: serial("id").primaryKey(),

    partId: integer("part_id")
      .notNull()
      .references(() => partsTable.id, { onDelete: "cascade" }),

    title: text("title").notNull(),
    description: text("description"),

    sortOrder: integer("sort_order").notNull(),

    isPublished: boolean("is_published")
      .notNull()
      .default(false),

    createdAt: timestamp("created_at", { withTimezone: true })
      .defaultNow()
      .notNull(),
  },
  (table) => [
    uniqueIndex("unit_sort_order_unique").on(
      table.partId,
      table.sortOrder
    ),
  ]
);

export const insertUnitSchema = createInsertSchema(unitsTable).omit({
  id: true,
  createdAt: true,
});

export type InsertUnit = z.infer<typeof insertUnitSchema>;
export type Unit = typeof unitsTable.$inferSelect;


// ==========================================
// 6. الدروس
// ==========================================

export const lessonsTable = pgTable(
  "lessons",
  {
    id: serial("id").primaryKey(),

    unitId: integer("unit_id")
      .notNull()
      .references(() => unitsTable.id, { onDelete: "cascade" }),

    title: text("title").notNull(),
    learningObjectives: text("learning_objectives"),
    content: text("content"),

    sortOrder: integer("sort_order").notNull(),

    isPublished: boolean("is_published")
      .notNull()
      .default(false),

    createdAt: timestamp("created_at", { withTimezone: true })
      .defaultNow()
      .notNull(),
  },
  (table) => [
    uniqueIndex("lesson_sort_order_unique").on(
      table.unitId,
      table.sortOrder
    ),
  ]
);


// ==========================================
// 7. أقسام الشرح التعليمي
// ==========================================

export const lessonSectionsTable = pgTable(
  "lesson_sections",
  {
    id: serial("id").primaryKey(),

    lessonId: integer("lesson_id")
      .notNull()
      .references(() => lessonsTable.id, { onDelete: "cascade" }),

    sectionType: text("section_type").notNull(),
    title: text("title").notNull(),
    content: text("content").notNull(),

    sortOrder: integer("sort_order").notNull(),

    isPublished: boolean("is_published")
      .notNull()
      .default(false),

    createdAt: timestamp("created_at", { withTimezone: true })
      .defaultNow()
      .notNull(),
  },
  (table) => [
    uniqueIndex("lesson_section_order_unique").on(
      table.lessonId,
      table.sortOrder
    ),
  ]
);

export const insertLessonSectionSchema =
  createInsertSchema(lessonSectionsTable).omit({
    id: true,
    createdAt: true,
  });

export type InsertLessonSection =
  z.infer<typeof insertLessonSectionSchema>;

export type LessonSection =
  typeof lessonSectionsTable.$inferSelect;


// ==========================================
// 8. الأمثلة المحلولة
// ==========================================

export const lessonExamplesTable = pgTable(
  "lesson_examples",
  {
    id: serial("id").primaryKey(),

    lessonId: integer("lesson_id")
      .notNull()
      .references(() => lessonsTable.id, { onDelete: "cascade" }),

    title: text("title").notNull(),
    problem: text("problem").notNull(),
    solution: text("solution").notNull(),
    explanation: text("explanation"),

    difficulty: text("difficulty")
      .notNull()
      .default("medium"),

    sortOrder: integer("sort_order").notNull(),

    isPublished: boolean("is_published")
      .notNull()
      .default(false),

    createdAt: timestamp("created_at", { withTimezone: true })
      .defaultNow()
      .notNull(),
  },
  (table) => [
    uniqueIndex("lesson_example_order_unique").on(
      table.lessonId,
      table.sortOrder
    ),
  ]
);

export const insertLessonExampleSchema =
  createInsertSchema(lessonExamplesTable).omit({
    id: true,
    createdAt: true,
  });

export type InsertLessonExample =
  z.infer<typeof insertLessonExampleSchema>;

export type LessonExample =
  typeof lessonExamplesTable.$inferSelect;


// ==========================================
// 9. التدريبات والأسئلة
// ==========================================

export const lessonExercisesTable = pgTable(
  "lesson_exercises",
  {
    id: serial("id").primaryKey(),

    lessonId: integer("lesson_id")
      .notNull()
      .references(() => lessonsTable.id, { onDelete: "cascade" }),

    questionType: text("question_type").notNull(),
    question: text("question").notNull(),

    choices: jsonb("choices")
      .$type<Array<{ id: string; text: string }>>(),

    correctAnswer: jsonb("correct_answer")
      .$type<string | number | boolean | Record<string, unknown>>()
      .notNull(),

    explanation: text("explanation"),
    difficulty: text("difficulty")
      .notNull()
      .default("medium"),

    sortOrder: integer("sort_order").notNull(),

    isActive: boolean("is_active")
      .notNull()
      .default(false),

    createdAt: timestamp("created_at", { withTimezone: true })
      .defaultNow()
      .notNull(),
  },
  (table) => [
    uniqueIndex("lesson_exercise_order_unique").on(
      table.lessonId,
      table.sortOrder
    ),
  ]
);

export const insertLessonExerciseSchema =
  createInsertSchema(lessonExercisesTable).omit({
    id: true,
    createdAt: true,
  });

export type InsertLessonExercise =
  z.infer<typeof insertLessonExerciseSchema>;

export type LessonExercise =
  typeof lessonExercisesTable.$inferSelect;

  
export const insertLessonSchema = createInsertSchema(lessonsTable).omit({
  id: true,
  createdAt: true,
});

export type InsertLesson = z.infer<typeof insertLessonSchema>;
export type Lesson = typeof lessonsTable.$inferSelect;

// ==========================================
// 10. جدول المستخدمين والطلاب
// ==========================================

export const usersTable = pgTable("users", {
  id: serial("id").primaryKey(),
  username: text("username").notNull().unique(),
  email: text("email").unique(),
  passwordHash: text("password_hash").notNull(),
  fullName: text("full_name").notNull(),
  role: text("role").notNull().default("student"), // 'student' | 'admin'
  gradeId: integer("grade_id").references(() => gradesTable.id, { onDelete: "set null" }),
  createdAt: timestamp("created_at", { withTimezone: true }).defaultNow().notNull(),
  updatedAt: timestamp("updated_at", { withTimezone: true }).defaultNow().notNull(),
});

export const insertUserSchema = createInsertSchema(usersTable).omit({
  id: true,
  createdAt: true,
  updatedAt: true,
});

export type InsertUser = z.infer<typeof insertUserSchema>;
export type User = typeof usersTable.$inferSelect;

// ==========================================
// 11. تقدم الطالب في الدروس
// ==========================================

export const studentProgressTable = pgTable(
  "student_progress",
  {
    id: serial("id").primaryKey(),
    userId: integer("user_id")
      .notNull()
      .references(() => usersTable.id, { onDelete: "cascade" }),
    lessonId: integer("lesson_id")
      .notNull()
      .references(() => lessonsTable.id, { onDelete: "cascade" }),
    isCompleted: boolean("is_completed").notNull().default(false),
    lastStep: integer("last_step").notNull().default(1),
    notes: text("notes"),
    createdAt: timestamp("created_at", { withTimezone: true }).defaultNow().notNull(),
    updatedAt: timestamp("updated_at", { withTimezone: true }).defaultNow().notNull(),
  },
  (table) => [
    uniqueIndex("user_lesson_progress_unique").on(table.userId, table.lessonId),
  ]
);

export const insertStudentProgressSchema = createInsertSchema(studentProgressTable).omit({
  id: true,
  createdAt: true,
  updatedAt: true,
});

export type InsertStudentProgress = z.infer<typeof insertStudentProgressSchema>;
export type StudentProgress = typeof studentProgressTable.$inferSelect;

// ==========================================
// 12. محاولات تدريب الطلاب
// ==========================================

export const studentExerciseAttemptsTable = pgTable("student_exercise_attempts", {
  id: serial("id").primaryKey(),
  userId: integer("user_id")
    .notNull()
    .references(() => usersTable.id, { onDelete: "cascade" }),
  exerciseId: integer("exercise_id")
    .notNull()
    .references(() => lessonExercisesTable.id, { onDelete: "cascade" }),
  selectedAnswer: text("selected_answer").notNull(),
  isCorrect: boolean("is_correct").notNull(),
  feedback: text("feedback"),
  attemptedAt: timestamp("attempted_at", { withTimezone: true }).defaultNow().notNull(),
});

export const insertStudentExerciseAttemptSchema = createInsertSchema(studentExerciseAttemptsTable).omit({
  id: true,
  attemptedAt: true,
});

export type InsertStudentExerciseAttempt = z.infer<typeof insertStudentExerciseAttemptSchema>;
export type StudentExerciseAttempt = typeof studentExerciseAttemptsTable.$inferSelect;

// ==========================================
// 13. محادثات الذكاء الاصطناعي
// ==========================================

export const conversationsTable = pgTable("conversations", {
  id: serial("id").primaryKey(),
  userId: integer("user_id").references(() => usersTable.id, { onDelete: "cascade" }),
  title: text("title").notNull(),
  lessonId: integer("lesson_id").references(() => lessonsTable.id, { onDelete: "set null" }),
  mode: text("mode").notNull().default("ask"), // 'explain' | 'ask' | 'practice'
  createdAt: timestamp("created_at", { withTimezone: true }).defaultNow().notNull(),
  updatedAt: timestamp("updated_at", { withTimezone: true }).defaultNow().notNull(),
});

export const insertConversationSchema = createInsertSchema(conversationsTable).omit({
  id: true,
  createdAt: true,
  updatedAt: true,
});

export type InsertConversation = z.infer<typeof insertConversationSchema>;
export type Conversation = typeof conversationsTable.$inferSelect;

// ==========================================
// 14. رسائل المحادثة (نصوص وصور وسياق)
// ==========================================

export const messagesTable = pgTable("messages", {
  id: serial("id").primaryKey(),
  conversationId: integer("conversation_id")
    .notNull()
    .references(() => conversationsTable.id, { onDelete: "cascade" }),
  role: text("role").notNull(), // 'user' | 'assistant' | 'system'
  content: text("content").notNull(),
  imageUrl: text("image_url"),
  metadata: jsonb("metadata").$type<Record<string, unknown>>(),
  createdAt: timestamp("created_at", { withTimezone: true }).defaultNow().notNull(),
});

export const insertMessageSchema = createInsertSchema(messagesTable).omit({
  id: true,
  createdAt: true,
});

export type InsertMessage = z.infer<typeof insertMessageSchema>;
export type Message = typeof messagesTable.$inferSelect;

// ==========================================
// 15. وثائق وكتب المناهج الدراسية
// ==========================================

export const curriculumDocumentsTable = pgTable("curriculum_documents", {
  id: serial("id").primaryKey(),
  gradeId: integer("grade_id").references(() => gradesTable.id, { onDelete: "cascade" }),
  subjectId: integer("subject_id").references(() => subjectsTable.id, { onDelete: "cascade" }),
  partId: integer("part_id").references(() => partsTable.id, { onDelete: "cascade" }),
  title: text("title").notNull(),
  fileUrl: text("file_url"),
  processed: boolean("processed").notNull().default(false),
  createdAt: timestamp("created_at", { withTimezone: true }).defaultNow().notNull(),
});

export const insertCurriculumDocumentSchema = createInsertSchema(curriculumDocumentsTable).omit({
  id: true,
  createdAt: true,
});

export type InsertCurriculumDocument = z.infer<typeof insertCurriculumDocumentSchema>;
export type CurriculumDocument = typeof curriculumDocumentsTable.$inferSelect;

// ==========================================
// 16. مقاطع الفهرسة والاسترجاع RAG للمناهج
// ==========================================

export const curriculumChunksTable = pgTable("curriculum_chunks", {
  id: serial("id").primaryKey(),
  documentId: integer("document_id").references(() => curriculumDocumentsTable.id, { onDelete: "cascade" }),
  lessonId: integer("lesson_id").references(() => lessonsTable.id, { onDelete: "set null" }),
  chunkIndex: integer("chunk_index").notNull(),
  content: text("content").notNull(),
  keywords: text("keywords"),
  pageNumber: integer("page_number"),
  createdAt: timestamp("created_at", { withTimezone: true }).defaultNow().notNull(),
});

export const insertCurriculumChunkSchema = createInsertSchema(curriculumChunksTable).omit({
  id: true,
  createdAt: true,
});

export type InsertCurriculumChunk = z.infer<typeof insertCurriculumChunkSchema>;
export type CurriculumChunk = typeof curriculumChunksTable.$inferSelect;

// ==========================================
// 17. إعدادات النظام ولوحة التحكم
// ==========================================

export const systemSettingsTable = pgTable("system_settings", {
  id: serial("id").primaryKey(),
  key: text("key").notNull().unique(),
  value: text("value").notNull(),
  description: text("description"),
  updatedAt: timestamp("updated_at", { withTimezone: true }).defaultNow().notNull(),
});

export const insertSystemSettingSchema = createInsertSchema(systemSettingsTable).omit({
  id: true,
  updatedAt: true,
});

export type InsertSystemSetting = z.infer<typeof insertSystemSettingSchema>;
export type SystemSetting = typeof systemSettingsTable.$inferSelect;
