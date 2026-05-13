import 'package:flutter/material.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';

class Resumeone extends StatefulWidget {
  const Resumeone({super.key});

  @override
  State<Resumeone> createState() => _ResumeoneState();
}

class _ResumeoneState extends State<Resumeone> {
  @override
  Widget build(BuildContext context) {
  var size=MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Padding(
          padding:  EdgeInsets.only(left: size.width*0.1,right: size.width*0.1,top: size.height*0.050,bottom: size.height*0.050 ),
          child: Container(
           
            child: Column(
              children: [
                Container(
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Text("ESTELLE DARCY",style: TextStyle(fontSize: 18,color:Colors.blue[800],fontWeight:FontWeight.bold),)
                        ],
                      ),
                      Row(
                        children: [
                          Text("UX DESIGNER",style: TextStyle(fontSize: 15,fontWeight:FontWeight.bold))
                        ],
                      ),
                       SizedBox(height: size.height*0.005,),             
        
                      Row(
                        children: [
                          Text("123 Anywhwere St, Any City | hello@reallygreatesite.com | www.reallygreatsite.com",style: TextStyle(fontSize: 7),)
                        ],
                      ), 
          
                    ],
                  ),
                ),
                       SizedBox(height: size.height*0.02,),             
                Container(
                  child: Column(
                    children: [
                Divider(height: 1,thickness: 1,color: Colors.blue[800],),
                      Row(
                        children: [
                       SizedBox(width: size.width*0.02,),             

                          Text("SUMMARY",style: TextStyle(fontSize: 12,color:Colors.blue[800],fontWeight:FontWeight.bold),),
                        ],
                      ),
                Divider(height: 1,thickness: 1,color:Colors.blue[800],),
                       SizedBox(height: size.height*0.005,),             
        
                          Text("UX Designer with a focus on delivering impactful results, eager to tackle dynamic challenges and apply of exclusive, designer made templates for creativity to craft intuitive user experiences. Demonstrated proficiency in project management, user-centricproblem-solving, and seamless collaboration across teams. Skilled in leveraging state-of-the-art tools and Video, Photos and Animations.methodologies to streamline processes and elevate user satisfaction",style: TextStyle(fontSize: 7),),
        
                    ],
                  ),
                ),
                 SizedBox(height: size.height*0.02,),             
                Container(
                  child: Column(
                    children: [
                Divider(height: 1,thickness: 1,color:Colors.blue[800],),
                      Row(
                        children: [
                       SizedBox(width: size.width*0.02,),             

                          Text("TECHNICAL SKILLS ",style: TextStyle(fontSize: 12,color:Colors.blue[800],fontWeight: FontWeight.bold),),
                        ]
                      ),
                Divider(height: 1,thickness: 1,color:Colors.blue[800],),
                       SizedBox(height: size.height*0.005,),             
                        Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.start,                      
                          children: [
                            Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text("Prototyping Tools",style: TextStyle(fontSize: 7)),
                                Text("User Research",style: TextStyle(fontSize: 7)),
                                Text("Information Architecture",style: TextStyle(fontSize: 7)),
        
                              ],
                            ),
                              Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text("Interaction Design",style: TextStyle(fontSize: 7)),
                                Text("Visual Design",style: TextStyle(fontSize: 7)),
                                Text("Usability Heuristics",style: TextStyle(fontSize: 7)),
        
                              ],
                            ),
                              Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text("Accessibility",style: TextStyle(fontSize: 7)),
                                Text("Responsive Design",style: TextStyle(fontSize: 7)),
                                Text("User Testing Tools",style: TextStyle(fontSize: 7)),
        
                              ],
                            ),
                          
        
                          ],
                        )
                         
                          // Text("UX Designer with a focus on delivering impactful results, eager to tackle dynamic challenges and applyof exclusive, designer made templates for creativity to craft intuitive user experiences. Demonstrated proficiency in project management, user-centricproblem-solving, and seamless collaboration across teams. Skilled in leveraging state-of-the-art tools and Video, Photos and Animations.methodologies to streamline processes and elevate user satisfaction",style: TextStyle(fontSize: 7),),
        
                    ],
                  ),
                ),
                 SizedBox(height: size.height*0.02,),  
        
                  Container(
                  child: Column(
                    children: [
                Divider(height: 1,thickness: 1,color:Colors.blue[800],),
                      Row(
                        children: [
                       SizedBox(width: size.width*0.02,),             

                          Text("PROFESSIONAL EXPERIENCE",style: TextStyle(fontSize: 12,color:Colors.blue[800],fontWeight: FontWeight.bold),),
                        ],
                      ),
                Divider(height: 1,thickness: 1,color:Colors.blue[800],),
                       SizedBox(height: size.height*0.005,),       
                       Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text("Instant Chartz App, Morcelle Program",style: TextStyle(fontSize: 7,fontWeight: FontWeight.bold),),
                          Text("Jan 2023 - Present",style: TextStyle(fontSize: 7,fontWeight: FontWeight.bold),),
        
        
                        ],
        
                       ),      
        
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
      margin: EdgeInsets.only(top: 4),

                                height: 3,
                                width: 3,
                                // color: Colors.black,
                               decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: Colors.black,
                                 
                          
                               ),
                              ),
                          SizedBox(width: 5),

                              Expanded(child: Text("Led development of an advanced automation system, achieving a 15% increase in operational efficiency.",style: TextStyle(fontSize: 7),)),
                            ],
                          ),
         
         Row(
          crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
      margin: EdgeInsets.only(top: 4),
                                
                                height: 3,
                                width: 3,
                                decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: Colors.black,
                                 
                          
                               ),
                              ),
                          SizedBox(width: 5),

                              Expanded(child: Text("Streamlined manufacturing processes, reducing production costs by 10%..",style: TextStyle(fontSize: 7),)),
                            ],
                          ),
         Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          
                            children: [
                              Container(
      margin: EdgeInsets.only(top: 4),

                                height: 3,
                                width: 3,
                                 decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: Colors.black,
                                 
                          
                               ),
                              ),
                          SizedBox(width: 5),

                              Expanded(child: Text("Implemented preventive maintenance strategies, resulting in a 20% decrease in equipment downtime.",style: TextStyle(fontSize: 7),)),
                            ],
                          ),
                 SizedBox(height: size.height*0.02,),  
                  Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text("System UX Engineer, XarrowAl Industries",style: TextStyle(fontSize: 7,fontWeight: FontWeight.bold),),
                          Text("Feb 2021 - Dec 2022",style: TextStyle(fontSize: 7,fontWeight: FontWeight.bold),),
        
        
                        ],
        
                       ),      
        
                          Row(
          crossAxisAlignment: CrossAxisAlignment.start,

                            children: [
                              Container(
      margin: EdgeInsets.only(top: 4),
                                
                                height: 3,
                                width: 3,
                                decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: Colors.black,
                                 
                          
                               ),
                              ),
                          SizedBox(width: 5),

                              Expanded(child: Text("Designed and optimised a robotic control system, realizing a 12% performance improvement.",style: TextStyle(fontSize: 7),)),
                            ],
                          ),
         
         Row(
          crossAxisAlignment: CrossAxisAlignment.start,

                            children: [
                              Container(
      margin: EdgeInsets.only(top: 4),

                                height: 3,
                                width: 3,
                                 decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: Colors.black,
                                 
                          
                               ),
                              ),
                          SizedBox(width: 5),

                              Expanded(child: Text("Coordinated testing and validation, ensuring compliance with industry standards.",style: TextStyle(fontSize: 7),)),
                            ],
                          ),
         Row(
          crossAxisAlignment: CrossAxisAlignment.start,

                            children: [
                              Container(
      margin: EdgeInsets.only(top: 4),

                                height: 3,
                                width: 3,
                                 decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: Colors.black,
                               ),
                              ),
                          SizedBox(width: 5),

                              Expanded(child: Text("Provided technical expertise, contributing to a 15% reduction in system failures.",style: TextStyle(fontSize: 7),)),
                            ],
                          ),
        
        
                    ],
                  ),
                ),
                 SizedBox(height: size.height*0.02,),  
                  //  SizedBox(height: size.height*0.02,),  
        
                  Container(
                  child: Column(
                    children: [
                Divider(height: 1,thickness: 1,color:Colors.blue[800],),
                      Row(
                        children: [
                       SizedBox(width: size.width*0.02,),             

                          Text("EDUCATION",style: TextStyle(fontSize: 12,color:Colors.blue[800],fontWeight: FontWeight.bold),),
                        ],
                      ),
                Divider(height: 1,thickness: 1,color:Colors.blue[800],),
                       SizedBox(height: size.height*0.005,),       
                       Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text("UX Industrial Basics and General Application",style: TextStyle(fontSize: 7,fontWeight: FontWeight.bold),),
                          Text("Aug 2017 - Oct 2019",style: TextStyle(fontSize: 7,fontWeight: FontWeight.bold),),
        
        
                        ],
        
                       ),      
        
                          Row(
          crossAxisAlignment: CrossAxisAlignment.start,

                            children: [                      
                              Expanded(child: Text("University of Engineering UX Cohort",style: TextStyle(fontSize: 7),)),
                            ],
                          ),
         
         Row(
          crossAxisAlignment: CrossAxisAlignment.start,

                            children: [
                              Container(
      margin: EdgeInsets.only(top: 4),

                                height: 3,
                                width: 3,
                                decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: Colors.black,
                                 
                          
                               ),
                              ),
                          SizedBox(width: 5),

                              Expanded(child: Text("Major in Automotive Technology.",style: TextStyle(fontSize: 7),)),
                            ],
                          ),
         Row(
          crossAxisAlignment: CrossAxisAlignment.start,

                            children: [
                              Container(
      margin: EdgeInsets.only(top: 4),

                                height: 3,
                                width: 3,
                                decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: Colors.black,
                         ),
                              ),
                          SizedBox(width: 5),
                              
                              Expanded(child: Text("Thesis on Technological Advancements within the current Mechatronics Industry",style: TextStyle(fontSize: 7),)),
                            ],
                          ),
                 SizedBox(height: size.height*0.02,),  
                  Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text("Bachelor of Design in Process Engineering",style: TextStyle(fontSize: 7,fontWeight: FontWeight.bold),),
                          Text("May 2014 - May 2017",style: TextStyle(fontSize: 7,fontWeight: FontWeight.bold),),
        
        
                        ],
        
                       ),      
        
                          Row(
                            children: [
                            
                              Expanded(child: Text("Engineering University",style: TextStyle(fontSize: 7),)),
                            ],
                          ),
         
         Row(
          crossAxisAlignment: CrossAxisAlignment.start,

                            children: [
                              Container(
      margin: EdgeInsets.only(top: 4),

                                height: 3,
                                width: 3,
                                decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: Colors.black,
                                 
                          
                               ),
                              ),
                          SizedBox(width: 5),

                              Expanded(child: Text("Relevant coursework in Structural Design and Project Management.",style: TextStyle(fontSize: 7),)),
                            ],
                          ),
         
        
                    ],
                  ),
                ),
                 SizedBox(height: size.height*0.02,),  
                  //  SizedBox(height: size.height*0.02,),  
        
                  Container(
                  child: Column(
                    children: [
                Divider(height: 1,thickness: 1,color:Colors.blue[800],),
                      Row(
                        children: [
                       SizedBox(width: size.width*0.02,),             
                          
                          Text("ADDITIONAL INFORMATION",style: TextStyle(fontSize: 12,color:Colors.blue[800],fontWeight: FontWeight.bold),),
                        ],
                      ),
                Divider(height: 1,thickness: 1,color:Colors.blue[800],),
                       SizedBox(height: size.height*0.005,),       
                       Row(
          crossAxisAlignment: CrossAxisAlignment.start,

                        
                        children: [
                            Container(
      margin: EdgeInsets.only(top: 4),

                                height: 3,
                                width: 3,
                                decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: Colors.black,
                         ),
                              ),
                          SizedBox(width: 5),

                          Text("Languages: ",style: TextStyle(fontSize: 7,fontWeight: FontWeight.bold),),
                          Text("English, French, Mandarin",style: TextStyle(fontSize: 7,),),
        
        
                        ],
        
                       ),    
                        Row(
          crossAxisAlignment: CrossAxisAlignment.start,

                        
                        children: [
                            Container(
      margin: EdgeInsets.only(top: 4),

                                height: 3,
                                width: 3,
                                decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: Colors.black,
                         ),
                              ),
                          SizedBox(width: 5),

                          Text("Certifications: ",style: TextStyle(fontSize: 7,fontWeight: FontWeight.bold),),
                          Expanded(child: Text("Professional Design Engineer (PDE) License, Project Management Tech (PMT).",style: TextStyle(fontSize: 7,),)),
                        
                        
                        ],
                        
                                             ),    
                        Row(
          crossAxisAlignment: CrossAxisAlignment.start,

                        
                        children: [
                            Container(
      margin: EdgeInsets.only(top: 4),

                                height: 3,
                                width: 3,
                                decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: Colors.black,
                         ),
                              ),
                          SizedBox(width: 5),
                          Text("Awards/Activities: ",style: TextStyle(fontSize: 7,fontWeight: FontWeight.bold),),
                          Expanded(child: Text("Most Innovative Employer of the Year (2021). Overall Best Employee Division I prefer a team trial Two (2024), Onboarding Project Lead (2023)",style: TextStyle(fontSize: 7,),)),
        
        
                        ],
        
                       ),      
                       


        
                    ],
                  ),
                ),
                Center(
            child: ElevatedButton(
              onPressed: () async {
                final pdf = pw.Document();
          
                pdf.addPage(
                  pw.Page(
                    pageFormat: PdfPageFormat.a4,
                    margin: pw.EdgeInsets.all(42),
                    build:
                  
                        (context) => pw.Padding(
          padding: pw.EdgeInsets.only(
              // left: size.width * 0.1,
              // right: size.width * 0.1,
              // top: size.height * 0.050,
              // bottom: size.height * 0.050
              ),
          child: pw.Container(
            child: pw.Column(
              children: [
                pw.Container(
                  child: pw.Column(
                    children: [
                      pw.Row(
                        children: [
                          pw.Text("ESTELLE DARCY",
                              style: pw.TextStyle(
                                  fontSize: 25,
                                  color: PdfColors.blue800,
                                  fontWeight: pw.FontWeight.bold))
                        ],
                      ),
                pw.SizedBox(height: size.height * 0.01),

                      pw.Row(
                        children: [
                          pw.Text("UX DESIGNER",
                              style: pw.TextStyle(
                                  fontSize: 15, fontWeight: pw.FontWeight.bold))
                        ],
                      ),
                      pw.SizedBox(height: size.height * 0.005),
                      pw.Row(
                        children: [
                          pw.Text(
                              "123 Anywhwere St, Any City | hello@reallygreatesite.com | www.reallygreatsite.com",
                              style: pw.TextStyle(fontSize: 10))
                        ],
                      ),
                    ],
                  ),
                ),
                pw.SizedBox(height: size.height * 0.03),
                pw.Container(
                  child: pw.Column(
                    children: [
                      pw.Divider(height: 1, thickness: 1, color: PdfColors.blue800),
                      pw.Row(
                        children: [
                       pw.SizedBox(width: size.width*0.02,),             

                          pw.Text("SUMMARY",
                              style: pw.TextStyle(
                                  fontSize: 12,
                                  color: PdfColors.blue800,
                                  fontWeight: pw.FontWeight.bold)),
                        ],
                      ),
                      pw.Divider(height: 1, thickness: 1, color: PdfColors.blue800),
                      pw.SizedBox(height: size.height * 0.005),
                      pw.Text(
                          "UX Designer with a focus on delivering impactful results, eager to tackle dynamic challenges and apply of exclusive, designer made templates for creativity to craft intuitive user experiences. Demonstrated proficiency in project management, user-centricproblem-solving, and seamless collaboration across teams. Skilled in leveraging state-of-the-art tools and Video, Photos and Animations.methodologies to streamline processes and elevate user satisfaction",
                          style: pw.TextStyle(fontSize: 10,lineSpacing: 2,color: PdfColors.grey800,)),
                    ],
                  ),
                ),
                pw.SizedBox(height: size.height * 0.02),
                pw.Container(
                  child: pw.Column(
                    children: [
                      pw.Divider(height: 1, thickness: 1, color: PdfColors.blue800),
                      pw.Row(
                        children: [
                       pw.SizedBox(width: size.width*0.02,),             

                          pw.Text("TECHNICAL SKILLS ",
                              style: pw.TextStyle(
                                  fontSize: 12,
                                  color: PdfColors.blue800,
                                  fontWeight: pw.FontWeight.bold)),
                        ]
                      ),
                      pw.Divider(height: 1, thickness: 1, color: PdfColors.blue800),
                      pw.SizedBox(height: size.height * 0.005),
                      pw.Row(
                        mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: pw.CrossAxisAlignment.start,
                        children: [
                          pw.Column(
                            mainAxisAlignment: pw.MainAxisAlignment.start,
                            crossAxisAlignment: pw.CrossAxisAlignment.start,
                            children: [
                              pw.Text("Prototyping Tools",
                                  style: pw.TextStyle(fontSize: 10,color: PdfColors.grey800)),
                      pw.SizedBox(height: size.height * 0.003),

                              pw.Text("User Research",
                                  style: pw.TextStyle(fontSize: 10,color: PdfColors.grey800)),
                      pw.SizedBox(height: size.height * 0.003),

                              pw.Text("Information Architecture",
                                  style: pw.TextStyle(fontSize: 10,color: PdfColors.grey800)),
                            ],
                          ),
                          pw.Column(
                            mainAxisAlignment: pw.MainAxisAlignment.start,
                            crossAxisAlignment: pw.CrossAxisAlignment.start,
                            children: [
                              pw.Text("Interaction Design",
                                  style: pw.TextStyle(fontSize: 10,color: PdfColors.grey800)),
                      pw.SizedBox(height: size.height * 0.003),

                              pw.Text("Visual Design",
                                  style: pw.TextStyle(fontSize: 10,color: PdfColors.grey800)),
                      pw.SizedBox(height: size.height * 0.003),

                              pw.Text("Usability Heuristics",
                                  style: pw.TextStyle(fontSize: 10,color: PdfColors.grey800)),
                                  
                            ],
                          ),
                          pw.Column(
                            mainAxisAlignment: pw.MainAxisAlignment.start,
                            crossAxisAlignment: pw.CrossAxisAlignment.start,
                            children: [
                              pw.Text("Accessibility",
                                  style: pw.TextStyle(fontSize: 10,lineSpacing: 2,color: PdfColors.grey800)),
                      pw.SizedBox(height: size.height * 0.003),

                              pw.Text("Responsive Design",
                                  style: pw.TextStyle(fontSize: 10,lineSpacing: 2,color: PdfColors.grey800)),
                      pw.SizedBox(height: size.height * 0.003),

                              pw.Text("User Testing Tools",
                                  style: pw.TextStyle(fontSize: 10,lineSpacing: 2,color: PdfColors.grey800)),
                      // pw.SizedBox(height: size.height * 0.003),

                            ],
                          ),
                        ],
                      )
                    ],
                  ),
                ),
                pw.SizedBox(height: size.height * 0.02),
                pw.Container(
                  child: pw.Column(
                    children: [
                      pw.Divider(height: 1, thickness: 1, color: PdfColors.blue800),
                      pw.Row(
                        children: [
                       pw.SizedBox(width: size.width*0.02,),             
                          
                          pw.Text("PROFESSIONAL EXPERIENCE",
                              style: pw.TextStyle(
                                  fontSize: 12,
                                  color: PdfColors.blue800,
                                  fontWeight: pw.FontWeight.bold)),
                        ],
                      ),
                      pw.Divider(height: 1, thickness: 1, color: PdfColors.blue800),
                      pw.SizedBox(height: size.height * 0.005),
                      pw.Row(
                        mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                        children: [
                          pw.Text("Instant Chartz App, Morcelle Program",
                              style: pw.TextStyle(
                                  fontSize: 10, fontWeight: pw.FontWeight.bold)),
                          pw.Text("Jan 2023 - Present",
                              style: pw.TextStyle(
                                  fontSize: 10, fontWeight: pw.FontWeight.bold)),
                        ],
                      ),
                      pw.SizedBox(height: size.height * 0.005),

                          // pw.SizedBox(height: 2),
                      pw.SizedBox(height: size.height * 0.005),

                      pw.Padding(
                        padding: pw.EdgeInsets.only(left: size.width * 0),
                        child: pw.Row(
                        crossAxisAlignment: pw.CrossAxisAlignment.start,

                          children: [
                            
                            pw.Container(
      margin: pw.EdgeInsets.only(top: 4),

                              height: 3,
                              width: 3,
                              // color: PdfColors.black,
                              decoration: pw.BoxDecoration(
                                shape: pw.BoxShape.circle,
                              color: PdfColors.grey800,

                              )
                            ),
                          pw.SizedBox(width: 5),

                            pw.Expanded(
                                child: pw.Text(
                                    "Led development of an advanced automation system, achieving a 15% increase in operational efficiency.",
                                    style: pw.TextStyle(fontSize: 10,color: PdfColors.grey800))),
                      // pw.SizedBox(height: size.height * 0.003),

                          ],
                        ),
                      ),

                      pw.SizedBox(height: size.height * 0.003),

                      pw.Row(
                        crossAxisAlignment: pw.CrossAxisAlignment.start,

                        children: [
                          pw.Container(
      margin: pw.EdgeInsets.only(top: 4),

                            height: 3,
                            width: 3,
                            // color: PdfColors.black,
                              decoration: pw.BoxDecoration(
                                shape: pw.BoxShape.circle,
                             color: PdfColors.grey800
                              ),
                          ),
                          pw.SizedBox(width: 5),

                          pw.Expanded(
                              child: pw.Text(
                                  "Streamlined manufacturing processes, reducing production costs by 10%..",
                                  style: pw.TextStyle(fontSize: 10,color: PdfColors.grey800))),
                        ],
                      ),
                      pw.SizedBox(height: size.height * 0.003),

                      pw.Row(
                        crossAxisAlignment: pw.CrossAxisAlignment.start,

                        children: [
                          pw.Container(
      margin: pw.EdgeInsets.only(top: 4),

                            height: 3,
                            width: 3,
                            // color: PdfColors.black,
                              decoration: pw.BoxDecoration(
                                shape: pw.BoxShape.circle,
                             color: PdfColors.grey800
                              ),
                          ),
                          pw.SizedBox(width: 5),

                          pw.Expanded(
                              child: pw.Text(
                                  "Implemented preventive maintenance strategies, resulting in a 20% decrease in equipment downtime.",
                                  style: pw.TextStyle(fontSize: 10,color: PdfColors.grey800))),
                        ],
                      ),
                      pw.SizedBox(height: size.height * 0.02),
                      pw.Row(
                        mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                        children: [
                          pw.Text("System UX Engineer, XarrowAl Industries",
                              style: pw.TextStyle(
                                  fontSize: 10, fontWeight: pw.FontWeight.bold)),
                      // pw.SizedBox(height: size.height * 0.005),

                          pw.Text("Feb 2021 - Dec 2022",
                              style: pw.TextStyle(
                                  fontSize: 10, fontWeight: pw.FontWeight.bold)),
                        ],
                      ),
                      pw.SizedBox(height: size.height * 0.005),

                      pw.Row(
                        crossAxisAlignment: pw.CrossAxisAlignment.start,

                        children: [
                          pw.Container(
      margin: pw.EdgeInsets.only(top: 4),

                            height: 3,
                            width: 3,
                            // color: PdfColors.black,
                              decoration: pw.BoxDecoration(
                                shape: pw.BoxShape.circle,
                              color: PdfColors.black,
                              ),
                          ),
                          pw.SizedBox(width: 5),

                          pw.Expanded(
                              child: pw.Text(
                                  "Designed and optimised a robotic control system, realizing a 12% performance improvement.",
                                  style: pw.TextStyle(fontSize: 10,color: PdfColors.grey800))),
                        ],
                      ),
                      pw.SizedBox(height: size.height * 0.003),

                      pw.Row(
                        crossAxisAlignment: pw.CrossAxisAlignment.start,

                        children: [
                          pw.Container(
      margin: pw.EdgeInsets.only(top: 4),

                            height: 3,
                            width: 3,
                            // color: PdfColors.black,
                              decoration: pw.BoxDecoration(
                                shape: pw.BoxShape.circle,
                              color: PdfColors.grey800),
                          ),
                          pw.SizedBox(width: 5),

                          pw.Expanded(
                              child: pw.Text(
                                  "Coordinated testing and validation, ensuring compliance with industry standards.",
                                  style: pw.TextStyle(fontSize: 10,color: PdfColors.grey800))),
                        ],
                      ),
                      pw.SizedBox(height: size.height * 0.003),

                      pw.Row(
                        crossAxisAlignment: pw.CrossAxisAlignment.start,

                        children: [
                          pw.Container(
      margin: pw.EdgeInsets.only(top: 4),

                            height: 3,
                            width: 3,
                            // color: PdfColors.black,
                              decoration: pw.BoxDecoration(
                                shape: pw.BoxShape.circle,
                              color: PdfColors.grey800)
                          ),
                          pw.SizedBox(width: 5),

                          pw.Expanded(
                              child: pw.Text(
                                  "Provided technical expertise, contributing to a 15% reduction in system failures.",
                                  style: pw.TextStyle(fontSize: 10,color: PdfColors.grey800))),
                        ],
                      ),
                    ],
                  ),
                ),
                pw.SizedBox(height: size.height * 0.02),
                pw.Container(
                  child: pw.Column(
                    children: [
                      pw.Divider(height: 1, thickness: 1, color: PdfColors.blue800),
                      pw.Row(
                        children: [
                       pw.SizedBox(width: size.width*0.02,),             

                          pw.Text("EDUCATION",
                              style: pw.TextStyle(
                                  fontSize: 12,
                                  color: PdfColors.blue800,
                                  fontWeight: pw.FontWeight.bold)),
                        ],
                      ),
                      pw.Divider(height: 1, thickness: 1, color: PdfColors.blue800),
                      pw.SizedBox(height: size.height * 0.005),
                      pw.Row(
                        mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                        children: [
                          pw.Text("UX Industrial Basics and General Application",
                              style: pw.TextStyle(
                                  fontSize: 10, fontWeight: pw.FontWeight.bold)),
                      // pw.SizedBox(height: size.height * 0.005),

                          pw.Text("Aug 2017 - Oct 2019",
                              style: pw.TextStyle(
                                  fontSize: 10, fontWeight: pw.FontWeight.bold)),
                        ],
                      ),
                      pw.SizedBox(height: size.height * 0.005),

                      pw.Row(
                        children: [
                          pw.Expanded(
                              child: pw.Text("University of Engineering UX Cohort",
                                  style: pw.TextStyle(fontSize: 10,color: PdfColors.grey800))),
                        ],
                      ),
                      pw.SizedBox(height: size.height * 0.003),

                      pw.Row(
                        crossAxisAlignment: pw.CrossAxisAlignment.start,

                        children: [
                          pw.Container(
      margin: pw.EdgeInsets.only(top: 4),

                            height: 3,
                            width: 3,
                            // color: PdfColors.black,
                              decoration: pw.BoxDecoration(
                                shape: pw.BoxShape.circle,
                              color: PdfColors.grey800,),
                          ),
                          pw.SizedBox(width: 5),

                          pw.Expanded(
                              child: pw.Text(" Major in Automotive Technology.",
                                  style: pw.TextStyle(fontSize: 10,color: PdfColors.grey800))),
                        ],
                      ),
                      pw.SizedBox(height: size.height * 0.003),

                      pw.Row(
                        crossAxisAlignment: pw.CrossAxisAlignment.start,

                        children: [
                          pw.Container(
      margin: pw.EdgeInsets.only(top: 4),

                            height: 3,
                            width: 3,
                             decoration: pw.BoxDecoration(
                                shape: pw.BoxShape.circle,
                              color: PdfColors.grey800,),
                          ),
                          pw.SizedBox(width: 5),

                          pw.Expanded(
                              child: pw.Text(
                                  "Thesis on Technological Advancements within the current Mechatronics Industry",
                                  style: pw.TextStyle(fontSize: 10,color: PdfColors.grey800))),
                        ],
                      ),
                      pw.SizedBox(height: size.height * 0.02),
                      pw.Row(
                        mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                        children: [
                          pw.Text("Bachelor of Design in Process Engineering",
                              style: pw.TextStyle(
                                  fontSize: 10, fontWeight: pw.FontWeight.bold)),
                          pw.Text("May 2014 - May 2010",
                              style: pw.TextStyle(
                                  fontSize: 10, fontWeight: pw.FontWeight.bold)),
                        ],
                      ),
                      pw.SizedBox(height: size.height * 0.005),

                      pw.Row(
                        children: [
                          pw.Expanded(
                              child: pw.Text("Engineering University",
                                  style: pw.TextStyle(fontSize: 10,color: PdfColors.grey800))),
                        ],
                      ),
                      pw.SizedBox(height: size.height * 0.003),

                      pw.Row(
                        crossAxisAlignment: pw.CrossAxisAlignment.start,

                        children: [
                          pw.Container(
      margin: pw.EdgeInsets.only(top: 4),

                            height: 3,
                            width: 3,
                            // color: PdfColors.black,
                              decoration: pw.BoxDecoration(
                                shape: pw.BoxShape.circle,
                              color: PdfColors.grey800,),
                          ),
                          pw.SizedBox(width: 5),

                          pw.Expanded(
                              child: pw.Text(
                                  "Relevant coursework in Structural Design and Project Management.",
                                  style: pw.TextStyle(fontSize: 10,color: PdfColors.grey800))),
                        ],
                      ),
                      
                    ],
                  ),
                ),
                pw.SizedBox(height: size.height * 0.02),
                pw.Container(
                  child: pw.Column(
                    children: [
                      pw.Divider(height: 1, thickness: 1, color: PdfColors.blue800),
                      pw.Row(
                        children: [
                       pw.SizedBox(width: size.width*0.02,),             
                          
                          pw.Text("ADDITIONAL INFORMATION",
                              style: pw.TextStyle(
                                  fontSize: 12,
                                  color: PdfColors.blue800,
                                  fontWeight: pw.FontWeight.bold)),
                        ],
                      ),
                      pw.Divider(height: 1, thickness: 1, color: PdfColors.blue800),
                      pw.SizedBox(height: size.height * 0.005),
                      pw.Row(
                        children: [
                           pw.Container(
                            
      margin: const pw.EdgeInsets.only(top: 4),

                                                                                  height:
                                                                                      3,
                                                                                  width:
                                                                                      3,
                                                                                  decoration: pw.BoxDecoration(
                                                                                    color:
                                                                                        PdfColors.grey800,
                                                                                    shape:
                                                                                        pw.BoxShape.circle,
                                                                                  ),
                                                                                ),
        pw.SizedBox(width: 5),
           
                          pw.Text("Languages: ",
                              style: pw.TextStyle(
                                  fontSize: 10, fontWeight: pw.FontWeight.bold)),
                          pw.Text("English, French, Mandarin",
                              style: pw.TextStyle(fontSize: 10,color: PdfColors.grey800)),
                        ],
                      ),
                      pw.SizedBox(height: size.height * 0.003),

                      pw.Row(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
                        
                        children: [
                          pw.Container(
      margin: const pw.EdgeInsets.only(top: 4),

                                                                                  height:
                                                                                      3,
                                                                                  width:
                                                                                      3,
                                                                                  decoration: pw.BoxDecoration(
                                                                                    color:
                                                                                        PdfColors.grey800,
                                                                                    shape:
                                                                                        pw.BoxShape.circle,
                                                                                  ),
                                                                                ),
        pw.SizedBox(width: 5),
           
                          pw.Text("Certifications: ",
                              style: pw.TextStyle(
                                  fontSize: 10, fontWeight: pw.FontWeight.bold)),
                          pw.Expanded(
                              child: pw.Text(
                                  "Professional Design Engineer (PDE) License, Project Management Tech (PMT).",
                                  style: pw.TextStyle(fontSize: 10,color: PdfColors.grey800))),
                        ],
                      ),
                      pw.SizedBox(height: size.height * 0.003),
                     
                      pw.Row(
                        crossAxisAlignment: pw.CrossAxisAlignment.start,
                        children: [ pw.Container(
                        margin: const pw.EdgeInsets.only(top: 4),
                      
                                                                                                    height:
                                                                                                        3,
                                                                                                    width:
                                                                                                        3,
                                                                                                    decoration: pw.BoxDecoration(
                                                                                                      color:
                                                                                                          PdfColors.grey800,
                                                                                                      shape:
                                                                                                          pw.BoxShape.circle,
                                                                                                    ),
                                                                                                  ),
                          pw.SizedBox(width: 5),
                             
                           pw.Text("Awards/Activities: ",
                                                style: pw.TextStyle(
                                                    fontSize: 10, fontWeight: pw.FontWeight.bold)),
                          pw.SizedBox(width: 5),
                         
                          pw.Expanded(
                                                child: pw.Text(
                                                    "Most Innovative Employer of the Year (2021). Overall Best Employee Division I prefer a team trial Two (2024), Onboarding Project Lead (2023)",
                                                    style: pw.TextStyle(fontSize: 10,color: PdfColors.grey800))),
                        ],
                      )

                    ],
                  ),
                ),
              ],
            ),
          ),
          
        
                  )
                  )
                  );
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