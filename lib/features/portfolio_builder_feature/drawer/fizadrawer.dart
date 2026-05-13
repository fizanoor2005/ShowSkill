import 'package:flutter/material.dart';

class FizaDrawer extends StatelessWidget {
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

  const FizaDrawer({super.key, 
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
    return Drawer(
      child: Container(
        color: Color(0xFF344C36),
        child: ListView(
          children: [
            SizedBox(height: kToolbarHeight),
            ListTile(
              title: Text(
                "Home",
                style: TextStyle(fontSize: 15, color: Colors.white),
              ),
              onTap: () {
                Navigator.of(context).pop();
                Scrollable.ensureVisible(
                  homeKey.currentContext!,
                  duration: Duration(milliseconds: 600),
                  curve: Curves.easeInOut,
                );
              },
              splashColor: Color(0xFFFAAD1A),
            ),
            Divider(color: Color(0xFFFAAD1A)),

            ListTile(
              title: Text(
                "About",
                style: TextStyle(fontSize: 15, color: Colors.white),
              ),
              onTap: () {
                Navigator.of(context).pop();
                Scrollable.ensureVisible(
                  aboutKey.currentContext!,
                  duration: Duration(milliseconds: 600),
                  curve: Curves.easeInOut,
                );
              },
              splashColor: Color(0xFFFAAD1A),
            ),
            Divider(color: Color(0xFFFAAD1A)),

            if(showskill) ...[
              ListTile(
                title: Text(
                  "Skills",
                  style: TextStyle(fontSize: 15, color: Colors.white),
                ),
                onTap: () {
                  Navigator.of(context).pop();
                  Scrollable.ensureVisible(
                    skillKey.currentContext!,
                    duration: Duration(milliseconds: 600),
                    curve: Curves.easeInOut,
                  );
                },
                splashColor: Color(0xFFFAAD1A),
              ),
              Divider(color: Color(0xFFFAAD1A)),
            ],

            if(showeducation) ...[
              ListTile(
                title: Text(
                  "Education",
                  style: TextStyle(fontSize: 15, color: Colors.white),
                ),
                onTap: () {
                  Navigator.of(context).pop();
                  Scrollable.ensureVisible(
                    educationKey.currentContext!,
                    duration: Duration(milliseconds: 600),
                    curve: Curves.easeInOut,
                  );
                },
                splashColor: Color(0xFFFAAD1A),
              ),
              Divider(color: Color(0xFFFAAD1A)),
            ],

            if(showwork) ...[
              ListTile(
                title: Text(
                  "Work",
                  style: TextStyle(fontSize: 15, color: Colors.white),
                ),
                onTap: () {
                  Navigator.of(context).pop();
                  Scrollable.ensureVisible(
                    workKey.currentContext!,
                    duration: Duration(milliseconds: 600),
                    curve: Curves.easeInOut,
                  );
                },
                splashColor: Color(0xFFFAAD1A),
              ),
              Divider(color: Color(0xFFFAAD1A)),
            ],

            if(showexperience) ...[
              ListTile(
                title: Text(
                  "Experience",
                  style: TextStyle(fontSize: 15, color: Colors.white),
                ),
                onTap: () {
                  Navigator.of(context).pop();
                  Scrollable.ensureVisible(
                    experienceKey.currentContext!,
                    duration: Duration(milliseconds: 600),
                    curve: Curves.easeInOut,
                  );
                },
                splashColor: Color(0xFFFAAD1A),
              ),
              Divider(color: Color(0xFFFAAD1A)),
            ],

            ListTile(
              title: Text(
                "Contact",
                style: TextStyle(fontSize: 15, color: Colors.white),
              ),
              onTap: () {
                Navigator.of(context).pop();
                Scrollable.ensureVisible(
                  contactKey.currentContext!,
                  duration: Duration(milliseconds: 600),
                  curve: Curves.easeInOut,
                );
              },
              splashColor: Color(0xFFFAAD1A),
            ),
          ],
        ),
      ),
    );
  }
}
