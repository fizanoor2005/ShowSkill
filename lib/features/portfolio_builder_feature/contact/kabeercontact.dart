import 'package:flutter/material.dart';
import 'package:showskill/features/portfolio_builder_feature/contact/portfolio_contact_utils.dart';

class KabeerContactSection extends StatefulWidget {
  final Size size;
  final GlobalKey contactKey;
  final bool isPreviewmode;
  final String? recipientEmail;
  final ValueChanged<String>? onRecipientEmailChanged;

  const KabeerContactSection({
    super.key,
    required this.size,
    required this.contactKey,
    this.isPreviewmode = false,
    this.recipientEmail,
    this.onRecipientEmailChanged,
  });

  @override
  State<KabeerContactSection> createState() => _KabeerContactSectionState();
}

class _KabeerContactSectionState extends State<KabeerContactSection> {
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
    int minLines = 1,
    int maxLines = 1,
  }) {
    return TextField(
      controller: controller,
      minLines: minLines,
      maxLines: maxLines,
      decoration: InputDecoration(
        hintText: hintText,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
        prefixIcon: icon == null ? null : Icon(icon, color: const Color(0xff7c2824)),
      ),
    );
  }

  Widget _buildFormCard() {
    final savedEmail = widget.recipientEmail?.trim() ?? '';
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.3),
            spreadRadius: 2,
            blurRadius: 8,
            offset: const Offset(6, 6),
          ),
        ],
        borderRadius: BorderRadius.circular(20),
      ),
      child: Padding(
        padding: EdgeInsets.only(
          left: widget.size.width * 0.02,
          right: widget.size.width * 0.02,
          top: widget.size.height * 0.02,
          bottom: widget.size.height * 0.04,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Padding(
              padding: EdgeInsets.only(top: widget.size.height * 0.04),
              child: _buildInputField(
                controller: _nameController,
                hintText: 'Your Name...',
                icon: Icons.person,
              ),
            ),
            Padding(
              padding: EdgeInsets.only(top: widget.size.height * 0.02),
              child: _buildInputField(
                controller: _emailController,
                hintText: 'Your Email...',
                icon: Icons.email_outlined,
              ),
            ),
            Padding(
              padding: EdgeInsets.only(top: widget.size.height * 0.02),
              child: _buildInputField(
                controller: _phoneController,
                hintText: 'Your Phone Number...',
                icon: Icons.phone,
              ),
            ),
            Padding(
              padding: EdgeInsets.only(top: widget.size.height * 0.02),
              child: _buildInputField(
                controller: _messageController,
                hintText: 'Your Message...',
                minLines: 6,
                maxLines: 8,
              ),
            ),
            Padding(
              padding: EdgeInsets.only(top: widget.size.height * 0.02),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  InkWell(
                    onTap: _handleSubmit,
                    borderRadius: BorderRadius.circular(40),
                    child: Container(
                      height: 40,
                      width: widget.isPreviewmode ? 110 : 150,
                      decoration: BoxDecoration(
                        color: const Color(0xffFDEDCD),
                        borderRadius: BorderRadius.circular(40),
                      ),
                      child: Center(
                        child: Text(
                          widget.isPreviewmode ? 'Send =>' : 'Save Email',
                          style: const TextStyle(
                            fontFamily: 'Montserrat',
                            color: Color(0xff7c2824),
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            if (!widget.isPreviewmode)
              Padding(
                padding: const EdgeInsets.only(top: 10),
                child: Text(
                  savedEmail.isEmpty ? 'No recipient email saved yet.' : 'Saved: $savedEmail',
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: Colors.black54,
                    fontSize: 12,
                    fontFamily: 'Montserrat',
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader({required double iconSize, required double fontSize}) {
    return Container(
      key: widget.contactKey,
      height: 60,
      width: widget.size.width >= 768 ? 300 : 220,
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.connect_without_contact_outlined,
            size: iconSize,
            color: const Color(0xff7c2824),
          ),
          SizedBox(width: widget.size.width * 0.02),
          Text(
            'Contact',
            style: TextStyle(
              fontFamily: 'Montserrat',
              fontWeight: FontWeight.bold,
              color: const Color(0xff7c2824),
              fontSize: fontSize,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDesktop = widget.size.width >= 768;
    return Column(
      children: [
        Padding(
          padding: EdgeInsets.only(top: widget.size.height * 0.0),
          child: _buildHeader(
            iconSize: isDesktop ? 40 : 30,
            fontSize: 30,
          ),
        ),
        Container(
          width: isDesktop ? widget.size.width * 0.95 : double.infinity,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Padding(
            padding: EdgeInsets.only(
              left: isDesktop ? 0 : widget.size.width * 0.05,
              right: isDesktop ? 0 : widget.size.width * 0.05,
              top: isDesktop ? widget.size.height * 0.08 : widget.size.height * 0.02,
              bottom: isDesktop ? widget.size.height * 0.08 : widget.size.height * 0.02,
            ),
            child: Container(
              width: isDesktop ? widget.size.width * 0.85 : double.infinity,
              decoration: BoxDecoration(
                color: const Color(0xff7c2824).withOpacity(0.8),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Padding(
                padding: EdgeInsets.all(isDesktop ? widget.size.width * 0.04 : widget.size.width * 0.04),
                child: isDesktop
                    ? Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(
                            width: widget.size.width * 0.35,
                            child: _buildFormCard(),
                          ),
                          Container(
                            height: 460,
                            width: widget.size.width * 0.35,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              image: const DecorationImage(
                                image: AssetImage('assets/images/contact.jpg'),
                                fit: BoxFit.cover,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.3),
                                  spreadRadius: 2,
                                  blurRadius: 8,
                                  offset: const Offset(6, 6),
                                ),
                              ],
                              borderRadius: BorderRadius.circular(20),
                            ),
                          ),
                        ],
                      )
                    : Column(
                        children: [
                          _buildFormCard(),
                          const SizedBox(height: 16),
                          Container(
                            height: 220,
                            width: double.infinity,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              image: const DecorationImage(
                                image: AssetImage('assets/images/contact.jpg'),
                                fit: BoxFit.cover,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.3),
                                  spreadRadius: 2,
                                  blurRadius: 8,
                                  offset: const Offset(6, 6),
                                ),
                              ],
                              borderRadius: BorderRadius.circular(20),
                            ),
                          ),
                        ],
                      ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
