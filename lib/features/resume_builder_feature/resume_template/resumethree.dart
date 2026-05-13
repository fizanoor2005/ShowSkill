import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';

class Resumethree extends StatefulWidget {
  const Resumethree({super.key});

  @override
  State<Resumethree> createState() => _ResumethreeState();
}

class _ResumethreeState extends State<Resumethree> {
  @override
  Widget build(BuildContext context) {
  var size=MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding:  EdgeInsets.only(left: size.width*0.1,right: size.width*0.1,top: size.height*0.050,bottom: size.height*0.050 ),
        child: Container(
          // color: Colors.amber,        
          child: Column(
            children: [
              Container(
                child: Column(
                  children: [
                    Center(
                      child: Row(
                        // crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Text("OLIVIA WILSON",style: TextStyle(fontSize:25,fontWeight:FontWeight.bold,color: Colors.blue[900]),)
                        ],
                      ),
                    ),
                    //  SizedBox(height: size.height*0.005,),             
                    Center(
                      child: Column(
                        children: [
                          Text("hello@reallygreatesite.com | www.reallygreatsite.com | 123-456-7890 | 123 Anywhwere St, Any City | www.reallygreatsite.com",style: TextStyle(fontSize: 7),)
                        ],
                      ),
                    ), 
                  ],
                ),
              ),
              //      
                  SizedBox(height: size.height*0.01,),             

                            Divider(color: Colors.blue[900],thickness: 2,),
                     SizedBox(height: size.height*0.01,),             

               Row(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: size.width*0.20,
                    child: Text("SUMMARY",style: TextStyle(fontSize: 10,fontWeight: FontWeight.bold,color: Colors.blue[900]),),
                  ),
                  Container(
                    // height: size.height*0.30,
                    width: size.width*0.60,
                    child: Column(
                      children: [
                        Text("Certified Accountant with five years of experience in account reconciliation, streamlining accounes, andfinancial planning. Highly motivated peocessional with a peoven tack necord of delivering accurate reports an rinancal plinning- Higily motieated peodeslonal with a peven track secord ef delivering accurate reports ardA dedicaced leader with the abilicy to lead effective teams in atcalning profit improvement.",style: TextStyle(fontSize: 7),),
                      ],
                    ),
                  ),
                ],
              ),
                            // Divider(color: Colors.blue[900],),    
                                SizedBox(height: size.height*0.01,),             

                            Divider(color: Colors.blue[900],),
                     SizedBox(height: size.height*0.01,),             

              Container(
                child: Column(
                  children: [
                                
                      Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.start,                      
                        children: [
                          Container(
                            width: size.width*0.20,
                            // color: Colors.amberAccent,
                            child: Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                                                    crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text("WORK EXPERIENCE",style: TextStyle(fontSize: 10,color: Colors.blue[900],fontWeight: FontWeight.bold)),
                               
                              ],
                            ),
                          ),
                            Container(
                            width: size.width*0.60,
                              // color: Colors.amber,


                              child: Column(
                                                        mainAxisAlignment: MainAxisAlignment.start,
                                                      crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  
                                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                 crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    
                                    Text("Staff Accountant, Dubone Partnership",style: TextStyle(fontSize: 7,fontWeight: FontWeight.bold)),
                                    Text(" Oct 2023 - Present",style: TextStyle(fontSize: 7,fontWeight: FontWeight.bold)),
                                  
                                  ],
                                ),
                                
                             Container(
  padding: const EdgeInsets.only(left: 8),
  child: Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            margin: const EdgeInsets.only(top: 3),
            height: 3,
            width: 3,
            decoration: const BoxDecoration(
              color: Colors.black,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 4),
          const Expanded(
            child: Text(
              "Work closely with authors during all audit processes.",
              style: TextStyle(fontSize: 6),
            ),
          ),
        ],
      ),
      Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            margin: const EdgeInsets.only(top: 3),
            height: 3,
            width: 3,
            decoration: const BoxDecoration(
              color: Colors.black,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 4),
          const Expanded(
            child: Text(
              "Performed financial risk assessments for all future business projects.",
              style: TextStyle(fontSize: 6),
            ),
          ),
        ],
      ),
      Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            margin: const EdgeInsets.only(top: 3),
            height: 3,
            width: 3,
            decoration: const BoxDecoration(
              color: Colors.black,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 4),
          const Expanded(
            child: Text(
              "Projected future trends based on analysis work.",
              style: TextStyle(fontSize: 6),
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
                           
                        ],
                      ),
                      SizedBox(height: size.height*0.02,),             
                      Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.start,                      
                        children: [
                          Container(
                            // width: size.width*0.20,
                            // color: Colors.amberAccent,
                            child: Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                                                    crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text("",style: TextStyle(fontSize: 6)),
                               
                              ],
                            ),
                          ),
                            Container(
                            width: size.width*0.60,
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(  
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text("Huntington Associates",style: TextStyle(fontSize: 7,fontWeight: FontWeight.bold)),
                                    Text("Jan 2022 - Sep 2023 ",style: TextStyle(fontSize: 7,fontWeight: FontWeight.bold)),                                  
                                  ],
                                ),
                               Container(
  padding: const EdgeInsets.only(left: 8),
  child: Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            margin: const EdgeInsets.only(top: 3),
            height: 3,
            width: 3,
            decoration: const BoxDecoration(
              color: Colors.black,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 4),
          const Expanded(
            child: Text(
              "Oversaw the management of all company accounts.",
              style: TextStyle(fontSize: 6),
            ),
          ),
        ],
      ),
      Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            margin: const EdgeInsets.only(top: 3),
            height: 3,
            width: 3,
            decoration: const BoxDecoration(
              color: Colors.black,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 4),
          const Expanded(
            child: Text(
              "Processed staff payroll and other main aspects of financial transactions.",
              style: TextStyle(fontSize: 6),
            ),
          ),
        ],
      ),
      Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            margin: const EdgeInsets.only(top: 3),
            height: 3,
            width: 3,
            decoration: const BoxDecoration(
              color: Colors.black,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 4),
          const Expanded(
            child: Text(
              "Managed accounting teams and ensured that all accounting records were complete and accurate.",
              style: TextStyle(fontSize: 6),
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
                                   
                        ],
                      ), 
                      SizedBox(height: size.height*0.02,),             
                      Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.start,                      
                        children: [
                          Container(
                            // width: size.width*0.20,
                            // color: Colors.amberAccent,
                            child: Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                                                    crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text("",style: TextStyle(fontSize: 6)),
                               
                              ],
                            ),
                          ),    
                      Container(
                            width: size.width*0.60,
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(  
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text("Huntington Associates",style: TextStyle(fontSize: 7,fontWeight: FontWeight.bold)),
                                    Text("Jan 2022 - Sep 2023 ",style: TextStyle(fontSize: 7,fontWeight: FontWeight.bold)),                                  
                                  ],
                                ),
                               
                               Container(
  padding: const EdgeInsets.only(left: 8),
  child: Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            margin: const EdgeInsets.only(top: 3),
            height: 3,
            width: 3,
            decoration: const BoxDecoration(
              color: Colors.black,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 4),
          const Expanded(
            child: Text(
              "Oversaw the management of all company accounts.",
              style: TextStyle(fontSize: 6),
            ),
          ),
        ],
      ),
      Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            margin: const EdgeInsets.only(top: 3),
            height: 3,
            width: 3,
            decoration: const BoxDecoration(
              color: Colors.black,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 4),
          const Expanded(
            child: Text(
              "Processed staff payroll and other main aspects of financial transactions.",
              style: TextStyle(fontSize: 6),
            ),
          ),
        ],
      ),
      Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            margin: const EdgeInsets.only(top: 3),
            height: 3,
            width: 3,
            decoration: const BoxDecoration(
              color: Colors.black,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 4),
          const Expanded(
            child: Text(
              "Managed accounting teams and ensured that all accounting records were complete and accurate.",
              style: TextStyle(fontSize: 6),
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
                  ],
                ),
                  ],
                ),
              ),
                 SizedBox(height: size.height*0.01,),             

                            Divider(color: Colors.blue[900],),
                     SizedBox(height: size.height*0.01,),             
  
               Container(
                child: Column(
                  children: [
                                 
                      Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.start,                      
                        children: [
                          Container(
                            width: size.width*0.20,
                            child: Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                                                    crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text("EDUCATION",style: TextStyle(fontSize: 10,color: Colors.blue[900],fontWeight: FontWeight.bold)),
                               
                              ],
                            ),
                          ),
                          // SizedBox(width: size.width*0.04,),
                            Container(
                            width: size.width*0.60,
                              child: Column(
                                   mainAxisAlignment: MainAxisAlignment.start,
                                   crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                   crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text("Bachelor of Business Administration",style: TextStyle(fontSize: 6,fontWeight: FontWeight.bold)),
                                    Text("Jan 2021 - Feb 2023",style: TextStyle(fontSize: 6,fontWeight: FontWeight.bold)),
                                    
                                  ],
                                ),
                     SizedBox(height: size.height*0.005,),             

                                Text("Graduatod with High Honons.",style: TextStyle(fontSize: 6)),
                               Container(
  padding: const EdgeInsets.only(left: 8),
  child: Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            margin: const EdgeInsets.only(top: 3),
            height: 3,
            width: 3,
            decoration: const BoxDecoration(
              color: Colors.black,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 4),
          const Expanded(
            child: Text(
              "Major in International Business.",
              style: TextStyle(fontSize: 6),
            ),
          ),
        ],
      ),
      Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            margin: const EdgeInsets.only(top: 3),
            height: 3,
            width: 3,
            decoration: const BoxDecoration(
              color: Colors.black,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 4),
          const Expanded(
            child: Text(
              "Final CGPA: 3.90.",
              style: TextStyle(fontSize: 6),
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
                           
                        ],
                      ),
                       SizedBox(height: size.height*0.02,),             
                      Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.start,                      
                        children: [
                          Container(
                            width: size.width*0.20,
                            child: Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                                                    crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text("",style: TextStyle(fontSize: 6)),
                               
                              ],
                            ),
                          ),
                          // SizedBox(width: size.width*0.04,),
                            Container(
                            width: size.width*0.60,

                              child: Column(
                                   mainAxisAlignment: MainAxisAlignment.start,
                                   crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                   crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text("Foundation in Business Administration",style: TextStyle(fontSize: 6,fontWeight: FontWeight.bold)),
                                    Text("Jan 2018 - Dec 20218",style: TextStyle(fontSize: 6,fontWeight: FontWeight.bold)),
                                     
                                  ],
                                ),
                     SizedBox(height: size.height*0.005,),             

                                Text("Barcelle Untversity.",style: TextStyle(fontSize: 7)),
                                Container(
  padding: const EdgeInsets.only(left: 8),
  child: Row(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Container(
        margin: const EdgeInsets.only(top: 3),
        height: 3,
        width: 3,
        decoration: const BoxDecoration(
          color: Colors.black,
          shape: BoxShape.circle,
        ),
      ),
      const SizedBox(width: 4),
      const Expanded(
        child: Text(
          "Final CGPA: 3.90.",
          style: TextStyle(fontSize: 6),
        ),
      ),
    ],
  ),
)

                              
                              
                              ],
                                                        ),
                            ),
                          
                        ],),     
                     SizedBox(height: size.height*0.01,),             

                            Divider(color: Colors.blue[900],),
                     SizedBox(height: size.height*0.01,),             



                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Column(
                              children: [
                                Container(
                                  width: size.width*0.20,
                                  // color: Colors.amber,
                                  child: Text("SKILLS",style: TextStyle(fontSize: 10,fontWeight: FontWeight.bold,color: Colors.blue[900]))),
                              ],
                            ),
                             Container(
                                  width: size.width*0.30,

                               child: Column(
                                 mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                               Container(
  padding: const EdgeInsets.only(left: 8),
  child: Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            margin: const EdgeInsets.only(top: 3),
            height: 3,
            width: 3,
            decoration: const BoxDecoration(
              color: Colors.black,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 4),
          const Expanded(
            child: Text(
              "Financial Reporting",
              style: TextStyle(fontSize: 6),
            ),
          ),
        ],
      ),
      Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            margin: const EdgeInsets.only(top: 3),
            height: 3,
            width: 3,
            decoration: const BoxDecoration(
              color: Colors.black,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 4),
          const Expanded(
            child: Text(
              "Budgeting & Forecasting",
              style: TextStyle(fontSize: 6),
            ),
          ),
        ],
      ),
      Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            margin: const EdgeInsets.only(top: 3),
            height: 3,
            width: 3,
            decoration: const BoxDecoration(
              color: Colors.black,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 4),
          const Expanded(
            child: Text(
              "Interpersonal Skills",
              style: TextStyle(fontSize: 6),
            ),
          ),
        ],
      ),
      Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            margin: const EdgeInsets.only(top: 3),
            height: 3,
            width: 3,
            decoration: const BoxDecoration(
              color: Colors.black,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 4),
          const Expanded(
            child: Text(
              "Interpersonal Skills",
              style: TextStyle(fontSize: 6),
            ),
          ),
        ],
      ),
    ],
  ),
)


                               
                                ],
                                ),
                             ), Container(
                            width: size.width*0.30,

                               child: Column(
                                children: [
                                Container(
  padding: const EdgeInsets.only(left: 8),
  child: Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            margin: const EdgeInsets.only(top: 3),
            height: 3,
            width: 3,
            decoration: const BoxDecoration(
              color: Colors.black,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 4),
          const Expanded(
            child: Text(
              "Financial Reporting",
              style: TextStyle(fontSize: 6),
            ),
          ),
        ],
      ),
      Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            margin: const EdgeInsets.only(top: 3),
            height: 3,
            width: 3,
            decoration: const BoxDecoration(
              color: Colors.black,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 4),
          const Expanded(
            child: Text(
              "Budgeting & Forecasting",
              style: TextStyle(fontSize: 6),
            ),
          ),
        ],
      ),
      Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            margin: const EdgeInsets.only(top: 3),
            height: 3,
            width: 3,
            decoration: const BoxDecoration(
              color: Colors.black,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 4),
          const Expanded(
            child: Text(
              "Interpersonal Skills",
              style: TextStyle(fontSize: 6),
            ),
          ),
        ],
      ),
      Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            margin: const EdgeInsets.only(top: 3),
            height: 3,
            width: 3,
            decoration: const BoxDecoration(
              color: Colors.black,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 4),
          const Expanded(
            child: Text(
              "Interpersonal Skills",
              style: TextStyle(fontSize: 6),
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
                          ],
                        ),               
                          
                        SizedBox(height: 20,),
                  ],
                ),
              ),

               Center(
          child: ElevatedButton(
            onPressed: () async {
              final pdf = pw.Document();
        final medium = pw.Font.ttf(await rootBundle.load("assets/Opensans-Medium.ttf"));
final bold = pw.Font.ttf(await rootBundle.load("assets/Opensans-Bold.ttf"));

              pdf.addPage(
                pw.Page(
                  pageFormat: PdfPageFormat.a4,
                  margin: pw.EdgeInsets.all(42),
                  build:
                
                      (context) =>
   pw.Padding(
        padding:  pw.EdgeInsets.only(),
        child: pw.Container(
          child: pw.Column(
            children: [
              pw.Container(
                child: pw.Column(
                  children: [
                    pw.Center(
                      child: pw.Row(
                        mainAxisAlignment: pw.MainAxisAlignment.start,
                        children: [
                          pw.Text("OLIVIA WILSON",style: pw.TextStyle(fontSize:25,fontWeight:pw.FontWeight.bold,color: PdfColors.blue900,font: bold))
                        ],
                      ),
                    ),
                    pw.Center(
                      child: pw.Column(
                        children: [
                          pw.Text("hello@reallygreatesite.com | www.reallygreatsite.com | 123-456-7890 | 123 Anywhwere St, Any City   www.reallygreatsite.com",style: pw.TextStyle(fontSize: 10))
                        ],
                      ),
                    ), 
                  ],
                ),
              ),
              pw.SizedBox(height: size.height*0.01),             

              pw.Divider(color: PdfColors.blue900,thickness: 2),
              pw.SizedBox(height: size.height*0.01),             

              pw.Row(
                mainAxisAlignment: pw.MainAxisAlignment.start,
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                children: [
                  pw.Container(
                    width: size.width*0.26,
                    child: pw.Text("SUMMARY",style: pw.TextStyle(fontSize: 12,fontWeight: pw.FontWeight.bold,color: PdfColors.blue900,font: bold)),
                  ),
                  pw.Expanded(child: pw.Text("Certified Accountant with five years of experience in account reconciliation, streamlining accounes, andfinancial planning. Highly motivated peocessional with a peoven tack necord of delivering accurate reports an rinancal plinning- Higily motieated peodeslonal with a peven track secord ef delivering accurate reports ardA dedicaced leader with the abilicy to lead effective teams in atcalning profit improvement.",style: pw.TextStyle(fontSize: 10,color: PdfColors.grey800))),
                ],
              ),
              pw.SizedBox(height: size.height*0.01),             

              pw.Divider(color: PdfColors.blue900),
              pw.SizedBox(height: size.height*0.01),             

             pw.Container(
  child: pw.Column(
    crossAxisAlignment: pw.CrossAxisAlignment.start,
    children: [
      pw.Row(
        mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.Container(
            width: size.width * 0.26,
            child: pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                pw.Text(
                  "WORK EXPERIENCE",
                  style: pw.TextStyle(
                    fontSize: 12,
                    color: PdfColors.blue900,
                    fontWeight: pw.FontWeight.bold,
                    font: bold
                  ),
                ),
              ],
            ),
          ),
          pw.Container(
            width: 420,
            child: pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                pw.Row(
                  mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: [
                    pw.Text(
                      "Staff Accountant, Dubone Partnership",
                      style: pw.TextStyle(
                        fontSize: 10,
                        fontWeight: pw.FontWeight.bold,
                      ),
                    ),
                    pw.Text(
                      "Oct 2023 - Present",
                      style: pw.TextStyle(
                        fontSize: 10,
                        fontWeight: pw.FontWeight.bold,
                      ),
                    ),
                  ],
                ),
      pw.SizedBox(height: size.height * 0.003),

               pw.Padding(
                 padding:  pw.EdgeInsets.only(left:8.0),
                 child: pw.Column(
                   crossAxisAlignment: pw.CrossAxisAlignment.start,
                   children: [
                     pw.Row(
                       crossAxisAlignment: pw.CrossAxisAlignment.start,
                       children: [
                         pw.Container(
                           margin: const pw.EdgeInsets.only(top: 3),
                           height: 3,
                           width: 3,
                           decoration: pw.BoxDecoration(
                             color: PdfColors.grey800,
                             shape: pw.BoxShape.circle,
                           ),
                         ),
                         pw.SizedBox(width: 4),
                         pw.Expanded(
                           child: pw.Text(
                             "Worked closely with auditors during all audit processes.",
                             style: pw.TextStyle(fontSize: 10,color: PdfColors.grey800),
                           ),
                         ),
                       ],
                     ),
                     pw.Row(
                       crossAxisAlignment: pw.CrossAxisAlignment.start,
                       children: [
                         pw.Container(
                           margin: const pw.EdgeInsets.only(top: 3),
                           height: 3,
                           width: 3,
                           decoration: pw.BoxDecoration(
                             color: PdfColors.grey800,
                             shape: pw.BoxShape.circle,
                           ),
                         ),
                         pw.SizedBox(width: 4),
                         pw.Expanded(
                           child: pw.Text(
                             "Performed financial risk assessments for all future business projects.",
                             style: pw.TextStyle(fontSize: 10,color: PdfColors.grey800),
                           ),
                         ),
                       ],
                     ),
                     pw.Row(
                       crossAxisAlignment: pw.CrossAxisAlignment.start,
                       children: [
                         pw.Container(
                           margin: const pw.EdgeInsets.only(top: 3),
                           height: 3,
                           width: 3,
                           decoration: pw.BoxDecoration(
                             color: PdfColors.grey800,
                             shape: pw.BoxShape.circle,
                           ),
                         ),
                         pw.SizedBox(width: 4),
                         pw.Expanded(
                           child: pw.Text(
                             "Projected future trends based on analysis work.",
                             style: pw.TextStyle(fontSize: 10,color: PdfColors.grey800),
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
        ],
      ),

 
      pw.SizedBox(height: size.height * 0.03),

 
      pw.Row(
        mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.Container(
            width: size.width * 0.26,
            child: pw.Text("", style: pw.TextStyle(fontSize: 6)),
          ),
          pw.Container(
width: 420,
            child: pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                pw.Row(
                  mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: [
                    pw.Text(
                      "Huntington Associates",
                      style: pw.TextStyle(
                        fontSize: 10,
                        fontWeight: pw.FontWeight.bold,
                      ),
                    ),
                    pw.Text(
                      "Jan 2022 - Sep 2023",
                      style: pw.TextStyle(
                        fontSize: 10,
                        fontWeight: pw.FontWeight.bold,
                      ),
                    ),
                  ],
                ),
      pw.SizedBox(height: size.height * 0.003),

               pw.Padding(
                 padding: pw.EdgeInsets.only(left:8.0),
                 child: pw.Column(
                   crossAxisAlignment: pw.CrossAxisAlignment.start,
                   children: [
                     pw.Row(
                       crossAxisAlignment: pw.CrossAxisAlignment.start,
                       children: [
                         pw.Container(
                           margin: const pw.EdgeInsets.only(top: 3),
                           height: 3,
                           width: 3,
                           decoration: pw.BoxDecoration(
                             color: PdfColors.grey800,
                             shape: pw.BoxShape.circle,
                           ),
                         ),
                         pw.SizedBox(width: 4),
                         pw.Expanded(
                           child: pw.Text(
                             "Oversaw the management of all company accounts.",
                             style: pw.TextStyle(fontSize: 10,color: PdfColors.grey800),
                           ),
                         ),
                       ],
                     ),
                     pw.Row(
                       crossAxisAlignment: pw.CrossAxisAlignment.start,
                       children: [
                         pw.Container(
                           margin: const pw.EdgeInsets.only(top: 3),
                           height: 3,
                           width: 3,
                           decoration: pw.BoxDecoration(
                             color: PdfColors.grey800,
                             shape: pw.BoxShape.circle,
                           ),
                         ),
                         pw.SizedBox(width: 4),
                         pw.Expanded(
                           child: pw.Text(
                             "Processed staff payroll and other main aspects of financial transactions.",
                             style: pw.TextStyle(fontSize: 10,color: PdfColors.grey800),
                           ),
                         ),
                       ],
                     ),
                     pw.Row(
                       crossAxisAlignment: pw.CrossAxisAlignment.start,
                       children: [
                         pw.Container(
                           margin: const pw.EdgeInsets.only(top: 3),
                           height: 3,
                           width: 3,
                           decoration: pw.BoxDecoration(
                             color: PdfColors.grey800,
                             shape: pw.BoxShape.circle,
                           ),
                         ),
                         pw.SizedBox(width: 4),
                         pw.Expanded(
                           child: pw.Text(
                             "Managed accounting teams and ensured that all accounting records were complete and accurate.",
                             style: pw.TextStyle(fontSize: 10,color: PdfColors.grey800),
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
        ],
      ),



                      pw.SizedBox(height: size.height*0.03,),             
 
      pw.Row(
        mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.Container(
            width: size.width * 0.26,
            child: pw.Text("", style: pw.TextStyle(fontSize: 6)),
          ),
          pw.Container(
            width:420,
            child: pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                pw.Row(
                  mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: [
                    pw.Text(
                      "Huntington Associates",
                      style: pw.TextStyle(
                        fontSize: 10,
                        fontWeight: pw.FontWeight.bold,
                      ),
                    ),
                    pw.Text(
                      "Jan 2021 - Dec 2021",
                      style: pw.TextStyle(
                        fontSize: 10,
                        fontWeight: pw.FontWeight.bold,
                      ),
                    ),
                  ],
                ),
      pw.SizedBox(height: size.height * 0.003),

               pw.Padding(
                 padding:pw.EdgeInsets.only(left:8.0),
                 child: pw.Column(
                   crossAxisAlignment: pw.CrossAxisAlignment.start,
                   children: [
                     pw.Row(
                       crossAxisAlignment: pw.CrossAxisAlignment.start,
                       children: [
                         pw.Container(
                           margin: const pw.EdgeInsets.only(top: 3),
                           height: 3,
                           width: 3,
                           decoration: pw.BoxDecoration(
                             color: PdfColors.grey800,
                             shape: pw.BoxShape.circle,
                           ),
                         ),
                         pw.SizedBox(width: 4),
                         pw.Expanded(
                           child: pw.Text(
                             "Oversaw the management of all company accounts.",
                             style: pw.TextStyle(fontSize: 10,color: PdfColors.grey800),
                           ),
                         ),
                       ],
                     ),
                     pw.Row(
                       crossAxisAlignment: pw.CrossAxisAlignment.start,
                       children: [
                         pw.Container(
                           margin: const pw.EdgeInsets.only(top: 3),
                           height: 3,
                           width: 3,
                           decoration: pw.BoxDecoration(
                             color: PdfColors.grey800,
                             shape: pw.BoxShape.circle,
                           ),
                         ),
                         pw.SizedBox(width: 4),
                         pw.Expanded(
                           child: pw.Text(
                             "Processed staff payroll and other main aspects of financial transactions.",
                             style: pw.TextStyle(fontSize: 10,color: PdfColors.grey800),
                           ),
                         ),
                       ],
                     ),
                     pw.Row(
                       crossAxisAlignment: pw.CrossAxisAlignment.start,
                       children: [
                         pw.Container(
                           margin: const pw.EdgeInsets.only(top: 3),
                           height: 3,
                           width: 3,
                           decoration: pw.BoxDecoration(
                             color: PdfColors.grey800,
                             shape: pw.BoxShape.circle,
                           ),
                         ),
                         pw.SizedBox(width: 4),
                         pw.Expanded(
                           child: pw.Text(
                             "Managed accounting teams and ensured that all accounting records were complete and accurate.",
                             style: pw.TextStyle(fontSize: 10,color: PdfColors.grey800),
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
        ],
      ),
    ],
  ),
),

              pw.SizedBox(height: size.height*0.01),             

              pw.Divider(color: PdfColors.blue900),
              pw.SizedBox(height: size.height*0.01),             
  
              pw.Container(
                child: pw.Column(
                  children: [
                    pw.Row(
                      mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: pw.CrossAxisAlignment.start,                      
                      children: [
                        pw.Container(
                          width: size.width*0.26,
                          child: pw.Column(
                            mainAxisAlignment: pw.MainAxisAlignment.start,
                            crossAxisAlignment: pw.CrossAxisAlignment.start,
                            children: [
                              pw.Text("EDUCATION",style: pw.TextStyle(fontSize: 12,color: PdfColors.blue900,fontWeight: pw.FontWeight.bold)),
                            ],
                          ),
                        ),
                        pw.Container(
                          width: 420,
                          child: pw.Column(
                            mainAxisAlignment: pw.MainAxisAlignment.start,
                            crossAxisAlignment: pw.CrossAxisAlignment.start,
                            children: [
                              pw.Row(
                                mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                                crossAxisAlignment: pw.CrossAxisAlignment.start,
                                children: [
                                  pw.Text("Bachelor of Business Administration",style: pw.TextStyle(fontSize: 10,fontWeight: pw.FontWeight.bold)),
                                  pw.Text("Jan 2021 - Feb 2023",style: pw.TextStyle(fontSize: 10,fontWeight: pw.FontWeight.bold)),
                                ],
                              ),
                              pw.SizedBox(height: size.height*0.005),             
  pw.Padding(
  padding: const pw.EdgeInsets.only(left: 10),
  child: pw.Column(
    crossAxisAlignment: pw.CrossAxisAlignment.start,
    children: [
      pw.Row(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.Container(
            margin: const pw.EdgeInsets.only(top: 3),
            height: 3,
            width: 3,
            decoration: pw.BoxDecoration(
              color: PdfColors.grey800,
              shape: pw.BoxShape.circle,
            ),
          ),
          pw.SizedBox(width: 4),
          pw.Expanded(
            child: pw.Text(
              "Graduated with High Honors.",
              style: pw.TextStyle(fontSize: 10,color: PdfColors.grey800),
            ),
          ),
        ],
      ),
      pw.Row(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.Container(
            margin: const pw.EdgeInsets.only(top: 3),
            height: 3,
            width: 3,
            decoration: pw.BoxDecoration(
              color: PdfColors.grey800,
              shape: pw.BoxShape.circle,
            ),
          ),
          pw.SizedBox(width: 4),
          pw.Expanded(
            child: pw.Text(
              "Major in International Business.",
              style: pw.TextStyle(fontSize: 10,color: PdfColors.grey800),
            ),
          ),
        ],
      ),
      pw.Row(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.Container(
            margin: const pw.EdgeInsets.only(top: 3),
            height: 3,
            width: 3,
            decoration: pw.BoxDecoration(
              color: PdfColors.grey800,
              shape: pw.BoxShape.circle,
            ),
          ),
          pw.SizedBox(width: 4),
          pw.Expanded(
            child: pw.Text(
              "Final CGPA: 3.90.",
              style: pw.TextStyle(fontSize: 10,color: PdfColors.grey800),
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
                      ],
                    ),
                    pw.SizedBox(height: size.height*0.02),             
                    pw.Row(
                      mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: pw.CrossAxisAlignment.start,                      
                      children: [
                        pw.Container(
                          width: size.width*0.26,
                          child: pw.Column(
                            mainAxisAlignment: pw.MainAxisAlignment.start,
                            crossAxisAlignment: pw.CrossAxisAlignment.start,
                            children: [
                              pw.Text("",style: pw.TextStyle(fontSize: 6)),
                            ],
                          ),
                        ),
                        pw.Container(
                          width:420,
                          child: pw.Column(
                            mainAxisAlignment: pw.MainAxisAlignment.start,
                            crossAxisAlignment: pw.CrossAxisAlignment.start,
                            children: [
                              pw.Row(
                                mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                                crossAxisAlignment: pw.CrossAxisAlignment.start,
                                children: [
                                  pw.Text("Foundation in Business Administration",style: pw.TextStyle(fontSize: 10,fontWeight: pw.FontWeight.bold)),
                                  pw.Text("Jan 2018 - Dec 20218",style: pw.TextStyle(fontSize: 10,fontWeight: pw.FontWeight.bold)),
                                ],
                              ),
                              pw.SizedBox(height: size.height*0.005),             
                             pw.Padding(
  padding: const pw.EdgeInsets.only(left: 10),
  child: pw.Column(
    crossAxisAlignment: pw.CrossAxisAlignment.start,
    children: [
      pw.Row(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.Container(
            margin: const pw.EdgeInsets.only(top: 3),
            height: 3,
            width: 3,
            decoration: pw.BoxDecoration(
              color: PdfColors.grey800,
              shape: pw.BoxShape.circle,
            ),
          ),
          pw.SizedBox(width: 4),
          pw.Expanded(
            child: pw.Text(
              "Graduated with High Honors.",
              style: pw.TextStyle(fontSize: 10,color: PdfColors.grey800),
            ),
          ),
        ],
      ),
      pw.Row(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.Container(
            margin: const pw.EdgeInsets.only(top: 3),
            height: 3,
            width: 3,
            decoration: pw.BoxDecoration(
              color: PdfColors.grey800,
              shape: pw.BoxShape.circle,
            ),
          ),
          pw.SizedBox(width: 4),
          pw.Expanded(
            child: pw.Text(
              "Major in International Business.",
              style: pw.TextStyle(fontSize: 10,color: PdfColors.grey800),
            ),
          ),
        ],
      ),
      pw.Row(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.Container(
            margin: const pw.EdgeInsets.only(top: 3),
            height: 3,
            width: 3,
            decoration: pw.BoxDecoration(
              color: PdfColors.grey800,
              shape: pw.BoxShape.circle,
            ),
          ),
          pw.SizedBox(width: 4),
          pw.Expanded(
            child: pw.Text(
              "Final CGPA: 3.90.",
              style: pw.TextStyle(fontSize: 10,color: PdfColors.grey800),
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
                      ],
                    ),     
                    pw.SizedBox(height: size.height*0.01),             
                    pw.Divider(color: PdfColors.blue900),
                    pw.SizedBox(height: size.height*0.01),             

                    pw.Row(
                      mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: pw.CrossAxisAlignment.start,
                      children: [
                        pw.Column(
                          children: [
                            pw.Container(
                             
                              width: size.width*0.26,
                              child: pw.Text("SKILLS",style: pw.TextStyle(fontSize: 12,fontWeight: pw.FontWeight.bold,color: PdfColors.blue900))
                            ),
                          ],
                        ),
                        pw.Container(
                          width: 200,
                          child: pw.Column(
                            mainAxisAlignment: pw.MainAxisAlignment.start,
                            crossAxisAlignment: pw.CrossAxisAlignment.start,
                            children: [
                              pw.Padding(
  padding: const pw.EdgeInsets.only(left: 10),
  child: pw.Column(
    crossAxisAlignment: pw.CrossAxisAlignment.start,
    children: [
      pw.Row(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.Container(
            margin: const pw.EdgeInsets.only(top: 3),
            height: 3,
            width: 3,
            decoration: pw.BoxDecoration(
              color: PdfColors.grey800,
              shape: pw.BoxShape.circle,
            ),
          ),
          pw.SizedBox(width: 4),
          pw.Expanded(
            child: pw.Text(
              "Financial Reporting",
              style: pw.TextStyle(fontSize: 10,color: PdfColors.grey800),
            ),
          ),
        ],
      ),
      pw.Row(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.Container(
            margin: const pw.EdgeInsets.only(top: 3),
            height: 3,
            width: 3,
            decoration: pw.BoxDecoration(
              color: PdfColors.grey800,
              shape: pw.BoxShape.circle,
            ),
          ),
          pw.SizedBox(width: 4),
          pw.Expanded(
            child: pw.Text(
              "Budgeting & Forecasting",
              style: pw.TextStyle(fontSize: 10,color: PdfColors.grey800),
            ),
          ),
        ],
      ),
      pw.Row(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.Container(
            margin: const pw.EdgeInsets.only(top: 3),
            height: 3,
            width: 3,
            decoration: pw.BoxDecoration(
              color: PdfColors.grey800,
              shape: pw.BoxShape.circle,
            ),
          ),
          pw.SizedBox(width: 4),
          pw.Expanded(
            child: pw.Text(
              "Interpersonal Skills",
              style: pw.TextStyle(fontSize: 10,color: PdfColors.grey800),
            ),
          ),
        ],
      ),
      pw.Row(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.Container(
            margin: const pw.EdgeInsets.only(top: 3),
            height: 3,
            width: 3,
            decoration: pw.BoxDecoration(
              color: PdfColors.grey800,
              shape: pw.BoxShape.circle,
            ),
          ),
          pw.SizedBox(width: 4),
          pw.Expanded(
            child: pw.Text(
              "Interpersonal Skills",
              style: pw.TextStyle(fontSize: 10,color: PdfColors.grey800),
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
                        pw.Container(
                          width:420,
                          child: pw.Column(
                             mainAxisAlignment: pw.MainAxisAlignment.start,
                            crossAxisAlignment: pw.CrossAxisAlignment.start,
                            children: [
                                                       pw.Padding(
  padding: const pw.EdgeInsets.only(left: 10),
  child: pw.Column(
    crossAxisAlignment: pw.CrossAxisAlignment.start,
    children: [
      pw.Row(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.Container(
            margin: const pw.EdgeInsets.only(top: 3),
            height: 3,
            width: 3,
            decoration: pw.BoxDecoration(
              color: PdfColors.grey800,
              shape: pw.BoxShape.circle,
            ),
          ),
          pw.SizedBox(width: 4),
          pw.Expanded(
            child: pw.Text(
              "Financial Reporting",
              style: pw.TextStyle(fontSize: 10,color: PdfColors.grey800),
            ),
          ),
        ],
      ),
      pw.Row(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.Container(
            margin: const pw.EdgeInsets.only(top: 3),
            height: 3,
            width: 3,
            decoration: pw.BoxDecoration(
              color: PdfColors.grey800,
              shape: pw.BoxShape.circle,
            ),
          ),
          pw.SizedBox(width: 4),
          pw.Expanded(
            child: pw.Text(
              "Budgeting & Forecasting",
              style: pw.TextStyle(fontSize: 10,color: PdfColors.grey800),
            ),
          ),
        ],
      ),
      pw.Row(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.Container(
            margin: const pw.EdgeInsets.only(top: 3),
            height: 3,
            width: 3,
            decoration: pw.BoxDecoration(
              color: PdfColors.grey800,
              shape: pw.BoxShape.circle,
            ),
          ),
          pw.SizedBox(width: 4),
          pw.Expanded(
            child: pw.Text(
              "Interpersonal Skills",
              style: pw.TextStyle(fontSize: 10,color: PdfColors.grey800),
            ),
          ),
        ],
      ),
      pw.Row(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.Container(
            margin: const pw.EdgeInsets.only(top: 3),
            height: 3,
            width: 3,
            decoration: pw.BoxDecoration(
              color: PdfColors.grey800,
              shape: pw.BoxShape.circle,
            ),
          ),
          pw.SizedBox(width: 4),
          pw.Expanded(
            child: pw.Text(
              "Interpersonal Skills",
              style: pw.TextStyle(fontSize: 10,color: PdfColors.grey800),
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
                      ],
                        ),               
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
                )
    );
 
                
            Printing.layoutPdf(onLayout: (format) => pdf.save());
            },
            child: const Text('Create PDF '),
            
                
                
                
                ),
                )


               

            ],
          ),
        ),
      ),
    );
  }
}