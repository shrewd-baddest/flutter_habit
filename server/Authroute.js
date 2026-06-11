import { getHabit, habit, users } from "./controllers.js";
import { Router } from "express";
const router = Router();

router.post("/users", users);
router.post("/habits", habit);
router.get("/getHabits", getHabit);
export default router;
