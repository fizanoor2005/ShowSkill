import 'package:flutter/material.dart';
import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:go_router/go_router.dart';

class EditableAnimatedText extends StatelessWidget {


void showCustomEditDialog(
  BuildContext context, {
  required String initialText,
  required Function(String) onChanged,
}) {
  final controller = TextEditingController(text: initialText);

  showDialog(
    context: context,
    builder: (context) => Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
      child: Center(
        child: Container(
          constraints: const BoxConstraints(maxWidth: 320),
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: const [
              BoxShadow(
                color: Colors.black87,
                blurRadius: 20,
                offset: Offset(0, 8),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                "Edit Text",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: controller,
                maxLines: null,
                decoration: const InputDecoration(
                  hintText: "Type here...",
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: 90,
                child: TextButton(
                  onPressed: () {
                    onChanged(controller.text);
                    context.pop();
                  },
                  style: ButtonStyle(
                    backgroundColor: WidgetStateProperty.all(
                      const Color(0xFF0EA5E9),
                    ),
                  ),
                  child: const Text(
                    "OK",
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}



 final String text;
  final TextStyle textStyle;
  final Function(String) onChanged;

  const EditableAnimatedText({
    super.key,
    required this.text,
    required this.textStyle,
    required this.onChanged,
  });
 @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.translucent,
      onTap: () {
        showCustomEditDialog(
          context,
          initialText: text,
          onChanged: onChanged,
        );
      },
      child: IgnorePointer( // 🔑 MAIN FIX
        child: AnimatedTextKit(
          animatedTexts: [
            TyperAnimatedText(
              text,
              textStyle: textStyle,
              speed: const Duration(milliseconds: 400),
            ),
          ],
          totalRepeatCount: 4,
        ),
      ),
    );
  }
}
