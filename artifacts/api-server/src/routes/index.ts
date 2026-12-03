import { Router, type IRouter } from "express";

import healthRouter from "./health";
import lessonsRouter from "./lessons";
import authRouter from "./auth";
import studentRouter from "./student";
import aiRouter from "./ai";
import adminRouter from "./admin";
import audioRouter from "./audio";

const router: IRouter = Router();

router.use(healthRouter);
router.use("/lessons", lessonsRouter);
router.use("/auth", authRouter);
router.use("/student", studentRouter);
router.use("/ai", aiRouter);
router.use("/admin", adminRouter);
router.use("/audio", audioRouter);

export default router;
