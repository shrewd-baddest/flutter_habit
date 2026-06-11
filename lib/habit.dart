import 'dart:ui';

import 'package:blog_app/Habit_notifier.dart';
import 'package:blog_app/color-widget.dart';
import 'package:blog_app/colours.dart';
import 'package:blog_app/emoji_picker.dart';
import 'package:blog_app/habit_madel.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class Habit extends ConsumerStatefulWidget {
  const Habit({super.key});

  @override
  ConsumerState<Habit> createState() => _HabitState();
}

class _HabitState extends ConsumerState<Habit> {
  String selectedFrequency = 'Daily';
  Widget habitChip(String text) {
    return ChoiceChip(
      label: Text(text, style: TextStyle(color: AppColors.hint)),
      side: BorderSide(color: AppColors.hint),
      selected: selectedFrequency == text,
      onSelected: (value) {
        setState(() {
          selectedFrequency = text;
        });
      },
      backgroundColor: AppColors.surface,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
    );
  }

  final TextEditingController Name = TextEditingController();
  String selectedEmoji = "🏃";
  final TextEditingController Goal = TextEditingController();
  @override
  void dispose() {
    Name.dispose();
    Goal.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    ref.listen(habitProvider, ((previous, next) {
      next.whenOrNull(
        data: (habit) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text('Habit saved successfully')));
        },
        error: (error, stackTrace) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(error.toString())));
        },
      );
    }));

    final selectedColor = ref.watch(selectedColorProvider);
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text('New Habit', style: TextStyle(color: AppColors.white)),
        backgroundColor: AppColors.background,
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            EmojiPickerModel(
              onEmojiSelected: (emoji) {
                setState(() {
                  selectedEmoji = emoji;
                });
              },
            ),
            SizedBox(height: 20),
            Text(
              'HABIT NAME',
              style: Theme.of(
                context,
              ).textTheme.titleMedium?.copyWith(color: AppColors.hint),
            ),
            SizedBox(height: 10),
            TextField(
              style: TextStyle(color: AppColors.white),
              decoration: InputDecoration(
                hintText: 'Enter habit name',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(color: AppColors.hint),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(
                    color: Theme.of(context).colorScheme.primary,
                  ),
                ),
              ),
              controller: Name,
            ),
            SizedBox(height: 20),
            Text(
              'GOALS (OPTIONAL)',
              style: Theme.of(
                context,
              ).textTheme.titleMedium?.copyWith(color: AppColors.hint),
            ),
            TextField(
              style: TextStyle(color: AppColors.white),
              decoration: InputDecoration(
                hintText: 'your goals for this habit',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(color: AppColors.hint),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(
                    color: Theme.of(context).colorScheme.primary,
                  ),
                ),
              ),
              controller: Goal,
            ),
            SizedBox(height: 20),
            Text(
              'FREQUENCY',
              style: Theme.of(
                context,
              ).textTheme.titleMedium?.copyWith(color: AppColors.hint),
            ),
            SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                habitChip('Daily'),
                habitChip('Weekly'),
                habitChip('WeekDays'),
              ],
            ),

            SizedBox(height: 20),
            Text(
              'COLOR',
              style: Theme.of(
                context,
              ).textTheme.titleMedium?.copyWith(color: AppColors.hint),
            ),
            SizedBox(height: 10),
            ColorWidget(),
            SizedBox(height: 30),
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                child: ElevatedButton(
                  onPressed: () {
                    HabitModel habit = HabitModel(
                      emoji: selectedEmoji,
                      name: Name.text,
                      goal: Goal.text,
                      frequency: selectedFrequency,
                      color: selectedColor.toARGB32(),
                    );
                    ref.read(habitProvider.notifier).createHabit(habit);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.lightPurple,
                    foregroundColor: AppColors.white,
                    minimumSize: Size(double.infinity, 50),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    elevation: 10.0,
                    shadowColor: AppColors.lightPurple,
                  ),
                  child: Text(
                    'Save Habit',
                    style: Theme.of(context).textTheme.bodyLarge,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
