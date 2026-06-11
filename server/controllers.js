import { User, Habit } from "./models.js";
import { Router } from "express";

const router = Router();

export const users = async (req, res) => {
  const { name, email, password } = req.body;
  try {
    let user = await User.findOne({ email });
    if (user) {
      return res.status(400).json({ message: "User already exists" });
    }
    user = await User.create({ name, email, password });
    res.status(201).json({ message: "User created successfully", user });
  } catch (error) {
    res
      .status(500)
      .json({ message: "Error creating user", error: error.message });
  }
};

export const habit = async (req, res) => {
  const { emoji, name, goal, frequency, color } = req.body;
  try {
    const available = await Habit.findOne({ name });
    if (available) {
      return res.status(400).json({ message: "User already exists" });
    }

    const habit = Habit.create(req.body);
    if (habit) {
      res.status(200).json({ message: "successful" });
    }
  } catch (error) {
    res
      .status(500)
      .json({ message: "Error creating user", error: error.message });
  }
};

export const getHabit = async (req, res) => {
  try {
    const habit = await Habit.find().sort({ name: 1 }).limit(10);
    console.log(habit);
    if (habit) {
      res.status(200).json({ habit });
    }
  } catch (error) {
    res
      .status(500)
      .json({ message: "Error creating user", error: error.message });
  }
};
