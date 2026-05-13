import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:hovering/hovering.dart';

class FirstScreen extends StatefulWidget {
  const FirstScreen({super.key});

  @override
  State<FirstScreen> createState() => _FirstScreenState();
}

class _FirstScreenState extends State<FirstScreen> {
  final ScrollController scrollController = ScrollController();
  final homekey = GlobalKey();
  final featurekey = GlobalKey();
  final templatekey = GlobalKey();
  void scrollToSection(GlobalKey key) {
    Scrollable.ensureVisible(
      key.currentContext!,
      duration: const Duration(milliseconds: 600),
      curve: Curves.easeInOut,
    );
  }

  final PageController _controller = PageController();
  int currentPage = 0;

  final List slides = [
    {
      'title': 'Modern Pro',
      'subtitle': 'Professional portfolio template',
      'color': Color(0xffFF6200),
    },
    {
      'title': 'Creative',
      'subtitle': 'Professional portfolio template',
      'color': Color(0xff2F3B4C),
    },
    {
      'title': 'Minimal',
      'subtitle': 'Professional portfolio template',
      'color': Color(0xff6A11CB),
    },
    {
      'title': 'Bold',
      'subtitle': 'Professional portfolio template',
      'color': Color(0xffFF831A),
    },
  ];

  void nextPage() {
    if (currentPage < slides.length - 1) {
      _controller.nextPage(
        duration: const Duration(milliseconds: 10),
        curve: Curves.easeInOut,
      );
    }
  }

  void prevPage() {
    if (currentPage > 0) {
      _controller.previousPage(
        duration: const Duration(milliseconds: 10),
        curve: Curves.easeInOut,
      );
    }
  }

  Widget _circle(Color color) => Container(
    height: 18.h,
    width: 18.h,
    decoration: BoxDecoration(shape: BoxShape.circle, color: color),
  );

  Widget _greyBar(double width, double height) => Container(
    height: height,
    width: width,
    decoration: BoxDecoration(
      color: const Color(0xffE5E7EB),
      borderRadius: const BorderRadius.all(Radius.circular(5)),
    ),
  );

  Widget _colorBox(Color color, double width, double height) => Container(
    height: height,
    width: width,
    decoration: BoxDecoration(
      color: color,
      borderRadius: const BorderRadius.all(Radius.circular(5)),
    ),
  );

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;
    final isPortrait = size.height > size.width;

    // final user = Supabase.instance.client.auth.currentUser; // ⭐ USER DATA FETCH

    return Scaffold(
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            Container(
              height: 80,
              child: const DrawerHeader(
                decoration: BoxDecoration(
                  color: Color.fromARGB(255, 255, 110, 65),
                ),
                child: Text(
                  "Menu",
                  style: TextStyle(color: Colors.white, fontSize: 20),
                ),
              ),
            ),
            ListTile(
              title: const Text("Home"),
              onTap: () {
                Navigator.pop(context);
                scrollToSection(homekey);
              },
            ),
            ListTile(
              title: const Text("Features"),
              onTap: () {
                Navigator.pop(context);
                scrollToSection(featurekey);
              },
            ),
            ListTile(
              title: const Text("Templates"),
              onTap: () {
                Navigator.pop(context);
                scrollToSection(templatekey);
              },
            ),
            const ListTile(title: Text("Pricing")),
            const ListTile(title: Text("Contact")),
          ],
        ),
      ),

      backgroundColor: Colors.white,
      body: Column(
        children: [
          // Appbar
          Container(
            child: Padding(
              padding: EdgeInsets.only(
                left: size.width * 0.02,
                right: size.width * 0.02,
                top: size.height * 0.02,
                bottom: size.height * 0.02,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  /// LOGO
                  Container(
                    height: isPortrait ? 30 : 40,
                    width: isPortrait ? 30 : 40,
                    child: Image.asset("assets/images/image.png"),
                  ),

                  /// NAV ITEMS
                  isPortrait
                      ? const SizedBox()
                      : Padding(
                          padding: EdgeInsets.only(
                            left: size.width * 0.02,
                            right: size.width * 0.02,
                          ),
                          child: Container(
                            width: size.width * 0.40,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceAround,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                /// HOME
                                HoverWidget(
                                  hoverChild: Material(
                                    color: Colors.transparent,
                                    child: InkWell(
                                      onTap: () {
                                        scrollToSection(homekey);
                                      },
                                      splashColor: Colors.transparent,
                                      highlightColor: Colors.transparent,
                                      splashFactory: NoSplash.splashFactory,
                                      hoverColor: Colors.transparent,
                                      child: Text(
                                        "Home",
                                        style: TextStyle(
                                          fontSize: 15,
                                          color: Color.fromARGB(
                                            255,
                                            255,
                                            110,
                                            65,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                  onHover: (_) {},
                                  child: Text(
                                    "Home",
                                    style: TextStyle(
                                      fontSize: 15,
                                      color: Color(0xff111827),
                                    ),
                                  ),
                                ),

                                /// FEATURES
                                HoverWidget(
                                  hoverChild: InkWell(
                                    onTap: () {
                                      scrollToSection(featurekey);
                                    },
                                    hoverColor: Colors.transparent,
                                    splashColor: Colors.transparent,
                                    highlightColor: Colors.transparent,
                                    child: Text(
                                      "Features",
                                      style: TextStyle(
                                        fontSize: 15,
                                        color: Color.fromARGB(
                                          255,
                                          255,
                                          110,
                                          65,
                                        ),
                                      ),
                                    ),
                                  ),
                                  onHover: (_) {},
                                  child: Text(
                                    "Features",
                                    style: TextStyle(
                                      fontSize: 15,
                                      color: Color(0xff111827),
                                    ),
                                  ),
                                ),

                                /// TEMPLATES
                                HoverWidget(
                                  hoverChild: InkWell(
                                    onTap: () {
                                      scrollToSection(templatekey);
                                    },
                                    hoverColor: Colors.transparent,
                                    splashColor: Colors.transparent,
                                    highlightColor: Colors.transparent,
                                    child: Text(
                                      "Templates",
                                      style: TextStyle(
                                        fontSize: 15,
                                        color: Color.fromARGB(
                                          255,
                                          255,
                                          110,
                                          65,
                                        ),
                                      ),
                                    ),
                                  ),
                                  onHover: (_) {},
                                  child: Text(
                                    "Templates",
                                    style: TextStyle(
                                      fontSize: 15,
                                      color: Color(0xff111827),
                                    ),
                                  ),
                                ),

                                /// PRICING
                                HoverWidget(
                                  hoverChild: Text(
                                    "Pricing",
                                    style: TextStyle(
                                      fontSize: 15,
                                      color: Color.fromARGB(255, 255, 110, 65),
                                    ),
                                  ),
                                  onHover: (_) {},
                                  child: Text(
                                    "Pricing",
                                    style: TextStyle(
                                      fontSize: 15,
                                      color: Color(0xff111827),
                                    ),
                                  ),
                                ),

                                /// CONTACT
                                HoverWidget(
                                  hoverChild: Text(
                                    "Contact",
                                    style: TextStyle(
                                      fontSize: 15,
                                      color: Color.fromARGB(255, 255, 110, 65),
                                    ),
                                  ),
                                  onHover: (_) {},
                                  child: Text(
                                    "Contact",
                                    style: TextStyle(
                                      fontSize: 15,
                                      color: Color(0xff111827),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),

                  /// LOGIN & SIGN UP OR MENU ICON
                  isPortrait
                      ? Builder(
                          builder: (context) => IconButton(
                            icon: const Icon(
                              Icons.menu,
                              size: 28,
                              color: Color(0xff111827),
                            ),
                            onPressed: () {
                              Scaffold.of(context).openDrawer();
                            },
                          ),
                        )
                      : Row(
                          children: [
                            /// LOGIN
                            HoverWidget(
                              onHover: (_) {},
                              child: Container(
                                padding: EdgeInsets.symmetric(
                                  horizontal: isPortrait ? 12 : 18,
                                  vertical: isPortrait ? 6 : 10,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(6),
                                ),
                                child: const Text(
                                  "Login",
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: Colors.black,
                                  ),
                                ),
                              ),
                              hoverChild: Container(
                                padding: EdgeInsets.symmetric(
                                  horizontal: isPortrait ? 12 : 18,
                                  vertical: isPortrait ? 6 : 10,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.grey.shade300,
                                  borderRadius: BorderRadius.circular(6),
                                ),
                                child: const Text(
                                  "Login",
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: Colors.black,
                                  ),
                                ),
                              ),
                            ),

                            SizedBox(width: isPortrait ? 8 : 12),

                            /// SIGN UP
                            HoverWidget(
                              onHover: (_) {},
                              child: Container(
                                padding: EdgeInsets.symmetric(
                                  horizontal: isPortrait ? 12 : 18,
                                  vertical: isPortrait ? 6 : 10,
                                ),
                                decoration: BoxDecoration(
                                  color: Color.fromARGB(255, 255, 110, 65),
                                  borderRadius: BorderRadius.circular(6),
                                ),
                                child: const Text(
                                  "Sign Up",
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                              hoverChild: Container(
                                padding: EdgeInsets.symmetric(
                                  horizontal: isPortrait ? 12 : 18,
                                  vertical: isPortrait ? 6 : 10,
                                ),
                                decoration: BoxDecoration(
                                  color: Color.fromARGB(255, 255, 110, 65),
                                  borderRadius: BorderRadius.circular(6),
                                ),
                                child: const Text(
                                  "Sign Up",
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: Colors.black,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                ],
              ),
            ),
          ),

          Expanded(
            child: SingleChildScrollView(
              controller: scrollController,
              child: Column(
                children: [
                  // Container1
                  Container(
                    key: homekey,
                    color: Color(0xffF9FAFB),
                    padding: EdgeInsets.symmetric(
                      horizontal: size.width > size.height
                          ? size.width * 0.02
                          : size.width * 0.05,
                      vertical: size.width > size.height
                          ? size.height * 0.15
                          : size.height * 0.08,
                    ),
                    child: size.width > size.height
                        ? Row(
                            // LANDSCAPE - original layout
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // Left text section
                              Container(
                                width: size.width * 0.44,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      "Build your CV.",
                                      style: TextStyle(
                                        fontSize: 72,
                                        height: 1.0,
                                      ),
                                    ),
                                    Text(
                                      "Showcase your skills online.",
                                      style: TextStyle(
                                        fontSize: 72,
                                        color: Color(0xffFF6500),
                                        height: 1.0,
                                      ),
                                    ),
                                    SizedBox(height: 40),
                                    Text(
                                      "Upload or create your CV and turn it into a personal website instantly. Stand out from the crowd with a professional online presence.",
                                      style: TextStyle(
                                        fontSize: 22,
                                        color: Color(0xff4A5565),
                                      ),
                                    ),
                                    SizedBox(height: 30),
                                    Row(
                                      children: [
                                        InkWell(
                                          onTap: () {},
                                          child: Container(
                                            padding: EdgeInsets.symmetric(
                                              horizontal: 25,
                                              vertical: 12,
                                            ),
                                            decoration: BoxDecoration(
                                              color: Color(0xffFF6500),
                                              borderRadius:
                                                  BorderRadius.circular(10),
                                            ),
                                            child: Text(
                                              "Build Your CV",
                                              style: TextStyle(
                                                fontSize: 14,
                                                color: Colors.white,
                                              ),
                                            ),
                                          ),
                                        ),
                                        SizedBox(width: 20),
                                        InkWell(
                                          child: Container(
                                            padding: EdgeInsets.symmetric(
                                              horizontal: 25,
                                              vertical: 12,
                                            ),
                                            decoration: BoxDecoration(
                                              color: Colors.white,
                                              border: Border.all(
                                                color: Color(0xffFF6500),
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(10),
                                            ),
                                            child: Text(
                                              "Upload Resume",
                                              style: TextStyle(
                                                fontSize: 14,
                                                color: Colors.black,
                                              ),
                                            ),
                                          ),
                                        ),
                                        SizedBox(width: 20),
                                        InkWell(
                                          onTap: () {},
                                          child: Container(
                                            padding: EdgeInsets.symmetric(
                                              horizontal: 25,
                                              vertical: 12,
                                            ),
                                            decoration: BoxDecoration(
                                              color: Color(0xffFF6500),
                                              borderRadius:
                                                  BorderRadius.circular(10),
                                            ),
                                            child: Text(
                                              "Generate Website",
                                              style: TextStyle(
                                                fontSize: 14,
                                                color: Colors.white,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),

                              // Right CV preview section
                              Container(
                                width: size.width * 0.44,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.all(
                                    Radius.circular(30),
                                  ),
                                  color: Color(0xffFFEED6),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.grey.withOpacity(0.5),
                                      spreadRadius: 8,
                                      blurRadius: 20,
                                      offset: const Offset(0, 6),
                                    ),
                                  ],
                                ),
                                child: Padding(
                                  padding: EdgeInsets.all(30),
                                  child: Container(
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.all(
                                        Radius.circular(15),
                                      ),
                                      boxShadow: [
                                        BoxShadow(
                                          color: Colors.black.withOpacity(0.1),
                                          spreadRadius: 1,
                                          blurRadius: 8,
                                          offset: const Offset(0, 6),
                                        ),
                                      ],
                                    ),
                                    child: Column(
                                      children: [
                                        // top bar with circles
                                        Container(
                                          padding: EdgeInsets.symmetric(
                                            vertical: size.height * 0.015,
                                          ),
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.only(
                                              topLeft: Radius.circular(10),
                                              topRight: Radius.circular(10),
                                            ),
                                            color: Color(0xff1E2939),
                                          ),
                                          child: Row(
                                            children: [
                                              Padding(
                                                padding: EdgeInsets.only(
                                                  left: size.width * 0.01,
                                                ),
                                                child: Row(
                                                  children: [
                                                    Container(
                                                      height: 14,
                                                      width: 14,
                                                      decoration: BoxDecoration(
                                                        shape: BoxShape.circle,
                                                        color: Colors.red,
                                                      ),
                                                    ),
                                                    SizedBox(width: 5),
                                                    Container(
                                                      height: 14,
                                                      width: 14,
                                                      decoration: BoxDecoration(
                                                        shape: BoxShape.circle,
                                                        color: Color(
                                                          0xffF0B100,
                                                        ),
                                                      ),
                                                    ),
                                                    SizedBox(width: 5),
                                                    Container(
                                                      height: 14,
                                                      width: 14,
                                                      decoration: BoxDecoration(
                                                        shape: BoxShape.circle,
                                                        color: Color(
                                                          0xff00C951,
                                                        ),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                              Expanded(
                                                child: Center(
                                                  child: Text(
                                                    "myportfolio.showskill.com",
                                                    style: TextStyle(
                                                      color: Colors.white
                                                          .withOpacity(0.5),
                                                      fontSize: 12,
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),

                                        // image section
                                        Container(
                                          height: 440,
                                          width: double.infinity,
                                          child: Image.asset(
                                            "assets/images/myportfolio.jpeg",
                                            fit: BoxFit.cover,
                                          ),
                                        ),

                                        // grey bars and colored boxes - exactly as original
                                        Padding(
                                          padding: EdgeInsets.only(
                                            top: size.height * 0.04,
                                            left: size.width * 0.02,
                                            bottom: size.height * 0.04,
                                          ),
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Container(
                                                height: 15,
                                                width: size.width * 0.22,
                                                decoration: BoxDecoration(
                                                  color: Color(0xffE5E7EB),
                                                  borderRadius:
                                                      BorderRadius.circular(5),
                                                ),
                                              ),
                                              SizedBox(
                                                height: size.height * 0.02,
                                              ),
                                              Container(
                                                height: 15,
                                                width: size.width * 0.18,
                                                decoration: BoxDecoration(
                                                  color: Color(0xffE5E7EB),
                                                  borderRadius:
                                                      BorderRadius.circular(5),
                                                ),
                                              ),
                                              SizedBox(
                                                height: size.height * 0.04,
                                              ),
                                              Row(
                                                children: [
                                                  Container(
                                                    height: 40,
                                                    width: 90,
                                                    decoration: BoxDecoration(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                            5,
                                                          ),
                                                      color: Color(0xffFF6500),
                                                    ),
                                                  ),
                                                  SizedBox(width: 10),
                                                  Container(
                                                    height: 40,
                                                    width: 90,
                                                    decoration: BoxDecoration(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                            5,
                                                          ),
                                                      color: Color(0xffE5E7EB),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          )
                        : Column(
                            // PORTRAIT - stacked layout, buttons in Wrap, portfolio on top of image
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // Text section
                              Text(
                                "Build your CV.",
                                style: TextStyle(fontSize: 36, height: 1.1),
                              ),
                              Text(
                                "Showcase your skills online.",
                                style: TextStyle(
                                  fontSize: 36,
                                  color: Color(0xffFF6500),
                                  height: 1.1,
                                ),
                              ),
                              SizedBox(height: 20),
                              Text(
                                "Upload or create your CV and turn it into a personal website instantly. Stand out from the crowd with a professional online presence.",
                                style: TextStyle(
                                  fontSize: 16,
                                  color: Color(0xff4A5565),
                                ),
                              ),
                              SizedBox(height: 20),

                              // Buttons in Wrap
                              Wrap(
                                spacing: 10,
                                runSpacing: 10,
                                children: [
                                  InkWell(
                                    onTap: () {},
                                    child: Container(
                                      padding: EdgeInsets.symmetric(
                                        horizontal: 15,
                                        vertical: 8,
                                      ),
                                      decoration: BoxDecoration(
                                        color: Color(0xffFF6500),
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                      child: Text(
                                        "Build Your CV",
                                        style: TextStyle(
                                          fontSize: 12,
                                          color: Colors.white,
                                        ),
                                      ),
                                    ),
                                  ),
                                  InkWell(
                                    onTap: () {},
                                    child: Container(
                                      padding: EdgeInsets.symmetric(
                                        horizontal: 15,
                                        vertical: 8,
                                      ),
                                      decoration: BoxDecoration(
                                        color: Colors.white,
                                        border: Border.all(
                                          color: Color(0xffFF6500),
                                        ),
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                      child: Text(
                                        "Upload Resume",
                                        style: TextStyle(
                                          fontSize: 12,
                                          color: Colors.black,
                                        ),
                                      ),
                                    ),
                                  ),
                                  InkWell(
                                    onTap: () {},
                                    child: Container(
                                      padding: EdgeInsets.symmetric(
                                        horizontal: 15,
                                        vertical: 8,
                                      ),
                                      decoration: BoxDecoration(
                                        color: Color(0xffFF6500),
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                      child: Text(
                                        "Generate Website",
                                        style: TextStyle(
                                          fontSize: 12,
                                          color: Colors.white,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),

                              SizedBox(height: 20),

                              // CV preview image section with portfolio bar on top
                              Container(
                                width: double.infinity,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.all(
                                    Radius.circular(30),
                                  ),
                                  color: Color(0xffFFEED6),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.grey.withOpacity(0.5),
                                      spreadRadius: 8,
                                      blurRadius: 20,
                                      offset: const Offset(0, 6),
                                    ),
                                  ],
                                ),
                                child: Padding(
                                  padding: EdgeInsets.all(20),
                                  child: Container(
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.all(
                                        Radius.circular(15),
                                      ),
                                      boxShadow: [
                                        BoxShadow(
                                          color: Colors.black.withOpacity(0.1),
                                          spreadRadius: 1,
                                          blurRadius: 8,
                                          offset: const Offset(0, 6),
                                        ),
                                      ],
                                    ),
                                    child: Column(
                                      children: [
                                        // Portfolio bar on top of image
                                        Container(
                                          padding: EdgeInsets.symmetric(
                                            vertical: 8,
                                            horizontal: 10,
                                          ),
                                          decoration: BoxDecoration(
                                            color: Color(0xff1E2939),
                                            borderRadius: BorderRadius.only(
                                              topLeft: Radius.circular(15),
                                              topRight: Radius.circular(15),
                                            ),
                                          ),
                                          child: Row(
                                            children: [
                                              Container(
                                                height: 14,
                                                width: 14,
                                                decoration: BoxDecoration(
                                                  shape: BoxShape.circle,
                                                  color: Colors.red,
                                                ),
                                              ),
                                              SizedBox(width: 5),
                                              Container(
                                                height: 14,
                                                width: 14,
                                                decoration: BoxDecoration(
                                                  shape: BoxShape.circle,
                                                  color: Color(0xffF0B100),
                                                ),
                                              ),
                                              SizedBox(width: 5),
                                              Container(
                                                height: 14,
                                                width: 14,
                                                decoration: BoxDecoration(
                                                  shape: BoxShape.circle,
                                                  color: Color(0xff00C951),
                                                ),
                                              ),
                                              Expanded(
                                                child: Center(
                                                  child: Text(
                                                    "myportfolio.showskill.com",
                                                    style: TextStyle(
                                                      color: Colors.white
                                                          .withOpacity(0.5),
                                                      fontSize: 12,
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),

                                        // Image
                                        Container(
                                          height: 250,
                                          width: double.infinity,
                                          child: Image.asset(
                                            "assets/images/myportfolio.jpeg",
                                            fit: BoxFit.cover,
                                          ),
                                        ),

                                        // GREY BARS SAME AS ORIGINAL
                                        Padding(
                                          padding: EdgeInsets.only(
                                            top: 20,
                                            left: 10,
                                            right: 10,
                                            bottom: 20,
                                          ),
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Container(
                                                height: 15,
                                                width: 200,
                                                color: Color(0xffE5E7EB),
                                              ),
                                              SizedBox(height: 10),
                                              Container(
                                                height: 15,
                                                width: 160,
                                                color: Color(0xffE5E7EB),
                                              ),
                                              SizedBox(height: 20),
                                              Row(
                                                children: [
                                                  Container(
                                                    height: 40,
                                                    width: 90,
                                                    color: Color(0xffFF6500),
                                                  ),
                                                  SizedBox(width: 10),
                                                  Container(
                                                    height: 40,
                                                    width: 90,
                                                    color: Color(0xffE5E7EB),
                                                  ),
                                                ],
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                  ),

                  //               Container(
                  //   key: homekey,
                  //   color: Color(0xffF9FAFB),
                  //   padding: EdgeInsets.symmetric(
                  //     horizontal: size.width > size.height ? size.width * 0.02 : size.width * 0.05,
                  //     vertical: size.width > size.height ? size.height * 0.15 : size.height * 0.08,
                  //   ),
                  //   child: size.width > size.height
                  //       ? Row(
                  //           // LANDSCAPE - original layout
                  //           mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  //           crossAxisAlignment: CrossAxisAlignment.center,
                  //           children: [
                  //             // Left text section
                  //             Container(
                  //               width: size.width * 0.44,
                  //               child: Column(
                  //                 crossAxisAlignment: CrossAxisAlignment.start,
                  //                 children: [
                  //                   Text(
                  //                     "Build your CV.",
                  //                     style: TextStyle(fontSize: 72, height: 1.0),
                  //                   ),
                  //                   Text(
                  //                     "Showcase your skills online.",
                  //                     style: TextStyle(fontSize: 72, color: Color(0xffFF6500), height: 1.0),
                  //                   ),
                  //                   SizedBox(height: 40.h),
                  //                   Text(
                  //                     "Upload or create your CV and turn it into a personal website instantly. Stand out from the crowd with a professional online presence.",
                  //                     style: TextStyle(fontSize: 22, color: Color(0xff4A5565)),
                  //                   ),
                  //                   SizedBox(height: 30.h),
                  //                   Wrap(
                  //                     runSpacing: 20,
                  //                     children: [
                  //                       Container(
                  //                         padding: EdgeInsets.symmetric(horizontal: 25.w, vertical: 12.h),
                  //                         decoration: BoxDecoration(
                  //                           color: Color(0xffFF6500),
                  //                           borderRadius: BorderRadius.circular(10),
                  //                         ),
                  //                         child: Text(
                  //                           "Build Your CV",
                  //                           style: TextStyle(fontSize: 14, color: Colors.white),
                  //                         ),
                  //                       ),
                  //                       SizedBox(width: 20.w),
                  //                       InkWell(
                  //                         onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => UploadResume())  ),
                  //                         child: Container(
                  //                           padding: EdgeInsets.symmetric(horizontal: 25.w, vertical: 12.h),
                  //                           decoration: BoxDecoration(
                  //                             color: Colors.white,
                  //                             border: Border.all(color: Color(0xffFF6500)),
                  //                             borderRadius: BorderRadius.circular(10),
                  //                           ),
                  //                           child: Text(
                  //                             "Upload Resume",
                  //                             style: TextStyle(fontSize: 14, color: Colors.black),
                  //                           ),
                  //                         ),
                  //                       ),
                  //                       SizedBox(width: 20.w),
                  //                       InkWell(
                  //                         onTap: (){
                  //                         Navigator.push(context, MaterialPageRoute(builder: (context) => PortfolioButton())  );
                  //                         },
                  //                         child: Container(
                  //                           padding: EdgeInsets.symmetric(horizontal: 25.w, vertical: 12.h),
                  //                           decoration: BoxDecoration(
                  //                             color: Color(0xffFF6500),
                  //                             borderRadius: BorderRadius.circular(10),
                  //                           ),
                  //                           child: Text(
                  //                             "Generate Website",
                  //                             style: TextStyle(fontSize: 14, color: Colors.white),
                  //                           ),
                  //                         ),
                  //                       ),
                  //                     ],
                  //                   ),
                  //                 ],
                  //               ),
                  //             ),

                  //             // Right CV preview section
                  //             Container(
                  //               width: size.width * 0.44,
                  //               decoration: BoxDecoration(
                  //                 borderRadius: BorderRadius.all(Radius.circular(30)),
                  //                 color: Color(0xffFFEED6),
                  //                 boxShadow: [
                  //                   BoxShadow(
                  //                     color: Colors.grey.withOpacity(0.5),
                  //                     spreadRadius: 8,
                  //                     blurRadius: 20,
                  //                     offset: const Offset(0, 6),
                  //                   ),
                  //                 ],
                  //               ),
                  //               child: Padding(
                  //                 padding: EdgeInsets.all(30),
                  //                 child: Container(
                  //                   decoration: BoxDecoration(
                  //                     color: Colors.white,
                  //                     borderRadius: BorderRadius.all(Radius.circular(15)),
                  //                     boxShadow: [
                  //                       BoxShadow(
                  //                         color: Colors.black.withOpacity(0.1),
                  //                         spreadRadius: 1,
                  //                         blurRadius: 8,
                  //                         offset: const Offset(0, 6),
                  //                       ),
                  //                     ],
                  //                   ),
                  //                   child: Column(
                  //                     children: [
                  //                       // top bar with circles
                  //                       Container(
                  //                         padding: EdgeInsets.symmetric(vertical: size.height * 0.015),
                  //                         decoration: BoxDecoration(
                  //                           borderRadius: BorderRadius.only(
                  //                             topLeft: Radius.circular(10),
                  //                             topRight: Radius.circular(10),
                  //                           ),
                  //                           color: Color(0xff1E2939),
                  //                         ),
                  //                         child: Row(
                  //                           children: [
                  //                             Padding(
                  //                               padding: EdgeInsets.only(left: size.width * 0.01),
                  //                               child: Row(
                  //                                 children: [
                  //                                   Container(height: 14, width: 14, decoration: BoxDecoration(shape: BoxShape.circle, color: Colors.red)),
                  //                                   SizedBox(width: 5.w),
                  //                                   Container(height: 14, width: 14, decoration: BoxDecoration(shape: BoxShape.circle, color: Color(0xffF0B100))),
                  //                                   SizedBox(width: 5.w),
                  //                                   Container(height: 14, width: 14, decoration: BoxDecoration(shape: BoxShape.circle, color: Color(0xff00C951))),
                  //                                 ],
                  //                               ),
                  //                             ),
                  //                             Expanded(
                  //                               child: Center(
                  //                                 child: Text(
                  //                                   "myportfolio.showskill.com",
                  //                                   style: TextStyle(color: Colors.white.withOpacity(0.5), fontSize: 12),
                  //                                 ),
                  //                               ),
                  //                             ),
                  //                           ],
                  //                         ),
                  //                       ),

                  //                       // image section
                  //                       Container(
                  //                         height: 440,
                  //                         width: double.infinity,
                  //                         child: Image.asset("assets/images/myportfolio.jpeg", fit: BoxFit.cover),
                  //                       ),

                  //                       // grey bars and colored boxes - exactly as original
                  //                       Padding(
                  //                         padding: EdgeInsets.only(
                  //                           top: size.height * 0.04,
                  //                           left: size.width * 0.02,
                  //                           bottom: size.height * 0.04,
                  //                         ),
                  //                         child: Column(
                  //                           crossAxisAlignment: CrossAxisAlignment.start,
                  //                           children: [
                  //                             Container(
                  //                               height: 15.h,
                  //                               width: size.width * 0.22,
                  //                               decoration: BoxDecoration(
                  //                                 color: Color(0xffE5E7EB),
                  //                                 borderRadius: BorderRadius.circular(5),
                  //                               ),
                  //                             ),
                  //                             SizedBox(height: size.height * 0.02),
                  //                             Container(
                  //                               height: 15.h,
                  //                               width: size.width * 0.18,
                  //                               decoration: BoxDecoration(
                  //                                 color: Color(0xffE5E7EB),
                  //                                 borderRadius: BorderRadius.circular(5),
                  //                               ),
                  //                             ),
                  //                             SizedBox(height: size.height * 0.04),
                  //                             Row(
                  //                               children: [
                  //                                 Container(
                  //                                   height: 40.h,
                  //                                   width: 90.w,
                  //                                   decoration: BoxDecoration(
                  //                                     borderRadius: BorderRadius.circular(5),
                  //                                     color: Color(0xffFF6500),
                  //                                   ),
                  //                                 ),
                  //                                 SizedBox(width: 10.w),
                  //                                 Container(
                  //                                   height: 40.h,
                  //                                   width: 90.w,
                  //                                   decoration: BoxDecoration(
                  //                                     borderRadius: BorderRadius.circular(5),
                  //                                     color: Color(0xffE5E7EB),
                  //                                   ),
                  //                                 ),
                  //                               ],
                  //                             ),
                  //                           ],
                  //                         ),
                  //                       ),
                  //                     ],
                  //                   ),
                  //                 ),
                  //               ),
                  //             ),
                  //           ],
                  //         )
                  //       : Column(
                  //           // PORTRAIT - stacked layout, buttons in Wrap, portfolio on top of image
                  //           crossAxisAlignment: CrossAxisAlignment.start,
                  //           children: [
                  //             // Text section
                  //             Text(
                  //               "Build your CV.",
                  //               style: TextStyle(fontSize: 36, height: 1.1),
                  //             ),
                  //             Text(
                  //               "Showcase your skills online.",
                  //               style: TextStyle(fontSize: 36, color: Color(0xffFF6500), height: 1.1),
                  //             ),
                  //             SizedBox(height: 20.h),
                  //             Text(
                  //               "Upload or create your CV and turn it into a personal website instantly. Stand out from the crowd with a professional online presence.",
                  //               style: TextStyle(fontSize: 16, color: Color(0xff4A5565)),
                  //             ),
                  //             SizedBox(height: 20.h),

                  //             // Buttons in Wrap
                  //             Wrap(
                  //               spacing: 10,
                  //               runSpacing: 10,
                  //               children: [
                  //                 Container(
                  //                   padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 8.h),
                  //                   decoration: BoxDecoration(
                  //                     color: Color(0xffFF6500),
                  //                     borderRadius: BorderRadius.circular(10),
                  //                   ),
                  //                   child: Text(
                  //                     "Build Your CV",
                  //                     style: TextStyle(fontSize: 12, color: Colors.white),
                  //                   ),
                  //                 ),
                  //                 InkWell(
                  //                   onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => UploadResume())  ),
                  //                   child: Container(
                  //                     padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 8.h),
                  //                     decoration: BoxDecoration(
                  //                       color: Colors.white,
                  //                       border: Border.all(color: Color(0xffFF6500)),
                  //                       borderRadius: BorderRadius.circular(10),
                  //                     ),
                  //                     child: Text(
                  //                       "Upload Resume",
                  //                       style: TextStyle(fontSize: 12, color: Colors.black),
                  //                     ),
                  //                   ),
                  //                 ),
                  //                 InkWell(
                  //                   onTap: (){
                  //                     Navigator.push(context, MaterialPageRoute(builder: (context) => PortfolioButton())  );
                  //                   },
                  //                   child: Container(
                  //                     padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 8.h),
                  //                     decoration: BoxDecoration(
                  //                       color: Color(0xffFF6500),
                  //                       borderRadius: BorderRadius.circular(10),
                  //                     ),
                  //                     child: Text(
                  //                       "Generate Website",
                  //                       style: TextStyle(fontSize: 12, color: Colors.white),
                  //                     ),
                  //                   ),
                  //                 ),
                  //               ],
                  //             ),

                  //             SizedBox(height: 20.h),

                  //             // CV preview image section with portfolio bar on top
                  //             Container(
                  //               width: double.infinity,
                  //               decoration: BoxDecoration(
                  //                 borderRadius: BorderRadius.all(Radius.circular(30)),
                  //                 color: Color(0xffFFEED6),
                  //                 boxShadow: [
                  //                   BoxShadow(
                  //                     color: Colors.grey.withOpacity(0.5),
                  //                     spreadRadius: 8,
                  //                     blurRadius: 20,
                  //                     offset: const Offset(0, 6),
                  //                   ),
                  //                 ],
                  //               ),
                  //               child: Padding(
                  //                 padding: EdgeInsets.all(20.w),
                  //                 child: Container(
                  //                   decoration: BoxDecoration(
                  //                     color: Colors.white,
                  //                     borderRadius: BorderRadius.all(Radius.circular(15)),
                  //                     boxShadow: [
                  //                       BoxShadow(
                  //                         color: Colors.black.withOpacity(0.1),
                  //                         spreadRadius: 1,
                  //                         blurRadius: 8,
                  //                         offset: const Offset(0, 6),
                  //                       ),
                  //                     ],
                  //                   ),
                  //                   child: Column(
                  //                     children: [
                  //                       // Portfolio bar on top of image
                  //                       Container(
                  //                         padding: EdgeInsets.symmetric(vertical: 8.h, horizontal: 10.w),
                  //                         decoration: BoxDecoration(
                  //                           color: Color(0xff1E2939),
                  //                           borderRadius: BorderRadius.only(
                  //                             topLeft: Radius.circular(15),
                  //                             topRight: Radius.circular(15),
                  //                           ),
                  //                         ),
                  //                         child: Row(
                  //                           children: [
                  //                             Container(height: 14.h, width: 14.w, decoration: BoxDecoration(shape: BoxShape.circle, color: Colors.red)),
                  //                             SizedBox(width: 5.w),
                  //                             Container(height: 14.h, width: 14.w, decoration: BoxDecoration(shape: BoxShape.circle, color: Color(0xffF0B100))),
                  //                             SizedBox(width: 5.w),
                  //                             Container(height: 14.h, width: 14.w, decoration: BoxDecoration(shape: BoxShape.circle, color: Color(0xff00C951))),
                  //                             Expanded(
                  //                               child: Center(
                  //                                 child: Text(
                  //                                   "myportfolio.showskill.com",
                  //                                   style: TextStyle(color: Colors.white.withOpacity(0.5), fontSize: 12),
                  //                                 ),
                  //                               ),
                  //                             ),
                  //                           ],
                  //                         ),
                  //                       ),

                  //                       // Image
                  //                       Container(
                  //                         height: 250.h,
                  //                         width: double.infinity,
                  //                         child: Image.asset("assets/images/myportfolio.jpeg", fit: BoxFit.cover),
                  //                       ),

                  //                       // GREY BARS SAME AS ORIGINAL
                  //                       Padding(
                  //                         padding: EdgeInsets.only(top: 20.h, left: 10.w, right: 10.w, bottom: 20.h),
                  //                         child: Column(
                  //                           crossAxisAlignment: CrossAxisAlignment.start,
                  //                           children: [
                  //                             Container(height: 15.h, width: 200.w,decoration: BoxDecoration( borderRadius: BorderRadius.circular(5), color: Color(0xffE5E7EB),),),
                  //                             SizedBox(height: 10.h),
                  //                             Container(height: 15.h, width: 160.w,decoration: BoxDecoration( borderRadius: BorderRadius.circular(5), color: Color(0xffE5E7EB),),),
                  //                             SizedBox(height: 20.h),
                  //                             Row(
                  //                               children: [
                  //                                 Container(height: 40.h, width: 90.w, decoration: BoxDecoration( borderRadius: BorderRadius.circular(5), color: Color(0xffFF6500),),),
                  //                                 SizedBox(width: 10.w),
                  //                                 Container(height: 40.h, width: 90.w, decoration: BoxDecoration( borderRadius: BorderRadius.circular(5), color: Color(0xffE5E7EB),),),
                  //                               ],
                  //                             ),
                  //                           ],
                  //                         ),
                  //                       ),
                  //                     ],
                  //                   ),
                  //                 ),
                  //               ),
                  //             ),
                  //           ],
                  //         ),
                  // ),

                  // Container2
                  Padding(
                    padding: EdgeInsets.only(
                      top: size.height * 0.15,
                      bottom: size.height * 0.15,
                      left: size.width * 0.02,
                      right: size.width * 0.02,
                    ),
                    child: Container(
                      key: featurekey,
                      child: Column(
                        children: [
                          // Title
                          Text(
                            "How It Works",
                            style: TextStyle(
                              fontSize: 36,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: 10.h),
                          Text(
                            "Three simple steps to your professional website",
                            style: TextStyle(
                              fontSize: 20,
                              color: Color(0xff4A5565),
                            ),
                            textAlign: TextAlign.center,
                          ),
                          SizedBox(height: size.height * 0.06),

                          // Responsive Steps
                          LayoutBuilder(
                            builder: (context, constraints) {
                              bool isPortrait = constraints.maxWidth < 900;

                              Widget step1 = Container(
                                width: 320,
                                padding: EdgeInsets.only(
                                  top: size.height * 0.08,
                                  bottom: size.height * 0.08,
                                  left: size.width * 0.03,
                                  right: size.width * 0.03,
                                ),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(20),
                                  color: Colors.white,
                                  border: Border.all(
                                    color: Colors.grey.shade200,
                                  ),
                                ),
                                child: Column(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Padding(
                                      padding: EdgeInsets.only(
                                        bottom: size.height * 0.05,
                                      ),
                                      child: Container(
                                        height: 65,
                                        width: 65,
                                        decoration: BoxDecoration(
                                          color: Color(0xffFF5F00),
                                          borderRadius: BorderRadius.circular(
                                            15,
                                          ),
                                        ),
                                        child: Icon(
                                          Icons.upload,
                                          color: Colors.white,
                                          size: 32,
                                        ),
                                      ),
                                    ),
                                    Padding(
                                      padding: EdgeInsets.only(
                                        bottom: size.height * 0.05,
                                      ),
                                      child: Text(
                                        "Upload or Create",
                                        style: TextStyle(fontSize: 22),
                                      ),
                                    ),
                                    Text(
                                      "Upload your existing CV or build one from scratch with our intuitive editor.",
                                      style: TextStyle(
                                        fontSize: 16,
                                        color: Colors.grey.shade700,
                                      ),
                                      textAlign: TextAlign.center,
                                    ),
                                  ],
                                ),
                              );

                              Widget step2 = Container(
                                width: 320,
                                padding: EdgeInsets.only(
                                  top: size.height * 0.08,
                                  bottom: size.height * 0.08,
                                  left: size.width * 0.03,
                                  right: size.width * 0.03,
                                ),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(20),
                                  color: Colors.white,
                                  border: Border.all(
                                    color: Colors.grey.shade200,
                                  ),
                                ),
                                child: Column(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Padding(
                                      padding: EdgeInsets.only(
                                        bottom: size.height * 0.05,
                                      ),
                                      child: Container(
                                        height: 65,
                                        width: 65,
                                        decoration: BoxDecoration(
                                          color: Color(0xffFF5F00),
                                          borderRadius: BorderRadius.circular(
                                            15,
                                          ),
                                        ),
                                        child: Icon(
                                          Icons.design_services,
                                          color: Colors.white,
                                          size: 32,
                                        ),
                                      ),
                                    ),
                                    Padding(
                                      padding: EdgeInsets.only(
                                        bottom: size.height * 0.05,
                                      ),
                                      child: Text(
                                        "Choose Template",
                                        style: TextStyle(fontSize: 22),
                                      ),
                                    ),
                                    Text(
                                      "Select from professionally designed templates that showcase your skills perfectly.",
                                      style: TextStyle(
                                        fontSize: 16,
                                        color: Colors.grey.shade700,
                                      ),
                                      textAlign: TextAlign.center,
                                    ),
                                  ],
                                ),
                              );

                              Widget step3 = Container(
                                width: 320,
                                padding: EdgeInsets.only(
                                  top: size.height * 0.08,
                                  bottom: size.height * 0.08,
                                  left: size.width * 0.03,
                                  right: size.width * 0.03,
                                ),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(20),
                                  color: Colors.white,
                                  border: Border.all(
                                    color: Colors.grey.shade200,
                                  ),
                                ),
                                child: Column(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Padding(
                                      padding: EdgeInsets.only(
                                        bottom: size.height * 0.05,
                                      ),
                                      child: Container(
                                        height: 65,
                                        width: 65,
                                        decoration: BoxDecoration(
                                          color: Color(0xffFF5F00),
                                          borderRadius: BorderRadius.circular(
                                            15,
                                          ),
                                        ),
                                        child: Icon(
                                          Icons.public,
                                          color: Colors.white,
                                          size: 32,
                                        ),
                                      ),
                                    ),
                                    Padding(
                                      padding: EdgeInsets.only(
                                        bottom: size.height * 0.05,
                                      ),
                                      child: Text(
                                        "Publish Website",
                                        style: TextStyle(fontSize: 22),
                                      ),
                                    ),
                                    Text(
                                      "Transform your CV into a stunning personal website with one click.",
                                      style: TextStyle(
                                        fontSize: 16,
                                        color: Colors.grey.shade700,
                                      ),
                                      textAlign: TextAlign.center,
                                    ),
                                  ],
                                ),
                              );

                              return isPortrait
                                  ? Column(
                                      children: [
                                        step1,
                                        SizedBox(height: 30),
                                        step2,
                                        SizedBox(height: 30),
                                        step3,
                                      ],
                                    )
                                  : Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [step1, step2, step3],
                                    );
                            },
                          ),
                        ],
                      ),
                    ),
                  ),

                  // Container3
                  Container(
                    width: double.infinity,
                    color: const Color(0xffF9FAFB),
                    padding: EdgeInsets.only(
                      top: size.height * 0.15,
                      bottom: size.height * 0.15,
                      left: size.width * 0.02,
                      right: size.width * 0.02,
                    ),
                    child: Column(
                      children: [
                        // Title
                        Text(
                          "Beautiful Templates",
                          style: TextStyle(
                            fontSize: isPortrait ? 30 : 36,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 10),
                        Text(
                          "Choose from our collection of professionally designed templates",
                          style: TextStyle(
                            fontSize: isPortrait ? 16 : 20,
                            color: Color(0xff4A5565),
                          ),
                          textAlign: TextAlign.center,
                        ),

                        SizedBox(height: size.height * 0.06),

                        /// Carousel
                        Center(
                          child: Container(
                            key: templatekey,
                            width: isPortrait
                                ? size.width * 0.92
                                : size.width * 0.8,
                            height: isPortrait
                                ? size.height * 0.6
                                : size.height * 0.8,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(30),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.1),
                                  blurRadius: 20,
                                  offset: const Offset(0, 10),
                                ),
                              ],
                            ),
                            child: Stack(
                              clipBehavior: Clip.none,
                              children: [
                                PageView.builder(
                                  controller: _controller,
                                  onPageChanged: (page) {
                                    setState(() {
                                      currentPage = page;
                                    });
                                  },
                                  itemCount: slides.length,
                                  itemBuilder: (context, index) {
                                    final slide = slides[index];
                                    return Padding(
                                      padding: const EdgeInsets.all(18),
                                      child: Container(
                                        margin: const EdgeInsets.all(20),
                                        decoration: BoxDecoration(
                                          color: slide['color'],
                                          borderRadius: BorderRadius.circular(
                                            20,
                                          ),
                                        ),
                                        child: Padding(
                                          padding: EdgeInsets.only(
                                            top: isPortrait
                                                ? size.height * 0.08
                                                : size.height * 0.15,
                                            bottom: isPortrait
                                                ? size.height * 0.08
                                                : size.height * 0.15,
                                            left: size.width * 0.05,
                                            right: size.width * 0.05,
                                          ),
                                          child: Column(
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            children: [
                                              Text(
                                                slide['title']!,
                                                style: TextStyle(
                                                  color: Colors.white,
                                                  fontSize: isPortrait
                                                      ? 24
                                                      : 30,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),
                                              SizedBox(
                                                height: size.height * 0.02,
                                              ),
                                              Text(
                                                slide['subtitle']!,
                                                style: TextStyle(
                                                  color: Colors.white,
                                                  fontSize: 16,
                                                ),
                                                textAlign: TextAlign.center,
                                              ),
                                              SizedBox(
                                                height: size.height * 0.05,
                                              ),

                                              /// GREY BARS (UNCHANGED)
                                              Column(
                                                children: [
                                                  _buildBar(
                                                    width: size.width * 0.20,
                                                  ),
                                                  SizedBox(
                                                    height: size.height * 0.02,
                                                  ),
                                                  _buildBar(
                                                    width: size.width * 0.15,
                                                  ),
                                                  SizedBox(
                                                    height: size.height * 0.02,
                                                  ),
                                                  _buildBar(
                                                    width: size.width * 0.18,
                                                  ),
                                                ],
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    );
                                  },
                                ),

                                /// Left Arrow
                                Positioned(
                                  left: -15,
                                  top: 0,
                                  bottom: 0,
                                  child: Center(
                                    child: GestureDetector(
                                      onTap: prevPage,
                                      child: Container(
                                        width: 52,
                                        height: 52,
                                        decoration: const BoxDecoration(
                                          color: Colors.white,
                                          shape: BoxShape.circle,
                                          boxShadow: [
                                            BoxShadow(
                                              color: Colors.black12,
                                              blurRadius: 8,
                                              offset: Offset(0, 5),
                                            ),
                                          ],
                                        ),
                                        child: const Icon(
                                          Icons.chevron_left,
                                          size: 28,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),

                                /// Right Arrow
                                Positioned(
                                  right: -15,
                                  top: 0,
                                  bottom: 0,
                                  child: Center(
                                    child: GestureDetector(
                                      onTap: nextPage,
                                      child: Container(
                                        width: 52,
                                        height: 52,
                                        decoration: const BoxDecoration(
                                          color: Colors.white,
                                          shape: BoxShape.circle,
                                          boxShadow: [
                                            BoxShadow(
                                              color: Colors.black12,
                                              blurRadius: 8,
                                              offset: Offset(0, 5),
                                            ),
                                          ],
                                        ),
                                        child: const Icon(
                                          Icons.chevron_right,
                                          size: 28,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),

                        SizedBox(height: size.height * 0.06),

                        /// Dots (UNCHANGED)
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: List.generate(slides.length, (index) {
                            return Container(
                              margin: const EdgeInsets.symmetric(horizontal: 5),
                              width: currentPage == index ? 16 : 8,
                              height: 8,
                              decoration: BoxDecoration(
                                color: currentPage == index
                                    ? Color(0xffFF5F00)
                                    : Colors.grey.shade300,
                                borderRadius: BorderRadius.circular(4),
                              ),
                            );
                          }),
                        ),

                        SizedBox(height: size.height * 0.06),

                        /// Button (UNCHANGED STYLE)
                        Container(
                          height: isPortrait ? 50 : 40,
                          width: isPortrait ? 220 : 180,
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.grey.shade200),
                            borderRadius: BorderRadius.circular(12),
                            color: Colors.white,
                          ),
                          child: const Center(
                            child: Text(
                              "View All Templates",
                              style: TextStyle(fontSize: 15),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Container4
                  Container(
                    width: double.infinity,
                    color: Colors.white,
                    padding: EdgeInsets.only(
                      top: size.height * 0.15,
                      bottom: size.height * 0.15,
                      left: size.width * 0.02,
                      right: size.width * 0.02,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text(
                          "What Our Users Say",
                          style: TextStyle(
                            fontSize: isPortrait ? 30 : 36,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 10),
                        Text(
                          "Join thousands of professionals who trust Showskill",
                          style: TextStyle(fontSize: isPortrait ? 16 : 20),
                          textAlign: TextAlign.center,
                        ),
                        SizedBox(height: size.height * 0.06),

                        /// LANDSCAPE → ROW
                        if (!isPortrait)
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              /// CARD 1
                              Container(
                                width: size.width * 0.25,
                                padding: EdgeInsets.all(16),
                                decoration: BoxDecoration(
                                  border: Border.all(
                                    color: Colors.grey.shade200,
                                  ),
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        CircleAvatar(
                                          radius: 40,
                                          backgroundImage: AssetImage(
                                            "assets/images/review1.jpeg",
                                          ),
                                        ),
                                        SizedBox(width: 12),
                                        Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              "Sarah Johnson",
                                              style: TextStyle(
                                                fontWeight: FontWeight.bold,
                                                fontSize: 18,
                                              ),
                                            ),
                                            Text(
                                              "Product Designer",
                                              style: TextStyle(fontSize: 16),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                    SizedBox(height: size.height * 0.06),
                                    Text(
                                      '"Showskill helped me create a professional portfolio website in minutes. I got 3 interview calls in the first week!"',
                                      style: TextStyle(
                                        fontStyle: FontStyle.italic,
                                        fontSize: 16,
                                      ),
                                    ),
                                  ],
                                ),
                              ),

                              /// CARD 2
                              Container(
                                width: size.width * 0.25,
                                padding: EdgeInsets.all(16),
                                decoration: BoxDecoration(
                                  border: Border.all(
                                    color: Colors.grey.shade200,
                                  ),
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        CircleAvatar(
                                          radius: 40,
                                          backgroundImage: AssetImage(
                                            "assets/images/review2.jpeg",
                                          ),
                                        ),
                                        SizedBox(width: 12),
                                        Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              "Michael Chen",
                                              style: TextStyle(
                                                fontWeight: FontWeight.bold,
                                                fontSize: 18,
                                              ),
                                            ),
                                            Text(
                                              "Software Engineer",
                                              style: TextStyle(fontSize: 16),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                    SizedBox(height: size.height * 0.06),
                                    Text(
                                      '"The templates are amazing and the CV builder is so intuitive. This is exactly what I needed to stand out"',
                                      style: TextStyle(
                                        fontStyle: FontStyle.italic,
                                        fontSize: 16,
                                      ),
                                    ),
                                  ],
                                ),
                              ),

                              /// CARD 3
                              Container(
                                width: size.width * 0.25,
                                padding: EdgeInsets.all(16),
                                decoration: BoxDecoration(
                                  border: Border.all(
                                    color: Colors.grey.shade200,
                                  ),
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        CircleAvatar(
                                          radius: 40,
                                          backgroundImage: AssetImage(
                                            "assets/images/review3.jpeg",
                                          ),
                                        ),
                                        SizedBox(width: 12),
                                        Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              "Emma Rodriguez",
                                              style: TextStyle(
                                                fontWeight: FontWeight.bold,
                                                fontSize: 18,
                                              ),
                                            ),
                                            Text(
                                              "Marketing Manager",
                                              style: TextStyle(fontSize: 16),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                    SizedBox(height: size.height * 0.06),
                                    Text(
                                      '"I love how easy it is to update my website. Showskill has become an essential tool for my career."',
                                      style: TextStyle(
                                        fontStyle: FontStyle.italic,
                                        fontSize: 16,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),

                        /// PORTRAIT → COLUMN
                        if (isPortrait)
                          Column(
                            children: [
                              // SAME CARDS, FULL WIDTH
                              ...[
                                "Sarah Johnson|Product Designer|\"Showskill helped me create a professional portfolio website in minutes. I got 3 interview calls in the first week!\"",
                                "Michael Chen|Software Engineer|\"The templates are amazing and the CV builder is so intuitive. This is exactly what I needed to stand out\"",
                                "Emma Rodriguez|Marketing Manager|\"I love how easy it is to update my website. Showskill has become an essential tool for my career.\"",
                              ].map((e) {
                                final parts = e.split('|');
                                return Padding(
                                  padding: const EdgeInsets.only(bottom: 20),
                                  child: Container(
                                    width: double.infinity,
                                    padding: EdgeInsets.all(16),
                                    decoration: BoxDecoration(
                                      border: Border.all(
                                        color: Colors.grey.shade200,
                                      ),
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          children: [
                                            CircleAvatar(
                                              radius: 40,
                                              backgroundImage: AssetImage(
                                                "assets/images/review1.jpeg",
                                              ),
                                            ),
                                            SizedBox(width: 12),
                                            Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                  parts[0],
                                                  style: TextStyle(
                                                    fontWeight: FontWeight.bold,
                                                    fontSize: 18,
                                                  ),
                                                ),
                                                Text(
                                                  parts[1],
                                                  style: TextStyle(
                                                    fontSize: 16,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                        SizedBox(height: size.height * 0.04),
                                        Text(
                                          parts[2],
                                          style: TextStyle(
                                            fontStyle: FontStyle.italic,
                                            fontSize: 16,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                );
                              }).toList(),
                            ],
                          ),
                      ],
                    ),
                  ),

                  // Container5
                  Container(
                    width: double.infinity,
                    color: const Color(0xff0A1628),
                    padding: EdgeInsets.only(
                      left: size.width * 0.02,
                      right: size.width * 0.04,
                      top: size.height * 0.1,
                      bottom: size.height * 0.04,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        /// TOP SECTION
                        isPortrait
                            ? Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  /// LOGO + TEXT
                                  Image.asset(
                                    "assets/images/image.png",
                                    height: 40,
                                    width: 120,
                                  ),
                                  SizedBox(height: size.height * 0.02),
                                  Text(
                                    "Build your CV. Showcase your skills online.",
                                    style: TextStyle(
                                      color: Color(0xffD1D5DC),
                                      fontSize: 15,
                                    ),
                                  ),
                                  SizedBox(height: size.height * 0.04),

                                  /// QUICK LINKS
                                  Text(
                                    "Quick Links",
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  SizedBox(height: size.height * 0.02),
                                  Text(
                                    "Features",
                                    style: TextStyle(
                                      color: Color(0xffD1D5DC),
                                      fontSize: 15,
                                    ),
                                  ),
                                  SizedBox(height: size.height * 0.01),
                                  Text(
                                    "Templates",
                                    style: TextStyle(
                                      color: Color(0xffD1D5DC),
                                      fontSize: 15,
                                    ),
                                  ),
                                  SizedBox(height: size.height * 0.01),
                                  Text(
                                    "Pricing",
                                    style: TextStyle(
                                      color: Color(0xffD1D5DC),
                                      fontSize: 15,
                                    ),
                                  ),
                                  SizedBox(height: size.height * 0.01),
                                  Text(
                                    "Get Started",
                                    style: TextStyle(
                                      color: Color(0xffD1D5DC),
                                      fontSize: 15,
                                    ),
                                  ),

                                  SizedBox(height: size.height * 0.04),

                                  /// SUPPORT
                                  Text(
                                    "Support",
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  SizedBox(height: size.height * 0.02),
                                  Text(
                                    "Help Center",
                                    style: TextStyle(
                                      color: Color(0xffD1D5DC),
                                      fontSize: 15,
                                    ),
                                  ),
                                  SizedBox(height: size.height * 0.01),
                                  Text(
                                    "Contact Us",
                                    style: TextStyle(
                                      color: Color(0xffD1D5DC),
                                      fontSize: 15,
                                    ),
                                  ),
                                  SizedBox(height: size.height * 0.01),
                                  Text(
                                    "Privacy Policy",
                                    style: TextStyle(
                                      color: Color(0xffD1D5DC),
                                      fontSize: 15,
                                    ),
                                  ),
                                  SizedBox(height: size.height * 0.01),
                                  Text(
                                    "Terms of Service",
                                    style: TextStyle(
                                      color: Color(0xffD1D5DC),
                                      fontSize: 15,
                                    ),
                                  ),

                                  SizedBox(height: size.height * 0.04),

                                  /// CONTACT
                                  Text(
                                    "Contact",
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 18,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                  SizedBox(height: size.height * 0.02),
                                  Text(
                                    "support@showskill.com",
                                    style: TextStyle(
                                      color: Color(0xffD1D5DC),
                                      fontSize: 15,
                                    ),
                                  ),
                                  SizedBox(height: size.height * 0.01),
                                  Text(
                                    "+1 (555) 123-4567",
                                    style: TextStyle(
                                      color: Color(0xffD1D5DC),
                                      fontSize: 15,
                                    ),
                                  ),
                                  SizedBox(height: size.height * 0.02),
                                  Row(
                                    children: [
                                      FaIcon(
                                        FontAwesomeIcons.facebook,
                                        color: Color(0xffD1D5DC),
                                        size: 20,
                                      ),
                                      SizedBox(width: 10),
                                      FaIcon(
                                        FontAwesomeIcons.twitter,
                                        color: Color(0xffD1D5DC),
                                        size: 20,
                                      ),
                                      SizedBox(width: 10),
                                      FaIcon(
                                        FontAwesomeIcons.linkedin,
                                        color: Color(0xffD1D5DC),
                                        size: 20,
                                      ),
                                      SizedBox(width: 10),
                                      FaIcon(
                                        FontAwesomeIcons.instagram,
                                        color: Color(0xffD1D5DC),
                                        size: 20,
                                      ),
                                    ],
                                  ),
                                ],
                              )
                            /// LANDSCAPE (YOUR ORIGINAL ROW)
                            : Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  /// LOGO
                                  Container(
                                    width: size.width * 0.20,
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Image.asset(
                                          "assets/images/image.png",
                                          height: 40,
                                          width: 120,
                                        ),
                                        SizedBox(height: size.height * 0.02),
                                        Text(
                                          "Build your CV. Showcase your skills online.",
                                          style: TextStyle(
                                            color: Color(0xffD1D5DC),
                                            fontSize: 15,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),

                                  /// LINKS
                                  Container(
                                    width: size.width * 0.70,
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        /// QUICK LINKS
                                        Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              "Quick Links",
                                              style: TextStyle(
                                                color: Colors.white,
                                                fontSize: 18,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                            SizedBox(
                                              height: size.height * 0.02,
                                            ),
                                            Text(
                                              "Features",
                                              style: TextStyle(
                                                color: Color(0xffD1D5DC),
                                                fontSize: 15,
                                              ),
                                            ),
                                            SizedBox(
                                              height: size.height * 0.01,
                                            ),
                                            Text(
                                              "Templates",
                                              style: TextStyle(
                                                color: Color(0xffD1D5DC),
                                                fontSize: 15,
                                              ),
                                            ),
                                            SizedBox(
                                              height: size.height * 0.01,
                                            ),
                                            Text(
                                              "Pricing",
                                              style: TextStyle(
                                                color: Color(0xffD1D5DC),
                                                fontSize: 15,
                                              ),
                                            ),
                                            SizedBox(
                                              height: size.height * 0.01,
                                            ),
                                            Text(
                                              "Get Started",
                                              style: TextStyle(
                                                color: Color(0xffD1D5DC),
                                                fontSize: 15,
                                              ),
                                            ),
                                          ],
                                        ),

                                        /// SUPPORT
                                        Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              "Support",
                                              style: TextStyle(
                                                color: Colors.white,
                                                fontSize: 18,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                            SizedBox(
                                              height: size.height * 0.02,
                                            ),
                                            Text(
                                              "Help Center",
                                              style: TextStyle(
                                                color: Color(0xffD1D5DC),
                                                fontSize: 15,
                                              ),
                                            ),
                                            SizedBox(
                                              height: size.height * 0.01,
                                            ),
                                            Text(
                                              "Contact Us",
                                              style: TextStyle(
                                                color: Color(0xffD1D5DC),
                                                fontSize: 15,
                                              ),
                                            ),
                                            SizedBox(
                                              height: size.height * 0.01,
                                            ),
                                            Text(
                                              "Privacy Policy",
                                              style: TextStyle(
                                                color: Color(0xffD1D5DC),
                                                fontSize: 15,
                                              ),
                                            ),
                                            SizedBox(
                                              height: size.height * 0.01,
                                            ),
                                            Text(
                                              "Terms of Service",
                                              style: TextStyle(
                                                color: Color(0xffD1D5DC),
                                                fontSize: 15,
                                              ),
                                            ),
                                          ],
                                        ),

                                        /// CONTACT
                                        Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              "Contact",
                                              style: TextStyle(
                                                color: Colors.white,
                                                fontSize: 18,
                                                fontWeight: FontWeight.w500,
                                              ),
                                            ),
                                            SizedBox(
                                              height: size.height * 0.02,
                                            ),
                                            Text(
                                              "support@showskill.com",
                                              style: TextStyle(
                                                color: Color(0xffD1D5DC),
                                                fontSize: 15,
                                              ),
                                            ),
                                            SizedBox(
                                              height: size.height * 0.01,
                                            ),
                                            Text(
                                              "+1 (555) 123-4567",
                                              style: TextStyle(
                                                color: Color(0xffD1D5DC),
                                                fontSize: 15,
                                              ),
                                            ),
                                            SizedBox(
                                              height: size.height * 0.02,
                                            ),
                                            Row(
                                              children: [
                                                FaIcon(
                                                  FontAwesomeIcons.facebook,
                                                  color: Color(0xffD1D5DC),
                                                  size: 20,
                                                ),
                                                SizedBox(width: 10),
                                                FaIcon(
                                                  FontAwesomeIcons.twitter,
                                                  color: Color(0xffD1D5DC),
                                                  size: 20,
                                                ),
                                                SizedBox(width: 10),
                                                FaIcon(
                                                  FontAwesomeIcons.linkedin,
                                                  color: Color(0xffD1D5DC),
                                                  size: 20,
                                                ),
                                                SizedBox(width: 10),
                                                FaIcon(
                                                  FontAwesomeIcons.instagram,
                                                  color: Color(0xffD1D5DC),
                                                  size: 20,
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),

                        SizedBox(height: size.height * 0.04),
                        Divider(color: Color(0xffD1D5DC), thickness: 0.3),
                        SizedBox(height: size.height * 0.02),
                        Center(
                          child: Text(
                            "© 2025 Showskill. All rights reserved.",
                            style: TextStyle(
                              color: Color(0xffD1D5DC),
                              fontSize: 15,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBar({required double width}) {
    return Container(
      height: 22.h,

      width: width,
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.3),
        borderRadius: BorderRadius.circular(4),
      ),
    );
  }
}
