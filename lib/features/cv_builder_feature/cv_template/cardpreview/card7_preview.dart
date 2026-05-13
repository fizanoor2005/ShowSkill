import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class Card7Preview extends StatelessWidget {
  const Card7Preview({super.key});

  @override
  Widget build(BuildContext context) {
    return Material(
      child: SingleChildScrollView(
        child: Container(
          width: double.infinity,
          color: Colors.white,
          padding: EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                "ARHAM SARWAR",
                style: GoogleFonts.openSans(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF004F8B),
                ),
              ),
             
              SizedBox(height: 10),
              
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Row(
                    children: [
                      Container(
                        height: 5,
                        width: 5,
                        decoration: BoxDecoration(
                          color: Colors.blue[800],
                          shape: BoxShape.circle,
                        ),
                      ),
                      SizedBox(width: 2),
                      Text(
                        "Punjab, Pakistan  ",
                        style: GoogleFonts.openSans(
                          fontSize: 7,
                          fontWeight: FontWeight.w600,
                          color: Colors.blue[800],
                        ),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Container(
                        height: 5,
                        width: 5,
                        decoration: BoxDecoration(
                          color: Colors.blue[800],
                          shape: BoxShape.circle,
                        ),
                      ),
                      SizedBox(width: 2),
                      Text(
                        "arhamsarwar@gmail.com  ",
                        style: GoogleFonts.openSans(
                          fontSize: 7,
                          fontWeight: FontWeight.w600,
                          color: Colors.blue[800],
                        ),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Container(
                        height: 5,
                        width: 5,
                        decoration: BoxDecoration(
                          color: Colors.blue[800],
                          shape: BoxShape.circle,
                        ),
                      ),
                      SizedBox(width: 2),
                      Text(
                        "+92 308 4695012  ",
                        style: GoogleFonts.openSans(
                          fontSize: 7,
                          fontWeight: FontWeight.w600,
                          color: Colors.blue[800],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              SizedBox(height: 2),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    height: 5,
                    width: 5,
                    decoration: BoxDecoration(
                      color: Colors.blue[800],
                      shape: BoxShape.circle,
                    ),
                  ),
                  SizedBox(width: 2),
                  Text(
                    "Linkedin/arhamsarwar",
                    style: GoogleFonts.openSans(
                      fontSize: 7,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF25669C),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 20),

              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    "PROFILE  ",
                    style: GoogleFonts.openSans(
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF25669C),
                    ),
                  ),
                  Expanded(
                    child: Container(
                      height: 1,
                      color: Color(0xFF25669C),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 15),
              Text(
                "Senior Flutter Developer with 6+ years of experience in mobile app development, backend integration, and cloud deployment. Skilled in Flutter, Firebase, CI/CD, and DevOps, with expertise in backend systems and Al solutions.Passionate about building scalable, high-quality applications that drive innovation.",
                style: GoogleFonts.openSans(
                  fontSize: 7,
                  fontWeight: FontWeight.w500,
                ),
              ),
              SizedBox(height: 15),

             Row(
  crossAxisAlignment: CrossAxisAlignment.end,
  children: [
    Text(
      "WORK EXPERIENCE ",
      style: GoogleFonts.openSans(
        fontSize: 10,
        fontWeight: FontWeight.bold,
        color: Color(0xFF25669C),
      ),
    ),
    Expanded(
      child: Container(
        height: 1,
        color: Color(0xFF25669C),
      ),
    ),
  ],
),
SizedBox(height: 15),

// Experience 1
Row(
  mainAxisAlignment: MainAxisAlignment.spaceBetween,
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
    Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  "Full Stack Developer (Flutter + Backend + Deployments) [Promoted]",
                  style: GoogleFonts.openSans(
                    fontSize: 7,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              Text(
                "Sept 2023 - Jan 2025",
                style: GoogleFonts.openSans(
                  fontSize: 7,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          SizedBox(height: 2),
          Text(
            "SecureHops | www.securehops.com",
            style: GoogleFonts.openSans(
              fontSize: 7,
              fontWeight: FontWeight.w500,
            ),
          ),
          SizedBox(height: 2),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 3,
                width: 3,
                margin: EdgeInsets.only(top: 4),
                decoration: BoxDecoration(
                  color: Colors.black,
                  shape: BoxShape.circle,
                ),
              ),
              SizedBox(width: 2),
              Expanded(
                child: Text(
                  "Developed cross-platform mobile apps using Flutter and Firebase.",
                  style: GoogleFonts.openSans(
                    fontSize: 7,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 2),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 3,
                width: 3,
                margin: EdgeInsets.only(top: 4),
                decoration: BoxDecoration(
                  color: Colors.black,
                  shape: BoxShape.circle,
                ),
              ),
              SizedBox(width: 2),
              Expanded(
                child: Text(
                  "Integrated and developed backend APIs (Node.js, Laravel, GraphQL) for scalable applications.",
                  style: GoogleFonts.openSans(
                    fontSize: 7,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 2),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 3,
                width: 3,
                margin: EdgeInsets.only(top: 4),
                decoration: BoxDecoration(
                  color: Colors.black,
                  shape: BoxShape.circle,
                ),
              ),
              SizedBox(width: 2),
              Expanded(
                child: Text(
                  "Implemented CI/CD pipelines and cloud deployments (AWS/GCP).",
                  style: GoogleFonts.openSans(
                    fontSize: 7,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 2),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 3,
                width: 3,
                margin: EdgeInsets.only(top: 4),
                decoration: BoxDecoration(
                  color: Colors.black,
                  shape: BoxShape.circle,
                ),
              ),
              SizedBox(width: 2),
              Expanded(
                child: Text(
                  "Promoted for delivering high-quality solutions and mentoring junior developers.",
                  style: GoogleFonts.openSans(
                    fontSize: 7,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    ),
  ],
),
SizedBox(height: 15),

// Experience 2
Row(
  mainAxisAlignment: MainAxisAlignment.spaceBetween,
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
    Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  "Team Lead (Flutter + Backend) [Promoted]",
                  style: GoogleFonts.openSans(
                    fontSize: 7,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              Text(
                "Jan 2023 - Jan 2025",
                style: GoogleFonts.openSans(
                  fontSize: 7,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          SizedBox(height: 2),
          Text(
            "SecureHops | www.securehops.com",
            style: GoogleFonts.openSans(
              fontSize: 7,
              fontWeight: FontWeight.w500,
            ),
          ),
          SizedBox(height: 2),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 3,
                width: 3,
                margin: EdgeInsets.only(top: 4),
                decoration: BoxDecoration(
                  color: Colors.black,
                  shape: BoxShape.circle,
                ),
              ),
              SizedBox(width: 2),
              Expanded(
                child: Text(
                  "Developed cross-platform mobile apps using Flutter and Firebase.",
                  style: GoogleFonts.openSans(
                    fontSize: 7,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 2),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 3,
                width: 3,
                margin: EdgeInsets.only(top: 4),
                decoration: BoxDecoration(
                  color: Colors.black,
                  shape: BoxShape.circle,
                ),
              ),
              SizedBox(width: 2),
              Expanded(
                child: Text(
                  "Integrated and developed backend APIs (Node.js, Laravel, GraphQL) for scalable applications.",
                  style: GoogleFonts.openSans(
                    fontSize: 7,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 2),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 3,
                width: 3,
                margin: EdgeInsets.only(top: 4),
                decoration: BoxDecoration(
                  color: Colors.black,
                  shape: BoxShape.circle,
                ),
              ),
              SizedBox(width: 2),
              Expanded(
                child: Text(
                  "Implemented CI/CD pipelines and cloud deployments (AWS/GCP).",
                  style: GoogleFonts.openSans(
                    fontSize: 7,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 2),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 3,
                width: 3,
                margin: EdgeInsets.only(top: 4),
                decoration: BoxDecoration(
                  color: Colors.black,
                  shape: BoxShape.circle,
                ),
              ),
              SizedBox(width: 2),
              Expanded(
                child: Text(
                  "Promoted for delivering high-quality solutions and mentoring junior developers.",
                  style: GoogleFonts.openSans(
                    fontSize: 7,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    ),
  ],
),
SizedBox(height: 15),

// Experience 3
Row(
  mainAxisAlignment: MainAxisAlignment.spaceBetween,
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
    Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  "Senior Flutter Developer + Backend [Promoted]",
                  style: GoogleFonts.openSans(
                    fontSize: 7,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              Text(
                "July 2022 - Jan 2025",
                style: GoogleFonts.openSans(
                  fontSize: 7,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          SizedBox(height: 2),
          Text(
            "SecureHops | www.securehops.com",
            style: GoogleFonts.openSans(
              fontSize: 7,
              fontWeight: FontWeight.w500,
            ),
          ),
          SizedBox(height: 2),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 3,
                width: 3,
                margin: EdgeInsets.only(top: 4),
                decoration: BoxDecoration(
                  color: Colors.black,
                  shape: BoxShape.circle,
                ),
              ),
              SizedBox(width: 2),
              Expanded(
                child: Text(
                  "Developed cross-platform mobile apps using Flutter and Firebase.",
                  style: GoogleFonts.openSans(
                    fontSize: 7,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 2),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 3,
                width: 3,
                margin: EdgeInsets.only(top: 4),
                decoration: BoxDecoration(
                  color: Colors.black,
                  shape: BoxShape.circle,
                ),
              ),
              SizedBox(width: 2),
              Expanded(
                child: Text(
                  "Integrated and developed backend APIs (Node.js, Laravel, GraphQL) for scalable applications.",
                  style: GoogleFonts.openSans(
                    fontSize: 7,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 2),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 3,
                width: 3,
                margin: EdgeInsets.only(top: 4),
                decoration: BoxDecoration(
                  color: Colors.black,
                  shape: BoxShape.circle,
                ),
              ),
              SizedBox(width: 2),
              Expanded(
                child: Text(
                  "Implemented CI/CD pipelines and cloud deployments (AWS/GCP).",
                  style: GoogleFonts.openSans(
                    fontSize: 7,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 2),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 3,
                width: 3,
                margin: EdgeInsets.only(top: 4),
                decoration: BoxDecoration(
                  color: Colors.black,
                  shape: BoxShape.circle,
                ),
              ),
              SizedBox(width: 2),
              Expanded(
                child: Text(
                  "Promoted for delivering high-quality solutions and mentoring junior developers.",
                  style: GoogleFonts.openSans(
                    fontSize: 7,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    ),
  ],
),
SizedBox(height: 15),

// Experience 4
Row(
  mainAxisAlignment: MainAxisAlignment.spaceBetween,
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
    Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  "Flutter Developer",
                  style: GoogleFonts.openSans(
                    fontSize: 7,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              Text(
                "April 2024 - Sept 2025",
                style: GoogleFonts.openSans(
                  fontSize: 7,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          SizedBox(height: 2),
          Text(
            "TYDIUP LIMITED",
            style: GoogleFonts.openSans(
              fontSize: 7,
              fontWeight: FontWeight.w500,
            ),
          ),
          SizedBox(height: 2),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 3,
                width: 3,
                margin: EdgeInsets.only(top: 4),
                decoration: BoxDecoration(
                  color: Colors.black,
                  shape: BoxShape.circle,
                ),
              ),
              SizedBox(width: 2),
              Expanded(
                child: Text(
                  "Designed and developed a mobile app to connect customers with on-demand cleaning services across the UK.",
                  style: GoogleFonts.openSans(
                    fontSize: 7,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 2),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 3,
                width: 3,
                margin: EdgeInsets.only(top: 4),
                decoration: BoxDecoration(
                  color: Colors.black,
                  shape: BoxShape.circle,
                ),
              ),
              SizedBox(width: 2),
              Expanded(
                child: Text(
                  "Implemented user-friendly booking, scheduling, and service management features.",
                  style: GoogleFonts.openSans(
                    fontSize: 7,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 2),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 3,
                width: 3,
                margin: EdgeInsets.only(top: 4),
                decoration: BoxDecoration(
                  color: Colors.black,
                  shape: BoxShape.circle,
                ),
              ),
              SizedBox(width: 2),
              Expanded(
                child: Text(
                  "Built secure payment and customer profile modules to streamline the service process.",
                  style: GoogleFonts.openSans(
                    fontSize: 7,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    ),
  ],
),
SizedBox(height: 15),

// Experience 5
Row(
  mainAxisAlignment: MainAxisAlignment.spaceBetween,
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
    Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  "Flutter Developer",
                  style: GoogleFonts.openSans(
                    fontSize: 7,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              Text(
                "Mar 2019 - Jan 2025",
                style: GoogleFonts.openSans(
                  fontSize: 7,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          SizedBox(height: 2),
          Text(
            "Salamgram.inc",
            style: GoogleFonts.openSans(
              fontSize: 7,
              fontWeight: FontWeight.w500,
            ),
          ),
          SizedBox(height: 2),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 3,
                width: 3,
                margin: EdgeInsets.only(top: 4),
                decoration: BoxDecoration(
                  color: Colors.black,
                  shape: BoxShape.circle,
                ),
              ),
              SizedBox(width: 2),
              Expanded(
                child: Text(
                  "As a Flutter Developer, Contributing to the success of Salamly: Muslim Daily App a comprehensive app for Muslimes with 50K + download",
                  style: GoogleFonts.openSans(
                    fontSize: 7,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 2),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 3,
                width: 3,
                margin: EdgeInsets.only(top: 4),
                decoration: BoxDecoration(
                  color: Colors.black,
                  shape: BoxShape.circle,
                ),
              ),
              SizedBox(width: 2),
              Expanded(
                child: Text(
                  "Developed features for daily daily prayers, Quran and Islamic tools to enhance user engagement",
                  style: GoogleFonts.openSans(
                    fontSize: 7,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 2),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 3,
                width: 3,
                margin: EdgeInsets.only(top: 4),
                decoration: BoxDecoration(
                  color: Colors.black,
                  shape: BoxShape.circle,
                ),
              ),
              SizedBox(width: 2),
              Expanded(
                child: Text(
                  "Played a key role in achieving over 50,000 downloads through optimized performance and user-focused updates",
                  style: GoogleFonts.openSans(
                    fontSize: 7,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    ),
  ],
),
SizedBox(height: 15),

// Experience 6
Row(
  mainAxisAlignment: MainAxisAlignment.spaceBetween,
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
    Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  "Flutter Developer",
                  style: GoogleFonts.openSans(
                    fontSize: 7,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              Text(
                "April 2020 - Sept 2022",
                style: GoogleFonts.openSans(
                  fontSize: 7,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          SizedBox(height: 2),
          Text(
            "Fiverr | Upwork",
            style: GoogleFonts.openSans(
              fontSize: 7,
              fontWeight: FontWeight.w500,
            ),
          ),
          SizedBox(height: 2),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 3,
                width: 3,
                margin: EdgeInsets.only(top: 4),
                decoration: BoxDecoration(
                  color: Colors.black,
                  shape: BoxShape.circle,
                ),
              ),
              SizedBox(width: 2),
              Expanded(
                child: Text(
                  "Worked as a Freelance Flutter Developer on Fiverr, Upwork delivering high quality flutter and backend solutions.",
                  style: GoogleFonts.openSans(
                    fontSize: 7,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 2),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 3,
                width: 3,
                margin: EdgeInsets.only(top: 4),
                decoration: BoxDecoration(
                  color: Colors.black,
                  shape: BoxShape.circle,
                ),
              ),
              SizedBox(width: 2),
              Expanded(
                child: Text(
                  "Completed diverse projects with a focus on mobile apps, APIs, and scalable backend systems",
                  style: GoogleFonts.openSans(
                    fontSize: 7,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 2),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 3,
                width: 3,
                margin: EdgeInsets.only(top: 4),
                decoration: BoxDecoration(
                  color: Colors.black,
                  shape: BoxShape.circle,
                ),
              ),
              SizedBox(width: 2),
              Expanded(
                child: Text(
                  "Maintained a Strong reputation through timely delivery, attention to detail, and excellent client communication",
                  style: GoogleFonts.openSans(
                    fontSize: 7,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 2),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 3,
                width: 3,
                margin: EdgeInsets.only(top: 4),
                decoration: BoxDecoration(
                  color: Colors.black,
                  shape: BoxShape.circle,
                ),
              ),
              SizedBox(width: 2),
              Expanded(
                child: Text(
                  "Helped clients achieve their goals with tailored, innovative solutions",
                  style: GoogleFonts.openSans(
                    fontSize: 7,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    ),
  ],
),
SizedBox(height: 15),

Row(
  mainAxisAlignment: MainAxisAlignment.spaceBetween,
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
    Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  "Flutter Developer",
                  style: GoogleFonts.openSans(
                    fontSize: 7,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              Text(
                "Sept 2024 - Dec 2024",
                style: GoogleFonts.openSans(
                  fontSize: 7,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          SizedBox(height: 2),
          Text(
            "Sendsorta",
            style: GoogleFonts.openSans(
              fontSize: 7,
              fontWeight: FontWeight.w500,
            ),
          ),
          SizedBox(height: 2),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 3,
                width: 3,
                margin: EdgeInsets.only(top: 4),
                decoration: BoxDecoration(
                  color: Colors.black,
                  shape: BoxShape.circle,
                ),
              ),
              SizedBox(width: 2),
              Expanded(
                child: Text(
                  "Delivered high-quality solutions with strong technical expertise, ensuring tasks of any size were completed efficiently.",
                  style: GoogleFonts.openSans(
                    fontSize: 7,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 2),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 3,
                width: 3,
                margin: EdgeInsets.only(top: 4),
                decoration: BoxDecoration(
                  color: Colors.black,
                  shape: BoxShape.circle,
                ),
              ),
              SizedBox(width: 2),
              Expanded(
                child: Text(
                  "Applied leadership skills to manage projects holistically and drive team success.",
                  style: GoogleFonts.openSans(
                    fontSize: 7,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 2),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 3,
                width: 3,
                margin: EdgeInsets.only(top: 4),
                decoration: BoxDecoration(
                  color: Colors.black,
                  shape: BoxShape.circle,
                ),
              ),
              SizedBox(width: 2),
              Expanded(
                child: Text(
                  "Contributed proactively by suggesting innovative ideas beyond assigned tickets",
                  style: GoogleFonts.openSans(
                    fontSize: 7,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 2),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 3,
                width: 3,
                margin: EdgeInsets.only(top: 4),
                decoration: BoxDecoration(
                  color: Colors.black,
                  shape: BoxShape.circle,
                ),
              ),
              SizedBox(width: 2),
              Expanded(
                child: Text(
                  "Recognized for being a reliable asset to teams and projects in Flutter/FlutterFlow development.",
                  style: GoogleFonts.openSans(
                    fontSize: 7,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    ),
  ],
),
SizedBox(height: 15),

Row(
  mainAxisAlignment: MainAxisAlignment.spaceBetween,
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
    Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  "Senior Flutter Developer",
                  style: GoogleFonts.openSans(
                    fontSize: 7,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              Text(
                "2023 - Present",
                style: GoogleFonts.openSans(
                  fontSize: 7,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          SizedBox(height: 2),
          Text(
            "NubesSIM",
            style: GoogleFonts.openSans(
              fontSize: 7,
              fontWeight: FontWeight.w500,
            ),
          ),
          SizedBox(height: 2),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 3,
                width: 3,
                margin: EdgeInsets.only(top: 4),
                decoration: BoxDecoration(
                  color: Colors.black,
                  shape: BoxShape.circle,
                ),
              ),
              SizedBox(width: 2),
              Expanded(
                child: Text(
                  "Developed the Nubes app for online eSIM purchase and global usage.",
                  style: GoogleFonts.openSans(
                    fontSize: 7,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 2),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 3,
                width: 3,
                margin: EdgeInsets.only(top: 4),
                decoration: BoxDecoration(
                  color: Colors.black,
                  shape: BoxShape.circle,
                ),
              ),
              SizedBox(width: 2),
              Expanded(
                child: Text(
                  "Implemented secure transactions, account management, and eSIM activation features.",
                  style: GoogleFonts.openSans(
                    fontSize: 7,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 2),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 3,
                width: 3,
                margin: EdgeInsets.only(top: 4),
                decoration: BoxDecoration(
                  color: Colors.black,
                  shape: BoxShape.circle,
                ),
              ),
              SizedBox(width: 2),
              Expanded(
                child: Text(
                  "Delivered a reliable Flutter solution enabling worldwide connectivity.",
                  style: GoogleFonts.openSans(
                    fontSize: 7,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    ),
  ],
),
SizedBox(height: 15),

Row(
  mainAxisAlignment: MainAxisAlignment.spaceBetween,
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
    Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  "Flutter Developer",
                  style: GoogleFonts.openSans(
                    fontSize: 7,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              Text(
                "Dec 2024 - Present",
                style: GoogleFonts.openSans(
                  fontSize: 7,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          SizedBox(height: 2),
          Text(
            "WeTeach",
            style: GoogleFonts.openSans(
              fontSize: 7,
              fontWeight: FontWeight.w500,
            ),
          ),
          SizedBox(height: 2),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 3,
                width: 3,
                margin: EdgeInsets.only(top: 4),
                decoration: BoxDecoration(
                  color: Colors.black,
                  shape: BoxShape.circle,
                ),
              ),
              SizedBox(width: 2),
              Expanded(
                child: Text(
                  "Developed and launched an app with 5K+ downloads and a 12+ content rating.",
                  style: GoogleFonts.openSans(
                    fontSize: 7,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 2),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 3,
                width: 3,
                margin: EdgeInsets.only(top: 4),
                decoration: BoxDecoration(
                  color: Colors.black,
                  shape: BoxShape.circle,
                ),
              ),
              SizedBox(width: 2),
              Expanded(
                child: Text(
                  "Built a platform enabling users to sign up and earn by sharing their knowledge and skills.",
                  style: GoogleFonts.openSans(
                    fontSize: 7,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 2),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 3,
                width: 3,
                margin: EdgeInsets.only(top: 4),
                decoration: BoxDecoration(
                  color: Colors.black,
                  shape: BoxShape.circle,
                ),
              ),
              SizedBox(width: 2),
              Expanded(
                child: Text(
                  "Integrated features for learners to hire experts for quick professional guidance.",
                  style: GoogleFonts.openSans(
                    fontSize: 7,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 2),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 3,
                width: 3,
                margin: EdgeInsets.only(top: 4),
                decoration: BoxDecoration(
                  color: Colors.black,
                  shape: BoxShape.circle,
                ),
              ),
              SizedBox(width: 2),
              Expanded(
                child: Text(
                  "Designed solutions that help users solve problems efficiently and gain the right direction.",
                  style: GoogleFonts.openSans(
                    fontSize: 7,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    ),
  ],
),
SizedBox(height: 15),

// Experience 9
Row(
  mainAxisAlignment: MainAxisAlignment.spaceBetween,
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
    Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  "CTO & Flutter Developer",
                  style: GoogleFonts.openSans(
                    fontSize: 7,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              Text(
                "2023 - Present",
                style: GoogleFonts.openSans(
                  fontSize: 7,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          SizedBox(height: 2),
          Text(
            "Harry Clark",
            style: GoogleFonts.openSans(
              fontSize: 7,
              fontWeight: FontWeight.w500,
            ),
          ),
          SizedBox(height: 2),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 3,
                width: 3,
                margin: EdgeInsets.only(top: 4),
                decoration: BoxDecoration(
                  color: Colors.black,
                  shape: BoxShape.circle,
                ),
              ),
              SizedBox(width: 2),
              Expanded(
                child: Text(
                  "Currently working as a CTO & Senior Flutter Developer for an Islamic App, Wirdbook, with over 10,000 downloads",
                  style: GoogleFonts.openSans(
                    fontSize: 7,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 2),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 3,
                width: 3,
                margin: EdgeInsets.only(top: 4),
                decoration: BoxDecoration(
                  color: Colors.black,
                  shape: BoxShape.circle,
                ),
              ),
              SizedBox(width: 2),
              Expanded(
                child: Text(
                  "Built and maintained core features using Flutter and APIs, improving load times 70% and boosting user retension",
                  style: GoogleFonts.openSans(
                    fontSize: 7,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 2),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 3,
                width: 3,
                margin: EdgeInsets.only(top: 4),
                decoration: BoxDecoration(
                  color: Colors.black,
                  shape: BoxShape.circle,
                ),
              ),
              SizedBox(width: 2),
              Expanded(
                child: Text(
                  "Focused on delivering a spiritually enriching experience with design and innovative features",
                  style: GoogleFonts.openSans(
                    fontSize: 7,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 2),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 3,
                width: 3,
                margin: EdgeInsets.only(top: 4),
                decoration: BoxDecoration(
                  color: Colors.black,
                  shape: BoxShape.circle,
                ),
              ),
              SizedBox(width: 2),
              Expanded(
                child: Text(
                  "Achieved 10K+ downloads through robust performance, user engagement and continuous updates",
                  style: GoogleFonts.openSans(
                    fontSize: 7,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    ),
  ],
),
SizedBox(height: 15),

// Experience 10
Row(
  mainAxisAlignment: MainAxisAlignment.spaceBetween,
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
    Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  "CTO & FlutterFlow Developer",
                  style: GoogleFonts.openSans(
                    fontSize: 7,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              Text(
                "2023 - Present",
                style: GoogleFonts.openSans(
                  fontSize: 7,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          SizedBox(height: 2),
          Text(
            "Griot Connects",
            style: GoogleFonts.openSans(
              fontSize: 7,
              fontWeight: FontWeight.w500,
            ),
          ),
          SizedBox(height: 2),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 3,
                width: 3,
                margin: EdgeInsets.only(top: 4),
                decoration: BoxDecoration(
                  color: Colors.black,
                  shape: BoxShape.circle,
                ),
              ),
              SizedBox(width: 2),
              Expanded(
                child: Text(
                  "Developed a mobile app for users to buy and sell eBooks online.",
                  style: GoogleFonts.openSans(
                    fontSize: 7,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 2),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 3,
                width: 3,
                margin: EdgeInsets.only(top: 4),
                decoration: BoxDecoration(
                  color: Colors.black,
                  shape: BoxShape.circle,
                ),
              ),
              SizedBox(width: 2),
              Expanded(
                child: Text(
                  "Implemented secure authentication, payment integration, and digital library management.",
                  style: GoogleFonts.openSans(
                    fontSize: 7,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 2),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 3,
                width: 3,
                margin: EdgeInsets.only(top: 4),
                decoration: BoxDecoration(
                  color: Colors.black,
                  shape: BoxShape.circle,
                ),
              ),
              SizedBox(width: 2),
              Expanded(
                child: Text(
                  "Enabled easy upload, search, and purchase of eBooks with a smooth user experience.",
                  style: GoogleFonts.openSans(
                    fontSize: 7,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 2),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 3,
                width: 3,
                margin: EdgeInsets.only(top: 4),
                decoration: BoxDecoration(
                  color: Colors.black,
                  shape: BoxShape.circle,
                ),
              ),
              SizedBox(width: 2),
              Expanded(
                child: Text(
                  "Built a scalable FlutterFlow-based solution to support growing user and content needs.",
                  style: GoogleFonts.openSans(
                    fontSize: 7,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    ),
  ],
),
SizedBox(height: 15),

// Experience 11
Row(
  mainAxisAlignment: MainAxisAlignment.spaceBetween,
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
    Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  "Senior Flutter & Backend Developer",
                  style: GoogleFonts.openSans(
                    fontSize: 7,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              Text(
                "2023 - Present",
                style: GoogleFonts.openSans(
                  fontSize: 7,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],

          ),
          SizedBox(height: 2),
          Text(
            "OnPlo",
            style: GoogleFonts.openSans(
              fontSize: 7,
              fontWeight: FontWeight.w500,
            ),
          ),
          SizedBox(height: 2),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 3,
                width: 3,
                margin: EdgeInsets.only(top: 4),
                decoration: BoxDecoration(
                  color: Colors.black,
                  shape: BoxShape.circle,
                ),
              ),
              SizedBox(width: 2),
              Expanded(
                child: Text(
                  "Built a secure all-in-one platform with chat, storage, jobs, accounts, and payments.",
                  style: GoogleFonts.openSans(
                    fontSize: 7,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 2),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 3,
                width: 3,
                margin: EdgeInsets.only(top: 4),
                decoration: BoxDecoration(
                  color: Colors.black,
                  shape: BoxShape.circle,
                ),
              ),
              SizedBox(width: 2),
              Expanded(
                child: Text(
                  "Developed the Flutter mobile app and NestjS backend for scalability and security.",
                  style: GoogleFonts.openSans(
                    fontSize: 7,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 2),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 3,
                width: 3,
                margin: EdgeInsets.only(top: 4),
                decoration: BoxDecoration(
                  color: Colors.black,
                  shape: BoxShape.circle,
                ),
              ),
              SizedBox(width: 2),
              Expanded(
                child: Text(
                  "Delivered a unified digital solution under one roof.",
                  style: GoogleFonts.openSans(
                    fontSize: 7,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    ),
  ],
),
SizedBox(height: 15),


            // PROJECTS SECTION
Row(
  crossAxisAlignment: CrossAxisAlignment.end,
  children: [
    Text(
      "PROJECTS ",
      style: GoogleFonts.openSans(
        fontSize: 10,
        fontWeight: FontWeight.bold,
        color: Color(0xFF25669C),
      ),
    ),
    Expanded(
      child: Container(
        height: 1,
        color: Color(0xFF25669C),
      ),
    ),
  ],
),
SizedBox(height: 15),


Column(
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
    Text(
      "Sendsorta",
      style: GoogleFonts.openSans(
        fontSize: 7,
        fontWeight: FontWeight.bold,
      ),
    ),
    SizedBox(height: 2),
    Text(
      "Complete Functional App",
      style: GoogleFonts.openSans(
        fontSize: 7,
        fontWeight: FontWeight.w500,
      ),
    ),
    SizedBox(height: 2),
    Text(
      "SENDSORTA is a dedicated parent-carer app that provides personalized guidance, 24/7 support, and expert-led resources for raising children with special needs.It empowers families with tools to manage education, care,and development in an accessible and holistic way.",
      style: GoogleFonts.openSans(
        fontSize: 7,
        fontWeight: FontWeight.w500,
      ),
    ),
  ],
),
SizedBox(height: 15),



Column(
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
    Text(
      "Griot Connects",
      style: GoogleFonts.openSans(
        fontSize: 7,
        fontWeight: FontWeight.bold,
      ),
    ),
    SizedBox(height: 2),
    Text(
      "Complete Functional App",
      style: GoogleFonts.openSans(
        fontSize: 7,
        fontWeight: FontWeight.w500,
      ),
    ),
    SizedBox(height: 2),
    Text(
      "Griot Connects is an online platform to sell and purchase eBooks with ease, bringing authors and readers together in one place. It empowers storytellers to share their works globally while giving readers instant access to meaningful digital content.",
      style: GoogleFonts.openSans(
        fontSize: 7,
        fontWeight: FontWeight.w500,
      ),
    ),
  ],
),
SizedBox(height: 15),


Column(
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
    Text(
      "CircleUp",
      style: GoogleFonts.openSans(
        fontSize: 7,
        fontWeight: FontWeight.bold,
      ),
    ),
    SizedBox(height: 2),
    Text(
      "Complete Functional App",
      style: GoogleFonts.openSans(
        fontSize: 7,
        fontWeight: FontWeight.w500,
      ),
    ),
    SizedBox(height: 2),
    Text(
      "The JOBs platform connects students with employment opportunities while e employers to post jobs easily. Built with Flutter, it features a mobile app for students and a web-based panel for employees and admins with full control and management",
      style: GoogleFonts.openSans(
        fontSize: 7,
        fontWeight: FontWeight.w500,
      ),
    ),
  ],
),
SizedBox(height: 15),

Column(
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
    Text(
      "OnFekwa",
      style: GoogleFonts.openSans(
        fontSize: 7,
        fontWeight: FontWeight.bold,
      ),
    ),
    SizedBox(height: 2),
    Text(
      "Complete Functional App",
      style: GoogleFonts.openSans(
        fontSize: 7,
        fontWeight: FontWeight.w500,
      ),
    ),
    SizedBox(height: 2),
    Text(
      "OnFekwa is a French mobile app designed to help users discover the best nearby places based on their current location. I contributed as a Senior FlutterFlow Developer, focusing on building smooth and intuitive user experiences. The app is set to launch soon, bringing local discovery to users in France.",
      style: GoogleFonts.openSans(
        fontSize: 7,
        fontWeight: FontWeight.w500,
      ),
    ),
  ],
),
SizedBox(height: 15),

Column(
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
    Text(
      "Hikary",
      style: GoogleFonts.openSans(
        fontSize: 7,
        fontWeight: FontWeight.bold,
      ),
    ),
    SizedBox(height: 2),
    Text(
      "Complete Functional App",
      style: GoogleFonts.openSans(
        fontSize: 7,
        fontWeight: FontWeight.w500,
      ),
    ),
    SizedBox(height: 2),
    Text(
      "Hikary is a smart vehicle management app that helps users track current,past, and future maintenance schedules. it allows monitoring of vehicle condition, mileage, and overall performance from a single platform. I worked as a Senior Flutter Developer, ensuring smooth functionality and a user-friendly experience.",
      style: GoogleFonts.openSans(
        fontSize: 7,
        fontWeight: FontWeight.w500,
      ),
    ),
  ],
),
SizedBox(height: 15),

Column(
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
    Text(
      "Yobbalema",
      style: GoogleFonts.openSans(
        fontSize: 7,
        fontWeight: FontWeight.bold,
      ),
    ),
    SizedBox(height: 2),
    Text(
      "Complete Functional App",
      style: GoogleFonts.openSans(
        fontSize: 7,
        fontWeight: FontWeight.w500,
      ),
    ),
    SizedBox(height: 2),
    Text(
      "Yobbalema is an online driving app that connects customers with drivers for convenient rides. I worked as an Ionic Developer (Capacitor), focusing on fixing critical issues and ensuring smooth functionality. The app is available on both Android and iOS platforms.",
      style: GoogleFonts.openSans(
        fontSize: 7,
        fontWeight: FontWeight.w500,
      ),
    ),
  ],
),
SizedBox(height: 15),

Column(
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
    Text(
      "Mutaqi Quran App",
      style: GoogleFonts.openSans(
        fontSize: 7,
        fontWeight: FontWeight.bold,
      ),
    ),
    SizedBox(height: 2),
    Text(
      "Complete Functional App",
      style: GoogleFonts.openSans(
        fontSize: 7,
        fontWeight: FontWeight.w500,
      ),
    ),
    SizedBox(height: 2),
    Text(
      "Mutagi Quran App is a digital Quran application serving a large and growing community of users. it provides easy access to the Holy Quran with features that enhance the reading and learning experience. I worked in React Native o manage and handle the core business logic of the mobile app.",
      style: GoogleFonts.openSans(
        fontSize: 7,
        fontWeight: FontWeight.w500,
      ),
    ),
  ],
),
SizedBox(height: 15),

Column(
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
    Text(
      "Bissi Player",
      style: GoogleFonts.openSans(
        fontSize: 7,
        fontWeight: FontWeight.bold,
      ),
    ),
    SizedBox(height: 2),
    Text(
      "Complete Functional App",
      style: GoogleFonts.openSans(
        fontSize: 7,
        fontWeight: FontWeight.w500,
      ),
    ),
    SizedBox(height: 2),
    Text(
      "Bissi Player is an Africa-based streaming app that allows users to watch, movies and news online using IPTV APIs. The app was built with both Pro and Lite versions to cater to different user needs. I worked as the CTO, leading development and overseeing the end-to-end implementation",
      style: GoogleFonts.openSans(
        fontSize: 7,
        fontWeight: FontWeight.w500,
      ),
    ),
  ],
),
SizedBox(height: 15),

Column(
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
    Text(
      "Kamaee",
      style: GoogleFonts.openSans(
        fontSize: 7,
        fontWeight: FontWeight.bold,
      ),
    ),
    SizedBox(height: 2),
    Text(
      "Complete Functional App",
      style: GoogleFonts.openSans(
        fontSize: 7,
        fontWeight: FontWeight.w500,
      ),
    ),
    SizedBox(height: 2),
    Text(
      "Kamaee is a local Pakistani online marketplace app, inspired by platforms like for drivers to monitor routes and Fiverr, where users can offer and hire services. It enables freelancers and clients to connect easily within the local ecosystem. I worked in React Native to manage and implement the business logic of the application.",
      style: GoogleFonts.openSans(
        fontSize: 7,
        fontWeight: FontWeight.w500,
      ),
    ),
  ],
),
SizedBox(height: 15),

Column(
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
    Text(
      "WirdBook",
      style: GoogleFonts.openSans(
        fontSize: 7,
        fontWeight: FontWeight.bold,
      ),
    ),
    SizedBox(height: 2),
    Text(
      "Complete Functional App",
      style: GoogleFonts.openSans(
        fontSize: 7,
        fontWeight: FontWeight.w500,
      ),
    ),
    SizedBox(height: 2),
    Text(
      "The Wird Book is a spiritual guide of daily litanies rooted in Prophetic traditions, compiled by Shaykh Hazem Abughazaleh. It serves as an accessible path for seekers of God, inspired by the teachings of Imam Abulhasan Al-Shadhili.",
      style: GoogleFonts.openSans(
        fontSize: 7,
        fontWeight: FontWeight.w500,
      ),
    ),
  ],
),
SizedBox(height: 15),

// Project 11
Column(
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
    Text(
      "WeTeachs",
      style: GoogleFonts.openSans(
        fontSize: 7,
        fontWeight: FontWeight.bold,
      ),
    ),
    SizedBox(height: 2),
    Text(
      "Complete Functional App",
      style: GoogleFonts.openSans(
        fontSize: 7,
        fontWeight: FontWeight.w500,
      ),
    ),
    SizedBox(height: 2),
    Text(
      "Sign up and earn by sharing your knowledge-any skill you've learned could help someone in need. If you're stuck and can't solve a problem, hire an expert for quick, professional guidance to get you on the right path.",
      style: GoogleFonts.openSans(
        fontSize: 7,
        fontWeight: FontWeight.w500,
      ),
    ),
  ],
),
SizedBox(height: 15),

// Project 12
Column(
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
    Text(
      "Nubes App",
      style: GoogleFonts.openSans(
        fontSize: 7,
        fontWeight: FontWeight.bold,
      ),
    ),
    SizedBox(height: 2),
    Text(
      "Complete Functional App",
      style: GoogleFonts.openSans(
        fontSize: 7,
        fontWeight: FontWeight.w500,
      ),
    ),
    SizedBox(height: 2),
    Text(
      "A seamless platform to purchase eSIMs online and use them worldwide without the hassle of physical SIM cards. It offers instant connectivity, global coverage, and easy activation for travelers and professionals.",
      style: GoogleFonts.openSans(
        fontSize: 7,
        fontWeight: FontWeight.w500,
      ),
    ),
  ],
),
SizedBox(height: 15),

Column(
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
    Text(
      "OnPlo",
      style: GoogleFonts.openSans(
        fontSize: 7,
        fontWeight: FontWeight.bold,
      ),
    ),
    SizedBox(height: 2),
    Text(
      "Complete Functional App",
      style: GoogleFonts.openSans(
        fontSize: 7,
        fontWeight: FontWeight.w500,
      ),
    ),
    SizedBox(height: 2),
    Text(
      "OnPlo is a digital ecosystem designed to keep user data and activities secure under one platform. It brings together chat, storage, jobs, accounts, and payments all in one roof. I am working as a Senior Flutter Developer and Backend NestJS Developer, building a seamless and secure experience.",
      style: GoogleFonts.openSans(
        fontSize: 7,
        fontWeight: FontWeight.w500,
      ),
    ),
  ],
),
SizedBox(height: 15),

Column(
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
    Text(
      "Hp Appen Production",
      style: GoogleFonts.openSans(
        fontSize: 7,
        fontWeight: FontWeight.bold,
      ),
    ),
    SizedBox(height: 2),
    Text(
      "Hpappen, a Swedish-based MCQ website, is your go-to platform for efficient slaybus preparation, offering a streamlined and comprehensive approach to mastering multiple-choice questions",
      style: GoogleFonts.openSans(
        fontSize: 7,
        fontWeight: FontWeight.w500,
      ),
    ),
  ],
),
SizedBox(height: 15),

Column(
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
    Text(
      "United Proposal",
      style: GoogleFonts.openSans(
        fontSize: 7,
        fontWeight: FontWeight.bold,
      ),
    ),
    SizedBox(height: 2),
    Text(
      "Full Stack (Frontend+Backend)",
      style: GoogleFonts.openSans(
        fontSize: 7,
        fontWeight: FontWeight.w500,
      ),
    ),
    SizedBox(height: 2),
    Text(
      "United Proposal is an online matchmaking platform facilitating the search for ideal life partners while also offering features like discovering wedding venues and related services. The comprehensive app includes an admin panel developed in Flutter web for efficient management and control.",
      style: GoogleFonts.openSans(
        fontSize: 7,
        fontWeight: FontWeight.w500,
      ),
    ),
  ],
),
SizedBox(height: 15),
Column(
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
    Text(
      "PricePro",
      style: GoogleFonts.openSans(
        fontSize: 7,
        fontWeight: FontWeight.bold,
      ),
    ),
    SizedBox(height: 2),
    Text(
      "Specific Sections",
      style: GoogleFonts.openSans(
        fontSize: 7,
        fontWeight: FontWeight.w500,
      ),
    ),
    SizedBox(height: 2),
    Text(
      "Application to manage menus of different branches of restaurant. Copy/Move items across branches and set different rates.",
      style: GoogleFonts.openSans(
        fontSize: 7,
        fontWeight: FontWeight.w500,
      ),
    ),
  ],
),
SizedBox(height: 15),


Column(
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
    Text(
      "Umazing",
      style: GoogleFonts.openSans(
        fontSize: 7,
        fontWeight: FontWeight.bold,
      ),
    ),
    SizedBox(height: 2),
    Text(
      "Complete Functional App",
      style: GoogleFonts.openSans(
        fontSize: 7,
        fontWeight: FontWeight.w500,
      ),
    ),
    SizedBox(height: 2),
    Text(
      "Umazing is a feature-rich eCommerce app built to provide users with a seamless online shopping experience. It offers product browsing, secure payments, and smooth order management within one platform. I worked as a Senior Flutter Developer at Umazing, focusing on building a high- performing and user-friendly app.",
      style: GoogleFonts.openSans(
        fontSize: 7,
        fontWeight: FontWeight.w500,
      ),
    ),
  ],
),
SizedBox(height: 15),

// Project 15
Column(
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
    Text(
      "Visual Fraction Calculator",
      style: GoogleFonts.openSans(
        fontSize: 7,
        fontWeight: FontWeight.bold,
      ),
    ),
    SizedBox(height: 2),
    Text(
      "Complete Functional App",
      style: GoogleFonts.openSans(
        fontSize: 7,
        fontWeight: FontWeight.w500,
      ),
    ),
    SizedBox(height: 2),
    Text(
      "Visual Fraction Calculator is a mobile app designed to make fraction calculations easy and accessible on the go. It was developed for both Android and iOS platforms, providing a simple yet powerful tool for students and professionals. I contributed to building and refining the app to deliver accurate and user-friendly functionality.",
      style: GoogleFonts.openSans(
        fontSize: 7,
        fontWeight: FontWeight.w500,
      ),
    ),
  ],
),
SizedBox(height: 15),

// Continue with remaining projects...
Column(
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
    Text(
      "Rafeal",
      style: GoogleFonts.openSans(
        fontSize: 7,
        fontWeight: FontWeight.bold,
      ),
    ),
    SizedBox(height: 2),
    Text(
      "Complete Functional App",
      style: GoogleFonts.openSans(
        fontSize: 7,
        fontWeight: FontWeight.w500,
      ),
    ),
    SizedBox(height: 2),
    Text(
      "Rafeal is a mobile app developed for small organizations to streamline business formula calculations. It helps users analyze data and predict potential correlations for smarter decision-making. The app is designed to be efficient, accurate, and user-friendly for professional use.",
      style: GoogleFonts.openSans(
        fontSize: 7,
        fontWeight: FontWeight.w500,
      ),
    ),
  ],
),
SizedBox(height: 15),
// Project 16
Column(
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
    Text(
      "PizzaPlay",
      style: GoogleFonts.openSans(
        fontSize: 7,
        fontWeight: FontWeight.bold,
      ),
    ),
    SizedBox(height: 2),
    Text(
      "Complete Functional App",
      style: GoogleFonts.openSans(
        fontSize: 7,
        fontWeight: FontWeight.w500,
      ),
    ),
    SizedBox(height: 2),
    Text(
      "PizzaPlay is an Italian app that merges pizza delivery with fun in-app games for customers. I worked as a Flutter and FlutterFlow Developer, integrating dynamic games and improving delivery management.",
      style: GoogleFonts.openSans(
        fontSize: 7,
        fontWeight: FontWeight.w500,
      ),
    ),
  ],
),
SizedBox(height: 15),

// Project 17
Column(
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
    Text(
      "FAMS",
      style: GoogleFonts.openSans(
        fontSize: 7,
        fontWeight: FontWeight.bold,
      ),
    ),
    SizedBox(height: 2),
    Text(
      "Complete Functional App",
      style: GoogleFonts.openSans(
        fontSize: 7,
        fontWeight: FontWeight.w500,
      ),
    ),
    SizedBox(height: 2),
    Text(
      "FAMS is a live tracking app built for drivers to monitor routes and performance. I worked as a Flutter Developer, fixing major bugs and improving the real-time tracking features.",
      style: GoogleFonts.openSans(
        fontSize: 7,
        fontWeight: FontWeight.w500,
      ),
    ),
  ],
),
SizedBox(height: 15),

// Project 18
Column(
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
    Text(
      "BargainEx",
      style: GoogleFonts.openSans(
        fontSize: 7,
        fontWeight: FontWeight.bold,
      ),
    ),
    SizedBox(height: 2),
    Text(
      "Complete Functional App",
      style: GoogleFonts.openSans(
        fontSize: 7,
        fontWeight: FontWeight.w500,
      ),
    ),
    SizedBox(height: 2),
    Text(
      "Bargain Exchange is your ultimate platform for buying and selling, offering a diverse range of categories from electronics to fashion and collectibles.",
      style: GoogleFonts.openSans(
        fontSize: 7,
        fontWeight: FontWeight.w500,
      ),
    ),
  ],
),
SizedBox(height: 15),

// Project 19
Column(
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
    Text(
      "Salamy",
      style: GoogleFonts.openSans(
        fontSize: 7,
        fontWeight: FontWeight.bold,
      ),
    ),
    SizedBox(height: 2),
    Text(
      "Specific Sections",
      style: GoogleFonts.openSans(
        fontSize: 7,
        fontWeight: FontWeight.w500,
      ),
    ),
    SizedBox(height: 2),
    Text(
      "Discover the ultimate Islamic app for Quran reading, Islamic quotes, and social networking.",
      style: GoogleFonts.openSans(
        fontSize: 7,
        fontWeight: FontWeight.w500,
      ),
    ),
  ],
),
SizedBox(height: 15),

// Project 20
Column(
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
    Text(
      "ohReady",
      style: GoogleFonts.openSans(
        fontSize: 7,
        fontWeight: FontWeight.bold,
      ),
    ),
    SizedBox(height: 2),
    Text(
      "Complete Functional App",
      style: GoogleFonts.openSans(
        fontSize: 7,
        fontWeight: FontWeight.w500,
      ),
    ),
    SizedBox(height: 2),
    Text(
      "With Oh Ready you can order food from your mobile phone in your town. OhReady will delivery your food at your door step",
      style: GoogleFonts.openSans(
        fontSize: 7,
        fontWeight: FontWeight.w500,
      ),
    ),
  ],
),
SizedBox(height: 15),

// Project 21
Column(
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
    Text(
      "IQRA Quran App",
      style: GoogleFonts.openSans(
        fontSize: 7,
        fontWeight: FontWeight.bold,
      ),
    ),
    SizedBox(height: 2),
    Text(
      "Complete Functional App",
      style: GoogleFonts.openSans(
        fontSize: 7,
        fontWeight: FontWeight.w500,
      ),
    ),
    SizedBox(height: 2),
    Text(
      "IQRA is a Quran app offering features like Quranic content, prayer times, tasbeeh, and information on names of Allah and Prophet Muhammad (PBUH). Designed for offline use, it provides a comprehensive resource for users seeking Quranic guidance and Islamic practices.",
      style: GoogleFonts.openSans(
        fontSize: 7,
        fontWeight: FontWeight.w500,
      ),
    ),
  ],
),
SizedBox(height: 15),

// Project 22
Column(
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
    Text(
      "Reverse Disease",
      style: GoogleFonts.openSans(
        fontSize: 7,
        fontWeight: FontWeight.bold,
      ),
    ),
    SizedBox(height: 2),
    Text(
      "Full Stack (Frontend+Backend)",
      style: GoogleFonts.openSans(
        fontSize: 7,
        fontWeight: FontWeight.w500,
      ),
    ),
    SizedBox(height: 2),
    Text(
      "Reverse Disease is a health tracking app that monitors fasting, steps, weight, and more, providing a comprehensive tool for users aiming to improve their overall well-being.",
      style: GoogleFonts.openSans(
        fontSize: 7,
        fontWeight: FontWeight.w500,
      ),
    ),
  ],
),
SizedBox(height: 15),

// Project 23
Column(
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
    Text(
      "Amici",
      style: GoogleFonts.openSans(
        fontSize: 7,
        fontWeight: FontWeight.bold,
      ),
    ),
    SizedBox(height: 2),
    Text(
      "Specific Sections",
      style: GoogleFonts.openSans(
        fontSize: 7,
        fontWeight: FontWeight.w500,
      ),
    ),
    SizedBox(height: 2),
    Text(
      "Amici App is designed to streamline the process of booking a chef for entire days to cater to your culinary needs at home.",
      style: GoogleFonts.openSans(
        fontSize: 7,
        fontWeight: FontWeight.w500,
      ),
    ),
  ],
),
SizedBox(height: 15),

// Project 40
Column(
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
    Text(
      "MyCash",
      style: GoogleFonts.openSans(
        fontSize: 7,
        fontWeight: FontWeight.bold,
      ),
    ),
    SizedBox(height: 2),
    Text(
      "Complete Functional App",
      style: GoogleFonts.openSans(
        fontSize: 7,
        fontWeight: FontWeight.w500,
      ),
    ),
    SizedBox(height: 2),
    Text(
      "MyCash is a no-interest loan application designed to provide easy and compassionate financial assistance to users in need, offering a user-friendly",
      style: GoogleFonts.openSans(
        fontSize: 7,
        fontWeight: FontWeight.w500,
      ),
    ),
  ],
),
SizedBox(height: 15),


Column(
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
    Text(
      "Flavourz Restaurant",
      style: GoogleFonts.openSans(
        fontSize: 7,
        fontWeight: FontWeight.bold,
      ),
    ),
    SizedBox(height: 2),
    Text(
      "Complete Functional App",
      style: GoogleFonts.openSans(
        fontSize: 7,
        fontWeight: FontWeight.w500,
      ),
    ),
    SizedBox(height: 2),
    Text(
      "Flavourz is a dedicated food application tailored for a specific restaurant, offering a seamless and specialized platform for customers to explore.",
      style: GoogleFonts.openSans(
        fontSize: 7,
        fontWeight: FontWeight.w500,
      ),
    ),
  ],
),
SizedBox(height: 15),
Column(
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
    Text(
      "Hp Appen",
      style: GoogleFonts.openSans(
        fontSize: 7,
        fontWeight: FontWeight.bold,
      ),
    ),
    SizedBox(height: 2),
    Text(
      "Hpappen, a Swedish-based MCQ website, is your go-to platform for efficient slaybus preparation, offering a streamlined and comprehensive approach to mastering multiple-choice questions.",
      style: GoogleFonts.openSans(
        fontSize: 7,
        fontWeight: FontWeight.w500,
      ),
    ),
  ],
),
SizedBox(height: 15),


Column(
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
    Text(
      "InstaCalm Anxiety",
      style: GoogleFonts.openSans(
        fontSize: 7,
        fontWeight: FontWeight.bold,
      ),
    ),
    SizedBox(height: 2),
    Text(
      "Complete Functional App",
      style: GoogleFonts.openSans(
        fontSize: 7,
        fontWeight: FontWeight.w500,
      ),
    ),
    SizedBox(height: 2),
    Text(
      "InstaCalm Anxiety Treatment app, developed by a top U.S. anxiety therapist employs 30+ Cognitive Behavioural Hypnotherapy Sessions for instant anxiety relief.",
      style: GoogleFonts.openSans(
        fontSize: 7,
        fontWeight: FontWeight.w500,
      ),
    ),
  ],
),
SizedBox(height: 15),


Column(
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
    Text(
      "Funky",
      style: GoogleFonts.openSans(
        fontSize: 7,
        fontWeight: FontWeight.bold,
      ),
    ),
    SizedBox(height: 2),
    Text(
      "Full Stack (Frontend+Backend)",
      style: GoogleFonts.openSans(
        fontSize: 7,
        fontWeight: FontWeight.w500,
      ),
    ),
    SizedBox(height: 2),
    Text(
      "Funky is a multifaceted social media application offering modes for creators,kids, and advertisers to engage and earn",
      style: GoogleFonts.openSans(
        fontSize: 7,
        fontWeight: FontWeight.w500,
      ),
    ),
  ],
),
SizedBox(height: 15),


Column(
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
    Text(
      "Roshi Career",
      style: GoogleFonts.openSans(
        fontSize: 7,
        fontWeight: FontWeight.bold,
      ),
    ),
    SizedBox(height: 2),
    Text(
      "Complete Functional App",
      style: GoogleFonts.openSans(
        fontSize: 7,
        fontWeight: FontWeight.w500,
      ),
    ),
    SizedBox(height: 2),
    Text(
      "Roshi is a specialized career app akin to Linkedin, tailored for recruiters and job seekers, featuring a built-in CV generator for streamlined professional profile creation.",
      style: GoogleFonts.openSans(
        fontSize: 7,
        fontWeight: FontWeight.w500,
      ),
    ),
  ],
),
SizedBox(height: 15),

SizedBox(height: 15),


Column(
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
    Text(
      "EkCabFare",
      style: GoogleFonts.openSans(
        fontSize: 7,
        fontWeight: FontWeight.bold,
      ),
    ),
    SizedBox(height: 2),
    Text(
      "Full Stack (Frontend+Backend)",
      style: GoogleFonts.openSans(
        fontSize: 7,
        fontWeight: FontWeight.w500,
      ),
    ),
    SizedBox(height: 2),
    Text(
      "This app displays and compares fares between Uber, Careem, and Ola cabs,utilizing scraping techniques to showcase real-time pricing information. Built on Flutter, it provides users with a convenient way to make informed choices for their rides based on fare comparisons.",
      style: GoogleFonts.openSans(
        fontSize: 7,
        fontWeight: FontWeight.w500,
      ),
    ),
  ],
),
SizedBox(height: 15),
// EDUCATION AND QUALIFICATIONS
Row(
  crossAxisAlignment: CrossAxisAlignment.end,
  children: [
    Text(
      "EDUCATION AND QUALIFICATIONS ",
      style: GoogleFonts.openSans(
        fontSize: 10,
        fontWeight: FontWeight.bold,
        color: Color(0xFF25669C),
      ),
    ),
    Expanded(
      child: Container(
        height: 1,
        color: Color(0xFF25669C),
      ),
    ),
  ],
),
SizedBox(height: 15),

// Education 1
Row(
  mainAxisAlignment: MainAxisAlignment.spaceBetween,
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
    Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Bachelors in Information Technology",
            style: GoogleFonts.openSans(
              fontSize: 7,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 2),
          Text(
            "University of Punjab Lahore",
            style: GoogleFonts.openSans(
              fontSize: 7,
              fontWeight: FontWeight.w500,
            ),
          ),
          SizedBox(height: 2),
          Text(
            "BSc Computer Science and Software Engineering with Industrial year. Predicted 2:1. Modules include object oriented programming, mobile applications, Al and systems development.",
            style: GoogleFonts.openSans(
              fontSize: 7,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    ),
    Text(
      "2019 - 2023",
      style: GoogleFonts.openSans(
        fontSize: 7,
        fontWeight: FontWeight.w500,
      ),
    ),
  ],
),
SizedBox(height: 15),

// Education 2
Row(
  mainAxisAlignment: MainAxisAlignment.spaceBetween,
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
    Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "FSc Pre-Engineering",
            style: GoogleFonts.openSans(
              fontSize: 7,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 2),
          Text(
            "Islamia College, Lahore",
            style: GoogleFonts.openSans(
              fontSize: 7,
              fontWeight: FontWeight.w500,
            ),
          ),
          SizedBox(height: 2),
          Text(
            "BSc Computer Science and Software Engineering with Industrial year. Predicted 2:1. Modules include object oriented programming, mobile applications, Al and systems development.",
            style: GoogleFonts.openSans(
              fontSize: 7,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    ),
    Text(
      "2016 - 2019",
      style: GoogleFonts.openSans(
        fontSize: 7,
        fontWeight: FontWeight.w500,
      ),
    ),
  ],
),
SizedBox(height: 15),

// Education 3
Row(
  mainAxisAlignment: MainAxisAlignment.spaceBetween,
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
    Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Matric",
            style: GoogleFonts.openSans(
              fontSize: 7,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 2),
          Text(
            "Islamia High School, Lahore",
            style: GoogleFonts.openSans(
              fontSize: 7,
              fontWeight: FontWeight.w500,
            ),
          ),
          SizedBox(height: 2),
          Text(
            "BSc Computer Science and Software Engineering with Industrial year. Predicted 2:1. Modules include object oriented programming, mobile applications, Al and systems development.",
            style: GoogleFonts.openSans(
              fontSize: 7,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    ),
    Text(
      "2014 - 2016",
      style: GoogleFonts.openSans(
        fontSize: 7,
        fontWeight: FontWeight.w500,
      ),
    ),
  ],
),
SizedBox(height: 20),

// SKILLS & STRENGTHS
Row(
  crossAxisAlignment: CrossAxisAlignment.end,
  children: [
    Text(
      "SKILLS & STRENGTHS ",
      style: GoogleFonts.openSans(
        fontSize: 10,
        fontWeight: FontWeight.bold,
        color: Color(0xFF25669C),
      ),
    ),
    Expanded(
      child: Container(
        height: 1,
        color: Color(0xFF25669C),
      ),
    ),
  ],
),
SizedBox(height: 15),

// Skills Content
Column(
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
    Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          height: 3,
          width: 3,
          margin: EdgeInsets.only(top: 4),
          decoration: BoxDecoration(
            color: Colors.black,
            shape: BoxShape.circle,
          ),
        ),
        SizedBox(width: 2),
        Expanded(
          child: Text(
            "Flutter & Dart - Cross-Platform Development, iOS & Android",
            style: GoogleFonts.openSans(
              fontSize: 7,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    ),
    SizedBox(height: 2),
    Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          height: 3,
          width: 3,
          margin: EdgeInsets.only(top: 4),
          decoration: BoxDecoration(
            color: Colors.black,
            shape: BoxShape.circle,
          ),
        ),
        SizedBox(width: 2),
        Expanded(
          child: Text(
            "Firebase Suite - Auth, Firestore, Storage, Cloud Functions, Messaging",
            style: GoogleFonts.openSans(
              fontSize: 7,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    ),
    SizedBox(height: 2),
    Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          height: 3,
          width: 3,
          margin: EdgeInsets.only(top: 4),
          decoration: BoxDecoration(
            color: Colors.black,
            shape: BoxShape.circle,
          ),
        ),
        SizedBox(width: 2),
        Expanded(
          child: Text(
            "Backend Development - Node.js, Laravel, REST, GraphQL, Express.js",
            style: GoogleFonts.openSans(
              fontSize: 7,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    ),
    SizedBox(height: 2),
    Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          height: 3,
          width: 3,
          margin: EdgeInsets.only(top: 4),
          decoration: BoxDecoration(
            color: Colors.black,
            shape: BoxShape.circle,
          ),
        ),
        SizedBox(width: 2),
        Expanded(
          child: Text(
            "State Management - Provider, Riverpod, BLoC, GetX, Cubit",
            style: GoogleFonts.openSans(
              fontSize: 7,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    ),
    SizedBox(height: 2),
    Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          height: 3,
          width: 3,
          margin: EdgeInsets.only(top: 4),
          decoration: BoxDecoration(
            color: Colors.black,
            shape: BoxShape.circle,
          ),
        ),
        SizedBox(width: 2),
        Expanded(
          child: Text(
            "DevOps & Deployment - CI/CD, Docker, Kubernetes, GitHub Actions, Bitbucket Pipelines",
            style: GoogleFonts.openSans(
              fontSize: 7,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    ),
    SizedBox(height: 2),
    Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          height: 3,
          width: 3,
          margin: EdgeInsets.only(top: 4),
          decoration: BoxDecoration(
            color: Colors.black,
            shape: BoxShape.circle,
          ),
        ),
        SizedBox(width: 2),
        Expanded(
          child: Text(
            "Al & ML Integration - TensorFlow Lite, Firebase ML Kit, OpenAI APIs",
            style: GoogleFonts.openSans(
              fontSize: 7,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    ),
    SizedBox(height: 2),
    Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          height: 3,
          width: 3,
          margin: EdgeInsets.only(top: 4),
          decoration: BoxDecoration(
            color: Colors.black,
            shape: BoxShape.circle,
          ),
        ),
        SizedBox(width: 2),
        Expanded(
          child: Text(
            "Databases - MySQL, PostgreSQL, MongoDB, SQLite",
            style: GoogleFonts.openSans(
              fontSize: 7,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    ),
    SizedBox(height: 2),
    Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          height: 3,
          width: 3,
          margin: EdgeInsets.only(top: 4),
          decoration: BoxDecoration(
            color: Colors.black,
            shape: BoxShape.circle,
          ),
        ),
        SizedBox(width: 2),
        Expanded(
          child: Text(
            "Version Control - Git, GitHub, GitLab, Bitbucket",
            style: GoogleFonts.openSans(
              fontSize: 7,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    ),
    SizedBox(height: 2),
    Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          height: 3,
          width: 3,
          margin: EdgeInsets.only(top: 4),
          decoration: BoxDecoration(
            color: Colors.black,
            shape: BoxShape.circle,
          ),
        ),
        SizedBox(width: 2),
        Expanded(
          child: Text(
            "Project Tools - Jira, Trello, ClickUp, Agile/Scrum",
            style: GoogleFonts.openSans(
              fontSize: 7,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    ),
  ],
),
SizedBox(height: 20),

// AWARDS
Row(
  crossAxisAlignment: CrossAxisAlignment.end,
  children: [
    Text(
      "AWARDS ",
      style: GoogleFonts.openSans(
        fontSize: 10,
        fontWeight: FontWeight.bold,
        color: Color(0xFF25669C),
      ),
    ),
    Expanded(
      child: Container(
        height: 1,
        color: Color(0xFF25669C),
      ),
    ),
  ],
),
SizedBox(height: 15),

// Awards Content
Column(
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
    Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          height: 3,
          width: 3,
          margin: EdgeInsets.only(top: 4),
          decoration: BoxDecoration(
            color: Colors.black,
            shape: BoxShape.circle,
          ),
        ),
        SizedBox(width: 2),
        Text(
          "Thining Rights",
          style: GoogleFonts.openSans(
            fontSize: 7,
            fontWeight: FontWeight.w500,
          ),
        ),
        Expanded(
          child: Text(
            " - 2007",
            style: GoogleFonts.openSans(
              fontSize: 7,
              fontWeight: FontWeight.w500,
            ),
            textAlign: TextAlign.end,
          ),
        ),
      ],
    ),
    SizedBox(height: 2),
    Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          height: 3,
          width: 3,
          margin: EdgeInsets.only(top: 4),
          decoration: BoxDecoration(
            color: Colors.black,
            shape: BoxShape.circle,
          ),
        ),
        SizedBox(width: 2),
        Text(
          "Chairman's",
          style: GoogleFonts.openSans(
            fontSize: 7,
            fontWeight: FontWeight.w500,
          ),
        ),
        Expanded(
          child: Text(
            " - 2006",
            style: GoogleFonts.openSans(
              fontSize: 7,
              fontWeight: FontWeight.w500,
            ),
            textAlign: TextAlign.end,
          ),
        ),
      ],
    ),
  ],
),
SizedBox(height: 20),

// HOBBIES
Row(
  crossAxisAlignment: CrossAxisAlignment.end,
  children: [
    Text(
      "HOBBIES ",
      style: GoogleFonts.openSans(
        fontSize: 10,
        fontWeight: FontWeight.bold,
        color: Color(0xFF25669C),
      ),
    ),
    Expanded(
      child: Container(
        height: 1,
        color: Color(0xFF25669C),
      ),
    ),
  ],
),
SizedBox(height: 15),

// Hobbies Content
Row(
  mainAxisAlignment: MainAxisAlignment.spaceBetween,
  children: [
    Row(
      children: [
        Container(
          height: 3,
          width: 3,
          decoration: BoxDecoration(
            color: Colors.black,
            shape: BoxShape.circle,
          ),
        ),
        SizedBox(width: 2),
        Text(
          "Boxing",
          style: GoogleFonts.openSans(
            fontSize: 7,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    ),
    Row(
      children: [
        Container(
          height: 3,
          width: 3,
          decoration: BoxDecoration(
            color: Colors.black,
            shape: BoxShape.circle,
          ),
        ),
        SizedBox(width: 2),
        Text(
          "Running",
          style: GoogleFonts.openSans(
            fontSize: 7,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    ),
    Row(
      children: [
        Container(
          height: 3,
          width: 3,
          decoration: BoxDecoration(
            color: Colors.black,
            shape: BoxShape.circle,
          ),
        ),
        SizedBox(width: 2),
        Text(
          "Surfing",
          style: GoogleFonts.openSans(
            fontSize: 7,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    ),
  ],
),
SizedBox(height: 20),

// CERTIFICATIONS
Row(
  crossAxisAlignment: CrossAxisAlignment.end,
  children: [
    Text(
      "CERTIFICATIONS ",
      style: GoogleFonts.openSans(
        fontSize: 10,
        fontWeight: FontWeight.bold,
        color: Color(0xFF25669C),
      ),
    ),
    Expanded(
      child: Container(
        height: 1,
        color: Color(0xFF25669C),
      ),
    ),
  ],
),
SizedBox(height: 15),

// Certifications Content
Row(
  mainAxisAlignment: MainAxisAlignment.spaceBetween,
  children: [
    Row(
      children: [
        Container(
          height: 3,
          width: 3,
          decoration: BoxDecoration(
            color: Colors.black,
            shape: BoxShape.circle,
          ),
        ),
        SizedBox(width: 2),
        Text(
          "Google Analytics",
          style: GoogleFonts.openSans(
            fontSize: 7,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    ),
    Row(
      children: [
        Container(
          height: 3,
          width: 3,
          decoration: BoxDecoration(
            color: Colors.black,
            shape: BoxShape.circle,
          ),
        ),
        SizedBox(width: 2),
        Text(
          "Google Adwords",
          style: GoogleFonts.openSans(
            fontSize: 7,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    ),
  ],
),
SizedBox(height: 20),

// LANGUAGES
Row(
  crossAxisAlignment: CrossAxisAlignment.end,
  children: [
    Text(
      "LANGUAGES ",
      style: GoogleFonts.openSans(
        fontSize: 10,
        fontWeight: FontWeight.bold,
        color: Color(0xFF25669C),
      ),
    ),
    Expanded(
      child: Container(
        height: 1,
        color: Color(0xFF25669C),
      ),
    ),
  ],
),
SizedBox(height: 15),

// Languages Content
Row(
  mainAxisAlignment: MainAxisAlignment.spaceBetween,
  children: [
    Row(
      children: [
        Container(
          height: 3,
          width: 3,
          decoration: BoxDecoration(
            color: Colors.black,
            shape: BoxShape.circle,
          ),
        ),
        SizedBox(width: 2),
        Text(
          "Urdu",
          style: GoogleFonts.openSans(
            fontSize: 7,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    ),
    Row(
      children: [
        Container(
          height: 3,
          width: 3,
          decoration: BoxDecoration(
            color: Colors.black,
            shape: BoxShape.circle,
          ),
        ),
        SizedBox(width: 2),
        Text(
          "English",
          style: GoogleFonts.openSans(
            fontSize: 7,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    ),
    Row(
      children: [
        Container(
          height: 3,
          width: 3,
          decoration: BoxDecoration(
            color: Colors.black,
            shape: BoxShape.circle,
          ),
        ),
        SizedBox(width: 2),
        Text(
          "Hindi",
          style: GoogleFonts.openSans(
            fontSize: 7,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    ),
  ],
),
SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}