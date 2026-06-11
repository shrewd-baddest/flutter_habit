import 'package:blog_app/Habit_notifier.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'colours.dart';
import 'package:blog_app/check_box_widget.dart';

class Overview extends ConsumerWidget {
  const Overview({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final habits = ref.watch(getHabitProvider);
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header Card
            Container(
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20.0),
                gradient: LinearGradient(
                  colors: [AppColors.card, AppColors.surface],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Card(
                color: Colors.transparent,
                elevation: 0,
                margin: EdgeInsets.zero,
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 16,
                  ),
                  child: Column(
                    children: [
                      ListTile(
                        contentPadding: EdgeInsets.zero,
                        subtitle: Text(
                          'Good morning',
                          style: Theme.of(context).textTheme.bodySmall
                              ?.copyWith(color: AppColors.hint),
                        ),
                        title: Text(
                          'Paulo 👋',
                          style: Theme.of(context).textTheme.bodyLarge
                              ?.copyWith(color: AppColors.white),
                        ),
                        trailing: const CircleAvatar(
                          backgroundImage: AssetImage(
                            'assets/images/onsoo-t.png',
                          ),
                        ),
                      ),

                      const SizedBox(height: 20),

                      ListTile(
                        contentPadding: EdgeInsets.zero,
                        leading: Text(
                          '12',
                          style: Theme.of(context).textTheme.headlineMedium
                              ?.copyWith(
                                color: AppColors.white,
                                fontWeight: FontWeight.bold,
                              ),
                        ),
                        title: Text(
                          'Day Streak',
                          style: Theme.of(context).textTheme.bodyLarge
                              ?.copyWith(color: AppColors.hint),
                        ),
                        subtitle: Text(
                          'Keep going! 🔥',
                          style: Theme.of(context).textTheme.bodyMedium
                              ?.copyWith(color: AppColors.white),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),

            // Today's Habits Header
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Today's Habits",
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: AppColors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  "See All",
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: AppColors.primaryPurple,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 15),

            habits.when(
              data: (habitList) {
                if (habitList.isEmpty) {
                  return const Center(
                    child: Text(
                      "No habits found",
                      style: TextStyle(color: AppColors.white),
                    ),
                  );
                }

                return Column(
                  children: habitList.map((habit) {
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: CheckBoxWidget(
                        title: habit.name,
                        subtitle: habit.goal,
                        emoji: habit.emoji,
                      ),
                    );
                  }).toList(),
                );
              },
              error: (error, stack) => Center(
                child: Text(
                  error.toString(),
                  style: TextStyle(color: AppColors.white),
                ),
              ),
              loading: () => const Center(child: CircularProgressIndicator()),
            ),

            const SizedBox(height: 25),

            // Progress Section
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: const [
                    Text(
                      "Today's Progress",
                      style: TextStyle(color: Colors.grey),
                    ),
                    Text(
                      "2/4 done",
                      style: TextStyle(
                        color: Color(0xFF57F0B2),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 8),

                ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: const LinearProgressIndicator(
                    value: 0.5,
                    minHeight: 6,
                    backgroundColor: Color(0xFF2A2C44),
                    valueColor: AlwaysStoppedAnimation(Color(0xFF57F0B2)),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
