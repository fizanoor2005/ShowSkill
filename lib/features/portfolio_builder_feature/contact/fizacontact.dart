import 'package:flutter/material.dart';
import 'package:showskill/features/portfolio_builder_feature/contact/portfolio_contact_utils.dart';

class FizaContactSection extends StatefulWidget {
  final Size size;
  final GlobalKey contactKey;
  final bool isPreviewmode;
  final String? recipientEmail;
  final ValueChanged<String>? onRecipientEmailChanged;

  const FizaContactSection({
    super.key,
    required this.size,
    required this.contactKey,
    this.isPreviewmode = false,
    this.recipientEmail,
    this.onRecipientEmailChanged,
  });

  @override
  State<FizaContactSection> createState() => _FizaContactSectionState();
}

class _FizaContactSectionState extends State<FizaContactSection> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _messageController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _messageController.dispose();
    super.dispose();
  }

  Future<void> _handleSubmit() async {
    if (!widget.isPreviewmode) {
      final updatedEmail = await showPortfolioEmailInputDialog(
        context,
        title: 'Contact Form Email',
        label: 'Recipient Email',
        initialValue: widget.recipientEmail,
      );

      if (!mounted || updatedEmail == null) {
        return;
      }

      widget.onRecipientEmailChanged?.call(updatedEmail.trim());
      showPortfolioContactSnackBar(
        context,
        updatedEmail.trim().isEmpty
            ? 'Contact form email cleared.'
            : 'Contact form email saved.',
      );
      return;
    }

    final sent = await launchPortfolioContactEmail(
      context,
      recipientEmail: widget.recipientEmail ?? '',
      senderName: _nameController.text,
      senderEmail: _emailController.text,
      senderPhone: _phoneController.text,
      subject: 'Portfolio Contact Request',
      message: _messageController.text,
    );

    if (!mounted || !sent) {
      return;
    }

    _nameController.clear();
    _emailController.clear();
    _phoneController.clear();
    _messageController.clear();
    setState(() {});
  }

  Widget _buildInputField({
    required TextEditingController controller,
    required String hintText,
    IconData? icon,
    int maxLines = 1,
  }) {
    return TextField(
      controller: controller,
      maxLines: maxLines,
      keyboardType: maxLines > 1 ? TextInputType.multiline : TextInputType.text,
      decoration: InputDecoration(
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
        prefixIcon: icon == null ? null : Icon(icon, color: const Color(0xFFFAAD1A)),
        hintText: hintText,
        filled: true,
        fillColor: Colors.white,
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: Colors.black),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: Color(0xFFFAAD1A), width: 1.5),
        ),
      ),
    );
  }

  Widget _buildSubmitButton() {
    final savedEmail = widget.recipientEmail?.trim() ?? '';
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        InkWell(
          onTap: _handleSubmit,
          borderRadius: BorderRadius.circular(20),
          child: Container(
            height: 40,
            width: 132,
            decoration: const BoxDecoration(
              color: Color(0xFFFAAD1A),
              borderRadius: BorderRadius.all(Radius.circular(20)),
            ),
            child: Center(
              child: Text(
                widget.isPreviewmode ? 'Submit' : 'Save Email',
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ),
        if (!widget.isPreviewmode) ...[
          const SizedBox(height: 10),
          Text(
            savedEmail.isEmpty ? 'No recipient email saved yet.' : 'Saved: $savedEmail',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.white.withOpacity(0.88),
              fontSize: 12,
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildFormContent() {
    return Column(
      children: [
        const SizedBox(height: 20),
        SizedBox(
          width: 400,
          child: _buildInputField(
            controller: _nameController,
            hintText: 'Name',
            icon: Icons.person,
          ),
        ),
        const SizedBox(height: 30),
        SizedBox(
          width: 400,
          child: _buildInputField(
            controller: _emailController,
            hintText: 'Email',
            icon: Icons.email,
          ),
        ),
        const SizedBox(height: 30),
        SizedBox(
          width: 400,
          child: _buildInputField(
            controller: _phoneController,
            hintText: 'Phone',
            icon: Icons.call,
          ),
        ),
        const SizedBox(height: 30),
        SizedBox(
          width: 400,
          child: _buildInputField(
            controller: _messageController,
            hintText: 'Message',
            maxLines: 5,
          ),
        ),
        const SizedBox(height: 20),
        _buildSubmitButton(),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(height: widget.size.height * 0.05),
        Container(
          key: widget.contactKey,
          color: Colors.white,
          child: const Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.headphones, size: 60),
              Text(
                ' Get in ',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 40,
                  color: Color(0xFF344C36),
                ),
              ),
              Text(
                'Touch',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 40,
                  color: Color(0xFFFAAD1A),
                ),
              ),
            ],
          ),
        ),
        Padding(
          padding: EdgeInsets.only(top: widget.size.height * 0.05),
          child: widget.size.width >= 900
              ? SizedBox(
                  height: widget.size.height * 0.80,
                  width: double.infinity,
                  child: Row(
                    children: [
                      Padding(
                        padding: EdgeInsets.only(left: widget.size.width * 0.10),
                        child: Container(
                          height: widget.size.height * 0.80,
                          width: widget.size.width * 0.40,
                          decoration: BoxDecoration(
                            color: const Color(0xFF344C36),
                            border: Border.all(color: const Color(0xFF344C36)),
                            borderRadius: const BorderRadius.only(
                              topLeft: Radius.circular(20),
                              bottomLeft: Radius.circular(20),
                            ),
                            image: const DecorationImage(
                              image: AssetImage('assets/images/login.jpg'),
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.only(right: widget.size.width * 0.10),
                        child: Container(
                          height: widget.size.height * 0.80,
                          width: widget.size.width * 0.40,
                          decoration: BoxDecoration(
                            color: const Color(0xFF344C36),
                            border: Border.all(color: const Color(0xFF344C36)),
                            borderRadius: const BorderRadius.only(
                              topRight: Radius.circular(20),
                              bottomRight: Radius.circular(20),
                            ),
                          ),
                          child: Padding(
                            padding: EdgeInsets.symmetric(
                              horizontal: widget.size.width * 0.03,
                            ),
                            child: _buildFormContent(),
                          ),
                        ),
                      ),
                    ],
                  ),
                )
              : SizedBox(
                  width: double.infinity,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        decoration: const BoxDecoration(
                          borderRadius: BorderRadius.all(Radius.circular(10)),
                          color: Color(0xFF344C36),
                        ),
                        width: widget.size.width >= 482
                            ? widget.size.width * 0.70
                            : widget.size.width * 0.90,
                        child: Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: widget.size.width * 0.03,
                          ),
                          child: _buildFormContent(),
                        ),
                      ),
                    ],
                  ),
                ),
        ),
      ],
    );
  }
}
