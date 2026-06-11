import mongoose from "mongoose";

const userSchema = new mongoose.Schema({
  name: { type: String, required: true },
  email: { type: String, required: true, unique: true },
  password: { type: String, required: true },
});

const habitSchema = new mongoose.Schema({
  emoji: { type: String, required: true },
  name: { type: String, required: true },
  Goal: { type: String, required: true },
  frequency: { type: String, required: true },
  color: { type: Number, required: true },
});

export const User = mongoose.model("User", userSchema);
export const Habit = mongoose.model("Habit", habitSchema);
