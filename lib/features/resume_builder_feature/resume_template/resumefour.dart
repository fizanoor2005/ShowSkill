import 'package:flutter/material.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';

class Resumefour extends StatefulWidget {
  const Resumefour({super.key});

  @override
  State<Resumefour> createState() => _ResumefourState();
}

class _ResumefourState extends State<Resumefour> {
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
            color:Colors.white,
            child: Column(
              children: [
                Container(
                  child: Column(
                    children: [
                      Text(
                        "Emma Ahearn",
                        style: TextStyle(fontSize: 20, color: Colors.black),
                      ),
                      Text(
                        "CHEMIST",
                        style: TextStyle(fontSize: 15, color: Colors.black),
                      ),
                    ],
                  ),
                ),
                Divider(color: Color(0xff278067),),
                Container(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    // crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Text(
                        "PROFESSIONAL SUMMARY",
                        style: TextStyle(
                          fontSize: 10,
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      // Text("Chemist"),
                      SizedBox(height: size.height * 0.005),
        
                      Column(
                        children: [
                          Text(
                            "I am a chemistry graduate seeking to apply my extensive academic background and laboratory experience in an organization with an innovative vision. I am looking forward to contributing to a dynamic team and supporting research and development efforts.",
                            style: TextStyle(fontSize: 8, color: Colors.black,),textAlign: TextAlign.center
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                SizedBox(height: size.height * 0.02),
        
                Container(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Phone:",
                            style: TextStyle(
                              fontSize: 8,
                             color: Color(0xff278067),
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            "103-456-7890",
                            style: TextStyle(
                              fontSize: 8,
                              color: Colors.black,
                            ),
                          ),
                        ],
                      ),
                      Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Email:",
                            style: TextStyle(
                              fontSize: 8,
                              color: Color(0xff278067),
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            "hello@reallygreatsite.com ",
                            style: TextStyle(
                              fontSize: 8,
                              color: Colors.black,
                            ),
                          ),
                        ],
                      ),
                      Container(
                        width: size.width*0.30,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Address:",
                              style: TextStyle(
                                fontSize: 8,
                               color: Color(0xff278067),
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              "103 Anywhere St., Any City, ST 10345",
                              style: TextStyle(
                                fontSize: 8,
                                color: Colors.black,
                                
                              ),
                            ),
                            // Text(
                            //   "103 Anywhere St., Any City, ST 10345",
                            //   style: TextStyle(
                            //     fontSize: 8,
                            //     color: Colors.black,
                            //     fontWeight: FontWeight.bold,
                            //   ),
                            // ),
                          ],
                        ),
                      ),
        
                      Column(),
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
                        "EDUCATION",
                        style: TextStyle(
                          fontSize: 10,
                         color: Color(0xff278067),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                SizedBox(height: size.height * 0.02),
        
                      Row(
                        children: [
                          Text(
                            "Bachelor of Science in Chemistry | ",
                            style: TextStyle(
                              fontSize: 8,
                              color: Colors.black,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            "2026-2030",
                            style: TextStyle(
                              fontSize: 8,
                              color: Colors.black,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                      Text(
                        "East State University, Valley City",
                        style: TextStyle(
                          fontSize: 8,
                         color: Color(0xff278067),
                        ),
                      ),
                      Padding(
  padding: const EdgeInsets.only(left: 8),
  child: Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            margin: const EdgeInsets.only(top: 4),
            height: 3,
            width: 3,
            decoration: const BoxDecoration(
              color: Colors.black,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 3),
          const Expanded(
            child: Text(
              "Relevant Coursework: Organic Chemistry, Inorganic Chemistry, Physical Chemistry, Analytical Chemistry, Chemical Engineering Principles, Thermodynamics, Material Science",
              style: TextStyle(
                fontSize: 8,
                color: Colors.black,
              ),
            ),
          ),
        ],
      ),

      Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            margin: const EdgeInsets.only(top: 4),
            height: 3,
            width: 3,
            decoration: const BoxDecoration(
              color: Colors.black,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 3),
          const Expanded(
            child: Text(
              "GPA: 3.8",
              style: TextStyle(
                fontSize: 8,
                color: Colors.black,
              ),
            ),
          ),
        ],
      ),
    ],
  ),
)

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
                        "RESEARCH EXPERIENCE",
                        style: TextStyle(
                          fontSize: 10,
                          color: Color(0xff278067),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                SizedBox(height: size.height * 0.02),
        
                      Row(
                        children: [
                          Text(
                            "Undergraduate Research Assistant | ",
                            style: TextStyle(
                              fontSize: 8,
                              color: Colors.black,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            "2026-2030",
                            style: TextStyle(
                              fontSize: 8,
                              color: Colors.black,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                      Text(
                        "Chemistry Department of East State University",
                        style: TextStyle(
                          fontSize: 8,
                         color: Color(0xff278067),
                        ),
                      ),
                     Padding(
  padding: const EdgeInsets.only(left: 8),
  child: Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            margin: const EdgeInsets.only(top: 4),
            height: 3,
            width: 3,
            decoration: const BoxDecoration(
              color: Colors.black,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 3),
          const Expanded(
            child: Text(
              "Collaborated with a research team to study the synthesis of novel organic compounds",
              style: TextStyle(
                fontSize: 8,
                color: Colors.black,
              ),
            ),
          ),
        ],
      ),     
      Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            margin: const EdgeInsets.only(top: 4),
            height: 3,
            width: 3,
            decoration: const BoxDecoration(
              color: Colors.black,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 3),
          const Expanded(
            child: Text(
              "Conducted experiments using chromatography, spectroscopy, and other analytical techniques",
              style: TextStyle(
                fontSize: 8,
                color: Colors.black,
              ),
            ),
          ),
        ],
      ),
 
      Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            margin: const EdgeInsets.only(top: 4),
            height: 3,
            width: 3,
            decoration: const BoxDecoration(
              color: Colors.black,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 3),
          const Expanded(
            child: Text(
              "Analyzed and interpreted data, contributing to a research paper submitted for publication",
              style: TextStyle(
                fontSize: 8,
                color: Colors.black,
              ),
            ),
          ),
        ],
      ),
    ],
  ),
)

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
                        "PROJECTS",
                        style: TextStyle(
                          fontSize: 10,
                          color: Color(0xff278067),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                SizedBox(height: size.height * 0.02),
        
                      Row(
                        children: [
                          Text(
                            "Fabrication of a Miniature Chemical Reactor",
                            style: TextStyle(
                              fontSize: 8,
                              color: Colors.black,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                      Text(
                        "Chemical Engineering Course, Second Semester of 2028",
                        style: TextStyle(
                          fontSize: 8,
                         color: Color(0xff278067),
                        ),
                      ),
                      Padding(
  padding: const EdgeInsets.only(left: 8),
  child: Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            margin: const EdgeInsets.only(top: 4),
            height: 3,
            width: 3,
            decoration: const BoxDecoration(
              color: Colors.black,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 3),
          const Expanded(
            child: Text(
              "Engineered a small-scale chemical reactor using principles of chemical engineering",
              style: TextStyle(
                fontSize: 8,
                color: Colors.black,
              ),
            ),
          ),
        ],
      ),

      Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            margin: const EdgeInsets.only(top: 4),
            height: 3,
            width: 3,
            decoration: const BoxDecoration(
              color: Colors.black,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 3),
          const Expanded(
            child: Text(
              "Conducted experiments using chromatography, spectroscopy, and other analytical techniques",
              style: TextStyle(
                fontSize: 8,
                color: Colors.black,
              ),
            ),
          ),
        ],
      ),
      Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            margin: const EdgeInsets.only(top: 4),
            height: 3,
            width: 3,
            decoration: const BoxDecoration(
              color: Colors.black,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 3),
          const Expanded(
            child: Text(
              "Presented findings to faculty and peers and received excellent marks for innovation",
              style: TextStyle(
                fontSize: 8,
                color: Colors.black,
              ),
            ),
          ),
        ],
      ),
    ],
  ),
)

                     
                    ],
                  ),
                ),
                             SizedBox(height: size.height * 0.02),            
                 Container(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text(
                            "The Green Thumb Chemist  ",
                            style: TextStyle(
                              fontSize: 8,
                              color: Colors.black,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                      Text(
                        "Chemistry Club, First Semester of 2029",
                        style: TextStyle(
                          fontSize: 8,
                        color: Color(0xff278067),
                        ),
                      ),
                     Padding(
  padding: const EdgeInsets.only(left: 8),
  child: Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            margin: const EdgeInsets.only(top: 4),
            height: 3,
            width: 3,
            decoration: const BoxDecoration(
              color: Colors.black,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 6),
          const Expanded(
            child: Text(
              "Developed a project aimed at implementing environmentally-friendly lab practices",
              style: TextStyle(
                fontSize: 8,
                color: Colors.black,
              ),
            ),
          ),
        ],
      ),

      Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            margin: const EdgeInsets.only(top: 4),
            height: 3,
            width: 3,
            decoration: const BoxDecoration(
              color: Colors.black,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 6),
          const Expanded(
            child: Text(
              "Researched and implemented sustainable alternatives to hazardous chemicals",
              style: TextStyle(
                fontSize: 8,
                color: Colors.black,
              ),
            ),
          ),
        ],
      ),
      Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            margin: const EdgeInsets.only(top: 4),
            height: 3,
            width: 3,
            decoration: const BoxDecoration(
              color: Colors.black,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 6),
          const Expanded(
            child: Text(
              "Educated peers on the importance of green chemistry through workshops and forums",
              style: TextStyle(
                fontSize: 8,
                color: Colors.black,
              ),
            ),
          ),
        ],
      ),
    ],
  ),
)

                    
                    ],
                  ),
                ),
                  SizedBox(height: size.height * 0.02),            
                 Container(
                  width:  size.width*0.90,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "NOTABLE AWARDS",
                        style: TextStyle(
                          fontSize: 10,color: Color(0xff278067), fontWeight: FontWeight.bold,
                        ),
                      ),
                SizedBox(height: size.height * 0.02),
        
                      
                          
                      Padding(
  padding: const EdgeInsets.only(left: 8),
  child: Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            margin: const EdgeInsets.only(top: 4),
            height: 3,
            width: 3,
            decoration: const BoxDecoration(
              color: Colors.black,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 3),
          const Expanded(
            child: Text(
              "Dean’s List, East State University, 2026–2030",
              style: TextStyle(
                fontSize: 8,
                color: Colors.black,
              ),
            ),
          ),
        ],
      ),
  
      Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            margin: const EdgeInsets.only(top: 4),
            height: 3,
            width: 3,
            decoration: const BoxDecoration(
              color: Colors.black,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 3),
          const Expanded(
            child: Text(
              "Gold Award, Chemistry Olympiad, 2027",
              style: TextStyle(
                fontSize: 8,
                color: Colors.black,
              ),
            ),
          ),
        ],
      ),
    ],
  ),
)

                     
                    ],
                  ),
                ),
                SizedBox(height: size.height * 0.02),            

                  Center(
          child: ElevatedButton(
            onPressed: () async {
              final pdf = pw.Document();
              final openSansRegular = await PdfGoogleFonts.openSansRegular();
final bold = await PdfGoogleFonts.openSansBold();

              pdf.addPage(
                pw.Page(
                  pageFormat: PdfPageFormat.a4,
                  margin: pw.EdgeInsets.all(42),
                  build:
                
                      (context) =>


      
         pw.Padding(
          padding: pw.EdgeInsets.only(
            // left: size.width * 0.04,
            // right: size.width * 0.04,
            // top: size.height * 0.04,
            // bottom: size.height * 0.04,
          ),
          child: pw.Container(
                width: 2480,
            color: PdfColors.white,
            child: pw.Column(
              children: [
                pw.Container(
                  child: pw.Column(
                    children: [
                      pw.Text(
                        "Emma Ahearn",
                        style: pw.TextStyle(fontSize: 30, color: PdfColors.black,font:openSansRegular),
                      ),
                      pw.SizedBox(height: size.height * 0.005),

                      pw.Text(
                        "CHEMIST",
                        style: pw.TextStyle(fontSize: 18, color: PdfColors.black,font: openSansRegular),
                      ),
                    ],
                  ),
                ),
                pw.Divider(color: PdfColor.fromInt(0xff278067)),
                pw.Container(
                  child: pw.Column(
                    mainAxisAlignment: pw.MainAxisAlignment.center,
                    children: [
                      pw.SizedBox(height: size.height * 0.02),

                      pw.Text(
                        "PROFESSIONAL SUMMARY",
                        style: pw.TextStyle(
                          fontSize: 14,
                          color: PdfColors.black,
                          fontWeight: pw.FontWeight.bold,
                          font: bold
                        ),
                      ),
                      pw.SizedBox(height: size.height * 0.02),
        
                      pw.Column(
                        children: [
                          pw.Text(
                            "I am a chemistry graduate seeking to apply my extensive academic background and laboratory experience in an organization with an innovative vision. I am looking forward to contributing to a dynamic team and supporting research and development efforts.",
                            style: pw.TextStyle(fontSize: 10, color: PdfColors.black,font: openSansRegular),textAlign: pw.TextAlign.center
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                pw.SizedBox(height: size.height * 0.02),
        
                pw.Container(
                  child: pw.Row(
                    mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: pw.CrossAxisAlignment.start,
                    children: [
                      pw.Column(
                        mainAxisAlignment: pw.MainAxisAlignment.start,
                    crossAxisAlignment: pw.CrossAxisAlignment.start,
                        children: [
                          pw.Text(
                            "Phone:",
                            style: pw.TextStyle(
                              fontSize: 10,
                             color: PdfColor.fromInt(0xff278067),
                              fontWeight: pw.FontWeight.bold,
                          font: bold

                            ),
                          ),
                          pw.Text(
                            "103-456-7890",
                            style: pw.TextStyle(
                              fontSize: 10,
                              color: PdfColors.black,
                              font: openSansRegular
                          // font: bold

                            ),
                          ),
                        ],
                      ),
                      pw.Column(
                        mainAxisAlignment: pw.MainAxisAlignment.start,
                    crossAxisAlignment: pw.CrossAxisAlignment.start,
                        children: [
                          pw.Text(
                            "Email:",
                            style: pw.TextStyle(
                              fontSize: 10,
                              color: PdfColor.fromInt(0xff278067),
                              fontWeight: pw.FontWeight.bold,
                          font: bold

                            ),
                          ),
                          pw.Text(
                            "hello@reallygreatsite.com ",
                            style: pw.TextStyle(
                              fontSize: 10,
                              color: PdfColors.black,
                              font: openSansRegular

                            ),
                          ),
                        ],
                      ),
                      pw.Container(
                        width: size.width*0.40,
                        child: pw.Column(
                          mainAxisAlignment: pw.MainAxisAlignment.start,
                    crossAxisAlignment: pw.CrossAxisAlignment.start,
                          children: [
                            pw.Text(
                              "Address:",
                              style: pw.TextStyle(
                                fontSize: 10,
                               color: PdfColor.fromInt(0xff278067),
                                fontWeight: pw.FontWeight.bold,
                          font: bold

                              ),
                            ),
                            pw.Text(
                              "103 Anywhere St., Any City, ST 10345",
                              style: pw.TextStyle(
                                fontSize: 10,
                                color: PdfColors.black,
                                font: openSansRegular
                                
                              ),
                            ),
                          ],
                        ),
                      ),
        
                      pw.Column(),
                    ],
                  ),
                ),
                pw.SizedBox(height: size.height * 0.02),
        
                pw.Container(
                  child: pw.Column(
                    mainAxisAlignment: pw.MainAxisAlignment.start,
                    crossAxisAlignment: pw.CrossAxisAlignment.start,
                    children: [
                      pw.Text(
                        "EDUCATION",
                        style: pw.TextStyle(
                          fontSize: 14,
                         color: PdfColor.fromInt(0xff278067),
                          fontWeight: pw.FontWeight.bold,
                          font: bold

                        ),
                      ),
                pw.SizedBox(height: size.height * 0.02),
        
                      pw.Row(
                        children: [
                          pw.Text(
                            "Bachelor of Science in Chemistry | ",
                            style: pw.TextStyle(
                              fontSize: 10,
                              color: PdfColors.black,
                              fontWeight: pw.FontWeight.bold,
                          font: bold,

                            ),
                          ),
                          pw.Text(
                            "2026-2030",
                            style: pw.TextStyle(
                              fontSize: 10,
                              color: PdfColors.black,
                              fontWeight: pw.FontWeight.bold,
                          font: bold

                            ),
                          ),
                        ],
                      ),
                      pw.Text(
                        "East State University, Valley City",
                        style: pw.TextStyle(
                          fontSize: 10,
                         color: PdfColor.fromInt(0xff278067),
                         font: openSansRegular
                        ),
                      ),
                      pw.Padding(
                        padding:pw.EdgeInsets.only(left:8.0),
                        child: pw.Column(
                          children: [
                            pw.Row(
                          crossAxisAlignment: pw.CrossAxisAlignment.start,
                          children: [
                            pw.Container(
                              margin: const pw.EdgeInsets.only(top: 4),
                              height: 3,
                              width: 3,
                              decoration: const pw.BoxDecoration(
                                color: PdfColors.black,
                                shape: pw.BoxShape.circle,
                              ),
                            ),
                            pw.SizedBox(width: 4),
                            pw.Expanded(
                              child: pw.Text(
                                "Relevant Coursework: Organic Chemistry, Inorganic Chemistry, Physical Chemistry, Analytical Chemistry, Chemical Engineering Principles, Thermodynamics, Material Science",
                                style: pw.TextStyle(
                                  fontSize: 10,
                                  color: PdfColors.black,
                                  font: openSansRegular
                                ),
                              ),
                            ),
                          ],
                        ),
                         pw.Row(
                          crossAxisAlignment: pw.CrossAxisAlignment.start,
                          children: [
                            pw.Container(
                              margin: const pw.EdgeInsets.only(top: 4),
                              height: 3,
                              width: 3,
                              decoration: const pw.BoxDecoration(
                                color: PdfColors.black,
                                shape: pw.BoxShape.circle,
                              ),
                            ),
                            pw.SizedBox(width: 4),
                            pw.Expanded(
                              child: pw.Text(
                                "GPA: 3.8",
                                style: pw.TextStyle(
                                  fontSize: 10,
                                  color: PdfColors.black,
                                  font: openSansRegular
                                ),
                              ),
                            ),
                          ],
                        )
                        
                          ],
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
                        "RESEARCH EXPERIENCE",
                        style: pw.TextStyle(
                          fontSize: 14,
                          color: PdfColor.fromInt(0xff278067),
                          fontWeight: pw.FontWeight.bold,
                          font: bold
                          
                        ),
                      ),
                pw.SizedBox(height: size.height * 0.02),
        
                      pw.Row(
                        children: [
                          pw.Text(
                            "Undergraduate Research Assistant | ",
                            style: pw.TextStyle(
                              fontSize: 10,
                              color: PdfColors.black,
                              fontWeight: pw.FontWeight.bold,
                          font: bold

                            ),
                          ),
                          pw.Text(
                            "2026-2030",
                            style: pw.TextStyle(
                              fontSize: 10,
                              color: PdfColors.black,
                              fontWeight: pw.FontWeight.bold,
                          font: bold

                            ),
                          ),
                        ],
                      ),
                      
                      pw.Text(
                        "Chemistry Department of East State University",
                        style: pw.TextStyle(
                          fontSize: 10,
                         color: PdfColor.fromInt(0xff278067),
                         font: openSansRegular
                        ),
                      ),
                    

                    pw.Padding(
                      padding: pw.EdgeInsets.only(left:8.0),
                      child: pw.Column(
                        crossAxisAlignment: pw.CrossAxisAlignment.start,
                        children: [
                         
                          pw.Row(
                            crossAxisAlignment: pw.CrossAxisAlignment.start,
                            children: [
                              pw.Container(
                                margin: const pw.EdgeInsets.only(top: 4),
                                height: 3,
                                width: 3,
                                decoration: const pw.BoxDecoration(
                                  color: PdfColors.black,
                                  shape: pw.BoxShape.circle,
                                ),
                              ),
                              pw.SizedBox(width: 4),
                              pw.Expanded(
                                child: pw.Text(
                                  "Collaborated with a research team to study the synthesis of novel organic compounds.",
                                  style: pw.TextStyle(
                                    fontSize: 10,
                                    color: PdfColors.black,
                                    font: openSansRegular
                                  ),
                                ),
                              ),
                            ],
                          ),
                          pw.Row(
                            crossAxisAlignment: pw.CrossAxisAlignment.start,
                            children: [
                              pw.Container(
                                margin: const pw.EdgeInsets.only(top: 4),
                                height: 3,
                                width: 3,
                                decoration: const pw.BoxDecoration(
                                  color: PdfColors.black,
                                  shape: pw.BoxShape.circle,
                                ),
                              ),
                              pw.SizedBox(width: 4),
                              pw.Expanded(
                                child: pw.Text(
                                  "Conducted experiments using chromatography, spectroscopy, and other analytical techniques.",
                                  style: pw.TextStyle(
                                    fontSize: 10,
                                    color: PdfColors.black,
                                    font: openSansRegular
                                  ),
                                ),
                              ),
                            ],
                          ),
                          pw.Row(
                            crossAxisAlignment: pw.CrossAxisAlignment.start,
                            children: [
                              pw.Container(
                                margin: const pw.EdgeInsets.only(top: 4),
                                height: 3,
                                width: 3,
                                decoration: const pw.BoxDecoration(
                                  color: PdfColors.black,
                                  shape: pw.BoxShape.circle,
                                ),
                              ),
                              pw.SizedBox(width: 4),
                              pw.Expanded(
                                child: pw.Text(
                                  "Analyzed and interpreted data, contributing to a research paper submitted for publication.",
                                  style: pw.TextStyle(
                                    fontSize: 10,
                                    color: PdfColors.black,
                                    font: openSansRegular
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    )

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
                        "PROJECTS",
                        style: pw.TextStyle(
                          fontSize: 14,
                          color: PdfColor.fromInt(0xff278067),
                          fontWeight: pw.FontWeight.bold,
                          font: bold

                        ),
                      ),
                pw.SizedBox(height: size.height * 0.02),
        
                      pw.Row(
                        children: [
                          pw.Text(
                            "Fabrication of a Miniature Chemical Reactor",
                            style: pw.TextStyle(
                              fontSize: 10,
                              color: PdfColors.black,
                              fontWeight: pw.FontWeight.bold,
                          font: bold

                            ),
                          ),
                        ],
                      ),
                      pw.Text(
                        "Chemical Engineering Course, Second Semester of 2028",
                        style: pw.TextStyle(
                          fontSize: 10,
                         color: PdfColor.fromInt(0xff278067),
                         font: openSansRegular
                        ),
                      ),
                     
                     
                    pw.Padding(
  padding: const pw.EdgeInsets.only(left: 8),
  child: pw.Column(
    crossAxisAlignment: pw.CrossAxisAlignment.start,
    children: [
      pw.Row(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.Container(
            margin: const pw.EdgeInsets.only(top: 4),
            height: 3,
            width: 3,
            decoration: const pw.BoxDecoration(
              color: PdfColors.black,
              shape: pw.BoxShape.circle,
            ),
          ),
          pw.SizedBox(width: 4),
          pw.Expanded(
            child: pw.Text(
              "Engineered a small-scale chemical reactor using principles of chemical engineering.",
              style: pw.TextStyle(
                fontSize: 10,
                color: PdfColors.black,
                font: openSansRegular
              ),
            ),
          ),
        ],
      ),
      pw.Row(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.Container(
            margin: const pw.EdgeInsets.only(top: 4),
            height: 3,
            width: 3,
            decoration: const pw.BoxDecoration(
              color: PdfColors.black,
              shape: pw.BoxShape.circle,
            ),
          ),
          pw.SizedBox(width: 4),
          pw.Expanded(
            child: pw.Text(
              "Conducted experiments using chromatography, spectroscopy, and other analytical techniques.",
              style: pw.TextStyle(
                fontSize: 10,
                color: PdfColors.black,
                font: openSansRegular
              ),
            ),
          ),
        ],
      ),
      pw.Row(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.Container(
            margin: const pw.EdgeInsets.only(top: 4),
            height: 3,
            width: 3,
            decoration: const pw.BoxDecoration(
              color: PdfColors.black,
              shape: pw.BoxShape.circle,
            ),
          ),
          pw.SizedBox(width: 4),
          pw.Expanded(
            child: pw.Text(
              "Presented findings to faculty and peers and received excellent marks for innovation.",
              style: pw.TextStyle(
                fontSize: 10,
                color: PdfColors.black,
                font: openSansRegular
              ),
            ),
          ),
        ],
      ),
    ],
  ),
)

                    ],
                  ),
                ),
                             pw.SizedBox(height: size.height * 0.03),            
                 pw.Container(
                  child: pw.Column(
                    mainAxisAlignment: pw.MainAxisAlignment.start,
                    crossAxisAlignment: pw.CrossAxisAlignment.start,
                    children: [
                      pw.Row(
                        children: [
                          pw.Text(
                            "The Green Thumb Chemist  ",
                            style: pw.TextStyle(
                              fontSize: 10,
                              color: PdfColors.black,
                              fontWeight: pw.FontWeight.bold,
                          font: bold

                            ),
                          ),
                        ],
                      ),
                      pw.Text(
                        "Chemistry Club, First Semester of 2029",
                        style: pw.TextStyle(
                          fontSize: 10,
                        color: PdfColor.fromInt(0xff278067),
                        font: openSansRegular
                        ),
                      ),
                      pw.Padding(
  padding: const pw.EdgeInsets.only(left: 8),
  child: pw.Column(
    crossAxisAlignment: pw.CrossAxisAlignment.start,
    children: [
      pw.Row(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.Container(
            margin: const pw.EdgeInsets.only(top: 4),
            height: 3,
            width: 3,
            decoration: const pw.BoxDecoration(
              color: PdfColors.black,
              shape: pw.BoxShape.circle,
            ),
          ),
          pw.SizedBox(width: 4),
          pw.Expanded(
            child: pw.Text(
              "Developed a project aimed at implementing environmentally-friendly lab practices.",
              style: pw.TextStyle(
                fontSize: 10,
                color: PdfColors.black,
                font: openSansRegular
              ),
            ),
          ),
        ],
      ),
      pw.Row(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.Container(
            margin: const pw.EdgeInsets.only(top: 4),
            height: 3,
            width: 3,
            decoration: const pw.BoxDecoration(
              color: PdfColors.black,
              shape: pw.BoxShape.circle,
            ),
          ),
          pw.SizedBox(width: 4),
          pw.Expanded(
            child: pw.Text(
              "Researched and implemented sustainable alternatives to hazardous chemicals.",
              style: pw.TextStyle(
                fontSize: 10,
                color: PdfColors.black,
                font: openSansRegular
              ),
            ),
          ),
        ],
      ),
      pw.Row(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.Container(
            margin: const pw.EdgeInsets.only(top: 4),
            height: 3,
            width: 3,
            decoration: const pw.BoxDecoration(
              color: PdfColors.black,
              shape: pw.BoxShape.circle,
            ),
          ),
          pw.SizedBox(width: 4),
          pw.Expanded(
            child: pw.Text(
              "Educated peers on the importance of green chemistry through workshops and forums.",
              style: pw.TextStyle(
                fontSize: 10,
                color: PdfColors.black,
                font: openSansRegular
              ),
            ),
          ),
        ],
      ),
    ],
  ),
)

                     
                    ],
                  ),
                ),
                  pw.SizedBox(height: size.height * 0.03),            
                pw.Column(
                  mainAxisAlignment: pw.MainAxisAlignment.start,
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: [
                    pw.Text(
                      "NOTABLE AWARDS",
                      style: pw.TextStyle(
                        fontSize: 14,color: PdfColor.fromInt(0xff278067), fontWeight: pw.FontWeight.bold,
                          font: bold

                      ),
                      textAlign: pw.TextAlign.start
                    ),
                                pw.SizedBox(height: size.height * 0.02),
                        
                    
                  pw.Padding(
                  padding: const pw.EdgeInsets.only(left: 8),
                  child: pw.Column(
                    crossAxisAlignment: pw.CrossAxisAlignment.start,
                    children: [
                      pw.Row(
                        crossAxisAlignment: pw.CrossAxisAlignment.start,
                        children: [
                          pw.Container(
                            margin: const pw.EdgeInsets.only(top: 4),
                            height: 3,
                            width: 3,
                            decoration: const pw.BoxDecoration(
                              color: PdfColors.black,
                              shape: pw.BoxShape.circle,
                            ),
                          ),
                          pw.SizedBox(width: 4),
                          pw.Expanded(
                            child: pw.Text(
                              "Dean's List, East State University, 2026-2030",
                              style: pw.TextStyle(
                                fontSize: 10,
                                color: PdfColors.black,
                                font: openSansRegular
                              ),
                            ),
                          ),
                        ],
                      ),
                      pw.Row(
                        crossAxisAlignment: pw.CrossAxisAlignment.start,
                        children: [
                          pw.Container(
                            margin: const pw.EdgeInsets.only(top: 4),
                            height: 3,
                            width: 3,
                            decoration: const pw.BoxDecoration(
                              color: PdfColors.black,
                              shape: pw.BoxShape.circle,
                            ),
                          ),
                          pw.SizedBox(width: 4),
                          pw.Expanded(
                            child: pw.Text(
                              "Gold Award, Chemistry Olympiad, 2027",
                              style: pw.TextStyle(
                                fontSize: 10,
                                color: PdfColors.black,
                                font: openSansRegular
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                )
                
                   
                  ],
                ),
                
        
              ],
            ),
          ),
        ),
      ),
    );
 
                // )
                // );
                
                  Printing.layoutPdf(onLayout: (format) => pdf.save());
            },
            child: const Text('Create PDF '),
                
                )
                )
        
              ],
            ),
          ),
        ),
      ),
    );
  }
}
