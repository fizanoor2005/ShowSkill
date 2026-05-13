import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

Future<String?> showPortfolioUrlInputDialog(
  BuildContext context, {
  required String title,
  required String label,
  String? initialValue,
  String hintText = 'https://example.com',
  bool allowEmpty = true,
  String helperText = 'Paste a valid public link or PDF URL.',
  TextInputType keyboardType = TextInputType.url,
  IconData icon = Icons.link_rounded,
  String saveButtonText = 'Save URL',
  FormFieldValidator<String>? validator,
}) async {
  return showDialog<String>(
    context: context,
    builder: (dialogContext) {
      return _PortfolioUrlInputDialog(
        title: title,
        label: label,
        initialValue: initialValue,
        hintText: hintText,
        allowEmpty: allowEmpty,
        helperText: helperText,
        keyboardType: keyboardType,
        icon: icon,
        saveButtonText: saveButtonText,
        validator: validator,
      );
    },
  );
}

class _PortfolioUrlInputDialog extends StatefulWidget {
  const _PortfolioUrlInputDialog({
    required this.title,
    required this.label,
    required this.initialValue,
    required this.hintText,
    required this.allowEmpty,
    required this.helperText,
    required this.keyboardType,
    required this.icon,
    required this.saveButtonText,
    required this.validator,
  });

  final String title;
  final String label;
  final String? initialValue;
  final String hintText;
  final bool allowEmpty;
  final String helperText;
  final TextInputType keyboardType;
  final IconData icon;
  final String saveButtonText;
  final FormFieldValidator<String>? validator;

  @override
  State<_PortfolioUrlInputDialog> createState() =>
      _PortfolioUrlInputDialogState();
}

class _PortfolioUrlInputDialogState extends State<_PortfolioUrlInputDialog> {
  late final TextEditingController _controller;
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.initialValue ?? '');
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    Navigator.of(context).pop(_controller.text.trim());
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 540),
        child: AlertDialog(
          backgroundColor: Colors.white,
          surfaceTintColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24),
          ),
          titlePadding: const EdgeInsets.fromLTRB(24, 22, 24, 0),
          contentPadding: const EdgeInsets.fromLTRB(24, 18, 24, 0),
          actionsPadding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
          title: Row(
            children: [
              Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  color: const Color(0xffFF6500).withOpacity(0.12),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(
                  widget.icon,
                  color: Color(0xffFF6500),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Text(
                  widget.title,
                  style: const TextStyle(
                    color: Color(0xff111827),
                    fontWeight: FontWeight.w700,
                    fontSize: 20,
                  ),
                ),
              ),
            ],
          ),
          content: Form(
            key: _formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.helperText,
                  style: TextStyle(
                    color: Color(0xff6B7280),
                    fontSize: 13,
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _controller,
                  autofocus: true,
                  keyboardType: widget.keyboardType,
                  textInputAction: TextInputAction.done,
                  onFieldSubmitted: (_) => _submit(),
                  inputFormatters: [
                    FilteringTextInputFormatter.singleLineFormatter,
                  ],
                  decoration: InputDecoration(
                    floatingLabelBehavior: FloatingLabelBehavior.always,
                    label: RichText(
                      text: TextSpan(
                        children: [
                          TextSpan(
                            text: widget.label,
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: Color(0xff111827),
                            ),
                          ),
                          if (!widget.allowEmpty)
                            const TextSpan(
                              text: ' *',
                              style: TextStyle(color: Colors.red, fontSize: 14),
                            ),
                        ],
                      ),
                    ),
                    hintText: widget.hintText,
                    filled: true,
                    fillColor: const Color(0xffF9FAFB),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: BorderSide(color: Colors.grey.shade300),
                    ),
                    focusedBorder: const OutlineInputBorder(
                      borderRadius: BorderRadius.all(Radius.circular(16)),
                      borderSide: BorderSide(
                        color: Color(0xffFF6500),
                        width: 1.8,
                      ),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: BorderSide(color: Colors.grey.shade300),
                    ),
                    hintStyle: TextStyle(color: Colors.grey.shade500),
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 14,
                    ),
                  ),
                  maxLength: 300,
                  validator: (value) {
                    if (widget.validator != null) {
                      return widget.validator!(value);
                    }

                    final normalized = value?.trim() ?? '';

                    if (normalized.isEmpty) {
                      return widget.allowEmpty
                          ? null
                          : '${widget.label} cannot be empty';
                    }

                    final uri = Uri.tryParse(normalized);
                    final isValid =
                        uri != null &&
                        uri.isAbsolute &&
                        (uri.scheme == 'http' || uri.scheme == 'https');

                    if (!isValid) {
                      return 'Enter a valid URL (http/https)';
                    }

                    return null;
                  },
                ),
              ],
            ),
          ),
          actions: [
            Wrap(
              spacing: 12,
              runSpacing: 10,
              alignment: WrapAlignment.end,
              children: [
                OutlinedButton.icon(
                  style: OutlinedButton.styleFrom(
                    foregroundColor: const Color(0xff4B5563),
                    side: BorderSide(color: Colors.grey.shade300),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 12,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  onPressed: () => Navigator.of(context).pop(),
                  icon: const Icon(Icons.close_rounded, size: 18),
                  label: const Text('Cancel'),
                ),
                ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xffFF6500),
                    foregroundColor: Colors.white,
                    elevation: 0,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 18,
                      vertical: 12,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  onPressed: _submit,
                  icon: const Icon(Icons.check_rounded, size: 18),
                  label: Text(
                    widget.saveButtonText,
                    style: const TextStyle(fontWeight: FontWeight.w600),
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
