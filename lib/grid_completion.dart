import "package:blog_app/colours.dart";
import "package:blog_app/completion.dart";
import "package:flutter/material.dart";

class GridListWidget extends StatelessWidget {
  const GridListWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 10,
        crossAxisSpacing: 10,
      ),
      itemCount: completion.length,
      itemBuilder: (context, index) {
        var item = completion[index];

        return Container(
          decoration: BoxDecoration(
            color: const Color.fromARGB(255, 34, 37, 70),
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: const Color.fromARGB(255, 12, 8, 8).withOpacity(0.2),
                blurRadius: 10,
                offset: Offset(0, 4),
              ),
            ],
          ),

          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  item['rate'] as String,
                  style: TextStyle(
                    color: item['color'] as Color,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    fontFamily: 'Poppins',
                  ),
                ),
                SizedBox(height: 6),
                Text(
                  item['description'] as String,
                  style: const TextStyle(color: AppColors.hint, fontSize: 14),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
