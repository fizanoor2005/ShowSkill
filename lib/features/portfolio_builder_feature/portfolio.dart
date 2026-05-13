import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl_phone_field/intl_phone_field.dart';
import 'package:go_router/go_router.dart';
import 'package:showskill/core/models/fizaeducation_provider.dart';
import 'package:showskill/core/models/fizaexperience_provider.dart';
import 'package:showskill/core/models/fizaskill_provider.dart';
import 'package:showskill/core/models/fizawork_provider.dart';
import 'package:showskill/core/services/supabase_service.dart';
import 'package:showskill/core/models/portfolio_provider.dart';
import 'package:showskill/features/portfolio_builder_feature/about/fizaabout.dart';
import 'package:showskill/features/portfolio_builder_feature/appbar/fizaappbar.dart';
import 'package:showskill/features/portfolio_builder_feature/contact/fizacontact.dart';
import 'package:showskill/features/portfolio_builder_feature/drawer/fizadrawer.dart';
import 'package:showskill/features/portfolio_builder_feature/education/fizaeducation.dart';
import 'package:showskill/features/portfolio_builder_feature/experience/fizaexperience.dart';
import 'package:showskill/features/portfolio_builder_feature/footer/fizafooter.dart';
import 'package:showskill/features/portfolio_builder_feature/header/fizaheader.dart';
import 'package:showskill/features/portfolio_builder_feature/share/portfolio_share_snapshot.dart';
import 'package:showskill/features/portfolio_builder_feature/share/portfolio_template_keys.dart';
import 'package:showskill/features/portfolio_builder_feature/share/public_portfolio_link_dialog.dart';
import 'package:showskill/features/portfolio_builder_feature/skills/fizaskills.dart';
import 'package:showskill/features/portfolio_builder_feature/work/fizawork.dart';
import 'package:provider/provider.dart';
import 'dart:convert';
import 'package:showskill/features/portfolio_builder_feature/widget/label_styles.dart';

class FizaPortfolio extends StatefulWidget {
  final List<Map<String, dynamic>>? cvData;
  final bool publicView;

  const FizaPortfolio({super.key, this.cvData, this.publicView = false});

  @override
  State<FizaPortfolio> createState() => _FizaPortfolioState();
}

class _FizaPortfolioState extends State<FizaPortfolio> {
  // Validation regexes per provided recommendations
  final RegExp nameRegex = RegExp(r'^[A-Za-z ]{2,50}$');
  final RegExp professionRegex = RegExp(r'^[A-Za-z ]{2,60}$');
  final RegExp greetingRegex = RegExp(r'^[A-Za-z !]{2,50}$');
  final RegExp aboutRegex = RegExp(r'^[A-Za-z0-9.,!?\-() ]{20,500}$');
  final RegExp emailRegex = RegExp(
    r'^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$',
  );
  final RegExp locationRegex = RegExp(r'^[A-Za-z0-9, ]{3,100}$');
  final RegExp phoneRegex = RegExp(r'^\+?[0-9]{10,15}$');
  final RegExp summaryRegex = RegExp(r'^[A-Za-z0-9.,!?\-() ]{20,600}$');
  final GlobalKey Home = GlobalKey();
  final GlobalKey About = GlobalKey();
  final GlobalKey Skill = GlobalKey();
  final GlobalKey Education = GlobalKey();
  final GlobalKey Work = GlobalKey();
  final GlobalKey Experience = GlobalKey();
  final GlobalKey Contact = GlobalKey();
  bool _isPreviewActive = false;
  bool _isPublishingPublicUrl = false;
  String? _publicPortfolioSlug;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final provider = Provider.of<FizaPortfolioProvider>(
        context,
        listen: false,
      );
      provider.initializeFromCvData(widget.cvData);
    });
  }

  Future<void> _handleGeneratePublicUrl() async {
    if (widget.cvData == null || _isPublishingPublicUrl) {
      return;
    }

    setState(() {
      _isPublishingPublicUrl = true;
    });

    try {
      // Log provider contents before building snapshot
      try {
        final skillsProv = context.read<FizaSkillsProvider>();
        final eduProv = context.read<FizaEducationProvider>();
        final projProv = context.read<FizaProjectsProvider>();
        final expProv = context.read<FizaExperienceProvider>();
        debugPrint('Publish check - skills: ${skillsProv.skillsList.length}');
        debugPrint(
          'Publish check - education: ${eduProv.educationList.length}',
        );
        debugPrint('Publish check - projects: ${projProv.projectsList.length}');
        debugPrint(
          'Publish check - experience: ${expProv.experienceList.length}',
        );
      } catch (_) {}

      final snapshot = PortfolioShareSnapshot.buildFizaSnapshot(
        context,
        widget.cvData!,
      );

      try {
        debugPrint('Snapshot JSON: ${jsonEncode(snapshot)}');
      } catch (_) {}
      final provider = context.read<FizaPortfolioProvider>();
      final response = await SupabaseService().savePublicPortfolio(
        existingSlug: _publicPortfolioSlug,
        templateKey: PortfolioTemplateKeys.fiza,
        portfolioData: snapshot,
        title: provider.name ?? provider.appBarName ?? 'Fiza Portfolio',
      );
      final slug = (response['slug'] ?? '').toString();
      final url = SupabaseService().buildPublicPortfolioUrl(slug);

      if (!mounted) {
        return;
      }

      setState(() {
        _publicPortfolioSlug = slug;
      });

      await showPublicPortfolioLinkDialog(
        context,
        title: 'Portfolio URL Ready',
        url: url,
      );
    } catch (error) {
      if (!mounted) {
        return;
      }

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(error.toString()), backgroundColor: Colors.red),
      );
    } finally {
      if (mounted) {
        setState(() {
          _isPublishingPublicUrl = false;
        });
      }
    }
  }

  Widget _wrapAlert(Widget alert) {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 520),
        child: alert,
      ),
    );
  }

  void _showEditDialog() {
    final provider = Provider.of<FizaPortfolioProvider>(context, listen: false);
    final TextEditingController controller = TextEditingController(
      text: provider.appBarName,
    );
    final _formKey = GlobalKey<FormState>();

    showDialog(
      context: context,
      builder: (context) => _wrapAlert(
        AlertDialog(
          backgroundColor: Colors.white,
          title: Text(
            "Change Name",
            style: TextStyle(
              color: Color(0xffFF6500),
              fontWeight: FontWeight.bold,
              fontSize: 20,
            ),
          ),
          content: Form(
            key: _formKey,
            child: TextFormField(
              controller: controller,
              autofocus: true,
              inputFormatters: [
                FilteringTextInputFormatter.allow(RegExp(r"[A-Za-z ]")),
              ],
              decoration: InputDecoration(
                floatingLabelBehavior: FloatingLabelBehavior.always,

                label: RichText(
                  text: TextSpan(
                    children: [
                      TextSpan(
                        text: 'Appbar Name',
                        style: kFormLabelStyle.copyWith(color: Colors.black87),
                      ),
                      TextSpan(text: ' *', style: kFormRequiredStyle),
                    ],
                  ),
                ),
                hintText: "Enter new name",
                border: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.grey.shade400),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.grey.shade600, width: 2),
                ),
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.grey.shade400),
                ),
                hintStyle: TextStyle(color: Colors.grey.shade500),
                contentPadding: EdgeInsets.all(12),
              ),
              style: TextStyle(color: Colors.black),
              maxLength: 50,
              validator: (value) {
                if (value == null || value.trim().isEmpty)
                  return 'Name cannot be empty';
                final v = value.trim();
                if (v.length < 2) return 'Name too short (min 2 chars)';
                if (v.length > 50) return 'Name too long (max 50 chars)';
                if (!nameRegex.hasMatch(v)) return 'Invalid characters in name';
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
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xffFF6500),
                padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(6),
                ),
              ),
              onPressed: () {
                if (_formKey.currentState!.validate()) {
                  provider.updateAppBarName(controller.text.trim());
                  context.pop();
                }
              },
              child: Text(
                "Save",
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void showHiEditDialog() {
    final provider = Provider.of<FizaPortfolioProvider>(context, listen: false);
    final TextEditingController controller = TextEditingController(
      text: provider.greetingText,
    );
    final _formKey = GlobalKey<FormState>();

    showDialog(
      context: context,
      builder: (context) => _wrapAlert(
        AlertDialog(
          backgroundColor: Colors.white,
          title: Text(
            "Change Greetings",
            style: TextStyle(
              color: Color(0xffFF6500),
              fontWeight: FontWeight.bold,
              fontSize: 20,
            ),
          ),
          content: Form(
            key: _formKey,
            child: TextFormField(
              controller: controller,
              autofocus: true,
              inputFormatters: [
                FilteringTextInputFormatter.allow(RegExp(r"[A-Za-z !]")),
              ],
              decoration: InputDecoration(
                hintText: "Enter new greetings",
                border: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.grey.shade400),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.grey.shade600, width: 2),
                ),
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.grey.shade400),
                ),
                hintStyle: TextStyle(color: Colors.grey.shade500),
                contentPadding: EdgeInsets.all(12),
              ),
              style: TextStyle(color: Colors.black),
              maxLength: 50,
              validator: (value) {
                if (value == null || value.trim().isEmpty)
                  return 'Greeting cannot be empty';
                final v = value.trim();
                if (v.length < 2) return 'Greeting too short (min 2 chars)';
                if (v.length > 50) return 'Too long (max 50 chars)';
                if (!greetingRegex.hasMatch(v))
                  return 'Invalid characters in greeting';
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
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xffFF6500),
                padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(6),
                ),
              ),
              onPressed: () {
                if (_formKey.currentState!.validate()) {
                  provider.updateGreeting(controller.text.trim());
                  context.pop();
                }
              },
              child: Text(
                "Save",
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void showprofessionEditDialog() {
    final provider = Provider.of<FizaPortfolioProvider>(context, listen: false);
    final TextEditingController controller = TextEditingController(
      text: provider.profession,
    );
    final _formKey = GlobalKey<FormState>();

    showDialog(
      context: context,
      builder: (context) => _wrapAlert(
        AlertDialog(
          backgroundColor: Colors.white,
          title: Text(
            "Change Profession",
            style: TextStyle(
              color: Color(0xffFF6500),
              fontWeight: FontWeight.bold,
              fontSize: 20,
            ),
          ),
          content: Form(
            key: _formKey,
            child: TextFormField(
              controller: controller,
              autofocus: true,
              inputFormatters: [
                FilteringTextInputFormatter.allow(RegExp(r"[A-Za-z ]")),
              ],
              decoration: InputDecoration(
                hintText: "Enter new Profession",
                border: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.grey.shade400),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.grey.shade600, width: 2),
                ),
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.grey.shade400),
                ),
                hintStyle: TextStyle(color: Colors.grey.shade500),
                contentPadding: EdgeInsets.all(12),
              ),
              style: TextStyle(color: Colors.black),
              maxLength: 60,
              validator: (value) {
                if (value == null || value.trim().isEmpty)
                  return 'Profession cannot be empty';
                final v = value.trim();
                if (v.length < 2) return 'Profession too short (min 2 chars)';
                if (v.length > 60) return 'Too long (max 60 chars)';
                if (!professionRegex.hasMatch(v))
                  return 'Invalid characters in profession';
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
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xffFF6500),
                padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(6),
                ),
              ),
              onPressed: () {
                if (_formKey.currentState!.validate()) {
                  provider.updateProfession(controller.text.trim());
                  context.pop();
                }
              },
              child: Text(
                "Save",
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void shownameEditDialog() {
    final provider = Provider.of<FizaPortfolioProvider>(context, listen: false);
    final TextEditingController controller = TextEditingController(
      text: provider.name,
    );
    final _formKey = GlobalKey<FormState>();

    showDialog(
      context: context,
      builder: (context) => _wrapAlert(
        AlertDialog(
          backgroundColor: Colors.white,
          title: Text(
            "Change Name",
            style: TextStyle(
              color: Color(0xffFF6500),
              fontWeight: FontWeight.bold,
              fontSize: 20,
            ),
          ),
          content: Form(
            key: _formKey,
            child: TextFormField(
              controller: controller,
              autofocus: true,
              decoration: InputDecoration(
                hintText: "Enter new name",
                border: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.grey.shade400),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.grey.shade600, width: 2),
                ),
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.grey.shade400),
                ),
                hintStyle: TextStyle(color: Colors.grey.shade500),
                contentPadding: EdgeInsets.all(12),
              ),
              style: TextStyle(color: Colors.black),
              maxLength: 50,
              validator: (value) {
                if (value == null || value.trim().isEmpty)
                  return 'Name cannot be empty';
                final v = value.trim();
                if (v.length < 2) return 'Name too short (min 2 chars)';
                if (v.length > 50) return 'Name too long (max 50 chars)';
                if (!nameRegex.hasMatch(v)) return 'Invalid characters in name';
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
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xffFF6500),
                padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(6),
                ),
              ),
              onPressed: () {
                if (_formKey.currentState!.validate()) {
                  provider.updateName(controller.text.trim());
                  context.pop();
                }
              },
              child: Text(
                "Save",
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void showaboutDialog() {
    final provider = Provider.of<FizaPortfolioProvider>(context, listen: false);
    final TextEditingController controller = TextEditingController(
      text: provider.abouttext,
    );
    final _formKey = GlobalKey<FormState>();

    showDialog(
      context: context,
      builder: (context) => _wrapAlert(
        AlertDialog(
          backgroundColor: Colors.white,
          title: Text(
            "Change About Text",
            style: TextStyle(
              color: Color(0xffFF6500),
              fontWeight: FontWeight.bold,
              fontSize: 20,
            ),
          ),
          content: Form(
            key: _formKey,
            child: TextFormField(
              controller: controller,
              autofocus: true,
              maxLines: 5,
              inputFormatters: [
                FilteringTextInputFormatter.allow(
                  RegExp(r"[\p{L}0-9\.,!\?\-() ]", unicode: true),
                ),
              ],
              decoration: InputDecoration(
                label: RichText(
                  text: TextSpan(
                    children: [
                      TextSpan(
                        text: 'About',
                        style: kFormLabelStyle.copyWith(color: Colors.black87),
                      ),
                      TextSpan(text: ' *', style: kFormRequiredStyle),
                    ],
                  ),
                ),
                hintText: "Enter new about text",
                border: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.grey.shade400),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.grey.shade600, width: 2),
                ),
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.grey.shade400),
                ),
                hintStyle: TextStyle(color: Colors.grey.shade500),
                contentPadding: EdgeInsets.all(12),
              ),
              style: TextStyle(color: Colors.black),
              maxLength: 500,
              validator: (value) {
                if (value == null || value.trim().isEmpty)
                  return 'About text cannot be empty';
                final v = value.trim();
                if (v.length < 20) return 'About text too short (min 20 chars)';
                if (v.length > 500) return 'Too long (max 500 chars)';
                if (!aboutRegex.hasMatch(v))
                  return 'Invalid characters in about text';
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
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xffFF6500),
                padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(6),
                ),
              ),
              onPressed: () {
                if (_formKey.currentState!.validate()) {
                  provider.updateAboutText(controller.text.trim());
                  context.pop();
                }
              },
              child: Text(
                "Save",
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void showemailDialog() {
    final provider = Provider.of<FizaPortfolioProvider>(context, listen: false);
    final TextEditingController controller = TextEditingController(
      text: provider.email,
    );
    final _formKey = GlobalKey<FormState>();

    showDialog(
      context: context,
      builder: (context) => _wrapAlert(
        AlertDialog(
          backgroundColor: Colors.white,
          title: Text(
            "Change Email",
            style: TextStyle(
              color: Color(0xffFF6500),
              fontWeight: FontWeight.bold,
              fontSize: 20,
            ),
          ),
          content: Form(
            key: _formKey,
            child: TextFormField(
              controller: controller,
              autofocus: true,
              keyboardType: TextInputType.emailAddress,
              decoration: InputDecoration(
                hintText: "Enter new email",
                border: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.grey.shade400),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.grey.shade600, width: 2),
                ),
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.grey.shade400),
                ),
                hintStyle: TextStyle(color: Colors.grey.shade500),
                contentPadding: EdgeInsets.all(12),
              ),
              style: TextStyle(color: Colors.black),
              maxLength: 100,
              validator: (value) {
                if (value == null || value.trim().isEmpty)
                  return 'Email cannot be empty';
                final email = value.trim();
                if (!emailRegex.hasMatch(email))
                  return 'Enter a valid email address';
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
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xffFF6500),
                padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(6),
                ),
              ),
              onPressed: () {
                if (_formKey.currentState!.validate()) {
                  provider.updateEmail(controller.text.trim());
                  context.pop();
                }
              },
              child: Text(
                "Save",
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void showlocationDialog() {
    final provider = Provider.of<FizaPortfolioProvider>(context, listen: false);
    final TextEditingController controller = TextEditingController(
      text: provider.location,
    );
    final _formKey = GlobalKey<FormState>();

    showDialog(
      context: context,
      builder: (context) => _wrapAlert(
        AlertDialog(
          backgroundColor: Colors.white,
          title: Text(
            "Change Location",
            style: TextStyle(
              color: Color(0xffFF6500),
              fontWeight: FontWeight.bold,
              fontSize: 20,
            ),
          ),
          content: Form(
            key: _formKey,
            child: TextFormField(
              controller: controller,
              autofocus: true,
              inputFormatters: [
                FilteringTextInputFormatter.allow(
                  RegExp(r"[A-Za-z0-9, ]{3,100}$", unicode: true),
                ),
              ],
              decoration: InputDecoration(
                hintText: "Enter new location",
                border: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.grey.shade400),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.grey.shade600, width: 2),
                ),
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.grey.shade400),
                ),
                hintStyle: TextStyle(color: Colors.grey.shade500),
                contentPadding: EdgeInsets.all(12),
              ),
              style: TextStyle(color: Colors.black),
              maxLength: 100,
              validator: (value) {
                if (value == null || value.trim().isEmpty)
                  return 'Location cannot be empty';
                final v = value.trim();
                if (v.length < 3) return 'Location too short (min 3 chars)';
                if (v.length > 100) return 'Too long (max 100 chars)';
                if (!locationRegex.hasMatch(v))
                  return 'Invalid characters in location';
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
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xffFF6500),
                padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(6),
                ),
              ),
              onPressed: () {
                if (_formKey.currentState!.validate()) {
                  provider.updateLocation(controller.text.trim());
                  context.pop();
                }
              },
              child: Text(
                "Save",
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void showphoneDialog() {
    final provider = Provider.of<FizaPortfolioProvider>(context, listen: false);
    final TextEditingController controller = TextEditingController(
      text: provider.phone,
    );
    final _formKey = GlobalKey<FormState>();

    showDialog(
      context: context,
      builder: (context) => _wrapAlert(
        AlertDialog(
          backgroundColor: Colors.white,
          title: Text(
            "Change Phone Number",
            style: TextStyle(
              color: Color(0xffFF6500),
              fontWeight: FontWeight.bold,
              fontSize: 20,
            ),
          ),
          content: Form(
            key: _formKey,
            child: IntlPhoneField(
              controller: controller,
              initialCountryCode: 'PK',
              decoration: InputDecoration(
                hintText: "Enter new phone number",
                border: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.grey.shade400),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.grey.shade600, width: 2),
                ),
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.grey.shade400),
                ),
                hintStyle: TextStyle(color: Colors.grey.shade500),
                contentPadding: EdgeInsets.all(12),
              ),
              initialValue: controller.text,
              // Don't modify controller while user is typing — normalize on save.
              onCountryChanged: (country) {},
              validator: (value) {
                final v = controller.text.trim();
                if (v.isEmpty) return 'Phone cannot be empty';
                if (!phoneRegex.hasMatch(v))
                  return 'Enter a valid phone number (10-15 digits)';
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
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xffFF6500),
                padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(6),
                ),
              ),
              onPressed: () {
                final normalized = controller.text.replaceAll(
                  RegExp(r'[^0-9+]'),
                  '',
                );
                controller.text = normalized;
                if (_formKey.currentState!.validate()) {
                  provider.updatePhone(controller.text.trim());
                  context.pop();
                }
              },
              child: Text(
                "Save",
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<bool> _confirmPreviewExit() async {
    if (widget.cvData == null || !_isPreviewActive) {
      return true;
    }

    final shouldLeave = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => _wrapAlert(
        AlertDialog(
          backgroundColor: Colors.white,
          title: const Text(
            'Leave Preview Mode?',
            style: TextStyle(
              color: Color(0xffFF6500),
              fontWeight: FontWeight.bold,
              fontSize: 20,
            ),
          ),
          content: const Text(
            'If you go back now, your unsaved edits will be discarded. Do you want to continue?',
            style: TextStyle(color: Colors.black87, height: 1.5),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(false),
              child: Text(
                'Stay Here',
                style: TextStyle(
                  color: Colors.grey.shade700,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xffFF6500),
              ),
              onPressed: () => Navigator.of(dialogContext).pop(true),
              child: const Text(
                'Discard & Leave',
                style: TextStyle(color: Colors.white),
              ),
            ),
          ],
        ),
      ),
    );

    return shouldLeave ?? false;
  }

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;
    final canTogglePreview = widget.cvData != null && !widget.publicView;
    final canPublishUrl = widget.cvData != null && !widget.publicView;
    final isTemplatePreview = !widget.publicView && widget.cvData == null;
    final isPreviewmode =
        widget.publicView || isTemplatePreview || _isPreviewActive;

    return WillPopScope(
      onWillPop: _confirmPreviewExit,
      child: Consumer<FizaPortfolioProvider>(
        builder: (context, provider, child) {
          String name = provider.name ?? 'Fiza Noor';
          String appbarname = provider.appBarName ?? 'Fiza Noor';
          String profession = provider.profession ?? 'Flutter Developer';
          String email = provider.email ?? 'portfolio.demo@example.com';
          String location = provider.location ?? 'Lahore, Punjab, Pakistan';
          String phone = provider.phone ?? '+92 300-000-0000';
          String abouttext =
              provider.abouttext ??
              'I am a dedicated Flutter developer with a passion for building modern, high-quality mobile applications that deliver smooth performance and great user experiences. With expertise in creating cross-platform apps for both Android and iOS, I focus on writing clean, maintainable code and implementing responsive, visually appealing designs. My skill set includes working with state management solutions, integrating REST APIs, optimizing app performance, and following best practices for scalability and maintainability. I enjoy turning ideas into functional products, solving complex problems with efficient solutions, and continuously learning new tools and technologies to improve my work. My goal is to create applications that are not only functional but also intuitive, engaging, and impactful for end users.';
          String greeting = provider.greetingText ?? "Hi!";
          String? githubUrl;
          String? linkedinUrl;
          String? resumeUrl;

          if (widget.cvData?.isNotEmpty == true) {
            final common = widget.cvData![0]['common'];
            final first = widget.cvData![0];
            final homeResume = (first['home_section'] is Map)
                ? ((first['home_section'] as Map)['resume'] is Map
                      ? ((first['home_section'] as Map)['resume'])['url']
                      : null)
                : null;
            resumeUrl =
                (common['resume_url'] as String?) ?? homeResume as String?;

            final socialLinks = common['social_links'] as List?;
            if (socialLinks != null) {
              for (var link in socialLinks) {
                final url = (link['url'] ?? '').toString().trim();
                if (url.isEmpty || url.toLowerCase() == 'null') {
                  continue;
                }
                if (link['platform'] == 'GitHub') {
                  githubUrl = url;
                } else if (link['platform'] == 'LinkedIn') {
                  linkedinUrl = url;
                }
              }
            }
          }

          // Allow provider overrides for social links
          if (provider.githubUrl != null) {
            githubUrl = provider.githubUrl;
          }
          if (provider.linkedinUrl != null) {
            linkedinUrl = provider.linkedinUrl;
          }

          String profileImage1 = widget.cvData?.isNotEmpty == true
              ? (widget.cvData![0]['common']['profile_image1']
                            ?.toString()
                            .isNotEmpty ==
                        true
                    ? widget.cvData![0]['common']['profile_image1']
                    : 'assets/images/fiza1.png')
              : 'assets/images/fiza1.png';

          String profileImage2 = widget.cvData?.isNotEmpty == true
              ? (widget.cvData![0]['common']['profile_image2']
                            ?.toString()
                            .isNotEmpty ==
                        true
                    ? widget.cvData![0]['common']['profile_image2']
                    : 'assets/images/fiza1.png')
              : 'assets/images/fiza1.png';

          // Prefer provider overrides for images/resume when available
          if (provider.profileImage1 != null &&
              provider.profileImage1!.isNotEmpty) {
            profileImage1 = provider.profileImage1!;
          }
          if (provider.profileImage2 != null &&
              provider.profileImage2!.isNotEmpty) {
            profileImage2 = provider.profileImage2!;
          }
          if (provider.resumeUrl != null) {
            resumeUrl = provider.resumeUrl!;
          }

          if (isTemplatePreview) {
            email = 'example@gmail.com';
            phone = '3000000000';
            githubUrl = '';
            linkedinUrl = '';
            resumeUrl = '';
          }

          final contactRecipientEmail =
              provider.contactRecipientEmail?.trim().isNotEmpty == true
              ? provider.contactRecipientEmail!.trim()
              : email;

          final defaultSkills = [
            {"name": "Flutter", "icon": "assets/images/flutter.png"},
            {"name": "GitHub", "icon": "assets/images/github.png"},
            {"name": "HTML5", "icon": "assets/images/html.png"},
            {"name": "CSS3", "icon": "assets/images/css.png"},
            {"name": "JavaScript", "icon": "assets/images/js.png"},
            {"name": "Figma", "icon": "assets/images/figma.png"},
            {"name": "Postman", "icon": "assets/images/post1.png"},
            {"name": "Visual Studio", "icon": "assets/images/vs.png"},
            {"name": "Git", "icon": "assets/images/git.png"},
          ];

          bool hasSkills = false;
          List<Map<String, String>> skillsList = [];

          if (widget.cvData?.isNotEmpty == true) {
            final skillsData =
                widget.cvData![0]['skills_section']?['skills'] as List?;
            if (skillsData != null && skillsData.isNotEmpty) {
              skillsList = skillsData
                  .map((skill) {
                    if (skill is Map) {
                      return {
                        'name': (skill['name'] ?? '').toString(),
                        'icon': (skill['icon'] ?? '').toString(),
                      };
                    }
                    return {'name': '', 'icon': ''};
                  })
                  .where((skill) => skill['name']!.isNotEmpty)
                  .toList();

              hasSkills = skillsList.isNotEmpty;
            }

            if (!hasSkills) {
              hasSkills = false;
              skillsList = [];
            }
          } else {
            if (isPreviewmode) {
              hasSkills = true;
              skillsList = defaultSkills;
            } else {
              hasSkills = false;
              skillsList = [];
            }
          }

          final defaultEducation = [
            {
              "level": "BSCS",
              "years": "2022-2026",
              "institution": "Lahore College for Women University",
            },
            {
              "level": "ICS",
              "years": "2020-2022",
              "institution": "Govt. Graduate College for Women",
            },
            {
              "level": "Matric",
              "years": "2018-2020",
              "institution": "Govt. Girls High School, Lahore",
            },
          ];

          bool hasEducation = false;
          List<Map<String, String>> educationList = [];

          if (widget.cvData?.isNotEmpty == true) {
            final educationData =
                widget.cvData![0]['education_section'] as Map?;
            if (educationData != null &&
                educationData['education_list'] != null) {
              final rawEducation = educationData['education_list'] as List?;
              if (rawEducation != null && rawEducation.isNotEmpty) {
                educationList = rawEducation
                    .map((edu) {
                      if (edu is Map) {
                        return {
                          'level': (edu['level'] ?? '').toString(),
                          'years': (edu['years'] ?? '').toString(),
                          'institution': (edu['institution'] ?? '').toString(),
                        };
                      }
                      return {'level': '', 'years': '', 'institution': ''};
                    })
                    .where((edu) => edu['level']!.isNotEmpty)
                    .toList();

                hasEducation = educationList.isNotEmpty;
              }
            }

            if (!hasEducation) {
              hasEducation = false;
              educationList = [];
            }
          } else {
            if (isPreviewmode) {
              hasEducation = true;
              educationList = defaultEducation;
            } else {
              hasEducation = false;
              educationList = [];
            }
          }

          final defaultProjects = [
            {
              "name": "Weather Forecast",
              "description":
                  "A sleek and responsive weather application built in Flutter, leveraging the Provider state management pattern for efficient and reactive UI updates. The app fetches real-time weather data from a reliable API, displaying current conditions, temperature, and forecasts in a clean, user-friendly interface.",
              "preview_url": "",
            },
            {
              "name": "Lootlo",
              "description":
                  "A modern, feature-rich E-commerce application built in Flutter, utilizing the Provider state management pattern for smooth state handling and reactive UI updates. The app delivers an intuitive shopping experience with product browsing, category filtering, detailed product pages, and a fully functional cart and checkout flow.",
              "preview_url": "",
            },
            {
              "name": "Xefag",
              "description":
                  "I created the Xefag UI using Flutter, focusing on a clean, modern, and responsive design. I built reusable widgets for consistency and made the layout adaptive so it looks good on both web and mobile.",
              "preview_url": "",
            },
            {
              "name": "Noza",
              "description":
                  "An intelligent and interactive AI Chatbot application developed in Flutter, powered by the Provider state management pattern for efficient state handling and smooth UI updates.",
              "preview_url": "",
            },
          ];

          bool hasProjects = false;
          List<Map<String, dynamic>> projectsList = [];

          if (widget.cvData?.isNotEmpty == true) {
            final projectsData = widget.cvData![0]['projects_section'] as Map?;
            if (projectsData != null && projectsData['projects'] != null) {
              final rawProjects = projectsData['projects'] as List?;
              if (rawProjects != null && rawProjects.isNotEmpty) {
                projectsList = rawProjects
                    .map((project) {
                      if (project is Map) {
                        return {
                          'name': (project['name'] ?? '').toString(),
                          'description': (project['description'] ?? '')
                              .toString(),
                          'preview_url': (project['preview_url'] ?? '')
                              .toString(),
                        };
                      }
                      return {'name': '', 'description': '', 'preview_url': ''};
                    })
                    .where((project) {
                      final name = project['name'] as String;
                      return name.isNotEmpty;
                    })
                    .toList();

                hasProjects = projectsList.isNotEmpty;
              }
            }

            if (!hasProjects) {
              hasProjects = false;
              projectsList = [];
            }
          } else {
            if (isPreviewmode) {
              hasProjects = true;
              projectsList = defaultProjects;
            } else {
              hasProjects = false;
              projectsList = [];
            }
          }

          final defaultExperience = [
            {
              "company": "Devsinn Technologies",
              "role": "Flutter Developer",
              "duration": "March 2025 - Present",
              "description":
                  "Developed cross-platform mobile apps using Flutter with Provider for state management. Designed clean, responsive UIs in collaboration with the design team. Integrated APIs to display and manage real-time data. Focused on creating fast, user-friendly apps for Android and iOS.",
              "companyLogo": "",
              "companyWebsite": "",
            },
          ];

          bool hasExperience = false;
          List<Map<String, dynamic>> experienceList = [];

          if (widget.cvData?.isNotEmpty == true) {
            final rawExperience = widget.cvData![0]['experience'] as List?;
            if (rawExperience != null && rawExperience.isNotEmpty) {
              experienceList = rawExperience
                  .map((exp) {
                    if (exp is Map) {
                      return {
                        'company': (exp['company'] ?? '').toString(),
                        'role': (exp['role'] ?? '').toString(),
                        'duration': (exp['duration'] ?? '').toString(),
                        'description': (exp['description'] ?? '').toString(),
                        'companyLogo': (exp['companyLogo'] ?? '').toString(),
                        'companyWebsite': (exp['companyWebsite'] ?? '')
                            .toString(),
                      };
                    }
                    return {
                      'company': '',
                      'role': '',
                      'duration': '',
                      'description': '',
                      'companyLogo': '',
                      'companyWebsite': '',
                    };
                  })
                  .where((exp) => exp['company'].toString().isNotEmpty)
                  .toList();

              hasExperience = experienceList.isNotEmpty;
            }

            if (!hasExperience) {
              hasExperience = false;
              experienceList = [];
            }
          } else {
            if (isPreviewmode) {
              hasExperience = true;
              experienceList = defaultExperience;
            } else {
              hasExperience = false;
              experienceList = [];
            }
          }

          bool isNetworkImage(String url) {
            return url.startsWith('http://') ||
                url.startsWith('https://') ||
                url.startsWith('www.');
          }

          return Scaffold(
            backgroundColor: Colors.white,
            appBar: FizaAppBar(
              size: size,
              name: name,
              appbarname: appbarname,
              profileImage1: profileImage1,
              homeKey: Home,
              aboutKey: About,
              skillKey: Skill,
              educationKey: Education,
              workKey: Work,
              experienceKey: Experience,
              contactKey: Contact,
              showskill: hasSkills,
              showeducation: hasEducation,
              showwork: hasProjects,
              showexperience: hasExperience,
              onAppBarNameTap: _showEditDialog,

              isPreviewmode: isPreviewmode,
              isTemplateApplied: provider.templateApplied,
              previewButtonText: _isPreviewActive ? 'Edit Mode' : 'Preview',
              onApplyTemplate: () {
                // Mark template as applied so the appbar shows Preview
                provider.applyTemplate();
              },
              onShareTap: canPublishUrl ? _handleGeneratePublicUrl : null,
              onProfileImageChanged: (dataUrl) {
                provider.updateProfileImage1(dataUrl);
              },
              shareButtonText: _isPublishingPublicUrl
                  ? 'Getting URL...'
                  : 'Get URL',
              onPreviewTap: canTogglePreview
                  ? () {
                      setState(() {
                        _isPreviewActive = !_isPreviewActive;
                      });
                    }
                  : null,
            ),
            endDrawer: FizaDrawer(
              homeKey: Home,
              aboutKey: About,
              skillKey: Skill,
              educationKey: Education,
              workKey: Work,
              experienceKey: Experience,
              contactKey: Contact,
              showskill: hasSkills,
              showeducation: hasEducation,
              showwork: hasProjects,
              showexperience: hasExperience,
            ),
            body: SingleChildScrollView(
              child: Column(
                children: [
                  FizaHeader(
                    size: size,
                    homeKey: Home,
                    name: name,
                    profession: profession,
                    githubUrl: githubUrl,
                    linkedinUrl: linkedinUrl,
                    profileImage2: provider.profileImage2 ?? profileImage2,
                    onProfileImageChanged: (dataUrl) {
                      provider.updateProfileImage2(dataUrl);
                    },
                    onResumeUpdate: (dataUrl) {
                      provider.updateResumeUrl(dataUrl);
                    },
                    onGithubUrlChanged: (url) {
                      provider.updateGithubUrl(url);
                    },
                    onLinkedinUrlChanged: (url) {
                      provider.updateLinkedinUrl(url);
                    },
                    resumeurl: isTemplatePreview
                        ? ''
                        : (provider.resumeUrl ?? resumeUrl),
                    ongreetingtap: showHiEditDialog,
                    greeting: greeting,
                    onprofessiontap: showprofessionEditDialog,
                    onnametap: shownameEditDialog,
                    isPreviewmode: isPreviewmode,
                    showTemplatePlaceholders: isTemplatePreview,
                  ),

                  FizaAboutSection(
                    size: size,
                    aboutKey: About,
                    name: name,
                    profession: profession,
                    abouttext: abouttext,
                    email: email,
                    location: location,
                    phone: phone,
                    side_image1: provider.aboutSideImage ?? profileImage2,
                    onProfileImageChanged: (dataUrl) {
                      provider.updateAboutSideImage(dataUrl);
                    },
                    isNetworkImage: isNetworkImage,
                    onabouttap: showaboutDialog,
                    onemailtap: showemailDialog,
                    onlocationtap: showlocationDialog,
                    onphonetap: showphoneDialog,
                    isPreviewmode: isPreviewmode,
                  ),

                  if (hasSkills)
                    FizaSkillsSection(
                      size: size,
                      skillKey: Skill,
                      skillsList: skillsList,
                      isNetworkImage: isNetworkImage,
                      isPreviewmode: isPreviewmode,
                    ),

                  if (hasEducation)
                    FizaEducationSection(
                      size: size,
                      educationKey: Education,
                      educationList: educationList,
                      isPreviewmode: isPreviewmode,
                    ),

                  if (hasProjects)
                    FizaProjectsSection(
                      size: size,
                      projectsKey: Work,
                      projectsList: projectsList,
                      isPreviewmode: isPreviewmode,
                    ),

                  if (hasExperience)
                    FizaExperienceSection(
                      size: size,
                      experienceKey: Experience,
                      experienceList: experienceList,
                      isPreviewmode: isPreviewmode,
                    ),

                  FizaContactSection(
                    size: size,
                    contactKey: Contact,
                    isPreviewmode: isPreviewmode,
                    recipientEmail: contactRecipientEmail,
                    onRecipientEmailChanged: (value) {
                      provider.updateContactRecipientEmail(value);
                    },
                  ),

                  FizaFooter(
                    size: size,
                    name: name,
                    email: email,
                    location: location,
                    phone: phone,
                    githubUrl: githubUrl,
                    linkedinUrl: linkedinUrl,
                    showTemplatePlaceholders: isTemplatePreview,
                    homeKey: Home,
                    aboutKey: About,
                    skillKey: Skill,
                    educationKey: Education,
                    workKey: Work,
                    experienceKey: Experience,
                    contactKey: Contact,
                    showskill: hasSkills,
                    showeducation: hasEducation,
                    showwork: hasProjects,
                    showexperience: hasExperience,
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
