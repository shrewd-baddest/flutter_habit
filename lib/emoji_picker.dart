import "package:emoji_picker_flutter/emoji_picker_flutter.dart";
import "package:flutter/material.dart";

class EmojiPickerModel extends StatefulWidget {
  final Function(String) onEmojiSelected;
  const EmojiPickerModel({super.key, required this.onEmojiSelected});

  @override
  State<EmojiPickerModel> createState() => _EmojiPickerModelState();
}

class _EmojiPickerModelState extends State<EmojiPickerModel> {
  late String selectedEmoji;
  @override
  initState() {
    super.initState();
    selectedEmoji = "🏃";
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        showModalBottomSheet(
          context: context,
          builder: (context) {
            return EmojiPicker(
              onEmojiSelected: (category, emoji) {
                setState(() {
                  selectedEmoji = emoji.emoji;
                });
                widget.onEmojiSelected(emoji.emoji);
                Navigator.pop(context);
              },
            );
          },
        );
      },
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Container(
          height: 150,
          width: double.infinity,
          decoration: BoxDecoration(
            color: const Color.fromARGB(255, 59, 61, 73),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(selectedEmoji, style: const TextStyle(fontSize: 40)),
              const SizedBox(height: 8),
              const Text("Tap to pick an emoji"),
            ],
          ),
        ),
      ),
    );
  }
}
