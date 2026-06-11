import "package:flutter/material.dart";

class CircularIndicator extends StatelessWidget {
  final double value;
  final Color colour;

  const CircularIndicator({
    super.key,
    required this.value,
    required this.colour,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 90,
      height: 90,
      child: Stack(
        alignment: Alignment.center,
        children: [
          CircularProgressIndicator(
            value: value,
            color: colour,
            backgroundColor: colour.withOpacity(0.2),
            strokeWidth: 10,
          ),
          Text(
            '${(value * 10).toInt()}%',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 12,
              color: colour,
            ),
          ),
        ],
      ),
    );
  }
}
