import "package:blog_app/circular_indicator.dart";
import "package:blog_app/colours.dart";
import "package:blog_app/grid_activity.dart";
import "package:blog_app/grid_completion.dart";
import "package:flutter/material.dart";

class ProgressScreen extends StatelessWidget {
  const ProgressScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Your \n Progress',
              style: Theme.of(
                context,
              ).textTheme.titleLarge?.copyWith(color: AppColors.white),
            ),
            SizedBox(height: 20),
            Text(
              'june 2026.All habits',
              style: Theme.of(
                context,
              ).textTheme.bodyMedium?.copyWith(color: AppColors.hint),
            ),
            SizedBox(height: 20),
            Expanded(
              child: Container(
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.card,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: GridListWidget(),
              ),
            ),
            SizedBox(height: 20),
            Text(
              'june 2026.All activities',
              style: Theme.of(
                context,
              ).textTheme.bodyMedium?.copyWith(color: AppColors.hint),
            ),
            SizedBox(height: 20),
            Expanded(
              child: Container(
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.card,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: ListActivityWidget(),
              ),
            ),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                CircularIndicator(value: 87, colour: AppColors.lightPurple),
                CircularIndicator(
                  value: 95,
                  colour: const Color.fromARGB(255, 131, 127, 145),
                ),
                CircularIndicator(
                  value: 87,
                  colour: const Color.fromARGB(255, 158, 157, 161),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
