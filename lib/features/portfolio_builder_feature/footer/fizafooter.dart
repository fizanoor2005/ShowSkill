import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class FizaFooter extends StatelessWidget {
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

  const FizaFooter({super.key, 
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
      child: size.width >= 768
          ? Container(
              color: Color(0xFF344C36),
              child: Padding(
                padding: EdgeInsets.only(top: 20, bottom: 20),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: EdgeInsets.only(
                            left: size.width * 0.05,
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              TextButton(
                                onPressed: () {},
                                child: Text(
                                  "Quick Links",
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: Color(0xFFFAAD1A),
                                    fontFamily: "font",
                                    fontSize: 20,
                                  ),
                                ),
                              ),
                              TextButton(
                                onPressed: () {
                                  Scrollable.ensureVisible(
                                    homeKey.currentContext!,
                                    duration: Duration(milliseconds: 600),
                                    curve: Curves.easeInOut,
                                  );
                                },
                                child: Text(
                                  "Home",
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                    fontFamily: "font1",
                                    fontSize: 20,
                                  ),
                                ),
                              ),
                              TextButton(
                                onPressed: () {
                                  Scrollable.ensureVisible(
                                    aboutKey.currentContext!,
                                    duration: Duration(milliseconds: 600),
                                    curve: Curves.easeInOut,
                                  );
                                },
                                child: Text(
                                  "About",
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                    fontFamily: "font1",
                                    fontSize: 20,
                                  ),
                                ),
                              ),
                              if(showskill)
                              TextButton(
                                onPressed: () {
                                  Scrollable.ensureVisible(
                                    skillKey.currentContext!,
                                    duration: Duration(milliseconds: 600),
                                    curve: Curves.easeInOut,
                                  );
                                },
                                child: Text(
                                  "Skills",
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                    fontFamily: "font1",
                                    fontSize: 20,
                                  ),
                                ),
                              ),
                              if(showeducation)
                              TextButton(
                                onPressed: () {
                                  Scrollable.ensureVisible(
                                    educationKey.currentContext!,
                                    duration: Duration(milliseconds: 600),
                                    curve: Curves.easeInOut,
                                  );
                                },
                                child: Text(
                                  "Education",
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                    fontFamily: "font1",
                                    fontSize: 20,
                                  ),
                                ),
                              ),
                              if(showwork)
                              TextButton(
                                onPressed: () {
                                  Scrollable.ensureVisible(
                                    workKey.currentContext!,
                                    duration: Duration(milliseconds: 600),
                                    curve: Curves.easeInOut,
                                  );
                                },
                                child: Text(
                                  "Work",
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                    fontFamily: "font1",
                                    fontSize: 20,
                                  ),
                                ),
                              ),
                              if(showexperience)
                              TextButton(
                                onPressed: () {
                                  Scrollable.ensureVisible(
                                    experienceKey.currentContext!,
                                    duration: Duration(milliseconds: 600),
                                    curve: Curves.easeInOut,
                                  );
                                },
                                child: Text(
                                  "Experience",
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                    fontFamily: "font1",
                                    fontSize: 20,
                                  ),
                                ),
                              ),
                              TextButton(
                                onPressed: () {
                                  Scrollable.ensureVisible(
                                    contactKey.currentContext!,
                                    duration: Duration(milliseconds: 600),
                                    curve: Curves.easeInOut,
                                  );
                                },
                                child: Text(
                                  "Contact",
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                    fontFamily: "font1",
                                    fontSize: 20,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Expanded(
                          child: Padding(
                            padding: EdgeInsets.only(
                            ),
                            child: Column(
                              children: [
                                SizedBox(
                                  width: size.width*0.40,
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.start,
                    
                                    children: [
                                      Text(
                                        "$name's Portfolio",
                                        style: TextStyle(
                                          color: Color(0xFFFAAD1A),
                                          fontFamily: "font",
                                          fontSize: 20,
                                        ),
                                      ),
                                      Text(
                                        "Thank you for visiting my portfolio! I truly appreciate your time and interest in my work. If you'd like to collaborate, share feedback, or discuss an opportunity, feel free to reach out — I'd love to connect with you!",
                                        style: TextStyle(
                                          fontSize: size.width >= 844 ? 20 : 14,
                                          color: Colors.white,
                                          fontFamily: "font1",
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        Padding(
                          padding: EdgeInsets.only(right: size.width * 0.05),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Contact Info",
                                style: TextStyle(
                                  fontSize: 20,
                                  color: Color(0xFFFAAD1A),
                                  fontFamily: "font",
                                ),
                              ),
                              Row(
                                children: [
                                  Icon(Icons.call, color: Color(0xFFFAAD1A)),
                                  Text(
                                    " $phone",
                                    style: TextStyle(
                                      fontSize: 20,
                                      fontFamily: "font1",
                                      color: Colors.white,
                                    ),
                                  ),
                                ],
                              ),
                              Row(
                                children: [
                                  Icon(Icons.mail, color: Color(0xFFFAAD1A)),
                                  Text(
                                    " $email",
                                    style: TextStyle(
                                      fontSize: 20,
                                      fontFamily: "font1",
                                      color: Colors.white,
                                    ),
                                  ),
                                ],
                              ),
                              Row(
                                children: [
                                  Icon(Icons.location_on, color: Color(0xFFFAAD1A)),
                                  Text(
                                    " $location",
                                    style: TextStyle(
                                      fontSize: 20,
                                      fontFamily: "font1",
                                      color: Colors.white,
                                    ),
                                  ),
                                ],
                              ),
                              if(showicons)
                              Padding(
                                padding: EdgeInsets.only(top: 15),
                                child: Row(
                                  children: [
                                    if(showGithubIcon)
                                    InkWell(
                                      onTap: hasgithuburl
                                          ? () {
                                              launchUrl(Uri.parse(githubUrl!));
                                            }
                                          : null,
                                      child: Container(
                                        height: 50,
                                        width: 50,
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(50),
                                          border: Border.all(color: Color(0xFFFAAD1A)),
                                        ),
                                        child: Image.asset("assets/images/github.png"),
                                      ),
                                    ),
                                    if(showGithubIcon && showLinkedinIcon)
                                    SizedBox(width: 20),
                                    if(showLinkedinIcon)
                                    InkWell(
                                      onTap: haslinkednurl
                                          ? () {
                                              launchUrl(
                                                Uri.parse(linkedinUrl!),
                                              );
                                            }
                                          : null,
                                      child: Container(
                                        height: 50,
                                        width: 50,
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(50),
                                          border: Border.all(color: Color(0xFFFAAD1A)),
                                        ),
                                        child: Image.asset("assets/images/linkedn1.png"),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                            
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: size.height*0.02,),
                     Divider(thickness: 2, color: Colors.white),

            //  Divider(thickness: 2,color: Colors.white,),
            Container(
              height: 80,
              width: double.infinity,
              color: Color(0xFF344C36),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  InkWell(
                    onTap: showTemplatePlaceholders ? null : () {
                      launchUrl(
                        Uri.parse("https://www.linkedin.com/in/fizanoor/"),
                      );
                    },
                    child: Row(
                      children: [
                        Text(
                          "Designed By Fiza Noor ",
                          style: TextStyle(
                            color: Color(0xFFFAAD1A),
                            fontSize: 16,
                            fontFamily: "font",
                          ),
                        ),
                        Icon(Icons.favorite, color: Colors.red),
                      ],
                    ),
                  ),
                  //  SizedBox(height: size.height*0.05,),
                ],
              ),
            ),
         
                  ],
                ),
              ),
            )
          : Container(
              color: Color(0xFF344C36),
              child: Padding(
                padding: EdgeInsets.only(
                  top: size.height * 0.05,
                  left: size.width * 0.05,
                  right: size.width * 0.05,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: EdgeInsets.only(bottom: size.height * 0.02),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          TextButton(
                            onPressed: () {},
                            child: Text(
                              "Quick Links",
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Color(0xFFFAAD1A),
                                fontFamily: "font",
                                fontSize: 20,
                              ),
                            ),
                          ),
                          TextButton(
                            onPressed: () {
                              Scrollable.ensureVisible(
                                homeKey.currentContext!,
                                duration: Duration(milliseconds: 600),
                                curve: Curves.easeInOut,
                              );
                            },
                            child: Text(
                              "Home",
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                                fontFamily: "font1",
                                fontSize: 20,
                              ),
                            ),
                          ),
                          TextButton(
                            onPressed: () {
                              Scrollable.ensureVisible(
                                aboutKey.currentContext!,
                                duration: Duration(milliseconds: 600),
                                curve: Curves.easeInOut,
                              );
                            },
                            child: Text(
                              "About",
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                                fontFamily: "font1",
                                fontSize: 20,
                              ),
                            ),
                          ),
                          if(showskill)
                          TextButton(
                            onPressed: () {
                              Scrollable.ensureVisible(
                                skillKey.currentContext!,
                                duration: Duration(milliseconds: 600),
                                curve: Curves.easeInOut,
                              );
                            },
                            child: Text(
                              "Skills",
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                                fontFamily: "font1",
                                fontSize: 20,
                              ),
                            ),
                          ),
                          if(showeducation)
                          TextButton(
                            onPressed: () {
                              Scrollable.ensureVisible(
                                educationKey.currentContext!,
                                duration: Duration(milliseconds: 600),
                                curve: Curves.easeInOut,
                              );
                            },
                            child: Text(
                              "Education",
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                                fontFamily: "font1",
                                fontSize: 20,
                              ),
                            ),
                          ),
                          if(showwork)
                          TextButton(
                            onPressed: () {
                              Scrollable.ensureVisible(
                                workKey.currentContext!,
                                duration: Duration(milliseconds: 600),
                                curve: Curves.easeInOut,
                              );
                            },
                            child: Text(
                              "Work",
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                                fontFamily: "font1",
                                fontSize: 20,
                              ),
                            ),
                          ),
                          if(showexperience)
                          TextButton(
                            onPressed: () {
                              Scrollable.ensureVisible(
                                experienceKey.currentContext!,
                                duration: Duration(milliseconds: 600),
                                curve: Curves.easeInOut,
                              );
                            },
                            child: Text(
                              "Experience",
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                                fontFamily: "font1",
                                fontSize: 20,
                              ),
                            ),
                          ),
                          TextButton(
                            onPressed: () {
                              Scrollable.ensureVisible(
                                contactKey.currentContext!,
                                duration: Duration(milliseconds: 600),
                                curve: Curves.easeInOut,
                              );
                            },
                            child: Text(
                              "Contact",
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                                fontFamily: "font1",
                                fontSize: 20,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.only(
                        left: size.width * 0.03,
                        right: size.width * 0.05,
                        bottom: size.height * 0.02,
                      ),
                      child: Column(
                        children: [
                          Container(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "$name's Portfolio",
                                  style: TextStyle(
                                    color: Color(0xFFFAAD1A),
                                    fontFamily: "font",
                                    fontSize: 30,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Text(
                                  "Thank you for visiting my portfolio! I truly appreciate your time and interest in my work. If you'd like to collaborate, share feedback, or discuss an opportunity, feel free to reach out — I'd love to connect with you!",
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontFamily: "font1",
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.only(
                        left: size.width * 0.03,
                        right: size.width * 0.05,
                        bottom: size.height * 0.02,
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Contact Info",
                            style: TextStyle(
                              fontSize: 20,
                              fontFamily: "font",
                              fontWeight: FontWeight.bold,
                              color: Color(0xFFFAAD1A),
                            ),
                          ),
                          Row(
                            children: [
                              Icon(Icons.call, color: Color(0xFFFAAD1A), size: 20),
                              Text(
                                " $phone",
                                style: TextStyle(
                                  fontSize: 14,
                                  fontFamily: "font1",
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),
                            ],
                          ),
                          Row(
                            children: [
                              Icon(Icons.mail, color: Color(0xFFFAAD1A), size: 20),
                              Text(
                                " $email",
                                style: TextStyle(
                                  fontSize: 14,
                                  fontFamily: "font1",
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),
                            ],
                          ),
                          Row(
                            children: [
                              Icon(Icons.location_on, color: Color(0xFFFAAD1A), size: 20),
                              Text(
                                " $location",
                                style: TextStyle(
                                  fontSize: 14,
                                  fontFamily: "font1",
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),
                            ],
                          ),
                          if(showicons)
                          Padding(
                            padding: EdgeInsets.only(top: 8.0),
                            child: Row(
                              children: [
                                  if(showGithubIcon)
                                  InkWell(
                                    onTap: hasgithuburl
                                        ? () {
                                            launchUrl(Uri.parse(githubUrl!));
                                          }
                                        : null,
                                    child: Container(
                                    height: 50,
                                    width: 50,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(50),
                                      border: Border.all(color: Color(0xFFFAAD1A)),
                                    ),
                                    child: Image.asset("assets/images/github.png"),
                                  ),
                                ),
                                  if(showGithubIcon && showLinkedinIcon)
                                  SizedBox(width: 20),
                                  if(showLinkedinIcon)
                                  InkWell(
                                    onTap: haslinkednurl
                                        ? () {
                                            launchUrl(
                                              Uri.parse(linkedinUrl!),
                                            );
                                          }
                                        : null,
                                    child: Container(
                                    height: 50,
                                    width: 50,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(50),
                                      border: Border.all(color: Color(0xFFFAAD1A)),
                                    ),
                                    child: Image.asset("assets/images/linkedn1.png"),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: size.height * 0.02),
                     Divider(thickness: 2, color: Colors.white),

            //  Divider(thickness: 2,color: Colors.white,),
            Container(
              height: 80,
              width: double.infinity,
              color: Color(0xFF344C36),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  InkWell(
                    onTap: showTemplatePlaceholders ? null : () {
                      launchUrl(
                        Uri.parse("https://www.linkedin.com/in/fizanoor/"),
                      );
                    },
                    child: Row(
                      children: [
                        Text(
                          "Designed By Fiza Noor ",
                          style: TextStyle(
                            color: Color(0xFFFAAD1A),
                            fontSize: 16,
                            fontFamily: "font",
                          ),
                        ),
                        Icon(Icons.favorite, color: Colors.red),
                      ],
                    ),
                  ),
                  //  SizedBox(height: size.height*0.05,),
                ],
              ),
            ),
         
                  ],
                ),
              ),
            ),
    );
  }
}
