import "package:blog_app/Habit_notifier.dart";
import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

class ColorWidget extends ConsumerStatefulWidget {
  const ColorWidget({super.key});

  @override
  ConsumerState<ColorWidget> createState() => _ColorWidgetState();
}

class _ColorWidgetState extends ConsumerState<ColorWidget> {
  final List<Color> colors = [
    Colors.deepPurple,
    Colors.pink,
    Colors.greenAccent,
    Colors.orange,
    Colors.blue,
  ];

  @override
  Widget build(BuildContext context) {
    final selectedColor = ref.watch(selectedColorProvider);

    return Row(
      children: colors.map((color) {
        return GestureDetector(
          onTap: () {
            ref.read(selectedColorProvider.notifier).state = color;
          },
          child: Container(
            margin: const EdgeInsets.only(right: 8),
            width: 35,
            height: 35,
            decoration: BoxDecoration(
              color: color,
              shape: BoxShape.circle,
              border: selectedColor == color
                  ? Border.all(color: Colors.white, width: 3)
                  : null,
            ),
          ),
        );
      }).toList(),
    );
  }
}
