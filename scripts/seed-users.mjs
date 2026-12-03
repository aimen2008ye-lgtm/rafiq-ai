import { db, usersTable, gradesTable, lessonsTable } from "../lib/db/src/index.ts";
import { hashPassword } from "../artifacts/api-server/src/lib/auth.ts";
import { eq } from "drizzle-orm";

async function seed() {
  console.log("Seeding default users...");

  // 1. Admin
  const [existingAdmin] = await db
    .select()
    .from(usersTable)
    .where(eq(usersTable.username, "admin"))
    .limit(1);

  if (!existingAdmin) {
    await db.insert(usersTable).values({
      username: "admin",
      fullName: "مدير المنصة - رفيق AI",
      passwordHash: hashPassword("AdminPassword123!"),
      role: "admin",
      gradeId: 12,
    });
    console.log("Admin user created: admin / AdminPassword123!");
  } else {
    console.log("Admin user already exists");
  }

  // 2. Student
  const [existingStudent] = await db
    .select()
    .from(usersTable)
    .where(eq(usersTable.username, "student"))
    .limit(1);

  if (!existingStudent) {
    await db.insert(usersTable).values({
      username: "student",
      fullName: "طالب يمني متفوق",
      passwordHash: hashPassword("StudentPassword123!"),
      role: "student",
      gradeId: 9,
    });
    console.log("Student user created: student / StudentPassword123!");
  } else {
    console.log("Student user already exists");
  }

  // Publish lesson 1 and subsequent lessons if needed so students can see them
  await db.update(lessonsTable).set({ isPublished: true }).where(eq(lessonsTable.id, 1));
  console.log("Lesson 1 marked as published!");

  console.log("Seeding completed successfully.");
  process.exit(0);
}

seed().catch((err) => {
  console.error("Seeding failed:", err);
  process.exit(1);
});
