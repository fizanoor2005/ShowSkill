import 'package:flutter/material.dart';

class KabeerDrawer extends StatelessWidget {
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

  const KabeerDrawer({super.key, 
    required this.homeKey,
    required this.aboutKey,
    required this.skillKey,
    required this.educationKey,
    required this.workKey,
    required this.experienceKey,
    required this.contactKey,

    required this.showskill,
    required this.showeducation,
    required this.showexperience,
    required this.showwork,
  });

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Container(
        color: Color(0xffFDEDCD),
        child: ListView(
          children: [
            ListTile(
              title: Text(
                'Home',
                style: TextStyle(
                  color: Color(0xff7c2824),
                  fontFamily: 'Montserrat',
                  fontWeight: FontWeight.bold,
                ),
              ),
              onTap: () {
                Navigator.of(context).pop();
                Scrollable.ensureVisible(
                  homeKey.currentContext!,
                  duration: Duration(milliseconds: 600),
                  curve: Curves.easeInOut,
                );
              },
            ),
            Divider(color: Color(0xff7c2824), thickness: 1),
            ListTile(
              title: Text('About', style: TextStyle(
                  color: Color(0xff7c2824),
                  fontFamily: 'Montserrat',
                  fontWeight: FontWeight.bold,
                ),),
              onTap: () {
                Navigator.of(context).pop();
                Scrollable.ensureVisible(
                  aboutKey.currentContext!,
                  duration: Duration(milliseconds: 600),
                  curve: Curves.easeInOut,
                );
              },
            ),
            if(showskill)...[
            Divider(color: Color(0xff7c2824), thickness: 1),
            ListTile(
              title: Text("Skill's", style: TextStyle(
                  color: Color(0xff7c2824),
                  fontFamily: 'Montserrat',
                  fontWeight: FontWeight.bold,
                ),),
              onTap: () {
                Navigator.of(context).pop();
                Scrollable.ensureVisible(
                  skillKey.currentContext!,
                  duration: Duration(milliseconds: 600),
                  curve: Curves.easeInOut,
                );
              },
            ),
            ],
            if(showeducation)...[
            Divider(color: Color(0xff7c2824), thickness: 1),
            ListTile(
              title: Text('Education', style: TextStyle(
                  color: Color(0xff7c2824),
                  fontFamily: 'Montserrat',
                  fontWeight: FontWeight.bold,
                ),),
              onTap: () {
                Navigator.of(context).pop();
                Scrollable.ensureVisible(
                  educationKey.currentContext!,
                  duration: Duration(milliseconds: 600),
                  curve: Curves.easeInOut,
                );
              },
            ),
            ],
            if(showwork)...[
            Divider(color: Color(0xff7c2824), thickness: 1),
            ListTile(
              title: Text('Work', style: TextStyle(
                  color: Color(0xff7c2824),
                  fontFamily: 'Montserrat',
                  fontWeight: FontWeight.bold,
                ),),
              onTap: () {
                Navigator.of(context).pop();
                Scrollable.ensureVisible(
                  workKey.currentContext!,
                  duration: Duration(milliseconds: 600),
                  curve: Curves.easeInOut,
                );
              },
            ),
            ],
            if(showexperience)...[
            Divider(color: Color(0xff7c2824), thickness: 1),
            ListTile(
              title: Text('Experience', style: TextStyle(
                  color: Color(0xff7c2824),
                  fontFamily: 'Montserrat',
                  fontWeight: FontWeight.bold,
                ),),
              onTap: () {
                Navigator.of(context).pop();
                Scrollable.ensureVisible(
                  experienceKey.currentContext!,
                  duration: Duration(milliseconds: 600),
                  curve: Curves.easeInOut,
                );
              },
            ),
            ],
            Divider(color: Color(0xff7c2824), thickness: 1),
            ListTile(
              title: Text('Contact', style: TextStyle(
                  color: Color(0xff7c2824),
                  fontFamily: 'Montserrat',
                  fontWeight: FontWeight.bold,
                ),),
              onTap: () {
                Navigator.of(context).pop();
                Scrollable.ensureVisible(
                  contactKey.currentContext!,
                  duration: Duration(milliseconds: 600),
                  curve: Curves.easeInOut,
                );
              },
            ),
            Divider(color: Color(0xff7c2824), thickness: 1),
          ],
        ),
      ),
    );
  }
}
