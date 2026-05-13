
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';

class CustomTextAlart extends StatefulWidget {
  final String data;
  final TextStyle? style;
  final TextAlign? textAlign;
  final int? maxLines;
  final TextOverflow? overflow;
  final Function(String)? onChanged; // callback for updated text
  final bool isEditable;
  final String dialogTitle;
  final int maxLength;
  final int maxEditLines;
  final TextInputType? keyboardType;
  final List<TextInputFormatter>? inputFormatters;
  final String? Function(String?)? validator;

  const CustomTextAlart(
    this.data, {
    super.key,
    this.style,
    this.textAlign,
    this.maxLines,
    this.overflow,
    this.onChanged,
    this.isEditable = false,
    this.dialogTitle = "Edit Text",
    this.maxLength = 120,
    this.maxEditLines = 3,
    this.keyboardType,
    this.inputFormatters,
    this.validator,
  });

  @override
  State<CustomTextAlart> createState() => _CustomTextAlartState();

  static void showEditDialog(
    BuildContext context, {
    required String initialText,
    required Null Function(dynamic value) onChanged,
  }) {}
}

class _CustomTextAlartState extends State<CustomTextAlart> {
  late String currentText;

  @override
  void initState() {
    super.initState();
    currentText = widget.data;
  }

  @override
  void didUpdateWidget(covariant CustomTextAlart oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.data != widget.data) {
      currentText = widget.data;
    }
  }

  void _showEditDialog() {
    if (!(widget.isEditable || widget.onChanged != null)) return;

    final controller = TextEditingController(text: currentText);
    final formKey = GlobalKey<FormState>();

    showDialog(
      context: context,
      builder: (context) => Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 520),
          child: AlertDialog(
            backgroundColor: Colors.white,
            title: Text(
              widget.dialogTitle,
              style: const TextStyle(
                color: Color(0xffFF6500),
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            content: Form(
              key: formKey,
              child: TextFormField(
                controller: controller,
                autofocus: true,
                maxLines: widget.maxEditLines,
                maxLength: widget.maxLength,
                keyboardType: widget.keyboardType,
                inputFormatters: widget.inputFormatters,
                decoration: const InputDecoration(
                  hintText: "Enter text",
                  border: OutlineInputBorder(),
                  contentPadding: EdgeInsets.all(12),
                ),
                validator: widget.validator ??
                    (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Value cannot be empty';
                      }
                      if (value.trim().length < 2) {
                        return 'Too short (min 2 chars)';
                      }
                      if (value.trim().length > widget.maxLength) {
                        return 'Too long (max ${widget.maxLength} chars)';
                      }
                      return null;
                    },
              ),
            ),
            actions: [
              TextButton(
                onPressed: () => context.pop(),
                child: Text(
                  "Cancel",
                  style: TextStyle(
                    color: Colors.grey.shade700,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              ElevatedButton(
                onPressed: () {
                  if (formKey.currentState!.validate()) {
                    setState(() {
                      currentText = controller.text.trim();
                    });
                    if (widget.onChanged != null) {
                      widget.onChanged!(currentText);
                    }
                    context.pop();
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xffFF6500),
                ),
                child: const Text(
                  "Save",
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final canEdit = widget.isEditable || widget.onChanged != null;

    return GestureDetector(
      onTap: canEdit ? _showEditDialog : null,
      child: Text(
        currentText,
        style: widget.style,
        textAlign: widget.textAlign,
        maxLines: widget.maxLines,
        softWrap: true,
        overflow: widget.overflow ?? TextOverflow.visible,
      ),
    );
  }
}











// import 'package:flutter/material.dart';

// class CustomTextAlart extends StatefulWidget {
//   final String data;
//   final TextStyle? style;
//   final TextAlign? textAlign;
//   final int? maxLines;
//   final TextOverflow? overflow;
//   final Function(String)? onChanged;

//   const CustomTextAlart(
//     this.data, {
//     super.key,
//     this.style,
//     this.textAlign,
//     this.maxLines,
//     this.overflow,
//     this.onChanged,
//   });

//   @override
//   State<CustomTextAlart> createState() => _CustomTextAlartState();
// }

// class _CustomTextAlartState extends State<CustomTextAlart> {
//   late String currentText;

//   @override
//   void initState() {
//     super.initState();
//     currentText = widget.data;
//   }

//   void _showEditDialog() {
//     final controller = TextEditingController(text: currentText);

//     showDialog(
//       context: context,
//       builder: (context) => Dialog(
//         insetPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
//         backgroundColor: Colors.transparent,
//         child: SingleChildScrollView(
//           child: Center(
//             child: Container(
//               width: double.infinity,
//               constraints: const BoxConstraints(maxWidth: 320),
//               padding: const EdgeInsets.all(20),
//               decoration: BoxDecoration(
//                 color: Colors.white,
//                 borderRadius: BorderRadius.circular(16),
//                 boxShadow: const [
//                   BoxShadow(
//                     color: Colors.black26,
//                     blurRadius: 20,
//                     offset: Offset(0, 8),
//                   ),
//                 ],
//               ),
//               child: Column(
//                 mainAxisSize: MainAxisSize.min,
//                 children: [
//                   const Text(
//                     "Edit Text",
//                     style: TextStyle(
//                       fontSize: 18,
//                       fontWeight: FontWeight.w700,
//                     ),
//                   ),
//                   const SizedBox(height: 14),

//                   /// Text Field
//                   ConstrainedBox(
//                     constraints: BoxConstraints(
//                       maxHeight:
//                           MediaQuery.of(context).size.height * 0.45,
//                     ),
//                     child: SingleChildScrollView(
//                       child: TextField(
//                         controller: controller,
//                         maxLines: null,
//                         decoration: const InputDecoration(
//                           hintText: "Type here...",
//                           border: OutlineInputBorder(),
//                         ),
//                       ),
//                     ),
//                   ),

//                   const SizedBox(height: 20),

//                   /// OK Button
//                   SizedBox(
//                     width: 90,
//                     child: TextButton(
//                       onPressed: () {
//                         setState(() {
//                           currentText = controller.text;
//                         });

//                         if (widget.onChanged != null) {
//                           widget.onChanged!(currentText);
//                         }

//                         context.pop();
//                       },
//                       style: ButtonStyle(
//                         backgroundColor: MaterialStateProperty.all(
//                           const Color(0xFF0EA5E9),
//                         ),
//                         padding: MaterialStateProperty.all(
//                           const EdgeInsets.symmetric(vertical: 10),
//                         ),
//                         shape: MaterialStateProperty.all(
//                           RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(8),
//                           ),
//                         ),
//                       ),
//                       child: const Text(
//                         "OK",
//                         style: TextStyle(color: Colors.white),
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTap: _showEditDialog,
//       child: Text(
//         currentText,
//         style: widget.style,
//         textAlign: widget.textAlign ?? TextAlign.center,
//         softWrap: true,
//         maxLines: widget.maxLines,
//         overflow: widget.overflow ?? TextOverflow.visible,
//       ),
//     );
//   }
// }
