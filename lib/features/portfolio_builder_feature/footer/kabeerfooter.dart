import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class KabeerFooter extends StatelessWidget {
  final Size size;
  final String name;
  final String email;
  final String location;
  final String phone;
  final String? githubUrl;
  final String? linkedinUrl;
  final bool showTemplatePlaceholders;
  final GlobalKey homeKey;
  final GlobalKey aboutKey;
  final GlobalKey skillKey;
  final GlobalKey educationKey;
  final GlobalKey workKey;
  final GlobalKey experienceKey;
  final GlobalKey contactKey;
  final bool showskill;
  final bool showeducation;
  final bool showwork;
  final bool showexperience;

  const KabeerFooter({
    super.key,
    required this.size,
    required this.name,
    required this.email,
    required this.location,
    required this.phone,
    this.githubUrl,
    this.linkedinUrl,
    this.showTemplatePlaceholders = false,
    required this.homeKey,
    required this.aboutKey,
    required this.skillKey,
    required this.educationKey,
    required this.workKey,
    required this.experienceKey,
    required this.contactKey,
    required this.showskill,
    required this.showeducation,
    required this.showwork,
    required this.showexperience,
  });

  void _scrollToSection(GlobalKey key) {
    final context = key.currentContext;
    if (context != null) {
      Scrollable.ensureVisible(
        context,
        duration: Duration(milliseconds: 500),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    bool hasgithuburl = githubUrl != null && githubUrl!.isNotEmpty;
    bool haslinkednurl = linkedinUrl != null && linkedinUrl!.isNotEmpty;
    bool showPreviewSocialPlaceholders =
        showTemplatePlaceholders && !hasgithuburl && !haslinkednurl;
    bool showGithubIcon = hasgithuburl || showPreviewSocialPlaceholders;
    bool showLinkedinIcon = haslinkednurl || showPreviewSocialPlaceholders;
    bool showicons = showGithubIcon || showLinkedinIcon;

    return Container(
      child: size.width >= 1028
          ? Column(
              children: [
                Padding(
                  padding: EdgeInsets.only(top: size.height * 0.04),
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(30),
                        topRight: Radius.circular(30),
                      ),
                      color: Color(0xff7c2824),
                    ),
                    width: double.infinity,
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              child: Padding(
                                padding: EdgeInsets.only(
                                  top: size.height * 0.04,
                                ),
                                child: Column(
                                  children: [
                                    Padding(
                                      padding: EdgeInsets.only(
                                        bottom: size.height * 0.02,
                                      ),
                                      child: Row(
                                        children: [
                                          Text(
                                            "Quick Link's :",
                                            style: TextStyle(
                                              fontFamily: 'Montserrat',
                                              fontWeight: FontWeight.bold,
                                              decoration:
                                                  TextDecoration.underline,
                                              decorationColor: Color(
                                                0xffFDEDCD,
                                              ),
                                              color: Color(0xffFDEDCD),
                                              fontSize: 18,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        TextButton(
                                          onPressed: () =>
                                              _scrollToSection(homeKey),
                                          style: TextButton.styleFrom(
                                            padding: EdgeInsets.zero,
                                            minimumSize: Size(0, 0),
                                            tapTargetSize: MaterialTapTargetSize
                                                .shrinkWrap,
                                          ),
                                          child: Text(
                                            '• Home',
                                            style: TextStyle(
                                              fontFamily: 'Montserrat',
                                              color: Colors.white,
                                              fontSize: 14,
                                            ),
                                          ),
                                        ),
                                        TextButton(
                                          onPressed: () =>
                                              _scrollToSection(aboutKey),
                                          style: TextButton.styleFrom(
                                            padding: EdgeInsets.zero,
                                            minimumSize: Size(0, 0),
                                            tapTargetSize: MaterialTapTargetSize
                                                .shrinkWrap,
                                          ),
                                          child: Text(
                                            '• About',
                                            style: TextStyle(
                                              fontFamily: 'Montserrat',
                                              color: Colors.white,
                                              fontSize: 14,
                                            ),
                                          ),
                                        ),
                                        if (showskill)
                                          TextButton(
                                            onPressed: () =>
                                                _scrollToSection(skillKey),
                                            style: TextButton.styleFrom(
                                              padding: EdgeInsets.zero,
                                              minimumSize: Size(0, 0),
                                              tapTargetSize:
                                                  MaterialTapTargetSize
                                                      .shrinkWrap,
                                            ),
                                            child: Text(
                                              '• Skills',
                                              style: TextStyle(
                                                fontFamily: 'Montserrat',
                                                color: Colors.white,
                                                fontSize: 14,
                                              ),
                                            ),
                                          ),
                                        if (showeducation)
                                          TextButton(
                                            onPressed: () =>
                                                _scrollToSection(educationKey),
                                            style: TextButton.styleFrom(
                                              padding: EdgeInsets.zero,
                                              minimumSize: Size(0, 0),
                                              tapTargetSize:
                                                  MaterialTapTargetSize
                                                      .shrinkWrap,
                                            ),
                                            child: Text(
                                              '• Education',
                                              style: TextStyle(
                                                fontFamily: 'Montserrat',
                                                color: Colors.white,
                                                fontSize: 14,
                                              ),
                                            ),
                                          ),
                                        if (showwork)
                                          TextButton(
                                            onPressed: () =>
                                                _scrollToSection(workKey),
                                            style: TextButton.styleFrom(
                                              padding: EdgeInsets.zero,
                                              minimumSize: Size(0, 0),
                                              tapTargetSize:
                                                  MaterialTapTargetSize
                                                      .shrinkWrap,
                                            ),
                                            child: Text(
                                              '• Work',
                                              style: TextStyle(
                                                fontFamily: 'Montserrat',
                                                color: Colors.white,
                                                fontSize: 14,
                                              ),
                                            ),
                                          ),
                                        if (showexperience)
                                          TextButton(
                                            onPressed: () =>
                                                _scrollToSection(experienceKey),
                                            style: TextButton.styleFrom(
                                              padding: EdgeInsets.zero,
                                              minimumSize: Size(0, 0),
                                              tapTargetSize:
                                                  MaterialTapTargetSize
                                                      .shrinkWrap,
                                            ),
                                            child: Text(
                                              '• Experience',
                                              style: TextStyle(
                                                fontFamily: 'Montserrat',
                                                color: Colors.white,
                                                fontSize: 14,
                                              ),
                                            ),
                                          ),
                                        TextButton(
                                          onPressed: () =>
                                              _scrollToSection(contactKey),
                                          style: TextButton.styleFrom(
                                            padding: EdgeInsets.zero,
                                            minimumSize: Size(0, 0),
                                            tapTargetSize: MaterialTapTargetSize
                                                .shrinkWrap,
                                          ),
                                          child: Text(
                                            '• Contact',
                                            style: TextStyle(
                                              fontFamily: 'Montserrat',
                                              color: Colors.white,
                                              fontSize: 14,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.only(top: size.height * 0.04),
                              child: SizedBox(
                                width: 350,
                                child: Column(
                                  children: [
                                    Row(
                                      children: [
                                        Text(
                                          '$name Potfolio :',
                                          style: TextStyle(
                                            fontFamily: 'Montserrat',
                                            fontWeight: FontWeight.bold,
                                            decoration:
                                                TextDecoration.underline,
                                            decorationColor: Color(0xffFDEDCD),
                                            color: Color(0xffFDEDCD),
                                            fontSize: 18,
                                          ),
                                        ),
                                      ],
                                    ),
                                    Row(
                                      children: [
                                        Expanded(
                                          child: Padding(
                                            padding: EdgeInsets.only(
                                              top: size.height * 0.02,
                                            ),
                                            child: Text(
                                              "Thank you for taking the time to explore my portfolio. I truly appreciate your visit and would love to stay connected. Feel free to reach out or follow me on my social channels, where I share more of my work, ideas, and updates.",
                                              style: TextStyle(
                                                fontFamily: 'Montserrat',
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
                            ),
                            SizedBox(
                              width: 320,
                              child: Padding(
                                padding: EdgeInsets.only(
                                  top: size.height * 0.04,
                                ),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Padding(
                                      padding: EdgeInsets.only(),
                                      child: Row(
                                        children: [
                                          Text(
                                            'Contact Info :',
                                            style: TextStyle(
                                              fontFamily: 'Montserrat',
                                              fontWeight: FontWeight.bold,
                                              decoration:
                                                  TextDecoration.underline,
                                              decorationColor: Color(
                                                0xffFDEDCD,
                                              ),
                                              color: Color(0xffFDEDCD),
                                              fontSize: 18,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    Padding(
                                      padding: EdgeInsets.only(
                                        top: size.height * 0.02,
                                      ),
                                      child: Row(
                                        children: [
                                          Icon(
                                            Icons.email_outlined,
                                            size: 18,
                                            color: Color(0xffFDEDCD),
                                          ),
                                          SizedBox(width: 8),
                                          Expanded(
                                            child: Text(
                                              email,
                                              style: TextStyle(
                                                color: Colors.white,
                                                fontFamily: 'Montserrat',
                                                fontSize: 14,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    Padding(
                                      padding: EdgeInsets.only(
                                        top: size.height * 0.01,
                                      ),
                                      child: Row(
                                        children: [
                                          Icon(
                                            Icons.place_outlined,
                                            size: 18,
                                            color: Color(0xffFDEDCD),
                                          ),
                                          SizedBox(width: 8),
                                          Expanded(
                                            child: Text(
                                              location,
                                              style: TextStyle(
                                                color: Colors.white,
                                                fontFamily: 'Montserrat',
                                                fontSize: 14,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    Padding(
                                      padding: EdgeInsets.only(
                                        top: size.height * 0.01,
                                      ),
                                      child: Row(
                                        children: [
                                          Icon(
                                            Icons.phone,
                                            size: 18,
                                            color: Color(0xffFDEDCD),
                                          ),
                                          SizedBox(width: 8),
                                          Expanded(
                                            child: Text(
                                              phone,
                                              style: TextStyle(
                                                fontFamily: 'Montserrat',
                                                color: Colors.white,
                                                fontSize: 14,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    Padding(
                                      padding: EdgeInsets.only(
                                        top: size.height * 0.02,
                                      ),
                                      child: Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          if (showGithubIcon)
                                            Container(
                                              decoration: BoxDecoration(
                                                borderRadius:
                                                    BorderRadius.circular(30),
                                                border: Border.all(
                                                  color: Color(0xffFDEDCD),
                                                  width: 1,
                                                ),
                                              ),
                                              child: InkWell(
                                                onTap: hasgithuburl
                                                    ? () {
                                                        launchUrl(
                                                          Uri.parse(githubUrl!),
                                                        );
                                                      }
                                                    : null,
                                                child: CircleAvatar(
                                                  radius: 15,
                                                  backgroundColor: Color(
                                                    0xff7c2824,
                                                  ),
                                                  child: Image.asset(
                                                    'assets/images/github.png',
                                                    height: 25,
                                                    width: 25,
                                                  ),
                                                ),
                                              ),
                                            ),
                                          if (showicons)
                                            SizedBox(width: size.width * 0.02),
                                          if (showLinkedinIcon)
                                            Container(
                                              decoration: BoxDecoration(
                                                borderRadius:
                                                    BorderRadius.circular(30),
                                                border: Border.all(
                                                  color: Color(0xffFDEDCD),
                                                  width: 1,
                                                ),
                                              ),
                                              child: InkWell(
                                                onTap: haslinkednurl
                                                    ? () {
                                                        launchUrl(
                                                          Uri.parse(
                                                            linkedinUrl!,
                                                          ),
                                                        );
                                                      }
                                                    : null,
                                                child: CircleAvatar(
                                                  radius: 15,
                                                  backgroundColor: Color(
                                                    0xff7c2824,
                                                  ),
                                                  child: Image.asset(
                                                    'assets/images/linke.png',
                                                    height: 200,
                                                    width: 200,
                                                  ),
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
                        Divider(thickness: 2, color: Color(0xffFDEDCD)),
                        Padding(
                          padding: EdgeInsets.only(
                            bottom: size.height * 0.04,
                            top: size.height * 0.01,
                          ),
                          child: Container(
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  'Designed by M.Kabeer & Fiza Noor',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontFamily: 'Montserrat',
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            )
          : Column(
              children: [
                Padding(
                  padding: EdgeInsets.only(top: size.height * 0.04),
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(30),
                        topRight: Radius.circular(30),
                      ),
                      color: Color(0xff7c2824),
                    ),
                    width: double.infinity,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: EdgeInsets.only(
                            left: size.width * 0.08,
                            top: size.height * 0.04,
                          ),
                          child: Row(
                            children: [
                              Text(
                                "Quick Link's :",
                                style: TextStyle(
                                  fontFamily: 'Montserrat',
                                  fontWeight: FontWeight.bold,
                                  decoration: TextDecoration.underline,
                                  decorationColor: Color(0xffFDEDCD),
                                  color: Color(0xffFDEDCD),
                                  fontSize: 16,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Padding(
                          padding: EdgeInsets.only(
                            left: size.width * 0.08,
                            top: size.height * 0.02,
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              TextButton(
                                onPressed: () => _scrollToSection(homeKey),
                                style: TextButton.styleFrom(
                                  padding: EdgeInsets.zero,
                                  minimumSize: Size(0, 0),
                                  tapTargetSize:
                                      MaterialTapTargetSize.shrinkWrap,
                                ),
                                child: Text(
                                  '• Home',
                                  style: TextStyle(
                                    fontFamily: 'Montserrat',
                                    color: Colors.white,
                                    fontSize: 13,
                                  ),
                                ),
                              ),
                              TextButton(
                                onPressed: () => _scrollToSection(aboutKey),
                                style: TextButton.styleFrom(
                                  padding: EdgeInsets.zero,
                                  minimumSize: Size(0, 0),
                                  tapTargetSize:
                                      MaterialTapTargetSize.shrinkWrap,
                                ),
                                child: Text(
                                  '• About',
                                  style: TextStyle(
                                    fontFamily: 'Montserrat',
                                    color: Colors.white,
                                    fontSize: 13,
                                  ),
                                ),
                              ),
                              if (showskill)
                                TextButton(
                                  onPressed: () => _scrollToSection(skillKey),
                                  style: TextButton.styleFrom(
                                    padding: EdgeInsets.zero,
                                    minimumSize: Size(0, 0),
                                    tapTargetSize:
                                        MaterialTapTargetSize.shrinkWrap,
                                  ),
                                  child: Text(
                                    '• Skills',
                                    style: TextStyle(
                                      fontFamily: 'Montserrat',
                                      color: Colors.white,
                                      fontSize: 13,
                                    ),
                                  ),
                                ),
                              if (showeducation)
                                TextButton(
                                  onPressed: () =>
                                      _scrollToSection(educationKey),
                                  style: TextButton.styleFrom(
                                    padding: EdgeInsets.zero,
                                    minimumSize: Size(0, 0),
                                    tapTargetSize:
                                        MaterialTapTargetSize.shrinkWrap,
                                  ),
                                  child: Text(
                                    '• Education',
                                    style: TextStyle(
                                      fontFamily: 'Montserrat',
                                      color: Colors.white,
                                      fontSize: 13,
                                    ),
                                  ),
                                ),
                              if (showwork)
                                TextButton(
                                  onPressed: () => _scrollToSection(workKey),
                                  style: TextButton.styleFrom(
                                    padding: EdgeInsets.zero,
                                    minimumSize: Size(0, 0),
                                    tapTargetSize:
                                        MaterialTapTargetSize.shrinkWrap,
                                  ),
                                  child: Text(
                                    '• Work',
                                    style: TextStyle(
                                      fontFamily: 'Montserrat',
                                      color: Colors.white,
                                      fontSize: 13,
                                    ),
                                  ),
                                ),
                              if (showexperience)
                                TextButton(
                                  onPressed: () =>
                                      _scrollToSection(experienceKey),
                                  style: TextButton.styleFrom(
                                    padding: EdgeInsets.zero,
                                    minimumSize: Size(0, 0),
                                    tapTargetSize:
                                        MaterialTapTargetSize.shrinkWrap,
                                  ),
                                  child: Text(
                                    '• Experience',
                                    style: TextStyle(
                                      fontFamily: 'Montserrat',
                                      color: Colors.white,
                                      fontSize: 13,
                                    ),
                                  ),
                                ),
                              TextButton(
                                onPressed: () => _scrollToSection(contactKey),
                                style: TextButton.styleFrom(
                                  padding: EdgeInsets.zero,
                                  minimumSize: Size(0, 0),
                                  tapTargetSize:
                                      MaterialTapTargetSize.shrinkWrap,
                                ),
                                child: Text(
                                  '• Contact',
                                  style: TextStyle(
                                    fontFamily: 'Montserrat',
                                    color: Colors.white,
                                    fontSize: 13,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Padding(
                          padding: EdgeInsets.only(
                            left: size.width * 0.08,
                            top: size.height * 0.04,
                          ),
                          child: SizedBox(
                            width: 350,
                            child: Column(
                              children: [
                                Row(
                                  children: [
                                    Text(
                                      '$name Potfolio :',
                                      style: TextStyle(
                                        fontFamily: 'Montserrat',
                                        fontWeight: FontWeight.bold,
                                        decoration: TextDecoration.underline,
                                        decorationColor: Color(0xffFDEDCD),
                                        color: Color(0xffFDEDCD),
                                        fontSize: 16,
                                      ),
                                    ),
                                  ],
                                ),
                                Row(
                                  children: [
                                    Expanded(
                                      child: Padding(
                                        padding: EdgeInsets.only(
                                          left: size.width * 0.00,
                                          right: size.width * 0.07,
                                          top: size.height * 0.02,
                                        ),
                                        child: Text(
                                          "Thank you for taking the time to explore my portfolio. I truly appreciate your visit and would love to stay connected. Feel free to reach out or follow me on my social channels, where I share more of my work, ideas, and updates.",
                                          style: TextStyle(
                                            fontFamily: 'Montserrat',
                                            fontSize: 13,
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
                        ),
                        Container(
                          child: Padding(
                            padding: EdgeInsets.only(
                              left: size.width * 0.05,
                              top: size.height * 0.02,
                              right: size.width * 0.08,
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Padding(
                                  padding: EdgeInsets.only(
                                    left: size.width * 0.03,
                                    right: size.width * 0.03,
                                  ),
                                  child: Row(
                                    children: [
                                      Text(
                                        'Contact Info :',
                                        style: TextStyle(
                                          fontFamily: 'Montserrat',
                                          fontWeight: FontWeight.bold,
                                          decoration: TextDecoration.underline,
                                          decorationColor: Color(0xffFDEDCD),
                                          color: Color(0xffFDEDCD),
                                          fontSize: 16,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                Padding(
                                  padding: EdgeInsets.only(
                                    left: size.width * 0.03,
                                    right: size.width * 0.03,
                                    top: size.height * 0.02,
                                  ),
                                  child: Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Icon(
                                        Icons.email_outlined,
                                        size: 18,
                                        color: Color(0xffFDEDCD),
                                      ),
                                      SizedBox(width: 8),
                                      Expanded(
                                        child: Text(
                                          email,
                                          style: TextStyle(
                                            fontFamily: 'Montserrat',
                                            color: Colors.white,
                                            fontSize: 13,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                Padding(
                                  padding: EdgeInsets.only(
                                    left: size.width * 0.03,
                                    right: size.width * 0.03,
                                    top: size.height * 0.01,
                                  ),
                                  child: Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Icon(
                                        Icons.place_outlined,
                                        size: 18,
                                        color: Color(0xffFDEDCD),
                                      ),
                                      SizedBox(width: 8),
                                      Expanded(
                                        child: Text(
                                          location,
                                          style: TextStyle(
                                            fontFamily: 'Montserrat',
                                            color: Colors.white,
                                            fontSize: 13,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                Padding(
                                  padding: EdgeInsets.only(
                                    left: size.width * 0.03,
                                    right: size.width * 0.03,
                                    top: size.height * 0.01,
                                  ),
                                  child: Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Icon(
                                        Icons.phone,
                                        size: 18,
                                        color: Color(0xffFDEDCD),
                                      ),
                                      SizedBox(width: 8),
                                      Expanded(
                                        child: Text(
                                          phone,
                                          style: TextStyle(
                                            fontFamily: 'Montserrat',
                                            color: Colors.white,
                                            fontSize: 13,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                Padding(
                                  padding: EdgeInsets.only(
                                    top: size.height * 0.02,
                                    left: size.width * 0.08,
                                    bottom: size.height * 0.02,
                                  ),
                                  child: Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      if (showGithubIcon)
                                        Container(
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(
                                              30,
                                            ),
                                            border: Border.all(
                                              color: Color(0xffFDEDCD),
                                              width: 1,
                                            ),
                                          ),
                                          child: InkWell(
                                            onTap: hasgithuburl
                                                ? () {
                                                    launchUrl(
                                                      Uri.parse(githubUrl!),
                                                    );
                                                  }
                                                : null,
                                            child: CircleAvatar(
                                              radius: 20,
                                              backgroundColor: Color(
                                                0xff7c2824,
                                              ),
                                              child: Image.asset(
                                                'assets/images/github.png',
                                                height: 28,
                                                width: 28,
                                              ),
                                            ),
                                          ),
                                        ),
                                      if (showicons)
                                        SizedBox(width: size.width * 0.04),
                                      if (showLinkedinIcon)
                                        Container(
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(
                                              30,
                                            ),
                                            border: Border.all(
                                              color: Color(0xffFDEDCD),
                                              width: 1,
                                            ),
                                          ),
                                          child: InkWell(
                                            onTap: haslinkednurl
                                                ? () {
                                                    launchUrl(
                                                      Uri.parse(linkedinUrl!),
                                                    );
                                                  }
                                                : null,
                                            child: CircleAvatar(
                                              radius: 20,
                                              backgroundColor: Color(
                                                0xff7c2824,
                                              ),
                                              child: Image.asset(
                                                'assets/images/linke.png',
                                                height: 30,
                                                width: 30,
                                              ),
                                            ),
                                          ),
                                        ),
                                    ],
                                  ),
                                ),
                                Divider(thickness: 2, color: Color(0xffFDEDCD)),
                                Padding(
                                  padding: EdgeInsets.only(
                                    bottom: size.height * 0.04,
                                    top: size.height * 0.01,
                                  ),
                                  child: Container(
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Text(
                                          'Designed by M.Kabeer & Fiza Noor',
                                          style: TextStyle(
                                            color: Colors.white,
                                            fontFamily: 'Montserrat',
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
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
}
