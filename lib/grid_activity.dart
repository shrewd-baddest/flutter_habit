import "package:blog_app/colours.dart";
import "package:blog_app/completion.dart";
import "package:flutter/material.dart";

class ListActivityWidget extends StatelessWidget {
  const ListActivityWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: Activity.map((week) {
        Map<String, bool> days = week.values.first;

        return Padding(
          padding: const EdgeInsets.only(bottom: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: days.values.map((completed) {
              return Container(
                width: 25,
                height: 25,
                decoration: BoxDecoration(
                  color: completed
                      ? AppColors.lightPurple
                      : const Color.fromARGB(255, 36, 39, 73),
                  borderRadius: BorderRadius.circular(4),
                ),
              );
            }).toList(),
          ),
        );
      }).toList(),
    );
  }
}
