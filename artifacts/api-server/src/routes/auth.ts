import { Router, type IRouter } from "express";
import { eq } from "drizzle-orm";
import { db, usersTable, gradesTable } from "@workspace/db";
import {
  hashPassword,
  verifyPassword,
  createToken,
  type AuthenticatedRequest,
  requireAuth,
} from "../lib/auth";

const router: IRouter = Router();

// POST /api/auth/register
router.post("/register", async (req, res, next): Promise<void> => {
  try {
    const { username, password, fullName, gradeId, email } = req.body;

    if (!username || !password || !fullName) {
      res.status(400).json({ error: "اسم المستخدم، كلمة المرور، والاسم الكامل مطلوبة" });
      return;
    }

    if (username.trim().length < 3) {
      res.status(400).json({ error: "اسم المستخدم يجب أن يكون 3 أحرف على الأقل" });
      return;
    }

    if (password.length < 6) {
      res.status(400).json({ error: "كلمة المرور يجب ألا تقل عن 6 خانات" });
      return;
    }

    const cleanUsername = username.trim().toLowerCase();

    // Check existing
    const [existing] = await db
      .select({ id: usersTable.id })
      .from(usersTable)
      .where(eq(usersTable.username, cleanUsername))
      .limit(1);

    if (existing) {
      res.status(409).json({ error: "اسم المستخدم مسجل مسبقاً، يرجى اختيار اسم آخر" });
      return;
    }

    const passwordHash = hashPassword(password);
    const parsedGradeId = gradeId ? Number(gradeId) : 9; // Default to Grade 9

    const [newUser] = await db
      .insert(usersTable)
      .values({
        username: cleanUsername,
        fullName: fullName.trim(),
        passwordHash,
        gradeId: parsedGradeId,
        email: email?.trim() || null,
        role: "student",
      })
      .returning({
        id: usersTable.id,
        username: usersTable.username,
        fullName: usersTable.fullName,
        role: usersTable.role,
        gradeId: usersTable.gradeId,
      });

    const token = createToken({
      userId: newUser.id,
      username: newUser.username,
      role: newUser.role,
      fullName: newUser.fullName,
      gradeId: newUser.gradeId,
    });

    res.cookie("token", token, {
      httpOnly: true,
      secure: process.env.NODE_ENV === "production",
      maxAge: 30 * 24 * 60 * 60 * 1000,
      sameSite: "lax",
    });

    res.status(201).json({
      message: "تم إنشاء الحساب بنجاح",
      token,
      user: newUser,
    });
  } catch (error) {
    next(error);
  }
});

// POST /api/auth/login
router.post("/login", async (req, res, next): Promise<void> => {
  try {
    const { username, password } = req.body;

    if (!username || !password) {
      res.status(400).json({ error: "اسم المستخدم وكلمة المرور مطلوبان" });
      return;
    }

    const cleanUsername = username.trim().toLowerCase();

    const [user] = await db
      .select({
        id: usersTable.id,
        username: usersTable.username,
        fullName: usersTable.fullName,
        passwordHash: usersTable.passwordHash,
        role: usersTable.role,
        gradeId: usersTable.gradeId,
      })
      .from(usersTable)
      .where(eq(usersTable.username, cleanUsername))
      .limit(1);

    if (!user || !verifyPassword(password, user.passwordHash)) {
      res.status(401).json({ error: "اسم المستخدم أو كلمة المرور غير صحيحة" });
      return;
    }

    const token = createToken({
      userId: user.id,
      username: user.username,
      role: user.role,
      fullName: user.fullName,
      gradeId: user.gradeId,
    });

    res.cookie("token", token, {
      httpOnly: true,
      secure: process.env.NODE_ENV === "production",
      maxAge: 30 * 24 * 60 * 60 * 1000,
      sameSite: "lax",
    });

    res.json({
      message: "تم تسجيل الدخول بنجاح",
      token,
      user: {
        id: user.id,
        username: user.username,
        fullName: user.fullName,
        role: user.role,
        gradeId: user.gradeId,
      },
    });
  } catch (error) {
    next(error);
  }
});

// GET /api/auth/me
router.get("/me", requireAuth, async (req: AuthenticatedRequest, res, next): Promise<void> => {
  try {
    if (!req.user) {
      res.status(401).json({ error: "غير مسجل الدخول" });
      return;
    }

    const [user] = await db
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
      .where(eq(usersTable.id, req.user.userId))
      .limit(1);

    if (!user) {
      res.status(404).json({ error: "المستخدم غير موجود" });
      return;
    }

    res.json({ user });
  } catch (error) {
    next(error);
  }
});

// POST /api/auth/logout
router.post("/logout", (_req, res) => {
  res.clearCookie("token");
  res.json({ message: "تم تسجيل الخروج بنجاح" });
});

export default router;
