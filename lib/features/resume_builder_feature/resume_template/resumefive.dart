import 'package:flutter/material.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';

class Resumefive extends StatefulWidget {
  const Resumefive({super.key});

  @override
  State<Resumefive> createState() => _ResumefiveState();
}

class _ResumefiveState extends State<Resumefive> {
  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.only(
            left: size.width * 0.04,
            right: size.width * 0.04,
            top: size.height * 0.04,
            bottom: size.height * 0.04,
          ),
          child: Container(
            width: 2480,
            height:  3508,
                          // color: Colors.black,

            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "LAURICE MORETTI",
                        style: TextStyle(
                          fontSize: 25,
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        "SYSTEM DESIGNER",
                        style: TextStyle(
                          fontSize: 15,
                          color: Colors.black,
                          // fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: size.height * 0.02),

                Container(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "PROFESSIONAL SUMMARY",
                        style: TextStyle(
                          fontSize: 10,
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: size.height * 0.008),

                      Text(
                        "I am a committed and innovative systems design professional with 10 years of experience creating, implementing, and optimizing complex systems. ",
                        style: TextStyle(
                          fontSize: 7,
                          // color: Color(0xff278067),
                          // fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: size.height * 0.02),

                Container(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "CONTACT",
                        style: TextStyle(
                          fontSize: 10,
                          // color: Color(0xff278067),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: size.height * 0.008),
                      Row(
                        children: [

                     

                      Container(
                        width: size.width*0.45,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Phone: +143-456-7890",
                              style: TextStyle(
                                fontSize: 8,
                              ),
                            ),
                            Text(
                              " Email: hello@reallygreatsite.com",
                              style: TextStyle(
                                fontSize: 8,
                              ),
                            ),
                          ],
                        ),
                      ),
                    
                      Column(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Address: 143 Anywhere St., Any City, ST 14345",
                            style: TextStyle(
                              fontSize: 8,
                            ),
                          ),
                          Row(
                            children: [
                              Container(
                                width: size.width * 0.45,

                                child: Text(
                                  "Portfolio: www.reallygreatsite.com",
                                  style: TextStyle(
                                    fontSize: 8,
                                  ),
                                  textAlign: TextAlign.start,
                                ),
                              ),
                            ],
                          ),
                             ],
                      )
                        ],
                      ),
                      SizedBox(height: size.height * 0.02),

                      Container(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "WORK EXPERIENCE",
                              style: TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(height: size.height * 0.008),

                            Row(
                              children: [
                                Text(
                                  "Senior System Designer | ",
                                  style: TextStyle(
                                    fontSize: 7,
                                    color: Colors.black,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Text(
                                  "2030-2035",
                                  style: TextStyle(
                                    fontSize: 7,
                                    color: Colors.black,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: size.height * 0.005),

                            Text(
                              "The IT company",
                              style: TextStyle(
                                fontSize: 7,
                              ),
                            ),
                            Column(
                              children: [
                                Text(
                                  "Designed and implemented advanced system architectures, resulting in a 30% increase in operational efficiency",
                                  style: TextStyle(
                                    fontSize: 7,
                                    color: Colors.black,
                                  ),
                                ),
                              ],
                            ),
                            Column(
                                  children: [
                                    Text(
                                      "Led a group of 10 engineers in developing scalable solutions, ensuring alignment with business objectives and regulatory requirements",
                                      style: TextStyle(
                                        fontSize: 7,
                                        color: Colors.black,
                                      ),
                                    ),
                                  ],
                                ),
                            SizedBox(height: size.height * 0.008),

                            Row(
                              children: [
                                Text(
                                  "Senior System Designer | ",
                                  style: TextStyle(
                                    fontSize: 7,
                                    color: Colors.black,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Text(
                                  "2030-2035",
                                  style: TextStyle(
                                    fontSize: 7,
                                    color: Colors.black,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: size.height * 0.005),

                            Text(
                              "The IT company",
                              style: TextStyle(
                                fontSize: 7,
                                //  color: Color(0xff278067),
                              ),
                            ),
                            Column(
                              children: [
                                Text(
                                  "Designed and implemented advanced system architectures, resulting in a 30% increase in operational efficiency",
                                  style: TextStyle(
                                    fontSize: 7,
                                    color: Colors.black,
                                  ),
                                ),
                              ],
                            ),
                            // Container(
                            //   height: 3,
                            //   width: 3,
                            //   color: Colors.black,
                            // ),
                            Column(
                              children: [
                                Text(
                                  "Led a group of 10 engineers in developing scalable solutions, ensuring alignment with business objectives and regulatory requirements",
                                  style: TextStyle(
                                    fontSize: 8,
                                    color: Colors.black,
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: size.height * 0.008),

                            Row(
                              children: [
                                Text(
                                  "Senior System Designer | ",
                                  style: TextStyle(
                                    fontSize: 8,
                                    color: Colors.black,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Text(
                                  "2030-2035",
                                  style: TextStyle(
                                    fontSize: 8,
                                    color: Colors.black,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: size.height * 0.005),
                            
                            Text(
                              "The IT company",
                              style: TextStyle(
                                fontSize: 8,
                                //  color: Color(0xff278067),
                              ),
                            ),
                            Column(
                              children: [
                                Text(
                                  "Designed and implemented advanced system architectures, resulting in a 30% increase in operational efficiency",
                                  style: TextStyle(
                                    fontSize: 8,
                                    color: Colors.black,
                                  ),
                                ),
                              ],
                            ),
                            // Container(
                            //   height: 3,
                            //   width: 3,
                            //   color: Colors.black,
                            // ),
                            Column(
                              children: [
                                Text(
                                  "Led a group of 10 engineers in developing scalable solutions, ensuring alignment with business objectives and regulatory requirements",
                                  style: TextStyle(
                                    fontSize: 8,
                                    color: Colors.black,
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: size.height * 0.02),

                            Text(
                              "ACADEMIC HISTORY",
                              style: TextStyle(
                                fontSize: 10,
                                color: Colors.black,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(height: size.height * 0.008),

                            Container(
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  // Text("ACADEMIC HISTORY"),
                                  Container(
                                    width: size.width * 0.45,
                                    child: Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          children: [
                                            Text(
                                              "North State University ",
                                              style: TextStyle(
                                                fontSize: 8,
                                                color: Colors.black,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                            Text(
                                              " | 2025-2027",
                                              style: TextStyle(
                                                fontSize: 8,
                                                color: Colors.black,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                          ],
                                        ),
                                        Text(
                                          "Master of Systems Design and Management",
                                          style: TextStyle(
                                            fontSize: 8,
                                            color: Colors.black,
                                          ),
                                        ),
                                        Text(
                                          "GPA: 3.5",
                                          style: TextStyle(
                                            fontSize: 8,
                                            color: Colors.black,
                                          ),
                                        ),
                                        Text(
                                          "Best Mentor Awardee",
                                          style: TextStyle(
                                            fontSize: 8,
                                            color: Colors.black,
                                          ),
                                        ),
                                        Text(
                                          "Recognition for Extended Research Paper",
                                          style: TextStyle(
                                            fontSize: 8,
                                            color: Colors.black,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  Container(
                                    width: size.width * 0.45,
                                    child: Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          children: [
                                            Text(
                                              "North State University ",
                                              style: TextStyle(
                                                fontSize: 8,
                                                color: Colors.black,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                            Text(
                                              " | 2025-2027",
                                              style: TextStyle(
                                                fontSize: 8,
                                                color: Colors.black,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                          ],
                                        ),
                                        Text(
                                          "Master of Systems Design and Management",
                                          style: TextStyle(
                                            fontSize: 8,
                                            color: Colors.black,
                                          ),
                                        ),
                                        Text(
                                          "GPA: 3.5",
                                          style: TextStyle(
                                            fontSize: 8,
                                            color: Colors.black,
                                          ),
                                        ),
                                        Text(
                                          "Best Mentor Awardee",
                                          style: TextStyle(
                                            fontSize: 8,
                                            color: Colors.black,
                                          ),
                                        ),
                                        Text(
                                          "Recognition for Extended Research Paper",
                                          style: TextStyle(
                                            fontSize: 8,
                                            color: Colors.black,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(height: size.height * 0.02),
                            Text(
                              "CERTIFICATIONS",
                              style: TextStyle(
                                fontSize: 10,
                                color: Colors.black,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(height: size.height * 0.008),

                            Container(
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  // Text("ACADEMIC HISTORY"),
                                  Container(
                                    width: size.width * 0.45,
                                    child: Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          children: [
                                            Text(
                                              "Project Management ",
                                              style: TextStyle(
                                                fontSize: 8,
                                                color: Colors.black,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                            Text(
                                              " | 2025-2027",
                                              style: TextStyle(
                                                fontSize: 8,
                                                color: Colors.black,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                          ],
                                        ),
                                        Text(
                                          "The Project Management Institute",
                                          style: TextStyle(
                                            fontSize: 8,
                                            color: Colors.black,
                                          ),
                                        ),
                                        SizedBox(height: size.height * 0.008),

                                        Text(
                                          "Risk Management and Mitigation | 2028",
                                          style: TextStyle(
                                            fontSize: 8,
                                            color: Colors.black,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                        Text(
                                          "Internal Auditors Team",
                                          style: TextStyle(
                                            fontSize: 8,
                                            color: Colors.black,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  Container(
                                    width: size.width * 0.45,
                                    child: Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          children: [
                                            Text(
                                              "System Optimization ",
                                              style: TextStyle(
                                                fontSize: 8,
                                                color: Colors.black,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                            Text(
                                              "| 2028",
                                              style: TextStyle(
                                                fontSize: 8,
                                                color: Colors.black,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                          ],
                                        ),
                                        Text(
                                          "Scrum Learning Society",
                                          style: TextStyle(
                                            fontSize: 8,
                                            color: Colors.black,
                                          ),
                                        ),
                                        SizedBox(height: size.height * 0.008),

                                        Row(
                                          children: [
                                            Text(
                                              "Vendor Relations",
                                              style: TextStyle(
                                                fontSize: 8,
                                                color: Colors.black,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                            Text(
                                              " | 2030",
                                              style: TextStyle(
                                                fontSize: 8,
                                                color: Colors.black,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                          ],
                                        ),
                                        Text(
                                          "North State University",
                                          style: TextStyle(
                                            fontSize: 8,
                                            color: Colors.black,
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
                ),
                                        SizedBox(height: size.height * 0.02),

                  Center(
          child: ElevatedButton(
            onPressed: () async {
              final pdf = pw.Document();
final openSansRegular = await PdfGoogleFonts.notoSansRegular();
final notosans = await PdfGoogleFonts.notoSansBold();
final openSansBold = await PdfGoogleFonts.robotoCondensedBold();
// final oswaldBold = await PdfGoogleFonts.interBold();

              pdf.addPage(
                pw.Page(
                  pageFormat: PdfPageFormat.a4,
                  margin: pw.EdgeInsets.all(25),
                  build:
                
                      (context) => 
        pw. Padding(
          padding: pw.EdgeInsets.only(
            left: size.width * 0.04,
            right: size.width * 0.04,
            top: size.height * 0.04,
            bottom: size.height * 0.04,
          ),
          child: pw.Container(
            width: 2480,
            child: pw.Column(
              mainAxisAlignment: pw.MainAxisAlignment.start,
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                pw.Container(
                  child: pw.Column(
                    mainAxisAlignment: pw.MainAxisAlignment.start,
                    crossAxisAlignment: pw.CrossAxisAlignment.start,
                    children: [
                      pw.Text(
                        "LAURICE MORETTI",
                        style: pw.TextStyle(
                          fontSize:25,
                          color: PdfColors.black,
                          fontWeight: pw.FontWeight.bold,
                          font: openSansBold,
                        ),
                      ),
                      pw.Text(
                        "SYSTEM DESIGNER",
                        style: pw.TextStyle(
                          fontSize: 15,
                          color: PdfColors.black,
                          font: openSansRegular,

                        ),
                      ),
                    ],
                  ),
                ),
                pw.SizedBox(height: size.height * 0.03),

                pw.Container(
                  child: pw.Column(
                    mainAxisAlignment: pw.MainAxisAlignment.start,
                    crossAxisAlignment: pw.CrossAxisAlignment.start,
                    children: [
                      pw.Text(
                        "PROFESSIONAL SUMMARY",
                        style: pw.TextStyle(
                          fontSize: 12,
                          color: PdfColors.black,
                          fontWeight: pw.FontWeight.bold,
                          font: openSansBold,

                        ),
                      ),
                      pw.SizedBox(height: size.height * 0.008),

                      pw.Text(
                        "I am a committed and innovative systems design professional with 10 years of experience creating, implementing, and optimizing complex systems. ",
                        style: pw.TextStyle(
                          fontSize: 10,
                           font: openSansRegular,
                              color: PdfColors.grey800,
                        ),
                      ),
                    ],
                  ),
                ),
                pw.SizedBox(height: size.height * 0.03),

                pw.Container(
                  child: pw.Column(
                    mainAxisAlignment: pw.MainAxisAlignment.start,
                    crossAxisAlignment: pw.CrossAxisAlignment.start,
                    children: [
                      pw.Text(
                        "CONTACT",
                        style: pw.TextStyle(
                          fontSize: 12,
                          fontWeight: pw.FontWeight.bold,
                          font: openSansBold,

                        ),
                      ),
                      pw.SizedBox(height: size.height * 0.008),

                      pw.Row(
                        mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: pw.CrossAxisAlignment.start,
                        children: [
                          pw.Text(
                            "Phone: +143-456-7890",
                            style: pw.TextStyle(
                              fontSize: 10,
                              font: openSansRegular,
                              color: PdfColors.grey800,
                            ),
                          ),
                          pw.Text(
                            "Address: 143 Anywhere St., Any City, ST 14345",
                            style: pw.TextStyle(
                              fontSize: 10,
                              font: openSansRegular,
                              color: PdfColors.grey800,
                            ),
                          ),
                        ],
                      ),
                      pw.Row(
                        mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: pw.CrossAxisAlignment.start,
                        children: [
                          pw.Text(
                            "Email: hello@reallygreatsite.com",
                            style: pw.TextStyle(
                              fontSize: 10,
                              font: openSansRegular,
                              color: PdfColors.grey800,
                            ),
                          ),
                          pw.Row(
                            children: [
                              pw.Container(
                                width: size.width * 0.57,
                              
                                child: pw.Text(
                                  "Portfolio: www.reallygreatsite.com",
                                  style: pw.TextStyle(
                                    fontSize: 10,
                                    font: openSansRegular,
                              color: PdfColors.grey800,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      pw.SizedBox(height: size.height * 0.03),

                      pw.Container(
                        child: pw.Column(
                          mainAxisAlignment: pw.MainAxisAlignment.start,
                          crossAxisAlignment: pw.CrossAxisAlignment.start,
                          children: [
                            pw.Text(
                              "WORK EXPERIENCE",
                              style: pw.TextStyle(
                                fontSize: 12,
                                fontWeight: pw.FontWeight.bold,
                          font: openSansBold,

                              ),
                            ),
                            pw.SizedBox(height: size.height * 0.008),

                            pw.Row(
                              children: [
                                pw.Text(
                                  "Senior System Designer | ",
                                  style: pw.TextStyle(
                                    fontSize: 10,
                                    color: PdfColors.black,
                                    fontWeight: pw.FontWeight.bold,
                          font: notosans,

                                  ),
                                ),
                                pw.Text(
                                  "2030-2035",
                                  style: pw.TextStyle(
                                    fontSize: 10,
                                    color: PdfColors.black,
                                    fontWeight: pw.FontWeight.bold,
                          font:notosans,

                                  ),
                                ),
                              ],
                            ),
                            // pw.SizedBox(height: size.height * 0.005),

                            pw.Text(
                              "The IT company",
                              style: pw.TextStyle(
                                fontSize: 10,
                                font: openSansRegular,
                              // color: PdfColors.grey800,
                              ),
                            ),
                            pw.SizedBox(height: size.height * 0.008),

                            pw.Column(
                              children: [
                                pw.Text(
                                  "Designed and implemented advanced system architectures, resulting in a 30% increase in operational efficiency",
                                  style: pw.TextStyle(
                                    fontSize: 10,
                                    // color: PdfColors.black,
                                    font: openSansRegular,
                              color: PdfColors.grey800,
                                  ),
                                ),
                              ],
                            ),
                            pw.Row(
                              children: [
                                
                                pw.Expanded(
                                  child:pw.Text(
                                    "Led a group of 10 engineers in developing scalable solutions, ensuring alignment with business objectives and regulatory requirements",
                                    style: pw.TextStyle(
                                      fontSize: 10,
font: openSansRegular,
                              color: PdfColors.grey800,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            pw.SizedBox(height: size.height * 0.010),

                            pw.Row(
                              children: [
                                pw.Text(
                                  "Senior System Designer | ",
                                  style: pw.TextStyle(
                                    fontSize: 10,
                                    color: PdfColors.black,
                                    fontWeight: pw.FontWeight.bold,
                          font: notosans,

                                  ),
                                ),
                                pw.Text(
                                  "2030-2035",
                                  style: pw.TextStyle(
                                    fontSize: 10,
                                    color: PdfColors.black,
                                    fontWeight: pw.FontWeight.bold,
                          font: notosans,

                                  ),
                                ),
                              ],
                            ),
                            // pw.SizedBox(height: size.height * 0.005),

                            pw.Text(
                              "Cyber Tech Company",
                              style: pw.TextStyle(
                                fontSize: 10,
                                font: openSansRegular,
                              // color: PdfColors.grey800,
                              ),
                            ),
                            pw.SizedBox(height: size.height * 0.008),

                            pw.Column(
                              children: [
                                pw.Text(
                                  "Developed robust system designs for clients in the healthcare, finance, and education industries",
                                  style: pw.TextStyle(
                                    fontSize: 10,
                                    // color: PdfColors.black,
                                    font: openSansRegular,
                              color: PdfColors.grey800,
                                  ),
                                ),
                              ],
                            ),
                            pw.Row(
                              children: [
                              
                                pw.Container(
                                  width: size.width * 0.90,
                                  child: pw.Column(
                                    children: [
                                      pw.Text(
                                        "Implemented best practices in system design and integration, improving system performance and reliability by 30%",
                                        style: pw.TextStyle(
                                          fontSize: 10,
                                          // color: PdfColors.black,
                                          font: openSansRegular,
                              color: PdfColors.grey800,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            pw.SizedBox(height: size.height * 0.010),

                            pw.Row(
                              children: [
                                pw.Text(
                                  " IT Project Analyst | ",
                                  style: pw.TextStyle(
                                    fontSize: 10,
                                    color: PdfColors.black,
                                    fontWeight: pw.FontWeight.bold,
                          font: notosans,

                                  ),
                                ),
                                pw.Text(
                                  "2025-2027",
                                  style: pw.TextStyle(
                                    fontSize: 10,
                                    color: PdfColors.black,
                                    fontWeight: pw.FontWeight.bold,
                          font: notosans,

                                  ),
                                ),
                              ],
                            ),
                            // pw.SizedBox(height: size.height * 0.005),
                            
                            pw.Text(
                              "The Systems Design Inc.",
                              style: pw.TextStyle(
                                fontSize: 10,
                                font: openSansRegular,
                              // color: PdfColors.grey800,
                              ),
                            ),
                            pw.SizedBox(height: size.height * 0.008),

                            pw.Column(
                              children: [
                                pw.Text(
                                  "Assisted in the design and implementation of systems for small to mid-sized business client",
                                  style: pw.TextStyle(
                                    fontSize: 10,
                                    // color: PdfColors.black,
                                    font: openSansRegular,
                              color: PdfColors.grey800,
                                  ),
                                ),
                              ],
                            ),
                            pw.Row(
                              children: [
                                
                                pw.Container(
                                  width: size.width * 0.90,
                                  child: pw.Column(
                                    children: [
                                      pw.Text(
                                        "Collaborated with junior and senior designers to develop system specifications and documentation",
                                        style: pw.TextStyle(
                                          fontSize: 10,
                                          // color: PdfColors.black,
                                          font: openSansRegular,
                              color: PdfColors.grey800,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            pw.SizedBox(height: size.height * 0.03),

                            pw.Text(
                              "ACADEMIC HISTORY",
                              style: pw.TextStyle(
                                fontSize: 14,
                                color: PdfColors.black,
                                fontWeight: pw.FontWeight.bold,
                          font: openSansBold,

                              ),
                            ),
                            pw.SizedBox(height: size.height * 0.008),

                            pw.Container(
                              child: pw.Row(
                                mainAxisAlignment:
                                    pw.MainAxisAlignment.spaceBetween,
                                crossAxisAlignment: pw.CrossAxisAlignment.start,
                                children: [
                                  pw.Container(
                                    width: size.width * 0.60,
                                    child: pw.Column(
                                      mainAxisAlignment:
                                          pw.MainAxisAlignment.start,
                                      crossAxisAlignment:
                                          pw.CrossAxisAlignment.start,
                                      children: [
                                        pw.Row(
                                          children: [
                                            pw.Text(
                                              "North State University ",
                                              style: pw.TextStyle(
                                                fontSize: 10,
                                                color: PdfColors.black,
                                                fontWeight: pw.FontWeight.bold,
                          font: notosans,

                                              ),
                                            ),
                                            pw.Text(
                                              " | 2025-2027",
                                              style: pw.TextStyle(
                                                fontSize: 10,
                                                color: PdfColors.black,
                                                fontWeight: pw.FontWeight.bold,
                          font: notosans,

                                              ),
                                            ),
                                          ],
                                        ),
                                        pw.Text(
                                          "Master of Systems Design and Management",
                                          style: pw.TextStyle(
                                            fontSize: 10,
                                            color: PdfColors.black,
                                            font: openSansRegular,
                                          ),
                                        ),
                                        pw.Text(
                                          "GPA: 3.5",
                                          style: pw.TextStyle(
                                            fontSize: 10,
                                            // color: PdfColors.black,
                                            font: openSansRegular,
                              color: PdfColors.grey800,
                                          ),
                                        ),
                                        pw.Text(
                                          "Best Mentor Awardee",
                                          style: pw.TextStyle(
                                            fontSize: 10,
                                            // color: PdfColors.black,
                                            font: openSansRegular,
                              color: PdfColors.grey800,
                                          ),
                                        ),
                                        pw.Text(
                                          "Recognition for Extended Research Paper",
                                          style: pw.TextStyle(
                                            fontSize: 10,
                                            // color: PdfColors.black,
                                            font: openSansRegular,
                              color: PdfColors.grey800,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  pw.Container(
                                    width: size.width * 0.60,
                                    child: pw.Column(
                                      mainAxisAlignment:
                                          pw.MainAxisAlignment.start,
                                      crossAxisAlignment:
                                          pw.CrossAxisAlignment.start,
                                      children: [
                                        pw.Row(
                                          children: [
                                            pw.Text(
                                              "South City College  ",
                                              style: pw.TextStyle(
                                                fontSize: 10,
                                                color: PdfColors.black,
                                                fontWeight: pw.FontWeight.bold,
                          font: notosans,

                                              ),
                                            ),
                                            pw.Text(
                                              "| 2025-2027",
                                              style: pw.TextStyle(
                                                fontSize: 10,
                                                color: PdfColors.black,
                                                fontWeight: pw.FontWeight.bold,
                          font: notosans,

                                              ),
                                            ),
                                          ],
                                        ),
                                        pw.Text(
                                          "Bachelor of Science in Computer Engineering",
                                          style: pw.TextStyle(
                                            fontSize: 10,
                                            color: PdfColors.black,
                                            font: openSansRegular,
                                          ),
                                        ),
                                        pw.Text(
                                          "GPA: 3.5",
                                          style: pw.TextStyle(
                                            fontSize: 10,
                                            // color: PdfColors.black,
                                            font: openSansRegular,
                              color: PdfColors.grey800,
                                          ),
                                        ),
                                        pw.Text(
                                          "Editor-in-Chief, The SCC Tribun",
                                          style: pw.TextStyle(
                                            fontSize: 10,
                                            // color: PdfColors.black,
                                            font: openSansRegular,
                              color: PdfColors.grey800,
                                          ),
                                        ),
                                        pw.Text(
                                          "President, The IT Society",
                                          style: pw.TextStyle(
                                            fontSize: 10,
                                            // color: PdfColors.black,
                                            font: openSansRegular,
                              color: PdfColors.grey800,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            pw.SizedBox(height: size.height * 0.03),
                            pw.Text(
                              "CERTIFICATIONS",
                              style: pw.TextStyle(
                                fontSize: 14,
                                color: PdfColors.black,
                                fontWeight: pw.FontWeight.bold,
                          font: openSansBold,

                              ),
                            ),
                            pw.SizedBox(height: size.height * 0.008),

                            pw.Container(
                              child: pw.Row(
                                mainAxisAlignment:
                                    pw.MainAxisAlignment.spaceBetween,
                                crossAxisAlignment: pw.CrossAxisAlignment.start,
                                children: [
                                  pw.Container(
                                    width: size.width * 0.60,
                                    child: pw.Column(
                                      mainAxisAlignment:
                                          pw.MainAxisAlignment.start,
                                      crossAxisAlignment:
                                          pw.CrossAxisAlignment.start,
                                      children: [
                                        pw.Row(
                                          children: [
                                            pw.Text(
                                              "Project Management ",
                                              style: pw.TextStyle(
                                                fontSize: 10,
                                                color: PdfColors.black,
                                                fontWeight: pw.FontWeight.bold,
                          font: notosans,

                                              ),
                                            ),
                                            pw.Text(
                                              " | 2025-2027",
                                              style: pw.TextStyle(
                                                fontSize: 10,
                                                color: PdfColors.black,
                                                fontWeight: pw.FontWeight.bold,
                          font: notosans,

                                              ),
                                            ),
                                          ],
                                        ),
                                        pw.Text(
                                          "The Project Management Institute",
                                          style: pw.TextStyle(
                                            fontSize: 10,
                                            color: PdfColors.black,
                                            font: openSansRegular,
                              // color: PdfColors.grey800,
                                          ),
                                        ),
                                        pw.SizedBox(height: size.height * 0.008),

                                        pw.Text(
                                          "Risk Management and Mitigation | 2028",
                                          style: pw.TextStyle(
                                            fontSize: 10,
                                            color: PdfColors.black,
                                            fontWeight: pw.FontWeight.bold,
                          font: notosans,

                                          ),
                                        ),
                                        pw.Text(
                                          "Internal Auditors Team",
                                          style: pw.TextStyle(
                                            fontSize: 10,
                                            color: PdfColors.black,
                                            font: openSansRegular,
                              // color: PdfColors.grey800,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  pw.Container(
                                    width: size.width * 0.60,
                                    child: pw.Column(
                                      mainAxisAlignment:
                                          pw.MainAxisAlignment.start,
                                      crossAxisAlignment:
                                          pw.CrossAxisAlignment.start,
                                      children: [
                                        pw.Row(
                                          children: [
                                            pw.Text(
                                              "System Optimization ",
                                              style: pw.TextStyle(
                                                fontSize: 10,
                                                color: PdfColors.black,
                                                fontWeight: pw.FontWeight.bold,
                          font: notosans,
                                                
                                              ),
                                            ),
                                            pw.Text(
                                              "| 2028",
                                              style: pw.TextStyle(
                                                fontSize: 10,
                                                color: PdfColors.black,
                                                fontWeight: pw.FontWeight.bold,
                          font: notosans,

                                              ),
                                            ),
                                          ],
                                        ),
                                        pw.Text(
                                          "Scrum Learning Society",
                                          style: pw.TextStyle(
                                            fontSize: 10,
                                            color: PdfColors.black,
                                            font: openSansRegular,
                              // color: PdfColors.grey800,
                                          ),
                                        ),
                                        pw.SizedBox(height: size.height * 0.008),

                                        pw.Row(
                                          children: [
                                            pw.Text(
                                              "Vendor Relations",
                                              style: pw.TextStyle(
                                                fontSize: 10,
                                                color: PdfColors.black,
                                                fontWeight: pw.FontWeight.bold,
                          font: notosans,

                                              ),
                                            ),
                                            pw.Text(
                                              " | 2030",
                                              style: pw.TextStyle(
                                                fontSize: 10,
                                                color: PdfColors.black,
                                                fontWeight: pw.FontWeight.bold,
                          font: notosans,

                                              ),
                                            ),
                                          ],
                                        ),
                                        pw.Text(
                                          "North State University",
                                          style: pw.TextStyle(
                                            fontSize: 10,
                                            color: PdfColors.black,
                                            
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
                ),
              ],
            ),
          ),
        ),
      ),
    );
 
            Printing.layoutPdf(onLayout: (format) => pdf.save());
            },
            child: const Text('Create PDF '),
            
                )
                )
              ]
          )
          ),
        ),
      ),
    );
    //           ],
    //         ),
    //       ),
    //     ),
    //   ),
    // );
  }
}
