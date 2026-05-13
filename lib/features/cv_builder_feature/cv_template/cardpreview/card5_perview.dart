
import 'package:flutter/material.dart';

class Card5Perview extends StatelessWidget {
  const Card5Perview({super.key});

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;

    return Column(
      children: [
        Container(
          child: Padding(
            padding: EdgeInsets.all(0),
            child: Container(
              child: Column(
                children: [
                  Column(
                    children: [
                      Container(
                        height: 150,
                        width: double.infinity,
                        color: Color(0xffA52C4A),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Container(
                                  width: 50,
                                  height: 50,
                                  decoration: const BoxDecoration(
                                    color: Colors.white,
                                    shape: BoxShape.circle,
                                  ),
                                  child: ClipOval(),
                                ),
                              ],
                            ),
                            SizedBox(height: 4),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  'ARHAM SARWAR',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontFamily: 'font',
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 2),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  'Senior Flutter Developer (Backend + AI + Deployment)',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontFamily: 'fonts',

                                    fontSize: 10,
                                    fontWeight: FontWeight.normal,
                                    fontStyle: FontStyle.italic,
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 4),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Container(
                                  width: 3,
                                  height: 3,
                                  decoration: const BoxDecoration(
                                    color: Colors.white,
                                    shape: BoxShape.circle,
                                  ),
                                  child: ClipOval(),
                                ),
                                Text(
                                  ' +92 300 0000000',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontFamily: 'fonts',

                                    fontSize: 8,
                                    fontWeight: FontWeight.normal,
                                  ),
                                ),
                                SizedBox(width: 10),
                                Container(
                                  width: 3,
                                  height: 3,
                                  decoration: const BoxDecoration(
                                    color: Colors.white,
                                    shape: BoxShape.circle,
                                  ),
                                  child: ClipOval(),
                                ),
                                Text(
                                  ' Linkedin/arhamsarwar',
                                  style: TextStyle(
                                    fontFamily: 'fonts',
                                    color: Colors.white,
                                    fontSize: 8,
                                    fontWeight: FontWeight.normal,
                                  ),
                                ),
                              ],
                            ),

                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Container(
                                      width: 3,
                                      height: 3,
                                      decoration: const BoxDecoration(
                                        color: Colors.white,
                                        shape: BoxShape.circle,
                                      ),
                                      child: ClipOval(),
                                    ),
                                  ],
                                ),
                                Text(
                                  ' arhamsarwar786@gmail.com',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontFamily: 'fonts',

                                    fontSize: 8,
                                    fontWeight: FontWeight.normal,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      Container(
                        child: Column(
                          children: [
                            Padding(
                              padding: EdgeInsets.only(top: 14),
                              child: Row(
                                children: [
                                  Text(
                                    'OBJECTIVE',
                                    style: TextStyle(
                                      color: Color(0xffA52C4A),
                                      fontFamily: 'font',

                                      fontSize: 14,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.only(top: 3),
                              child: Divider(
                                color: Color(0xffA52C4A),
                                thickness: 1,
                                height: 0,
                                indent: 0,
                                endIndent: 0,
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.only(
                                top: size.height * 0.012,
                              ),
                              child: Row(
                                children: [
                                  Expanded(
                                    child: Text(
                                      "Senior Flutter Developer with 6+ years of experience in mobile app development, backend integration, and cloud deployment. Skilled in Flutter, Firebase, CI/CD, and DevOps, with expertise in backend systems and Al solutions. Passionate about building scalable, high-quality applications that drive innovation.",
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontFamily: 'fonts',

                                        fontSize: 8,
                                        fontWeight: FontWeight.normal,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.only(top: 16),
                              child: Row(
                                children: [
                                  Text(
                                    'WORK',
                                    style: TextStyle(
                                      color: Color(0xffA52C4A),
                                      fontFamily: 'font',

                                      fontSize: 14,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.only(top: 3),
                              child: Divider(
                                color: Color(0xffA52C4A),
                                thickness: 1,
                                height: 0,
                                indent: 0,
                                endIndent: 0,
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.only(
                                top: size.height * 0.012,
                              ),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Flutter Developer,',
                                    style: TextStyle(
                                      color: Colors.black,
                                      fontFamily: 'fonts',

                                      fontSize: 9,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),

                                  SizedBox(width: size.width * 0.180),
                                  Expanded(
                                    child: Text(
                                      '03/2025-Present',
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontFamily: 'fonts',

                                        fontSize: 8,
                                        fontWeight: FontWeight.normal,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Row(
                              children: [
                                Text(
                                  'DevsInn Technologies',
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontFamily: 'fonts',

                                    fontStyle: FontStyle.italic,
                                    fontSize: 8,
                                    fontWeight: FontWeight.normal,
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 1),
                            Padding(
                              padding: EdgeInsets.only(top: 0),
                              child: Row(
                                children: [
                                  Text(
                                    'www.devsinntechnologies.com',
                                    style: TextStyle(
                                      color: Colors.black,
                                      fontFamily: 'fonts',
                                      fontSize: 8,
                                      fontWeight: FontWeight.normal,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(height: 4),
                            Padding(
                              padding: const EdgeInsets.only(bottom: 2),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.only(top: 2, right: 8),
                                    child: Container(
                                      width: 3,
                                      height: 3,
                                      decoration: const BoxDecoration(
                                        color: Color(0xffA52C4A),
                                        shape: BoxShape.circle,
                                      ),
                                    ),
                                  ),
                                  const Expanded(
                                    child: Text(
                                      'Developed scalable mobile applications using Flutter.',
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontFamily: 'fonts',
                                        fontSize: 8,
                                        fontWeight: FontWeight.normal,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(bottom: 2),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.only(top: 2, right: 8),
                                    child: Container(
                                      width: 3,
                                      height: 3,
                                      decoration: const BoxDecoration(
                                        color: Color(0xffA52C4A),
                                        shape: BoxShape.circle,
                                      ),
                                    ),
                                  ),
                                  const Expanded(
                                    child: Text(
                                      'Integrated REST APIs and Firebase for backend services.',
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontFamily: 'fonts',
                                        fontSize: 8,
                                        fontWeight: FontWeight.normal,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.only(top: 16),
                              child: Row(
                                children: [
                                  Text(
                                    'EDUCATION',
                                    style: TextStyle(
                                      color: Color(0xffA52C4A),
                                      fontFamily: 'fonts',

                                      fontSize: 14,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.only(top: 3),
                              child: Divider(
                                color: Color(0xffA52C4A),
                                thickness: 1,
                                height: 0,
                                indent: 0,
                                endIndent: 0,
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.only(
                                top: size.height * 0.012,
                              ),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Bachelors in Information Technology,',
                                    style: TextStyle(
                                      color: Colors.black,
                                      fontFamily: 'fonts',

                                      fontSize: 9,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),

                                  Text(
                                    '2019-2023',
                                    style: TextStyle(
                                      color: Colors.black,
                                      fontFamily: 'fonts',

                                      fontSize: 9,
                                      fontWeight: FontWeight.normal,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Row(
                              children: [
                                Text(
                                  'University of Punjab Lahore',
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontStyle: FontStyle.italic,
                                    fontFamily: 'fonts',

                                    fontSize: 8,
                                    fontWeight: FontWeight.normal,
                                  ),
                                ),
                              ],
                            ),
                            Padding(
                              padding: EdgeInsets.only(
                                top: size.height * 0.005,
                              ),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Fs.c Pre-Engineering',
                                    style: TextStyle(
                                      color: Colors.black,
                                      fontFamily: 'fonts',

                                      fontSize: 9,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),

                                  // SizedBox(width: size.width * 0.320),
                                  Text(
                                    '2016-2019',
                                    style: TextStyle(
                                      color: Colors.black,
                                      fontFamily: 'fonts',

                                      fontSize: 9,
                                      fontWeight: FontWeight.normal,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Row(
                              children: [
                                Text(
                                  'Islamia College, Lahore',
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontFamily: 'fonts',

                                    fontStyle: FontStyle.italic,
                                    fontSize: 8,
                                    fontWeight: FontWeight.normal,
                                  ),
                                ),
                              ],
                            ),
                            Padding(
                              padding: EdgeInsets.only(
                                top: size.height * 0.005,
                              ),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Matric',
                                    style: TextStyle(
                                      color: Colors.black,
                                      fontFamily: 'fonts',

                                      fontSize: 9,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),

                                  // SizedBox(width: size.width * 0.420),
                                  Text(
                                    '2014-2016',
                                    style: TextStyle(
                                      color: Colors.black,
                                      fontFamily: 'fonts',

                                      fontSize: 9,
                                      fontWeight: FontWeight.normal,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Row(
                              children: [
                                Text(
                                  'Islamia High School, Lahore',
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontStyle: FontStyle.italic,
                                    fontFamily: 'fonts',

                                    fontSize: 8,
                                    fontWeight: FontWeight.normal,
                                  ),
                                ),
                              ],
                            ),
                            Padding(
                              padding: EdgeInsets.only(top: 16),
                              child: Row(
                                children: [
                                  Text(
                                    'SKILLS',
                                    style: TextStyle(
                                      color: Color(0xffA52C4A),
                                      fontFamily: 'fonts',

                                      fontSize: 14,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.only(top: 3),
                              child: Divider(
                                color: Color(0xffA52C4A),
                                thickness: 1,
                                height: 0,
                                indent: 0,
                                endIndent: 0,
                              ),
                            ),

                            Column(
                              children: [
                                Padding(
                                  padding: EdgeInsets.only(
                                    top: size.height * 0.012,
                                  ),
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceEvenly,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Row(
                                              children: [
                                                Container(
                                                  width: 3,
                                                  height: 3,
                                                  decoration:
                                                      const BoxDecoration(
                                                        color: Color(
                                                          0xffA52C4A,
                                                        ),
                                                        shape: BoxShape.circle,
                                                      ),
                                                  child: ClipOval(),
                                                ),
                                                Text(
                                                  ' Flutter & Dart',
                                                  style: TextStyle(
                                                    fontSize: 8,
                                                    fontFamily: 'fonts',
                                                  ),
                                                ),
                                              ],
                                            ),
                                            Padding(
                                              padding: EdgeInsets.only(
                                                top: size.height * 0.004,
                                              ),
                                              child: Row(
                                                children: [
                                                  Container(
                                                    width: 3,
                                                    height: 3,
                                                    decoration:
                                                        const BoxDecoration(
                                                          color: Color(
                                                            0xffA52C4A,
                                                          ),
                                                          shape:
                                                              BoxShape.circle,
                                                        ),
                                                    child: ClipOval(),
                                                  ),
                                                  Text(
                                                    ' Firebase Suite',
                                                    style: TextStyle(
                                                      fontSize: 8,
                                                      fontFamily: 'fonts',
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                            Padding(
                                              padding: EdgeInsets.only(
                                                top: size.height * 0.004,
                                              ),
                                              child: Row(
                                                children: [
                                                  Container(
                                                    width: 3,
                                                    height: 3,
                                                    decoration:
                                                        const BoxDecoration(
                                                          color: Color(
                                                            0xffA52C4A,
                                                          ),
                                                          shape:
                                                              BoxShape.circle,
                                                        ),
                                                    child: ClipOval(),
                                                  ),
                                                  Text(
                                                    ' Backend Development',
                                                    style: TextStyle(
                                                      fontSize: 8,
                                                      fontFamily: 'fonts',
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                            Padding(
                                              padding: EdgeInsets.only(
                                                top: size.height * 0.004,
                                              ),
                                              child: Row(
                                                children: [
                                                  Container(
                                                    width: 3,
                                                    height: 3,
                                                    decoration:
                                                        const BoxDecoration(
                                                          color: Color(
                                                            0xffA52C4A,
                                                          ),
                                                          shape:
                                                              BoxShape.circle,
                                                        ),
                                                    child: ClipOval(),
                                                  ),
                                                  Text(
                                                    ' State Management',
                                                    style: TextStyle(
                                                      fontSize: 8,
                                                      fontFamily: 'fonts',
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                            Padding(
                                              padding: EdgeInsets.only(
                                                top: size.height * 0.004,
                                              ),
                                              child: Row(
                                                children: [
                                                  Container(
                                                    width: 3,
                                                    height: 3,
                                                    decoration:
                                                        const BoxDecoration(
                                                          color: Color(
                                                            0xffA52C4A,
                                                          ),
                                                          shape:
                                                              BoxShape.circle,
                                                        ),
                                                    child: ClipOval(),
                                                  ),
                                                  Text(
                                                    ' DevOps & Deployment',
                                                    style: TextStyle(
                                                      fontSize: 8,
                                                      fontFamily: 'fonts',
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                            Padding(
                                              padding: EdgeInsets.only(
                                                top: size.height * 0.004,
                                              ),
                                              child: Row(
                                                children: [
                                                  Container(
                                                    width: 3,
                                                    height: 3,
                                                    decoration:
                                                        const BoxDecoration(
                                                          color: Color(
                                                            0xffA52C4A,
                                                          ),
                                                          shape:
                                                              BoxShape.circle,
                                                        ),
                                                    child: ClipOval(),
                                                  ),
                                                  Text(
                                                    ' Al & ML Integration',
                                                    style: TextStyle(
                                                      fontSize: 8,
                                                      fontFamily: 'fonts',
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                            Padding(
                                              padding: EdgeInsets.only(
                                                top: size.height * 0.004,
                                              ),
                                              child: Row(
                                                children: [
                                                  Container(
                                                    width: 3,
                                                    height: 3,
                                                    decoration:
                                                        const BoxDecoration(
                                                          color: Color(
                                                            0xffA52C4A,
                                                          ),
                                                          shape:
                                                              BoxShape.circle,
                                                        ),
                                                    child: ClipOval(),
                                                  ),
                                                  Text(
                                                    ' Databases',
                                                    style: TextStyle(
                                                      fontSize: 8,
                                                      fontFamily: 'fonts',
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                            Padding(
                                              padding: EdgeInsets.only(
                                                top: size.height * 0.004,
                                              ),
                                              child: Row(
                                                children: [
                                                  Container(
                                                    width: 3,
                                                    height: 3,
                                                    decoration:
                                                        const BoxDecoration(
                                                          color: Color(
                                                            0xffA52C4A,
                                                          ),
                                                          shape:
                                                              BoxShape.circle,
                                                        ),
                                                    child: ClipOval(),
                                                  ),
                                                  Text(
                                                    ' Version Control',
                                                    style: TextStyle(
                                                      fontSize: 8,
                                                      fontFamily: 'fonts',
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                            Padding(
                                              padding: EdgeInsets.only(
                                                top: size.height * 0.004,
                                              ),
                                              child: Row(
                                                children: [
                                                  Container(
                                                    width: 3,
                                                    height: 3,
                                                    decoration:
                                                        const BoxDecoration(
                                                          color: Color(
                                                            0xffA52C4A,
                                                          ),
                                                          shape:
                                                              BoxShape.circle,
                                                        ),
                                                    child: ClipOval(),
                                                  ),
                                                  Text(
                                                    ' Project Tools',
                                                    style: TextStyle(
                                                      fontSize: 8,
                                                      fontFamily: 'fonts',
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Row(
                                              children: [
                                                Container(
                                                  width: 3,
                                                  height: 3,
                                                  decoration:
                                                      const BoxDecoration(
                                                        color: Color(
                                                          0xffA52C4A,
                                                        ),
                                                        shape: BoxShape.circle,
                                                      ),
                                                  child: ClipOval(),
                                                ),
                                                Text(
                                                  ' Push Notifications',
                                                  style: TextStyle(
                                                    fontSize: 8,
                                                    fontFamily: 'fonts',
                                                  ),
                                                ),
                                              ],
                                            ),
                                            Padding(
                                              padding: EdgeInsets.only(
                                                top: size.height * 0.004,
                                              ),
                                              child: Row(
                                                children: [
                                                  Container(
                                                    width: 3,
                                                    height: 3,
                                                    decoration:
                                                        const BoxDecoration(
                                                          color: Color(
                                                            0xffA52C4A,
                                                          ),
                                                          shape:
                                                              BoxShape.circle,
                                                        ),
                                                    child: ClipOval(),
                                                  ),
                                                  Text(
                                                    ' Firebase Suite',
                                                    style: TextStyle(
                                                      fontSize: 8,
                                                      fontFamily: 'fonts',
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                            Padding(
                                              padding: EdgeInsets.only(
                                                top: size.height * 0.004,
                                              ),
                                              child: Row(
                                                children: [
                                                  Container(
                                                    width: 3,
                                                    height: 3,
                                                    decoration:
                                                        const BoxDecoration(
                                                          color: Color(
                                                            0xffA52C4A,
                                                          ),
                                                          shape:
                                                              BoxShape.circle,
                                                        ),
                                                    child: ClipOval(),
                                                  ),
                                                  Text(
                                                    ' Backend Development',
                                                    style: TextStyle(
                                                      fontSize: 8,
                                                      fontFamily: 'fonts',
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                            Padding(
                                              padding: EdgeInsets.only(
                                                top: size.height * 0.004,
                                              ),
                                              child: Row(
                                                children: [
                                                  Container(
                                                    width: 3,
                                                    height: 3,
                                                    decoration:
                                                        const BoxDecoration(
                                                          color: Color(
                                                            0xffA52C4A,
                                                          ),
                                                          shape:
                                                              BoxShape.circle,
                                                        ),
                                                    child: ClipOval(),
                                                  ),
                                                  Text(
                                                    ' State Management',
                                                    style: TextStyle(
                                                      fontSize: 8,
                                                      fontFamily: 'fonts',
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                            Padding(
                                              padding: EdgeInsets.only(
                                                top: size.height * 0.004,
                                              ),
                                              child: Row(
                                                children: [
                                                  Container(
                                                    width: 3,
                                                    height: 3,
                                                    decoration:
                                                        const BoxDecoration(
                                                          color: Color(
                                                            0xffA52C4A,
                                                          ),
                                                          shape:
                                                              BoxShape.circle,
                                                        ),
                                                    child: ClipOval(),
                                                  ),
                                                  Text(
                                                    ' DevOps & Deployment',
                                                    style: TextStyle(
                                                      fontSize: 8,
                                                      fontFamily: 'fonts',
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                            Padding(
                                              padding: EdgeInsets.only(
                                                top: size.height * 0.004,
                                              ),
                                              child: Row(
                                                children: [
                                                  Container(
                                                    width: 3,
                                                    height: 3,
                                                    decoration:
                                                        const BoxDecoration(
                                                          color: Color(
                                                            0xffA52C4A,
                                                          ),
                                                          shape:
                                                              BoxShape.circle,
                                                        ),
                                                    child: ClipOval(),
                                                  ),
                                                  Text(
                                                    ' Databases',
                                                    style: TextStyle(
                                                      fontSize: 8,
                                                      fontFamily: 'fonts',
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                            Padding(
                                              padding: EdgeInsets.only(
                                                top: size.height * 0.004,
                                              ),
                                              child: Row(
                                                children: [
                                                  Container(
                                                    width: 3,
                                                    height: 3,
                                                    decoration:
                                                        const BoxDecoration(
                                                          color: Color(
                                                            0xffA52C4A,
                                                          ),
                                                          shape:
                                                              BoxShape.circle,
                                                        ),
                                                    child: ClipOval(),
                                                  ),
                                                  Text(
                                                    ' Provider | Git | GitHub',
                                                    style: TextStyle(
                                                      fontSize: 8,
                                                      fontFamily: 'fonts',
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                            Padding(
                                              padding: EdgeInsets.only(
                                                top: size.height * 0.004,
                                              ),
                                              child: Row(
                                                children: [
                                                  Container(
                                                    width: 3,
                                                    height: 3,
                                                    decoration:
                                                        const BoxDecoration(
                                                          color: Color(
                                                            0xffA52C4A,
                                                          ),
                                                          shape:
                                                              BoxShape.circle,
                                                        ),
                                                    child: ClipOval(),
                                                  ),
                                                  Text(
                                                    " Flutter | Dart ",
                                                    style: TextStyle(
                                                      fontSize: 8,
                                                      fontFamily: 'fonts',
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                            Padding(
                                              padding: EdgeInsets.only(
                                                top: size.height * 0.004,
                                              ),
                                              child: Row(
                                                children: [
                                                  Container(
                                                    width: 3,
                                                    height: 3,
                                                    decoration:
                                                        const BoxDecoration(
                                                          color: Color(
                                                            0xffA52C4A,
                                                          ),
                                                          shape:
                                                              BoxShape.circle,
                                                        ),
                                                    child: ClipOval(),
                                                  ),
                                                  Text(
                                                    '  Canva, YouCut',
                                                    style: TextStyle(
                                                      fontSize: 8,
                                                      fontFamily: 'fonts',
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Padding(
                                              padding: EdgeInsets.only(
                                                top: size.height * 0.004,
                                              ),
                                              child: Row(
                                                children: [
                                                  Container(
                                                    width: 3,
                                                    height: 3,
                                                    decoration:
                                                        const BoxDecoration(
                                                          color: Color(
                                                            0xffA52C4A,
                                                          ),
                                                          shape:
                                                              BoxShape.circle,
                                                        ),
                                                    child: ClipOval(),
                                                  ),
                                                  Text(
                                                    ' Google Ad Words',
                                                    style: TextStyle(
                                                      fontSize: 8,
                                                      fontFamily: 'fonts',
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                            Padding(
                                              padding: EdgeInsets.only(
                                                top: size.height * 0.004,
                                              ),
                                              child: Row(
                                                children: [
                                                  Container(
                                                    width: 3,
                                                    height: 3,
                                                    decoration:
                                                        const BoxDecoration(
                                                          color: Color(
                                                            0xffA52C4A,
                                                          ),
                                                          shape:
                                                              BoxShape.circle,
                                                        ),
                                                    child: ClipOval(),
                                                  ),
                                                  Text(
                                                    ' Philosophizing',
                                                    style: TextStyle(
                                                      fontSize: 8,
                                                      fontFamily: 'fonts',
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                            Padding(
                                              padding: EdgeInsets.only(
                                                top: size.height * 0.004,
                                              ),
                                              child: Row(
                                                children: [
                                                  Container(
                                                    width: 3,
                                                    height: 3,
                                                    decoration:
                                                        const BoxDecoration(
                                                          color: Color(
                                                            0xffA52C4A,
                                                          ),
                                                          shape:
                                                              BoxShape.circle,
                                                        ),
                                                    child: ClipOval(),
                                                  ),
                                                  Text(
                                                    ' PowerPivot',
                                                    style: TextStyle(
                                                      fontSize: 8,
                                                      fontFamily: 'fonts',
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                            Padding(
                                              padding: EdgeInsets.only(
                                                top: size.height * 0.004,
                                              ),
                                              child: Row(
                                                children: [
                                                  Container(
                                                    width: 3,
                                                    height: 3,
                                                    decoration:
                                                        const BoxDecoration(
                                                          color: Color(
                                                            0xffA52C4A,
                                                          ),
                                                          shape:
                                                              BoxShape.circle,
                                                        ),
                                                    child: ClipOval(),
                                                  ),
                                                  Text(
                                                    ' Product Management',
                                                    style: TextStyle(
                                                      fontSize: 8,
                                                      fontFamily: 'fonts',
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                            Padding(
                                              padding: EdgeInsets.only(
                                                top: size.height * 0.004,
                                              ),
                                              child: Row(
                                                children: [
                                                  Container(
                                                    width: 3,
                                                    height: 3,
                                                    decoration:
                                                        const BoxDecoration(
                                                          color: Color(
                                                            0xffA52C4A,
                                                          ),
                                                          shape:
                                                              BoxShape.circle,
                                                        ),
                                                    child: ClipOval(),
                                                  ),
                                                  Text(
                                                    ' Hardware installation',
                                                    style: TextStyle(
                                                      fontSize: 8,
                                                      fontFamily: 'fonts',
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                            Padding(
                                              padding: EdgeInsets.only(
                                                top: size.height * 0.004,
                                              ),
                                              child: Row(
                                                children: [
                                                  Container(
                                                    width: 3,
                                                    height: 3,
                                                    decoration:
                                                        const BoxDecoration(
                                                          color: Color(
                                                            0xffA52C4A,
                                                          ),
                                                          shape:
                                                              BoxShape.circle,
                                                        ),
                                                    child: ClipOval(),
                                                  ),
                                                  Text(
                                                    '  Software installation',
                                                    style: TextStyle(
                                                      fontSize: 8,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                            Padding(
                                              padding: EdgeInsets.only(
                                                top: size.height * 0.004,
                                              ),
                                              child: Row(
                                                children: [
                                                  Container(
                                                    width: 3,
                                                    height: 3,
                                                    decoration:
                                                        const BoxDecoration(
                                                          color: Color(
                                                            0xffA52C4A,
                                                          ),
                                                          shape:
                                                              BoxShape.circle,
                                                        ),
                                                    child: ClipOval(),
                                                  ),
                                                  Text(
                                                    '  MS-Offices',
                                                    style: TextStyle(
                                                      fontSize: 8,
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
                                ),
                              ],
                            ),
                            Padding(
                              padding: EdgeInsets.only(top: 16),
                              child: Row(
                                children: [
                                  Text(
                                    'CERTIFICATION',
                                    style: TextStyle(
                                      color: Color(0xffA52C4A),
                                      fontSize: 14,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.only(top: 3),
                              child: Divider(
                                color: Color(0xffA52C4A),
                                thickness: 1,
                                height: 0,
                                indent: 0,
                                endIndent: 0,
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.only(
                                top: size.height * 0.012,
                              ),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Row(
                                    children: [
                                      Text(
                                        'Flutter Developer,',
                                        style: TextStyle(
                                          color: Colors.black,
                                          fontFamily: 'fonts',

                                          fontSize: 9,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      Text(
                                        ' DevsInn Technologies',
                                        style: TextStyle(
                                          color: Colors.black,
                                          fontStyle: FontStyle.italic,
                                          fontSize: 8,
                                          fontWeight: FontWeight.normal,
                                        ),
                                      ),
                                    ],
                                  ),
                                  // SizedBox(width: size.width * 0.130),
                                  Expanded(
                                    child: Text(
                                      '03/2025-Present',
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontFamily: 'fonts',

                                        fontSize: 8,
                                        fontWeight: FontWeight.normal,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(height: 3),

                            Padding(
                              padding: EdgeInsets.only(top: 0),
                              child: Row(
                                children: [
                                  Text(
                                    'www.devsinntechnologies.com',
                                    style: TextStyle(
                                      color: Colors.black,
                                      fontFamily: 'fonts',

                                      fontSize: 8,
                                      fontWeight: FontWeight.normal,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.only(
                                top: size.height * 0,
                                // .012,
                              ),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                // crossAxisAlignment: Cr,
                                children: [
                                  Row(
                                    children: [
                                      Text(
                                        'Flutter Developer,',
                                        style: TextStyle(
                                          color: Colors.black,
                                          fontFamily: 'fonts',

                                          fontSize: 9,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      Text(
                                        ' DevsInn Technologies',
                                        style: TextStyle(
                                          color: Colors.black,
                                          fontStyle: FontStyle.italic,
                                          fontSize: 8,
                                          fontWeight: FontWeight.normal,
                                        ),
                                      ),
                                    ],
                                  ),
                                  // SizedBox(width: size.width * 0.130),
                                  Expanded(
                                    child: Text(
                                      '03/2025-Present',
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontFamily: 'fonts',

                                        fontSize: 8,
                                        fontWeight: FontWeight.normal,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(height: 3),

                            Padding(
                              padding: EdgeInsets.only(top: 0),
                              child: Row(
                                children: [
                                  Text(
                                    'www.devsinntechnologies.com',
                                    style: TextStyle(
                                      color: Colors.black,
                                      fontFamily: 'fonts',

                                      fontSize: 8,
                                      fontWeight: FontWeight.normal,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.only(
                                top: size.height * 0.012,
                              ),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,

                                children: [
                                  Row(
                                    children: [
                                      Text(
                                        'Flutter Developer,',
                                        style: TextStyle(
                                          color: Colors.black,
                                          fontFamily: 'fonts',

                                          fontSize: 9,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      Text(
                                        ' DevsInn Technologies',
                                        style: TextStyle(
                                          color: Colors.black,
                                          fontStyle: FontStyle.italic,
                                          fontSize: 8,
                                          fontWeight: FontWeight.normal,
                                        ),
                                      ),
                                    ],
                                  ),
                                  // SizedBox(width: size.width * 0.130),
                                  Expanded(
                                    child: Text(
                                      '03/2025-Present',
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontFamily: 'fonts',

                                        fontSize: 8,
                                        fontWeight: FontWeight.normal,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(height: 3),

                            Padding(
                              padding: EdgeInsets.only(top: 0),
                              child: Row(
                                children: [
                                  Text(
                                    'www.devsinntechnologies.com',
                                    style: TextStyle(
                                      color: Colors.black,
                                      fontFamily: 'fonts',

                                      fontSize: 8,
                                      fontWeight: FontWeight.normal,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.only(top: 16),
                              child: Row(
                                children: [
                                  Text(
                                    'HOBBIES',
                                    style: TextStyle(
                                      color: Color(0xffA52C4A),
                                      fontSize: 14,
                                      fontFamily: 'font',

                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.only(top: 3),
                              child: Divider(
                                color: Color(0xffA52C4A),
                                thickness: 1,
                                height: 0,
                                indent: 0,
                                endIndent: 0,
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.only(
                                top: size.height * 0.012,
                              ),
                              child: Row(
                                children: [
                                  Expanded(
                                    child: Text(
                                      "Computer Learning, PhotoEditting, Social Media, BooksReading, Creative writing, Art(Drawing), Meditation, Working out, Spending time in nature, Reading books, Traveling, Photography, Cooking & baking, Blogging / Writing, Public speaking, Gardening, Drawing / Sketching, Playing football (soccer), Playing cricket, Playing chess, Playing guitar / piano, Listening to music, Volunteering / Charity work, Learning new languages, Coding & programming, Gaming (strategic / problem-solving), Hiking & nature walks, Meditation & yoga, Watching documentaries",
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontSize: 8,
                                        fontFamily: 'fonts',
                                        fontWeight: FontWeight.normal,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),

                      // pdf.addPage(
                      //   Page(
                      //     pageFormat: PdfPageFormat.a4,
                      //     build: (context) {
                      //       final pageWidth = context.page.pageFormat.width;
                      Column(
                        children: [
                          Padding(
                            padding: EdgeInsets.only(top: 16),
                            child: Row(
                              children: [
                                Text(
                                  'EXPERIENCE',
                                  style: TextStyle(
                                    color: Color(0xffA52C4A),
                                    fontSize: 14,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.only(top: 3),
                            child: Divider(
                              color: Color(0xffA52C4A),
                              thickness: 1,
                              height: 0,
                              indent: 0,
                              endIndent: 0,
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.only(top: size.height * 0.012),
                            child: Row(
                              children: [
                                Text(
                                  'Full Stack Developer (Flutter + Backend + Deployments) [Promoted],',
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontSize: 8,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Row(
                            children: [
                              Text(
                                'SecureHops www.securehops.com',
                                style: TextStyle(
                                  color: Colors.black,
                                  fontStyle: FontStyle.italic,
                                  fontSize: 8,
                                  fontWeight: FontWeight.normal,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 1),
                          Padding(
                            padding: EdgeInsets.only(top: 0),
                            child: Row(
                              children: [
                                Text(
                                  'Sept 2023- Jan 2025',
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontSize: 8,
                                    fontWeight: FontWeight.normal,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          SizedBox(height: 4),

                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,

                            children: [
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,

                                children: [
                                  Padding(
                                    padding: const EdgeInsets.only(top: 2, right: 6),
                                    child: Container(
                                      width: 3,
                                      height: 3,
                                      decoration: const BoxDecoration(
                                        color: Color(0xffA52C4A),
                                        shape: BoxShape.circle,
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    child: Text(
                                      'Developed cross-platform mobile apps using Flutter and Firebase.',
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontSize: 7,
                                        fontWeight: FontWeight.normal,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.only(top: 2, right: 6),
                                    child: Container(
                                      width: 3,
                                      height: 3,
                                      decoration: const BoxDecoration(
                                        color: Color(0xffA52C4A),
                                        shape: BoxShape.circle,
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    child: Text(
                                      'Integrated and developed backend APIs (Node.js, Laravel, GraphQL) for scalable applications.',
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontSize: 7,
                                        fontWeight: FontWeight.normal,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,

                                children: [
                                  Padding(
                                    padding: const EdgeInsets.only(top: 2, right: 6),
                                    child: Container(
                                      width: 3,
                                      height: 3,
                                      decoration: const BoxDecoration(
                                        color: Color(0xffA52C4A),
                                        shape: BoxShape.circle,
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    child: Text(
                                      'Implemented CI/CD pipelines and cloud deployments (AWS/GCP).',
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontSize: 7,
                                        fontWeight: FontWeight.normal,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,

                            children: [
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,

                                children: [
                                  Padding(
                                    padding: const EdgeInsets.only(top: 2, right: 6),
                                    child: Container(
                                      width: 3,
                                      height: 3,
                                      decoration: const BoxDecoration(
                                        color: Color(0xffA52C4A),
                                        shape: BoxShape.circle,
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    child: Text(
                                      'Promoted for delivering high-quality solutions and mentoring junior developers.',
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontSize: 7,
                                        fontWeight: FontWeight.normal,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          Padding(
                            padding: EdgeInsets.only(top: size.height * 0.012),
                            child: Row(
                              children: [
                                Text(
                                  'Team Lead (Flutter + Backend) [Promoted]',
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontSize: 8,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Row(
                            children: [
                              Text(
                                'SecureHops | www.securehops.com',
                                style: TextStyle(
                                  color: Colors.black,
                                  fontStyle: FontStyle.italic,
                                  fontSize: 8,
                                  fontWeight: FontWeight.normal,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 1),
                          Padding(
                            padding: EdgeInsets.only(top: 0),
                            child: Row(
                              children: [
                                Text(
                                  'Jan 2023 - Jan 2025',
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontSize: 8,
                                    fontWeight: FontWeight.normal,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          SizedBox(height: 4),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,

                            children: [
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,

                                children: [
                                  Padding(
                                    padding: const EdgeInsets.only(top: 2, right: 6),
                                    child: Container(
                                      width: 3,
                                      height: 3,
                                      decoration: const BoxDecoration(
                                        color: Color(0xffA52C4A),
                                        shape: BoxShape.circle,
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    child: Text(
                                      'Developed cross-platform mobile apps using Flutter and Firebase.',
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontSize: 7,
                                        fontWeight: FontWeight.normal,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,

                            children: [
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,

                                children: [
                                  Padding(
                                    padding: const EdgeInsets.only(top: 2, right: 6),
                                    child: Container(
                                      width: 3,
                                      height: 3,
                                      decoration: const BoxDecoration(
                                        color: Color(0xffA52C4A),
                                        shape: BoxShape.circle,
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    child: Text(
                                      'Integrated and developed backend APIs (Node.js, Laravel, GraphQL) for scalable applications.',
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontSize: 7,
                                        fontWeight: FontWeight.normal,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,

                            children: [
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,

                                children: [
                                  Padding(
                                    padding: const EdgeInsets.only(top: 2, right: 6),
                                    child: Container(
                                      width: 3,
                                      height: 3,
                                      decoration: const BoxDecoration(
                                        color: Color(0xffA52C4A),
                                        shape: BoxShape.circle,
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    child: Text(
                                      'Implemented CI/CD pipelines and cloud deployments (AWS/GCP).',
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontSize: 7,
                                        fontWeight: FontWeight.normal,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,

                            children: [
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,

                                children: [
                                  Padding(
                                    padding: const EdgeInsets.only(top: 2, right: 6),
                                    child: Container(
                                      width: 3,
                                      height: 3,
                                      decoration: const BoxDecoration(
                                        color: Color(0xffA52C4A),
                                        shape: BoxShape.circle,
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    child: Text(
                                      'Promoted for delivering high-quality solutions and mentoring junior developers.',
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontSize: 7,
                                        fontWeight: FontWeight.normal,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),

                          Padding(
                            padding: EdgeInsets.only(top: size.height * 0.012),
                            child: Row(
                              children: [
                                Text(
                                  'Flutter Developer',
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontSize: 8,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Row(
                            children: [
                              Text(
                                'TYDIUP LIMITED',
                                style: TextStyle(
                                  color: Colors.black,
                                  fontStyle: FontStyle.italic,
                                  fontSize: 8,
                                  fontWeight: FontWeight.normal,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 1),
                          Padding(
                            padding: EdgeInsets.only(top: 0),
                            child: Row(
                              children: [
                                Text(
                                  'April 2024 - Sept 2025',
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontSize: 8,
                                    fontWeight: FontWeight.normal,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          SizedBox(height: 4),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,

                            children: [
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,

                                children: [
                                  Padding(
                                    padding: const EdgeInsets.only(top: 2, right: 6),
                                    child: Container(
                                      width: 3,
                                      height: 3,
                                      decoration: const BoxDecoration(
                                        color: Color(0xffA52C4A),
                                        shape: BoxShape.circle,
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    child: Text(
                                      'Designed and developed a mobile app to connect customers with on-demand cleaning services across the UK.',
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontSize: 7,
                                        fontWeight: FontWeight.normal,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,

                            children: [
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,

                                children: [
                                  Padding(
                                    padding: const EdgeInsets.only(top: 2, right: 6),
                                    child: Container(
                                      width: 3,
                                      height: 3,
                                      decoration: const BoxDecoration(
                                        color: Color(0xffA52C4A),
                                        shape: BoxShape.circle,
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    child: Text(
                                      'Implemented user-friendly booking, scheduling, and service management features.',
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontSize: 7,
                                        fontWeight: FontWeight.normal,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,

                            children: [
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,

                                children: [
                                  Padding(
                                    padding: const EdgeInsets.only(top: 2, right: 6),
                                    child: Container(
                                      width: 3,
                                      height: 3,
                                      decoration: const BoxDecoration(
                                        color: Color(0xffA52C4A),
                                        shape: BoxShape.circle,
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    child: Text(
                                      'Built secure payment and customer profile modules to streamline the service process.',
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontSize: 7,
                                        fontWeight: FontWeight.normal,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),

                          Padding(
                            padding: EdgeInsets.only(top: size.height * 0.012),
                            child: Row(
                              children: [
                                Text(
                                  'Flutter Developer',
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontSize: 8,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Row(
                            children: [
                              Text(
                                'Salamgram.inc',
                                style: TextStyle(
                                  color: Colors.black,
                                  fontStyle: FontStyle.italic,
                                  fontSize: 8,
                                  fontWeight: FontWeight.normal,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 1),
                          Padding(
                            padding: EdgeInsets.only(top: 0),
                            child: Row(
                              children: [
                                Text(
                                  'Mar 2019-Jan 2025',
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontSize: 8,
                                    fontWeight: FontWeight.normal,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          SizedBox(height: 4),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,

                            children: [
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,

                                children: [
                                  Padding(
                                    padding: const EdgeInsets.only(top: 2, right: 6),
                                    child: Container(
                                      width: 3,
                                      height: 3,
                                      decoration: const BoxDecoration(
                                        color: Color(0xffA52C4A),
                                        shape: BoxShape.circle,
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    child: Text(
                                      'As a Flutter Developer, Contributing to the success of Salamly: Muslim Daily App a comprehensive app for Muslimes with 50K + download',
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontSize: 7,
                                        fontWeight: FontWeight.normal,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,

                            children: [
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,

                                children: [
                                  Padding(
                                    padding: const EdgeInsets.only(top: 2, right: 6),
                                    child: Container(
                                      width: 3,
                                      height: 3,
                                      decoration: const BoxDecoration(
                                        color: Color(0xffA52C4A),
                                        shape: BoxShape.circle,
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    child: Text(
                                      'Developed features for daily daily prayers, Quran and Islamic tools to enhance user engagement',
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontSize: 7,
                                        fontWeight: FontWeight.normal,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,

                            children: [
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,

                                children: [
                                  Padding(
                                    padding: const EdgeInsets.only(top: 2, right: 6),
                                    child: Container(
                                      width: 3,
                                      height: 3,
                                      decoration: const BoxDecoration(
                                        color: Color(0xffA52C4A),
                                        shape: BoxShape.circle,
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    child: Text(
                                      'Played a key role in achieving over 50,000 downloads through optimized performance and user-focused updates',
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontSize: 7,
                                        fontWeight: FontWeight.normal,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),

                          Padding(
                            padding: EdgeInsets.only(top: size.height * 0.012),
                            child: Row(
                              children: [
                                Text(
                                  'Flutter Developer',
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontSize: 8,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Row(
                            children: [
                              Text(
                                'Fiverr | Upwork',
                                style: TextStyle(
                                  color: Colors.black,
                                  fontStyle: FontStyle.italic,
                                  fontSize: 8,
                                  fontWeight: FontWeight.normal,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 1),
                          Padding(
                            padding: EdgeInsets.only(top: 0),
                            child: Row(
                              children: [
                                Text(
                                  'April 2020 - Sept 2022',
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontSize: 8,
                                    fontWeight: FontWeight.normal,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          SizedBox(height: 4),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,

                            children: [
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,

                                children: [
                                  Padding(
                                    padding: const EdgeInsets.only(top: 2, right: 6),
                                    child: Container(
                                      width: 3,
                                      height: 3,
                                      decoration: const BoxDecoration(
                                        color: Color(0xffA52C4A),
                                        shape: BoxShape.circle,
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    child: Text(
                                      'Worked as a Freelance Flutter Developer on Fiverr, Upwork delivering high quality flutter and backend solutions.',
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontSize: 7,
                                        fontWeight: FontWeight.normal,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,

                            children: [
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,

                                children: [
                                  Padding(
                                    padding: const EdgeInsets.only(top: 2, right: 6),
                                    child: Container(
                                      width: 3,
                                      height: 3,
                                      decoration: const BoxDecoration(
                                        color: Color(0xffA52C4A),
                                        shape: BoxShape.circle,
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    child: Text(
                                      'Completed diverse projects with a focus on mobile apps, APIs, and scalable backend systems',
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontSize: 7,
                                        fontWeight: FontWeight.normal,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,

                            children: [
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,

                                children: [
                                  Padding(
                                    padding: const EdgeInsets.only(top: 2, right: 6),
                                    child: Container(
                                      width: 3,
                                      height: 3,
                                      decoration: const BoxDecoration(
                                        color: Color(0xffA52C4A),
                                        shape: BoxShape.circle,
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    child: Text(
                                      'Maintained a Strong reputation through timely delivery, attention to detail, and excellent client communication',
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontSize: 7,
                                        fontWeight: FontWeight.normal,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,

                            children: [
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,

                                children: [
                                  Padding(
                                    padding: const EdgeInsets.only(top: 2, right: 6),
                                    child: Container(
                                      width: 3,
                                      height: 3,
                                      decoration: const BoxDecoration(
                                        color: Color(0xffA52C4A),
                                        shape: BoxShape.circle,
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    child: Text(
                                      'Helped clients achieve their goals with tailored, innovative solutions',
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontSize: 7,
                                        fontWeight: FontWeight.normal,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          Padding(
                            padding: EdgeInsets.only(top: size.height * 0.012),
                            child: Row(
                              children: [
                                Text(
                                  'Flutter Developer',
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontSize: 8,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Row(
                            children: [
                              Text(
                                'Sendsorta',
                                style: TextStyle(
                                  color: Colors.black,
                                  fontStyle: FontStyle.italic,
                                  fontSize: 8,
                                  fontWeight: FontWeight.normal,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 1),
                          Padding(
                            padding: EdgeInsets.only(top: 0),
                            child: Row(
                              children: [
                                Text(
                                  'Sept 2024- Dec 2024',
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontSize: 8,
                                    fontWeight: FontWeight.normal,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          SizedBox(height: 4),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,

                            children: [
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,

                                children: [
                                  Padding(
                                    padding: const EdgeInsets.only(top: 2, right: 6),
                                    child: Container(
                                      width: 3,
                                      height: 3,
                                      decoration: const BoxDecoration(
                                        color: Color(0xffA52C4A),
                                        shape: BoxShape.circle,
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    child: Text(
                                      'Delivered high-quality solutions with strong technical expertise, ensuring tasks of any size were completed efficiently.',
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontSize: 7,
                                        fontWeight: FontWeight.normal,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,

                            children: [
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,

                                children: [
                                  Padding(
                                    padding: const EdgeInsets.only(top: 2, right: 6),
                                    child: Container(
                                      width: 3,
                                      height: 3,
                                      decoration: const BoxDecoration(
                                        color: Color(0xffA52C4A),
                                        shape: BoxShape.circle,
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    child: Text(
                                      'Applied leadership skills to manage projects holistically and drive team success.',
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontSize: 7,
                                        fontWeight: FontWeight.normal,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,

                            children: [
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,

                                children: [
                                  Padding(
                                    padding: const EdgeInsets.only(top: 2, right: 6),
                                    child: Container(
                                      width: 3,
                                      height: 3,
                                      decoration: const BoxDecoration(
                                        color: Color(0xffA52C4A),
                                        shape: BoxShape.circle,
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    child: Text(
                                      'Contributed proactively by suggesting innovative ideas beyond assigned tickets.',
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontSize: 7,
                                        fontWeight: FontWeight.normal,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,

                            children: [
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,

                                children: [
                                  Padding(
                                    padding: const EdgeInsets.only(top: 2, right: 6),
                                    child: Container(
                                      width: 3,
                                      height: 3,
                                      decoration: const BoxDecoration(
                                        color: Color(0xffA52C4A),
                                        shape: BoxShape.circle,
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    child: Text(
                                      'Recognized for being a reliable asset to teams and projects in Flutter/FlutterFlow development.',
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontSize: 7,
                                        fontWeight: FontWeight.normal,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          Padding(
                            padding: EdgeInsets.only(top: size.height * 0.012),
                            child: Row(
                              children: [
                                Text(
                                  'Flutter Developer',
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontSize: 8,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Row(
                            children: [
                              Text(
                                'WeTeach',
                                style: TextStyle(
                                  color: Colors.black,
                                  fontStyle: FontStyle.italic,
                                  fontSize: 8,
                                  fontWeight: FontWeight.normal,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 1),
                          Padding(
                            padding: EdgeInsets.only(top: 0),
                            child: Row(
                              children: [
                                Text(
                                  'Dec 2024 - Present',
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontSize: 8,
                                    fontWeight: FontWeight.normal,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          SizedBox(height: 4),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,

                            children: [
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,

                                children: [
                                  Padding(
                                    padding: const EdgeInsets.only(top: 2, right: 6),
                                    child: Container(
                                      width: 3,
                                      height: 3,
                                      decoration: const BoxDecoration(
                                        color: Color(0xffA52C4A),
                                        shape: BoxShape.circle,
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    child: Text(
                                      'Developed and launched an app with 5K+ downloads and a 12+ content rating.',
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontSize: 7,
                                        fontWeight: FontWeight.normal,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,

                            children: [
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,

                                children: [
                                  Padding(
                                    padding: const EdgeInsets.only(top: 2, right: 6),
                                    child: Container(
                                      width: 3,
                                      height: 3,
                                      decoration: const BoxDecoration(
                                        color: Color(0xffA52C4A),
                                        shape: BoxShape.circle,
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    child: Text(
                                      'Built a platform enabling users to sign up and earn by sharing their knowledge and skills.',
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontSize: 7,
                                        fontWeight: FontWeight.normal,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,

                            children: [
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,

                                children: [
                                  Padding(
                                    padding: const EdgeInsets.only(top: 2, right: 6),
                                    child: Container(
                                      width: 3,
                                      height: 3,
                                      decoration: const BoxDecoration(
                                        color: Color(0xffA52C4A),
                                        shape: BoxShape.circle,
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    child: Text(
                                      'Integrated features for learners to hire experts for quick professional guidance.',
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontSize: 7,
                                        fontWeight: FontWeight.normal,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,

                            children: [
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,

                                children: [
                                  Padding(
                                    padding: const EdgeInsets.only(top: 2, right: 6),
                                    child: Container(
                                      width: 3,
                                      height: 3,
                                      decoration: const BoxDecoration(
                                        color: Color(0xffA52C4A),
                                        shape: BoxShape.circle,
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    child: Text(
                                      'Designed solutions that help users solve problems efficiently and gain the right direction.',
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontSize: 7,
                                        fontWeight: FontWeight.normal,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          Padding(
                            padding: EdgeInsets.only(top: size.height * 0.012),
                            child: Row(
                              children: [
                                Text(
                                  'CTO & Flutter Developer',
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontSize: 8,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Row(
                            children: [
                              Text(
                                'Harry Clark',
                                style: TextStyle(
                                  color: Colors.black,
                                  fontStyle: FontStyle.italic,
                                  fontSize: 8,
                                  fontWeight: FontWeight.normal,
                                ),
                              ),
                            ],
                          ),

                          SizedBox(height: 4),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,

                            children: [
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,

                                children: [
                                  Padding(
                                    padding: const EdgeInsets.only(top: 2, right: 6),
                                    child: Container(
                                      width: 3,
                                      height: 3,
                                      decoration: const BoxDecoration(
                                        color: Color(0xffA52C4A),
                                        shape: BoxShape.circle,
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    child: Text(
                                      'Currently working as a CTO & Senior Flutter Developer for an Islamic App, Wirdbook, with over 10,000 downloads',
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontSize: 7,
                                        fontWeight: FontWeight.normal,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,

                            children: [
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,

                                children: [
                                  Padding(
                                    padding: const EdgeInsets.only(top: 2, right: 6),
                                    child: Container(
                                      width: 3,
                                      height: 3,
                                      decoration: const BoxDecoration(
                                        color: Color(0xffA52C4A),
                                        shape: BoxShape.circle,
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    child: Text(
                                      'Built and maintained core features using Flutter and APIs, improving load times 70% and boosting user retension',
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontSize: 7,
                                        fontWeight: FontWeight.normal,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,

                            children: [
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,

                                children: [
                                  Padding(
                                    padding: const EdgeInsets.only(top: 2, right: 6),
                                    child: Container(
                                      width: 3,
                                      height: 3,
                                      decoration: const BoxDecoration(
                                        color: Color(0xffA52C4A),
                                        shape: BoxShape.circle,
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    child: Text(
                                      'Fouced on delivering a spiritually enriching experience with design and innovative features',
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontSize: 7,
                                        fontWeight: FontWeight.normal,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,

                            children: [
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,

                                children: [
                                  Padding(
                                    padding: const EdgeInsets.only(top: 2, right: 6),
                                    child: Container(
                                      width: 3,
                                      height: 3,
                                      decoration: const BoxDecoration(
                                        color: Color(0xffA52C4A),
                                        shape: BoxShape.circle,
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    child: Text(
                                      'Achieved 10K+ downloads through robust performance, user engagement and continuous updates',
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontSize: 7,
                                        fontWeight: FontWeight.normal,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          Padding(
                            padding: EdgeInsets.only(top: size.height * 0.012),
                            child: Row(
                              children: [
                                Text(
                                  'CTO & FlutterFlow Developer',
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontSize: 8,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Row(
                            children: [
                              Text(
                                'Griot Connects',
                                style: TextStyle(
                                  color: Colors.black,
                                  fontStyle: FontStyle.italic,
                                  fontSize: 8,
                                  fontWeight: FontWeight.normal,
                                ),
                              ),
                            ],
                          ),

                          SizedBox(height: 4),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,

                            children: [
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,

                                children: [
                                  Padding(
                                    padding: const EdgeInsets.only(top: 2, right: 6),
                                    child: Container(
                                      width: 3,
                                      height: 3,
                                      decoration: const BoxDecoration(
                                        color: Color(0xffA52C4A),
                                        shape: BoxShape.circle,
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    child: Text(
                                      'Developed a mobile app for users to buy and sell eBooks online.',
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontSize: 7,
                                        fontWeight: FontWeight.normal,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,

                            children: [
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,

                                children: [
                                  Padding(
                                    padding: const EdgeInsets.only(top: 2, right: 6),
                                    child: Container(
                                      width: 3,
                                      height: 3,
                                      decoration: const BoxDecoration(
                                        color: Color(0xffA52C4A),
                                        shape: BoxShape.circle,
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    child: Text(
                                      'Implemented secure authentication, payment integration, and digital library management.',
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontSize: 7,
                                        fontWeight: FontWeight.normal,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,

                            children: [
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,

                                children: [
                                  Padding(
                                    padding: const EdgeInsets.only(top: 2, right: 6),
                                    child: Container(
                                      width: 3,
                                      height: 3,
                                      decoration: const BoxDecoration(
                                        color: Color(0xffA52C4A),
                                        shape: BoxShape.circle,
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    child: Text(
                                      'Enabled easy upload, search, and purchase of eBooks with a smooth user experience.',
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontSize: 7,
                                        fontWeight: FontWeight.normal,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,

                            children: [
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,

                                children: [
                                  Padding(
                                    padding: const EdgeInsets.only(top: 2, right: 6),
                                    child: Container(
                                      width: 3,
                                      height: 3,
                                      decoration: const BoxDecoration(
                                        color: Color(0xffA52C4A),
                                        shape: BoxShape.circle,
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    child: Text(
                                      'Built a scalable FlutterFlow-based solution to support growing user and content needs.',
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontSize: 7,
                                        fontWeight: FontWeight.normal,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          Padding(
                            padding: EdgeInsets.only(top: size.height * 0.012),
                            child: Row(
                              children: [
                                Text(
                                  'CTO & Flutter Developer',
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontSize: 8,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Row(
                            children: [
                              Text(
                                'IQRA QURAN APP',
                                style: TextStyle(
                                  color: Colors.black,
                                  fontStyle: FontStyle.italic,
                                  fontSize: 8,
                                  fontWeight: FontWeight.normal,
                                ),
                              ),
                            ],
                          ),

                          SizedBox(height: 4),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,

                            children: [
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,

                                children: [
                                  Padding(
                                    padding: const EdgeInsets.only(top: 2, right: 6),
                                    child: Container(
                                      width: 3,
                                      height: 3,
                                      decoration: const BoxDecoration(
                                        color: Color(0xffA52C4A),
                                        shape: BoxShape.circle,
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    child: Text(
                                      'Led the development of the IQRA Quran App, providing offline access to the Holy Quran.',
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontSize: 7,
                                        fontWeight: FontWeight.normal,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,

                            children: [
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,

                                children: [
                                  Padding(
                                    padding: const EdgeInsets.only(top: 2, right: 6),
                                    child: Container(
                                      width: 3,
                                      height: 3,
                                      decoration: const BoxDecoration(
                                        color: Color(0xffA52C4A),
                                        shape: BoxShape.circle,
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    child: Text(
                                      'Directed the technical strategy and architecture to ensure scalability, security, and smooth user experience.',
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontSize: 7,
                                        fontWeight: FontWeight.normal,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,

                            children: [
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,

                                children: [
                                  Padding(
                                    padding: const EdgeInsets.only(top: 2, right: 6),
                                    child: Container(
                                      width: 3,
                                      height: 3,
                                      decoration: const BoxDecoration(
                                        color: Color(0xffA52C4A),
                                        shape: BoxShape.circle,
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    child: Text(
                                      'Focused on ease of use, designing an intuitive interface for seamless navigation of Surahs and Juz.',
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontSize: 7,
                                        fontWeight: FontWeight.normal,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,

                            children: [
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,

                                children: [
                                  Padding(
                                    padding: const EdgeInsets.only(top: 2, right: 6),
                                    child: Container(
                                      width: 3,
                                      height: 3,
                                      decoration: const BoxDecoration(
                                        color: Color(0xffA52C4A),
                                        shape: BoxShape.circle,
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    child: Text(
                                      'Oversaw end-to-end development, ensuring the app met high performance and accessibility standards.',
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontSize: 7,
                                        fontWeight: FontWeight.normal,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          Padding(
                            padding: EdgeInsets.only(top: size.height * 0.012),
                            child: Row(
                              children: [
                                Text(
                                  'CTO & Flutter Developer',
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontSize: 8,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Row(
                            children: [
                              Text(
                                'JoinCircleUp',
                                style: TextStyle(
                                  color: Colors.black,
                                  fontStyle: FontStyle.italic,
                                  fontSize: 8,
                                  fontWeight: FontWeight.normal,
                                ),
                              ),
                            ],
                          ),

                          SizedBox(height: 4),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,

                            children: [
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,

                                children: [
                                  Padding(
                                    padding: const EdgeInsets.only(top: 2, right: 6),
                                    child: Container(
                                      width: 3,
                                      height: 3,
                                      decoration: const BoxDecoration(
                                        color: Color(0xffA52C4A),
                                        shape: BoxShape.circle,
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    child: Text(
                                      'Developed a Flutter mobile app for students to find jobs.',
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontSize: 7,
                                        fontWeight: FontWeight.normal,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,

                            children: [
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,

                                children: [
                                  Padding(
                                    padding: const EdgeInsets.only(top: 2, right: 6),
                                    child: Container(
                                      width: 3,
                                      height: 3,
                                      decoration: const BoxDecoration(
                                        color: Color(0xffA52C4A),
                                        shape: BoxShape.circle,
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    child: Text(
                                      'Built Flutter web panels for employers to post jobs and admins to manage features.',
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontSize: 7,
                                        fontWeight: FontWeight.normal,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,

                            children: [
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,

                                children: [
                                  Padding(
                                    padding: const EdgeInsets.only(top: 2, right: 6),
                                    child: Container(
                                      width: 3,
                                      height: 3,
                                      decoration: const BoxDecoration(
                                        color: Color(0xffA52C4A),
                                        shape: BoxShape.circle,
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    child: Text(
                                      'Managed the end-to-end development and deployment of the platform.',
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontSize: 7,
                                        fontWeight: FontWeight.normal,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),

                          Padding(
                            padding: EdgeInsets.only(top: size.height * 0.012),
                            child: Row(
                              children: [
                                Text(
                                  'Senior Flutter & Backend Developer',
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontSize: 8,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Row(
                            children: [
                              Text(
                                'OnPlo',
                                style: TextStyle(
                                  color: Colors.black,
                                  fontStyle: FontStyle.italic,
                                  fontSize: 8,
                                  fontWeight: FontWeight.normal,
                                ),
                              ),
                            ],
                          ),

                          SizedBox(height: 4),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,

                            children: [
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,

                                children: [
                                  Padding(
                                    padding: const EdgeInsets.only(top: 2, right: 6),
                                    child: Container(
                                      width: 3,
                                      height: 3,
                                      decoration: const BoxDecoration(
                                        color: Color(0xffA52C4A),
                                        shape: BoxShape.circle,
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    child: Text(
                                      'Built a secure all-in-one platform with chat, storage, jobs, accounts, and payments.',
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontSize: 7,
                                        fontWeight: FontWeight.normal,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,

                            children: [
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,

                                children: [
                                  Padding(
                                    padding: const EdgeInsets.only(top: 2, right: 6),
                                    child: Container(
                                      width: 3,
                                      height: 3,
                                      decoration: const BoxDecoration(
                                        color: Color(0xffA52C4A),
                                        shape: BoxShape.circle,
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    child: Text(
                                      'Developed the Flutter mobile app and NestJS backend for scalability and security.',
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontSize: 7,
                                        fontWeight: FontWeight.normal,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,

                            children: [
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,

                                children: [
                                  Padding(
                                    padding: const EdgeInsets.only(top: 2, right: 6),
                                    child: Container(
                                      width: 3,
                                      height: 3,
                                      decoration: const BoxDecoration(
                                        color: Color(0xffA52C4A),
                                        shape: BoxShape.circle,
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    child: Text(
                                      'Delivered a unified digital solution under one roof.',
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontSize: 7,
                                        fontWeight: FontWeight.normal,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),

                          Padding(
                            padding: EdgeInsets.only(top: size.height * 0.012),
                            child: Row(
                              children: [
                                Text(
                                  'Senior Flutter Developer',
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontSize: 8,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Row(
                            children: [
                              Text(
                                'OnPlo',
                                style: TextStyle(
                                  color: Colors.black,
                                  fontStyle: FontStyle.italic,
                                  fontSize: 8,
                                  fontWeight: FontWeight.normal,
                                ),
                              ),
                            ],
                          ),

                          SizedBox(height: 4),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,

                            children: [
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,

                                children: [
                                  Padding(
                                    padding: const EdgeInsets.only(top: 2, right: 6),
                                    child: Container(
                                      width: 3,
                                      height: 3,
                                      decoration: const BoxDecoration(
                                        color: Color(0xffA52C4A),
                                        shape: BoxShape.circle,
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    child: Text(
                                      'Developed the Umazing eCommerce app with seamless product browsing and purchasing features.',
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontSize: 7,
                                        fontWeight: FontWeight.normal,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,

                            children: [
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,

                                children: [
                                  Padding(
                                    padding: const EdgeInsets.only(top: 2, right: 6),
                                    child: Container(
                                      width: 3,
                                      height: 3,
                                      decoration: const BoxDecoration(
                                        color: Color(0xffA52C4A),
                                        shape: BoxShape.circle,
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    child: Text(
                                      'Built a scalable Flutter solution ensuring smooth UI/UXand secure transactions.',
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontSize: 7,
                                        fontWeight: FontWeight.normal,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.only(top: 2, right: 6),
                                    child: Container(
                                      width: 3,
                                      height: 3,
                                      decoration: const BoxDecoration(
                                        color: Color(0xffA52C4A),
                                        shape: BoxShape.circle,
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    child: Text(
                                      'Contributed to the end-to-end development and deployment of the app.',
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontSize: 7,
                                        fontWeight: FontWeight.normal,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),

                          Padding(
                            padding: EdgeInsets.only(top: size.height * 0.012),
                            child: Row(
                              children: [
                                Text(
                                  'Senior Flutter Developer',
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontSize: 8,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Row(
                            children: [
                              Text(
                                'NubesSIM',
                                style: TextStyle(
                                  color: Colors.black,
                                  fontStyle: FontStyle.italic,
                                  fontSize: 8,
                                  fontWeight: FontWeight.normal,
                                ),
                              ),
                            ],
                          ),

                          SizedBox(height: 4),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,

                            children: [
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,

                                children: [
                                  Padding(
                                    padding: const EdgeInsets.only(top: 2, right: 6),
                                    child: Container(
                                      width: 3,
                                      height: 3,
                                      decoration: const BoxDecoration(
                                        color: Color(0xffA52C4A),
                                        shape: BoxShape.circle,
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    child: Text(
                                      'Developed the Nubes app for online eSIM purchase and global usage.',
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontSize: 7,
                                        fontWeight: FontWeight.normal,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,

                            children: [
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,

                                children: [
                                  Padding(
                                    padding: const EdgeInsets.only(top: 2, right: 6),
                                    child: Container(
                                      width: 3,
                                      height: 3,
                                      decoration: const BoxDecoration(
                                        color: Color(0xffA52C4A),
                                        shape: BoxShape.circle,
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    child: Text(
                                      'Implemented secure transactions, account management, and eSIM activation features.',
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontSize: 7,
                                        fontWeight: FontWeight.normal,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.only(top: 2, right: 6),
                                    child: Container(
                                      width: 3,
                                      height: 3,
                                      decoration: const BoxDecoration(
                                        color: Color(0xffA52C4A),
                                        shape: BoxShape.circle,
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    child: Text(
                                      'Delivered a reliable Flutter solution enabling worldwide connectivity.',
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontSize: 7,
                                        fontWeight: FontWeight.normal,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),

                          Padding(
                            padding: EdgeInsets.only(top: 16),
                            child: Row(
                              children: [
                                Text(
                                  'PROJECTS (MOBILE APPLICATION)',
                                  style: TextStyle(
                                    color: Color(0xffA52C4A),
                                    fontSize: 14,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.only(top: 3),
                            child: Divider(
                              color: Color(0xffA52C4A),
                              thickness: 1,
                              height: 0,
                              indent: 0,
                              endIndent: 0,
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.only(top: size.height * 0.012),
                            child: Row(
                              children: [
                                Text(
                                  'Sendsorta',
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontSize: 8,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          SizedBox(height: 3),
                          Padding(
                            padding: EdgeInsets.only(top: 0),
                            child: Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    'SENDSORTA is a dedicated parent-carer app that provides personalized guidance, 24/7 support, and expert-led resources for raising children with special needs. It empowers families with tools to manage education, care, and development in an accessible and holistic way.',
                                    style: TextStyle(
                                      color: Colors.black,
                                      fontSize: 7,
                                      fontWeight: FontWeight.normal,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.only(top: size.height * 0.012),
                            child: Row(
                              children: [
                                Text(
                                  'Griot Connects',
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontSize: 8,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          SizedBox(height: 3),
                          Padding(
                            padding: EdgeInsets.only(top: 0),
                            child: Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    'Griot Connects is an online platform to sell and purchase eBooks with ease, bringing authors and readers together in one place. It empowers storytellers to share their works globally while while giving readers instant access to meaningful digital content.',
                                    style: TextStyle(
                                      color: Colors.black,
                                      fontSize: 7,
                                      fontWeight: FontWeight.normal,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.only(top: size.height * 0.012),
                            child: Row(
                              children: [
                                Text(
                                  'CircleUp',
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontSize: 8,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          SizedBox(height: 3),
                          Padding(
                            padding: EdgeInsets.only(top: 0),
                            child: Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    'The JOBs platform connects students with employment opportunities while enabling employers to post jobs easily. Built with Flutter, it features a mobile app for students and a web-based panel for employees and admins with full control and management.',
                                    style: TextStyle(
                                      color: Colors.black,
                                      fontSize: 7,
                                      fontWeight: FontWeight.normal,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.only(top: size.height * 0.012),
                            child: Row(
                              children: [
                                Text(
                                  'OnFekwa',
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontSize: 8,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          SizedBox(height: 3),
                          Padding(
                            padding: EdgeInsets.only(top: 0),
                            child: Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    'OnFekwa is a French mobile app designed to help users discover the best nearby places based on their current location. I contributed as a Senior FlutterFlow Developer, focusing on building smooth and intuitive user experiences. The app is set to launch soon, bringing local discovery to users in France.',
                                    style: TextStyle(
                                      color: Colors.black,
                                      fontSize: 7,
                                      fontWeight: FontWeight.normal,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.only(top: size.height * 0.012),
                            child: Row(
                              children: [
                                Text(
                                  'Hikary',
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontSize: 8,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          SizedBox(height: 3),
                          Padding(
                            padding: EdgeInsets.only(top: 0),
                            child: Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    'Hikary isa smart vehicle management app that helps users track current, past, and future maintenance schedules. It allows monitoring of vehicle condition, mileage, and overall performance from a single platform. I worked as a Senior Flutter Developer, ensuring smooth functionality and a userfriendly experience.',
                                    style: TextStyle(
                                      color: Colors.black,
                                      fontSize: 7,
                                      fontWeight: FontWeight.normal,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      Padding(
                        padding: EdgeInsets.only(top: size.height * 0.012),
                        child: Row(
                          children: [
                            Text(
                              'Yobbalema',
                              style: TextStyle(
                                color: Colors.black,
                                fontSize: 8,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 3),
                      Padding(
                        padding: EdgeInsets.only(top: 0),
                        child: Row(
                          children: [
                            Expanded(
                              child: Text(
                                'Yobbalema is an online driving app that connects customers with drivers for convenient rides. I worked as an lonic Developer (Capacitor), focusing on fixing critical issues and ensuring smooth functionality. The app is available on both Android and iOS platforms.',
                                style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 7,
                                  fontWeight: FontWeight.normal,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.only(top: size.height * 0.012),
                        child: Row(
                          children: [
                            Text(
                              'Mutaqi Quran App',
                              style: TextStyle(
                                color: Colors.black,
                                fontSize: 8,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 3),
                      Padding(
                        padding: EdgeInsets.only(top: 0),
                        child: Row(
                          children: [
                            Expanded(
                              child: Text(
                                'Mutaqi Quran App is a digital Quran application serving a large and growing community of users. It provides easy access to the Holy Quran with features that enhance the reading and learning experience. I worked in React Native to manage and handle the core business logic of the mobile app.',
                                style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 7,
                                  fontWeight: FontWeight.normal,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.only(top: size.height * 0.012),
                        child: Row(
                          children: [
                            Text(
                              'Bissi Player',
                              style: TextStyle(
                                color: Colors.black,
                                fontSize: 8,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 3),
                      Padding(
                        padding: EdgeInsets.only(top: 0),
                        child: Row(
                          children: [
                            Expanded(
                              child: Text(
                                'Bissi Player is an Africa-based streaming app that allows users to watch movies and news online using IPTV APIs. The app was built with both Pro and Lite versions to cater to different user needs. I worked as the CTO, leading development and overseeing the end-to-end implementation.',
                                style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 7,
                                  fontWeight: FontWeight.normal,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.only(top: size.height * 0.012),
                        child: Row(
                          children: [
                            Text(
                              'Kamaee',
                              style: TextStyle(
                                color: Colors.black,
                                fontSize: 8,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 3),
                      Padding(
                        padding: EdgeInsets.only(top: 0),
                        child: Row(
                          children: [
                            Expanded(
                              child: Text(
                                'Kamaee is a local Pakistani online marketplace app, inspired by platforms like Fiverr, where users can offer and hire services. It enables freelancers and clients to connect easily within the local ecosystem. I worked in React Native to manage and implement the business logic of the application.',
                                style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 7,
                                  fontWeight: FontWeight.normal,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.only(top: size.height * 0.012),
                        child: Row(
                          children: [
                            Text(
                              'WirdBook',
                              style: TextStyle(
                                color: Colors.black,
                                fontSize: 8,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 3),
                      Padding(
                        padding: EdgeInsets.only(top: 0),
                        child: Row(
                          children: [
                            Expanded(
                              child: Text(
                                'The Wird Book is a spiritual guide of daily litanies rooted in Prophetic traditions, compiled by Shaykh Hazem Abughazaleh. It serves as an accessible path for seekers of God, inspired by the teachings of Imam Abulhasan Al-Shadhili.',
                                style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 7,
                                  fontWeight: FontWeight.normal,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 20),
                  // Template Info Card
                  // Container(
                  //   width: double.infinity,
                  //   padding: const EdgeInsets.all(20),
                  //   decoration: BoxDecoration(
                  //     color: AppColors.lightGrey,
                  //     borderRadius: BorderRadius.circular(12),
                  //     border: Border.all(color: AppColors.mediumGrey),
                  //   ),
                  //   child: Column(
                  //     crossAxisAlignment: CrossAxisAlignment.start,
                  //     children: [
                  //       Row(
                  //         children: [
                  //           Container(
                  //             padding: const EdgeInsets.symmetric(
                  //               horizontal: 16,
                  //               vertical: 8,
                  //             ),
                  //             decoration: BoxDecoration(
                  //               // color: _getTemplateColor(4).withOpacity(0.1),
                  //               borderRadius: BorderRadius.circular(20),
                  //               border: Border.all(
                  //                 // color: _getTemplateColor(4).withOpacity(0.3),
                  //                 width: 1,
                  //               ),
                  //             ),
                  //             child: Text(
                  //               'Simple',
                  //               style: TextStyle(
                  //                 // color: _getTemplateColor(4),
                  //                 fontSize: 13,
                  //                 fontWeight: FontWeight.w700,
                  //                 fontFamily: 'Sora',
                  //               ),
                  //             ),
                  //           ),
                  //           const Spacer(),
                  //           Container(
                  //             padding: const EdgeInsets.symmetric(
                  //               horizontal: 12,
                  //               vertical: 6,
                  //             ),
                  //             decoration: BoxDecoration(
                  //               color: AppColors.primaryPurple.withOpacity(0.1),
                  //               borderRadius: BorderRadius.circular(20),
                  //             ),
                  //             child: Row(
                  //               children: [
                  //                 Icon(
                  //                   Icons.check_circle,
                  //                   color: AppColors.primaryPurple,
                  //                   size: 16,
                  //                 ),
                  //                 const SizedBox(width: 6),
                  //                 Text(
                  //                   'Selected',
                  //                   style: TextStyle(
                  //                     color: AppColors.primaryPurple,
                  //                     fontSize: 10,
                  //                     fontWeight: FontWeight.w600,
                  //                     fontFamily: 'Sora',
                  //                   ),
                  //                 ),
                  //               ],
                  //             ),
                  //           ),
                  //         ],
                  //       ),
                  //       const SizedBox(height: 16),
                  //       Text(
                  //         'Simple Format',
                  //         style: TextStyle(
                  //           fontWeight: FontWeight.w700,
                  //           fontSize: 20,
                  //           fontFamily: 'Sora',
                  //           color: AppColors.textPrimary,
                  //           height: 1.3,
                  //         ),
                  //       ),
                  //       const SizedBox(height: 12),
                  //       Text(
                  //         'Simple resume layout for conservative industries, which is a minimalistic upgrade from the traditional resumes',
                  //         style: TextStyle(
                  //           color: AppColors.textSecondary,
                  //           fontSize: 15,
                  //           fontFamily: 'Sora',
                  //           height: 1.5,
                  //         ),
                  //       ),
                  //     ],
                  //   ),
                  // ),
                  // SizedBox(height: 20),
                  // _buildCustomizeButton(4),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
