import 'package:flutter/material.dart';
import 'package:showskill/features/portfolio_builder_feature/contact/portfolio_contact_utils.dart';
import 'package:showskill/features/portfolio_builder_feature/widget/app_button.dart';
import 'package:showskill/features/portfolio_builder_feature/widget/app_colors.dart';
import 'package:showskill/features/portfolio_builder_feature/widget/app_text_styles.dart';
import 'package:showskill/features/portfolio_builder_feature/widget/custom_text_alart.dart';

class ContactScreen extends StatefulWidget {
  const ContactScreen({
    super.key,
    this.isPreviewMode = true,
    this.recipientEmail,
    this.onRecipientEmailChanged,
  });

  final bool isPreviewMode;
  final String? recipientEmail;
  final ValueChanged<String>? onRecipientEmailChanged;

  @override
  State<ContactScreen> createState() => _ContactScreenState();
}

class _ContactScreenState extends State<ContactScreen> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _subjectController = TextEditingController();
  final TextEditingController _messageController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _subjectController.dispose();
    _messageController.dispose();
    super.dispose();
  }

  Future<void> _handleSubmit() async {
    if (!widget.isPreviewMode) {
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
      subject: _subjectController.text,
      message: _messageController.text,
    );

    if (!mounted || !sent) {
      return;
    }

    _nameController.clear();
    _emailController.clear();
    _phoneController.clear();
    _subjectController.clear();
    _messageController.clear();
    setState(() {});
  }

  Widget _buildHeading(double size) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        CustomTextAlart(
          'Contact',
          style: AppTextStyles.HeadingStyle(
            color: AppColors.Theme,
            fontWeight: FontWeight.bold,
            fontsize: size,
          ),
        ),
        CustomTextAlart(
          ' me',
          style: AppTextStyles.monteseratStyle(
            color: AppColors.Theme,
            fontWeight: FontWeight.bold,
            fontsize: size,
          ),
        ),
      ],
    );
  }

  InputDecoration _fieldDecoration({
    required String hintText,
    IconData? icon,
  }) {
    return InputDecoration(
      prefixIcon: icon == null ? null : Icon(icon, color: const Color(0xff7E19AF), size: 25),
      focusedBorder: const OutlineInputBorder(
        borderSide: BorderSide(color: Color(0xff7E19AF), width: 2),
      ),
      border: const OutlineInputBorder(),
      hintText: hintText,
      hintStyle: const TextStyle(color: Colors.black),
      filled: true,
      fillColor: const Color(0xffE5ECFB),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String hintText,
    IconData? icon,
    int maxLines = 1,
  }) {
    return TextField(
      controller: controller,
      maxLines: maxLines,
      cursorColor: const Color(0xff7E19AF),
      style: const TextStyle(color: Colors.black),
      decoration: _fieldDecoration(hintText: hintText, icon: icon),
    );
  }

  Widget _buildFormPanel({required bool isMobile, required Size screenSize}) {
    final fieldGap = isMobile ? 14.0 : 18.0;
    final savedEmail = widget.recipientEmail?.trim() ?? '';

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 16.0 : 22.0,
        vertical: isMobile ? 18.0 : 24.0,
      ),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xffFFFFFF), Color(0xffF4F9FF)],
        ),
        borderRadius: BorderRadius.circular(18.0),
        border: Border.all(color: const Color(0x30007BA7), width: 1.0),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 14,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        children: [
          if (isMobile) ...[
            _buildTextField(
              controller: _nameController,
              hintText: 'Full Name',
              icon: Icons.person,
            ),
            SizedBox(height: fieldGap),
            _buildTextField(
              controller: _emailController,
              hintText: 'Email Address',
              icon: Icons.mail,
            ),
            SizedBox(height: fieldGap),
            _buildTextField(
              controller: _phoneController,
              hintText: 'Phone Number',
              icon: Icons.phone,
            ),
            SizedBox(height: fieldGap),
            _buildTextField(
              controller: _subjectController,
              hintText: 'Email Subject',
              icon: Icons.subject,
            ),
            SizedBox(height: fieldGap),
            _buildTextField(
              controller: _messageController,
              hintText: 'Message',
              icon: Icons.message,
              maxLines: 6,
            ),
          ] else ...[
            Row(
              children: [
                Expanded(
                  child: _buildTextField(
                    controller: _nameController,
                    hintText: 'Full Name',
                    icon: Icons.person,
                  ),
                ),
                const SizedBox(width: 16.0),
                Expanded(
                  child: _buildTextField(
                    controller: _emailController,
                    hintText: 'Email Address',
                    icon: Icons.mail,
                  ),
                ),
              ],
            ),
            SizedBox(height: fieldGap),
            Row(
              children: [
                Expanded(
                  child: _buildTextField(
                    controller: _phoneController,
                    hintText: 'Phone Number',
                    icon: Icons.phone,
                  ),
                ),
                const SizedBox(width: 16.0),
                Expanded(
                  child: _buildTextField(
                    controller: _subjectController,
                    hintText: 'Email Subject',
                    icon: Icons.subject,
                  ),
                ),
              ],
            ),
            SizedBox(height: fieldGap),
            _buildTextField(
              controller: _messageController,
              hintText: 'Message',
              icon: Icons.message,
              maxLines: 6,
            ),
          ],
          SizedBox(height: isMobile ? 24.0 : 28.0),
          Align(
            alignment: Alignment.center,
            child: AppButton(
              color: AppColors.bg,
              text: widget.isPreviewMode ? 'Send Message' : 'Save Email',
              fontsize: screenSize.width < 210 ? 16.0 : 22.0,
              onTap: _handleSubmit,
            ),
          ),
          if (!widget.isPreviewMode)
            Padding(
              padding: const EdgeInsets.only(top: 12),
              child: Text(
                savedEmail.isEmpty ? 'No recipient email saved yet.' : 'Saved: $savedEmail',
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.black54, fontSize: 12),
              ),
            ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final s = MediaQuery.of(context).size;

    return SingleChildScrollView(
      child: SizedBox(
        width: s.width,
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: s.width < 760 ? 14.0 : s.width * 0.12,
            vertical: s.width < 760 ? 24.0 : 34.0,
          ),
          child: LayoutBuilder(
            builder: (context, constraints) {
              final isMobile = constraints.maxWidth < 760;
              final headingSize = isMobile
                  ? (s.width < 330 ? 34.0 : 40.0)
                  : 45.0;

              return ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 940.0),
                child: Column(
                  children: [
                    _buildHeading(headingSize),
                    SizedBox(height: isMobile ? 24.0 : 32.0),
                    _buildFormPanel(isMobile: isMobile, screenSize: s),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
