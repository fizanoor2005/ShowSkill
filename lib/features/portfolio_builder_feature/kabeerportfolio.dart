import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl_phone_field/intl_phone_field.dart';
import 'package:go_router/go_router.dart';
import 'package:showskill/core/models/kabeerprtfolio_provider.dart';
import 'package:showskill/core/services/supabase_service.dart';
import 'package:showskill/features/portfolio_builder_feature/about/kabeerabout.dart';
import 'package:showskill/features/portfolio_builder_feature/appbar/kabeerappbar.dart';
import 'package:showskill/features/portfolio_builder_feature/contact/kabeercontact.dart';
import 'package:showskill/features/portfolio_builder_feature/drawer/kabeerdrawer.dart';
import 'package:showskill/features/portfolio_builder_feature/education/kabeereducation.dart'
    hide showDialog;
import 'package:showskill/features/portfolio_builder_feature/experience/kabeerexperience.dart';
import 'package:showskill/features/portfolio_builder_feature/footer/kabeerfooter.dart';
import 'package:showskill/features/portfolio_builder_feature/header/kabeerheader.dart';
import 'package:showskill/features/portfolio_builder_feature/share/portfolio_share_snapshot.dart';
import 'package:showskill/features/portfolio_builder_feature/share/portfolio_template_keys.dart';
import 'package:showskill/features/portfolio_builder_feature/share/public_portfolio_link_dialog.dart';
import 'package:showskill/features/portfolio_builder_feature/skills/kabeerskills.dart';
import 'package:showskill/features/portfolio_builder_feature/work/kabeerwork.dart';
import 'package:provider/provider.dart';

class KabeerPortfolio extends StatefulWidget {
  final List<Map<String, dynamic>>? cvData;
  final bool publicView;

  const KabeerPortfolio({super.key, this.cvData, this.publicView = false});

  @override
  State<KabeerPortfolio> createState() => _KabeerPortfolioState();
}

class _KabeerPortfolioState extends State<KabeerPortfolio> {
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
  // Validation regexes per recommended patterns
  final RegExp nameRegex = RegExp(r'^[A-Za-z ]{2,50}$');
  final RegExp professionRegex = RegExp(r'^[A-Za-z ]{2,60}$');
  final RegExp greetingRegex = RegExp(r'^[A-Za-z !]{2,50}$');
  final RegExp aboutRegex = RegExp(r'^[A-Za-z0-9.,!?\-() ]{20,500}$');
  final RegExp emailRegex = RegExp(
    r'^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$',
  );
  final RegExp locationRegex = RegExp(r'^[A-Za-z0-9, ]{3,100}$');
  final RegExp phoneRegex = RegExp(r'^\+?[0-9]{10,15}$');

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final provider = Provider.of<KabeerPortfolioProvider>(
        context,
        listen: false,
      );
      provider.initializeFromCvData(
        widget.cvData,
        preserveAboutImage: widget.publicView,
      );
    });
  }

  @override
  void didUpdateWidget(covariant KabeerPortfolio oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.cvData != widget.cvData ||
        oldWidget.publicView != widget.publicView) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) {
          return;
        }

        final provider = Provider.of<KabeerPortfolioProvider>(
          context,
          listen: false,
        );
        provider.initializeFromCvData(
          widget.cvData,
          preserveAboutImage: widget.publicView,
        );
      });
    }
  }

  Future<void> _handleGeneratePublicUrl() async {
    if (widget.cvData == null || _isPublishingPublicUrl) {
      return;
    }

    setState(() {
      _isPublishingPublicUrl = true;
    });

    try {
      final snapshot = PortfolioShareSnapshot.buildKabeerSnapshot(
        context,
        widget.cvData!,
      );
      final provider = context.read<KabeerPortfolioProvider>();
      final response = await SupabaseService().savePublicPortfolio(
        existingSlug: _publicPortfolioSlug,
        templateKey: PortfolioTemplateKeys.kabeer,
        portfolioData: snapshot,
        title: provider.name ?? provider.appBarName ?? 'Kabeer Portfolio',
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

  void _showEditDialog() {
    final provider = Provider.of<KabeerPortfolioProvider>(
      context,
      listen: false,
    );
    final TextEditingController controller = TextEditingController(
      text: provider.appBarName,
    );
    final _formKey = GlobalKey<FormState>();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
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
    );
  }

  void showHiEditDialog() {
    final provider = Provider.of<KabeerPortfolioProvider>(
      context,
      listen: false,
    );
    final TextEditingController controller = TextEditingController(
      text: provider.greetingText,
    );
    final _formKey = GlobalKey<FormState>();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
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
    );
  }

  void showprofessionEditDialog() {
    final provider = Provider.of<KabeerPortfolioProvider>(
      context,
      listen: false,
    );
    final TextEditingController controller = TextEditingController(
      text: provider.profession,
    );
    final _formKey = GlobalKey<FormState>();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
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
    );
  }

  void shownameEditDialog() {
    final provider = Provider.of<KabeerPortfolioProvider>(
      context,
      listen: false,
    );
    final TextEditingController controller = TextEditingController(
      text: provider.name,
    );
    final _formKey = GlobalKey<FormState>();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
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
    );
  }

  void showaboutDialog() {
    final provider = Provider.of<KabeerPortfolioProvider>(
      context,
      listen: false,
    );
    final TextEditingController controller = TextEditingController(
      text: provider.abouttext,
    );
    final _formKey = GlobalKey<FormState>();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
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
            inputFormatters: [
              FilteringTextInputFormatter.allow(
                RegExp(r"[A-Za-z0-9.,!?\-() ]"),
              ),
            ],
            maxLines: 5,
            decoration: InputDecoration(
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
    );
  }

  void showemailDialog() {
    final provider = Provider.of<KabeerPortfolioProvider>(
      context,
      listen: false,
    );
    final TextEditingController controller = TextEditingController(
      text: provider.email,
    );
    final _formKey = GlobalKey<FormState>();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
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
            inputFormatters: [
              FilteringTextInputFormatter.allow(RegExp(r'[A-Za-z0-9._%+-@]')),
            ],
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
    );
  }

  void showlocationDialog() {
    final provider = Provider.of<KabeerPortfolioProvider>(
      context,
      listen: false,
    );
    final TextEditingController controller = TextEditingController(
      text: provider.location,
    );
    final _formKey = GlobalKey<FormState>();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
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
                RegExp(r"[\p{L}0-9\s,\.\-\/]+", unicode: true),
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
    );
  }

  void showphoneDialog() {
    final provider = Provider.of<KabeerPortfolioProvider>(
      context,
      listen: false,
    );
    final TextEditingController controller = TextEditingController(
      text: provider.phone,
    );
    final _formKey = GlobalKey<FormState>();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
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
            // Don't modify controller while user is typing â€” normalize on save.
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
    );
  }

  Widget _wrapAlert(Widget alert) {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 520),
        child: alert,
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
      child: Consumer<KabeerPortfolioProvider>(
        builder: (context, provider, child) {
          String name = provider.name ?? 'MÃ¼hÃ¢mmÃ¢d KÃ¥bÃ«Ã«r';
          String appbarname = provider.appBarName ?? 'M.KÃ¥bÃ«Ã«r';
          String profession = provider.profession ?? 'Flutter Developer';
          String email = provider.email ?? 'portfolio.demo@example.com';
          String location = provider.location ?? 'Lahore, Pakistan - 540000';
          String phone = provider.phone ?? '+92 300-000-0000';
          String abouttext =
              provider.abouttext ??
              'I am an enthusiastic and dedicated Flutter developer, starting my professional journey with a deep passion for mobile app development. During my academic journey and personal projects, I have gained hands-on experience in building cross-platform mobile applications, implementing modern UI/UX principles, and ensuring smooth functionality across Android and iOS platforms. What excites me the most about Flutter is the flexibility and creativity it providesâ€”I enjoy experimenting with widgets, animations, and layouts to bring ideas to life. I strongly believe in writing clean, maintainable, and scalable code, while also focusing on performance optimization to deliver a seamless user experience. In addition, I have explored integration with APIs, Firebase, and state management techniques, which has strengthened my practical knowledge. Beyond technical skills, I see myself as a problem-solver who thrives on challenges. I am committed to continuous growth, keeping up with the latest updates in Flutter and other mobile technologies. My career goal is to work on impactful projects, collaborate with talented teams, and contribute to applications that not only solve problems but also enhance people\'s daily lives. With every project I undertake, I aim to sharpen my skills, embrace new learning opportunities, and establish myself as a creative and reliable Flutter developer in the tech industry.';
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
                    : 'assets/images/kabeer.png')
              : 'assets/images/kabeer.png';

          String profileImage2 = widget.cvData?.isNotEmpty == true
              ? (widget.cvData![0]['common']['profile_image2']
                            ?.toString()
                            .isNotEmpty ==
                        true
                    ? widget.cvData![0]['common']['profile_image2']
                    : 'assets/images/kaber.png')
              : 'assets/images/kaber.png';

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
            {"name": "Git", "icon": "assets/images/git.png"},
            {"name": "GitHub", "icon": "assets/images/gitHub.png"},
            {"name": "Postman", "icon": "assets/images/postman.png"},
            {"name": "HTML", "icon": "assets/images/html.png"},
            {"name": "Java", "icon": "assets/images/java.png"},
            {"name": "CSS", "icon": "assets/images/css.png"},
            {"name": "Canva", "icon": "assets/images/canva.png"},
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
              "level": "BS Computer Science",
              "years": "2024-2028",
              "institution": "Virtual University",
              "image": "assets/images/virtual.jpg",
            },
            {
              "level": "ICS (Physics)",
              "years": "2022-2024",
              "institution": "Superior College",
              "image": "assets/images/sup.jpg",
            },
            {
              "level": "Matric",
              "years": "2020-2022",
              "institution": "Center Model School",
              "image": "assets/images/center.jpg",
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
                          'image': (edu['image'] ?? '').toString(),
                        };
                      }
                      return {
                        'level': '',
                        'years': '',
                        'institution': '',
                        'image': '',
                      };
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
              "github_url": "",
            },
            {
              "name": "Lootlo",
              "description":
                  "A modern, feature-rich E-commerce application built in Flutter, utilizing the Provider state management pattern for smooth state handling and reactive UI updates. The app delivers an intuitive shopping experience with product browsing, category filtering, detailed product pages, and a fully functional cart and checkout flow.",
              "preview_url": "",
              "github_url": "",
            },
            {
              "name": "Xefag",
              "description":
                  "I created the Xefag UI using Flutter, focusing on a clean, modern, and responsive design. I built reusable widgets for consistency and made the layout adaptive so it looks good on both web and mobile.",
              "preview_url": "",
              "github_url": "",
            },
            {
              "name": "Noza",
              "description":
                  "An intelligent and interactive AI Chatbot application developed in Flutter, powered by the Provider state management pattern for efficient state handling and smooth UI updates.",
              "preview_url": "",
              "github_url": "",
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
                          'github_url': (project['github_url'] ?? '')
                              .toString(),
                        };
                      }
                      return {
                        'name': '',
                        'description': '',
                        'preview_url': '',
                        'github_url': '',
                      };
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
                  "I work as a Flutter Developer at DevsInn Technology, where I build cross-platform mobile apps with clean code, modern UI/UX, and smooth performance. My role includes app development for Android and iOS, API integration, and collaboration with the team to deliver high-quality products.",
              "technologies_used": ["Flutter", "Provider", "REST APIs"],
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
                        'technologies_used': exp['technologies_used'] is List
                            ? (exp['technologies_used'] as List)
                                  .map((e) => e.toString())
                                  .toList()
                            : [],
                      };
                    }
                    return {
                      'company': '',
                      'role': '',
                      'duration': '',
                      'description': '',
                      'companyLogo': '',
                      'companyWebsite': '',
                      'technologies_used': [],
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

          final effectiveAboutSideImage =
              (provider.aboutSideImage?.trim().isNotEmpty ?? false)
              ? provider.aboutSideImage!.trim()
              : ((provider.profileImage2?.trim().isNotEmpty ?? false)
                    ? provider.profileImage2!.trim()
                    : profileImage2);

          return Scaffold(
            backgroundColor: Color(0xffFDEDCD),
            appBar: KabeerAppBar(
              size: size,
              name: name,
              appbarname: appbarname,
              profileImage1: provider.profileImage1 ?? profileImage1,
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
              onShareTap: canPublishUrl ? _handleGeneratePublicUrl : null,
              shareButtonText: _isPublishingPublicUrl
                  ? 'Getting URL...'
                  : 'Get URL',
              previewButtonText: _isPreviewActive ? 'Edit Mode' : 'Preview',
              onPreviewTap: canTogglePreview
                  ? () {
                      setState(() {
                        _isPreviewActive = !_isPreviewActive;
                      });
                    }
                  : null,
              onProfileImageChanged: (dataUrl) {
                provider.updateProfileImage1(dataUrl);
              },
            ),
            endDrawer: KabeerDrawer(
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
                  KabeerHeader(
                    size: size,
                    homeKey: Home,
                    name: name,
                    profession: profession,
                    githubUrl: githubUrl,
                    linkedinUrl: linkedinUrl,
                    profileImage2: provider.profileImage2 ?? profileImage2,
                    resumeurl: isTemplatePreview
                        ? ''
                        : (provider.resumeUrl ?? resumeUrl),
                    ongreetingtap: showHiEditDialog,
                    greeting: greeting,
                    onprofessiontap: showprofessionEditDialog,
                    onnametap: shownameEditDialog,
                    isPreviewmode: isPreviewmode,
                    showTemplatePlaceholders: isTemplatePreview,
                    onResumeUpdate: (dataUrl) {
                      provider.updateResumeUrl(dataUrl);
                    },
                    onResumeDelete: () {
                      provider.updateResumeUrl('');
                    },
                    onGithubUrlChanged: (url) {
                      provider.updateGithubUrl(url);
                    },
                    onLinkedinUrlChanged: (url) {
                      provider.updateLinkedinUrl(url);
                    },
                    onProfileImageChanged: (dataUrl) {
                      provider.updateProfileImage2(dataUrl);
                    },
                  ),

                  KabeerAboutSection(
                    size: size,
                    aboutKey: About,
                    name: name,
                    profession: profession,
                    abouttext: abouttext,
                    email: email,
                    location: location,
                    phone: phone,
                    side_image1: effectiveAboutSideImage,
                    isNetworkImage: isNetworkImage,
                    onabouttap: showaboutDialog,
                    onemailtap: showemailDialog,
                    onlocationtap: showlocationDialog,
                    onphonetap: showphoneDialog,
                    isPreviewmode: isPreviewmode,
                    resumeurl: isTemplatePreview
                        ? ''
                        : (provider.resumeUrl ?? resumeUrl),
                    onResumeUrlChanged: (value) {
                      provider.updateResumeUrl(value);
                    },
                    showTemplatePlaceholders: isTemplatePreview,
                    onProfileImageChanged: (dataUrl) {
                      provider.updateAboutSideImage(dataUrl);
                    },
                  ),

                  if (hasSkills)
                    KabeerSkillsSection(
                      size: size,
                      skillKey: Skill,
                      skillsList: skillsList,
                      isNetworkImage: isNetworkImage,
                      isPreviewmode: isPreviewmode,
                    ),

                  if (hasEducation)
                    KabeerEducationSection(
                      size: size,
                      educationKey: Education,
                      educationList: educationList,
                      // isNetworkImage: _isNetworkImage,
                      isPreviewmode: isPreviewmode,
                    ),

                  if (hasProjects)
                    KabeerProjectsSection(
                      size: size,
                      projectsKey: Work,
                      projectsList: projectsList,
                      isPreviewmode: isPreviewmode,
                    ),

                  if (hasExperience)
                    ExperienceSection(
                      size: size,
                      experienceKey: Experience,
                      experienceList: experienceList,
                      isPreviewmode: isPreviewmode,
                    ),

                  KabeerContactSection(
                    size: size,
                    contactKey: Contact,
                    isPreviewmode: isPreviewmode,
                    recipientEmail: contactRecipientEmail,
                    onRecipientEmailChanged: (value) {
                      provider.updateContactRecipientEmail(value);
                    },
                  ),

                  KabeerFooter(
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
