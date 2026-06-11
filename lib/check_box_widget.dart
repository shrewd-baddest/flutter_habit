import 'package:blog_app/colours.dart';
import 'package:flutter/material.dart';

class CheckBoxWidget extends StatefulWidget {
  final String title;
  final String emoji;
  final String subtitle;
  const CheckBoxWidget({
    super.key,
    required this.title,
    required this.emoji,
    required this.subtitle,
  });

  @override
  State<CheckBoxWidget> createState() => _CheckBoxWidgetState();
}

class _CheckBoxWidgetState extends State<CheckBoxWidget> {
  bool value = false;
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF1E2037),
        borderRadius: BorderRadius.circular(16),
      ),
      child: CheckboxListTile(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10.0),
        ),
        checkboxShape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(5.0),
        ),
        splashRadius: 24.0,
        side: BorderSide(color: Colors.grey, width: 1.0),
        activeColor: Colors.green,
        checkColor: Colors.white,
        value: value,
        onChanged: (bool? boolvalue) {
          setState(() {
            value = boolvalue!;
          });
        },
        title: Text(widget.title, style: TextStyle(color: AppColors.grey)),
        subtitle: Text(
          widget.subtitle,
          style: TextStyle(color: AppColors.white),
        ),
        secondary: Text(widget.emoji, style: const TextStyle(fontSize: 24)),
      ),
    );
  }
}
