import 'package:flutter/material.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';

class Resumetwo extends StatefulWidget {
  const Resumetwo({super.key});

  @override
  State<Resumetwo> createState() => _ResumeoneState();
}

class _ResumeoneState extends State<Resumetwo> {
  @override
  Widget build(BuildContext context) {
  var size=MediaQuery.of(context).size;
    return Scaffold(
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
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text("Tim Stewart, Accountant",style: TextStyle(fontSize: 15,fontWeight:FontWeight.bold),)
                        ],
                      ),
                    ),
                     SizedBox(height: size.height*0.005,),             
                    Center(
                      child: Column(
                        children: [
                          Text("123 Anywhwere St, Any City | hello@reallygreatesite.com | www.reallygreatsite.com | www.reallygreatsite.com",style: TextStyle(fontSize: 7),)
                        ],
                      ),
                    ), 
                  ],
                ),
              ),
                     SizedBox(height: size.height*0.02,),             
              Divider(color: Colors.blue[800],),
               Row(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: size.width*0.20,
                    child: Text("PROFILE",style: TextStyle(fontSize: 8,fontWeight: FontWeight.bold),),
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
              Divider(),      
              Container(
                child: Column(
                  children: [
                    Row(
                      children: [
                        Text("EMPLOYMENT HISTORY",style: TextStyle(fontSize: 8,fontWeight: FontWeight.bold),),
                      ]
                    ),
                     SizedBox(height: size.height*0.005,),             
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
                                Text("Nov 2013 - Sep 2019",style: TextStyle(fontSize: 6)),
                               
                              ],
                            ),
                          ),
                            Container(
                            width: size.width*0.50,
                              // color: Colors.amber,


                              child: Column(
                                                        mainAxisAlignment: MainAxisAlignment.start,
                                                      crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text("Staff Accountant, Dubone Partnership",style: TextStyle(fontSize: 7,fontWeight: FontWeight.bold)),
                                Text("Managed accounns by analyzing costs and neveruer",style: TextStyle(fontSize: 6)),
                                Text("Managed complete expense reporting.",style: TextStyle(fontSize: 6)),
                                Text("Dovelop strangies for minimking sax liabiliy.",style: TextStyle(fontSize: 6)),
                                Text("Woek closely with audhors during all audix procoses.",style: TextStyle(fontSize: 6)),
                                Text("Performed financial risk assessments for all future business projects.",style: TextStyle(fontSize: 6)),
                                Text("Projected Funune tends based on analysis work.",style: TextStyle(fontSize: 6)),
                                Text("Projected Funune tends based on analysis work.",style: TextStyle(fontSize: 6)),
                              
                              ],
                                                        ),
                            ),
                            Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                            width: size.width*0.10,
                                
                                child: Text("New York",style: TextStyle(fontSize: 6))),
                              
                            ],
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
                            // color: Colors.amberAccent,
                            child: Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                                                    crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text("Nov 2013 - Sep 2019",style: TextStyle(fontSize: 6)),
                               
                              ],
                            ),
                          ),
                            Container(
                              // color: Colors.amber,
                            width: size.width*0.50,

                              child: Column(
                                                        mainAxisAlignment: MainAxisAlignment.start,
                                                      crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text("Huntington Associates",style: TextStyle(fontSize: 7,fontWeight: FontWeight.bold)),
                                Text("Orcrsaw the management of all company accourm.",style: TextStyle(fontSize: 6)),
                                Text("Proceued sraff pasroll and other main aspects of financial transactiome.",style: TextStyle(fontSize: 6)),
                                Text("Managed accounning teams and erwured that all accounting rocords were complete and aceerate.",style: TextStyle(fontSize: 6)),
                                Text("Remained peodosional and discroes when handling sereitiee or private financ ial matter,",style: TextStyle(fontSize: 6)),
                                Text("Woeked clencly wih junice staff members while aiding them in the progrewion of their careers.",style: TextStyle(fontSize: 6)),
                                Text("Projected Funune tends based on analysis work.",style: TextStyle(fontSize: 6)),                            
                              ],
                                                        ),
                            ),
                            Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                            width: size.width*0.10,
                                child: Text("Philadelphla",style: TextStyle(fontSize: 6))),
                              
                            ],
                          ),
                        ],
                      ),
                  ],
                ),
              ),
               SizedBox(height: size.height*0.0005,),  
              Divider(),      
               Container(
                child: Column(
                  children: [
                    Row(
                      children: [
                        Text("EDUCATION",style: TextStyle(fontSize: 8,fontWeight: FontWeight.bold),),
                      ]
                    ),
                     SizedBox(height: size.height*0.005,),             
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
                                Text("Jul 2009 - Jul 2013",style: TextStyle(fontSize: 6)),
                               
                              ],
                            ),
                          ),
                          // SizedBox(width: size.width*0.04,),
                            Container(
                            width: size.width*0.50,

                              child: Column(
                                                        mainAxisAlignment: MainAxisAlignment.start,
                                                      crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text("Master of Accountancy, St. Joseph's College",style: TextStyle(fontSize: 6,fontWeight: FontWeight.bold)),
                     SizedBox(height: size.height*0.005,),             

                                Text("Graduatod with High Honons.",style: TextStyle(fontSize: 7)),
                              
                              
                              ],
                                                        ),
                            ),
                            Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                            width: size.width*0.10,
                                
                                child: Text("New York",style: TextStyle(fontSize: 6))),
                              
                            ],
                          ),
                        ],
                      ),
                       SizedBox(height: size.height*0.005,),             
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
                                Text("Sep 2006 - May 208",style: TextStyle(fontSize: 6)),
                               
                              ],
                            ),
                          ),
                          // SizedBox(width: size.width*0.04,),
                            Container(
                            width: size.width*0.50,

                              child: Column(
                                                        mainAxisAlignment: MainAxisAlignment.start,
                                                      crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text("Bachelor of Finance, University of Pennsylvania",style: TextStyle(fontSize: 6,fontWeight: FontWeight.bold)),
                     SizedBox(height: size.height*0.005,),             

                                Text("Graduate antonte cabe Leale.",style: TextStyle(fontSize: 7)),
                              
                              
                              ],
                                                        ),
                            ),
                            Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                            width: size.width*0.10,
                                child: Text("Philadelphu",style: TextStyle(fontSize: 6))),
                              
                            ],
                          ),
                        ],),     
              Divider(),      

                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Column(
                              children: [
                                Container(
                                  // width: size.width*0.20,
                                  // color: Colors.amber,
                                  child: Text("SKILLS",style: TextStyle(fontSize: 8,fontWeight: FontWeight.bold))),
                              ],
                            ),
                             Container(
                               child: Column(
                                 mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text("Financial Reporting",style: TextStyle(fontSize: 6)),
                                  Text("Budgeting & Forecasting",style: TextStyle(fontSize: 6)),
                                  Text("Interpersonal Skills",style: TextStyle(fontSize: 6)),
                               
                                ],
                                ),
                             ), Container(
                            width: size.width*0.10,

                               child: Column(
                                children: [
                                  Text("Expert",style: TextStyle(fontSize: 6)),
                                  Text("Expert",style: TextStyle(fontSize: 6)),
                                  Text("Expert",style: TextStyle(fontSize: 6)),                              
                                ],
                                                           ),
                             ),
                          ],
                        ),               
                          Divider(),      

                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Column(
                              children: [
                                Container(
                                  // width: size.width*0.20,
                                  // color: Colors.amber,
                                  child: Text("REFERENCES",style: TextStyle(fontSize: 8,fontWeight: FontWeight.bold))),
                              ],
                            ),
                             Container(
                                  width: size.width*0.60,

                               child: Column(
                                mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text("LeAnne Gaines from Dubone Partnership",style: TextStyle(fontSize: 6,fontWeight: FontWeight.bold)),
                                  // Text("Financial Reporting"),
                                  Text("gaincs@dbp.com . 917-988-1212",style: TextStyle(fontSize: 6)),
                                  Text("Jeffrey Ringer from Huntington Associates",style: TextStyle(fontSize: 6,fontWeight: FontWeight.bold)),
                                  Text("ringer@huntingpicom - 267-348-9533",style: TextStyle(fontSize: 6)),
                                  Text("Liam Olsen from Huntington Associates",style: TextStyle(fontSize: 6,fontWeight: FontWeight.bold)),

                                  Text("Iolsengyhuntingpa.com - 913-278-8787",style: TextStyle(fontSize: 6)),
                               
                                ],
                                                           ),
                             ), 
                          ],
                        ),               
                        
                  ],
                ),
              ),

 Center(
          child: ElevatedButton(
            onPressed: () async {
              final pdf = pw.Document();
        final openSansRegular = await PdfGoogleFonts.libreCaslonTextRegular();
final bold = await PdfGoogleFonts.libreCaslonTextBold();

              pdf.addPage(
                pw.Page(
                  pageFormat: PdfPageFormat.a4,
                  margin: pw.EdgeInsets.all(42),
                  build:
                
                      (context) =>  pw.Padding(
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
                    pw.Center(
                      child: pw.Row(
                        mainAxisAlignment: pw.MainAxisAlignment.center,
                        children: [
                          pw.Text("Tim Stewart, Accountant",
                              style: pw.TextStyle(
                                  fontSize: 15, fontWeight: pw.FontWeight.bold,font: bold))
                        ],
                      ),
                    ),
                    pw.SizedBox(height: size.height * 0.012),
                    pw.Center(
                      child: pw.Column(
                        children: [
                          pw.Text(
                              "123 Anywhwere St, Any City | hello@reallygreatesite.com | www.reallygreatsite.com ",
                              style: pw.TextStyle(fontSize: 8,font: openSansRegular))
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              pw.SizedBox(height: size.height * 0.02),
              pw.Divider(color: PdfColors.black),
              pw.Row(
                mainAxisAlignment: pw.MainAxisAlignment.start,
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                children: [
                  pw.Container(
                    width: size.width * 0.34,
                    child: pw.Text("PROFILE",
                        style: pw.TextStyle(
                            fontSize: 12, fontWeight: pw.FontWeight.bold,font: bold),),
                  ),
                  pw.Container(
                    width: size.width * 0.99,
                    child: pw.Column(
                      children: [
                        pw.Text(
                            "Certified Accountant with five years of experience in account reconciliation, streamlining accounes, andfinancial planning. Highly motivated peocessional with a peoven tack necord of delivering accurate reports an rinancal plinning- Higily motieated peodeslonal with a peven track secord ef delivering accurate reports ardA dedicaced leader with the abilicy to lead effective teams in atcalning profit improvement.",
                            style: pw.TextStyle(fontSize: 8,font: openSansRegular,color: PdfColors.grey800)),
                      ],
                    ),
                  ),
                ],
              ),
              pw.Divider(),
              pw.Container(
                child: pw.Column(
                  children: [
                    pw.Row(
                      children: [
                        pw.Text("EMPLOYMENT HISTORY",
                            style: pw.TextStyle(
                                fontSize: 12, fontWeight: pw.FontWeight.bold,font: bold)),
                      ]
                    ),
                    pw.SizedBox(height: size.height * 0.02),
                    pw.Row(
                      mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: pw.CrossAxisAlignment.start,
                      children: [
                        pw.Container(
                          width: size.width * 0.34,
                          child: pw.Column(
                            mainAxisAlignment: pw.MainAxisAlignment.start,
                            crossAxisAlignment: pw.CrossAxisAlignment.start,
                            children: [
                              pw.Text("Nov 2013 - Sep 2019",
                                  style: pw.TextStyle(fontSize: 8,font: openSansRegular,color: PdfColors.grey800)),
                            ],
                          ),
                        ),
                        pw.Container(
                          width: size.width * 0.99,
                          child: pw.Column(
                            mainAxisAlignment: pw.MainAxisAlignment.start,
                            crossAxisAlignment: pw.CrossAxisAlignment.start,
                            children: [
                              pw.Row(
                            mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,

                                children: [
                                  pw.Text("Staff Accountant, Dubone Partnership",
                                      style: pw.TextStyle(
                                          fontSize: 10,
                                          fontWeight: pw.FontWeight.bold,font: bold)),
                                          pw.Text("New York",
                                  style: pw.TextStyle(fontSize: 8)),
                    //  pw.SizedBox(height: size.height*0.005,),             
                                  
                                ],
                              ),
                     pw.SizedBox(height: size.height*0.01,),             
                              
                                     pw.Row(
                                      crossAxisAlignment: pw.CrossAxisAlignment.start,
                                      children: 
                                      [
 pw.Container(
      margin: pw.EdgeInsets.only(top: 4),

                              height: 3,
                              width: 3,
                              // color: PdfColors.black,
                              decoration: pw.BoxDecoration(
                                shape: pw.BoxShape.circle,
                              color: PdfColors.black,

                              )
                            ),
                          pw.SizedBox(width: 5),
                              pw.Expanded(
                                child: pw.Text(
                                    "Managed accounns by analyzing costs and neveruer",
                                    style: pw.TextStyle(fontSize: 8,font: openSansRegular,color: PdfColors.grey800)),
                              ),
                                      ]
                                     ),    
                                      pw.Row(
                                      crossAxisAlignment: pw.CrossAxisAlignment.start,
                                      children: 
                                      [
 pw.Container(
      margin: pw.EdgeInsets.only(top: 4),

                              height: 3,
                              width: 3,
                              // color: PdfColors.black,
                              decoration: pw.BoxDecoration(
                                shape: pw.BoxShape.circle,
                              color: PdfColors.black,

                              )
                            ),
                          pw.SizedBox(width: 5),
                              pw.Expanded(
                                child: pw.Text(
                                    "Managed complete expense reporting.",
                                    style: pw.TextStyle(fontSize: 8,font: openSansRegular,color: PdfColors.grey800)),
                              ),
                                      ]
                                     ),    
                           
                             
                                   pw.Row(
                                      crossAxisAlignment: pw.CrossAxisAlignment.start,
                                      children: 
                                      [
 pw.Container(
      margin: pw.EdgeInsets.only(top: 4),

                              height: 3,
                              width: 3,
                              // color: PdfColors.black,
                              decoration: pw.BoxDecoration(
                                shape: pw.BoxShape.circle,
                              color: PdfColors.black,

                              )
                            ),
                          pw.SizedBox(width: 5),
                              pw.Expanded(
                                child: pw.Text(
                                    "Dovelop strangies for minimking sax liabiliy.",
                                    style: pw.TextStyle(fontSize: 8,font: openSansRegular,color: PdfColors.grey800)),
                              ),
                                      ]
                                     ),    
                              
                                   pw.Row(
                                      crossAxisAlignment: pw.CrossAxisAlignment.start,
                                      children: 
                                      [
 pw.Container(
      margin: pw.EdgeInsets.only(top: 4),

                              height: 3,
                              width: 3,
                              // color: PdfColors.black,
                              decoration: pw.BoxDecoration(
                                shape: pw.BoxShape.circle,
                              color: PdfColors.black,

                              )
                            ),
                          pw.SizedBox(width: 5),
                              pw.Expanded(
                                child: pw.Text(
                                    "Woek closely with audhors during all audix procoses.",
                                    style: pw.TextStyle(fontSize: 8,font: openSansRegular,color: PdfColors.grey800)),
                              ),
                                      ]
                                     ),    
                             
                                   pw.Row(
                                      crossAxisAlignment: pw.CrossAxisAlignment.start,
                                      children: 
                                      [
 pw.Container(
      margin: pw.EdgeInsets.only(top: 4),

                              height: 3,
                              width: 3,
                              // color: PdfColors.black,
                              decoration: pw.BoxDecoration(
                                shape: pw.BoxShape.circle,
                              color: PdfColors.black,

                              )
                            ),
                          pw.SizedBox(width: 5),
                              pw.Expanded(
                                child: pw.Text(
                                    "Performed financial risk assessments for all future business projects.",
                                    style: pw.TextStyle(fontSize: 8,font: openSansRegular,color: PdfColors.grey800)),
                              ),
                                      ]
                                     ),    
                             
                                   pw.Row(
                                      crossAxisAlignment: pw.CrossAxisAlignment.start,
                                      children: 
                                      [
 pw.Container(
      margin: pw.EdgeInsets.only(top: 4),

                              height: 3,
                              width: 3,
                              // color: PdfColors.black,
                              decoration: pw.BoxDecoration(
                                shape: pw.BoxShape.circle,
                              color: PdfColors.black,

                              )
                            ),
                          pw.SizedBox(width: 5),
                              pw.Expanded(
                                child: pw.Text(
                                    "Projected Funune tends based on analysis work.",
                                    style: pw.TextStyle(fontSize: 8,font: openSansRegular,color: PdfColors.grey800)),
                              ),
                                      ]
                                     ),    
                              
                                   pw.Row(
                                      crossAxisAlignment: pw.CrossAxisAlignment.start,
                                      children: 
                                      [
 pw.Container(
      margin: pw.EdgeInsets.only(top: 4),

                              height: 3,
                              width: 3,
                              // color: PdfColors.black,
                              decoration: pw.BoxDecoration(
                                shape: pw.BoxShape.circle,
                              color: PdfColors.black,

                              )
                            ),
                          pw.SizedBox(width: 5),
                              pw.Expanded(
                                child: pw.Text(
                                    "Projected Funune tends based on analysis work.",
                                    style: pw.TextStyle(fontSize: 8,font: openSansRegular,color: PdfColors.grey800)),
                              ),
                                      ]
                                     ),    
                           

                            ],
                          ),
                        ),
                       
                      ],
                    ),
                    pw.SizedBox(height: size.height * 0.02),
                    pw.Row(
                      mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: pw.CrossAxisAlignment.start,
                      children: [
                        pw.Container(
                          width: size.width * 0.34,
                          child: pw.Column(
                            mainAxisAlignment: pw.MainAxisAlignment.start,
                            crossAxisAlignment: pw.CrossAxisAlignment.start,
                            children: [
                              pw.Text("Nov 2013 - Sep 2019",
                                  style: pw.TextStyle(fontSize: 8,font: openSansRegular,color: PdfColors.grey800)),
                                  
                            ],
                          ),
                        ),
                        pw.Container(
                          width: size.width * 0.99,
                          child: pw.Column(
                            mainAxisAlignment: pw.MainAxisAlignment.start,
                            crossAxisAlignment: pw.CrossAxisAlignment.start,
                            children: [
                              pw.Row(
                            mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,

                                children: [
                                  pw.Text("Huntington Associates",
                                      style: pw.TextStyle(
                                          fontSize: 10,
                                          fontWeight: pw.FontWeight.bold,font: bold)),
                                           pw.Text("Philadelphla",
                                  style: pw.TextStyle(fontSize: 8,font: openSansRegular)),
                                  
                                ],
                              ),
                     pw.SizedBox(height: size.height*0.01,),             

                                      pw.Column(
  crossAxisAlignment: pw.CrossAxisAlignment.start,
  children: [
    pw.Row(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Container(
          margin: const pw.EdgeInsets.only(top: 2),
          height: 3,
          width: 3,
          decoration: pw.BoxDecoration(
            color: PdfColors.black,
            shape: pw.BoxShape.circle,
          ),
        ),
        pw.SizedBox(width: 4),
        pw.Expanded(
          child: pw.Text(
            "Orcrsaw the management of all company accourm.",
            style: pw.TextStyle(fontSize: 8,font: openSansRegular,color: PdfColors.grey800),
          ),
        ),
      ],
    ),
    pw.Row(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Container(
          margin: const pw.EdgeInsets.only(top: 2),
          height: 3,
          width: 3,
          decoration: pw.BoxDecoration(
            color: PdfColors.black,
            shape: pw.BoxShape.circle,
          ),
        ),
        pw.SizedBox(width: 4),
        pw.Expanded(
          child: pw.Text(
            "Proceued sraff pasroll and other main aspects of financial transactiome.",
            style: pw.TextStyle(fontSize: 8,font: openSansRegular,color: PdfColors.grey800),
          ),
        ),
      ],
    ),
    pw.Row(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Container(
          margin: const pw.EdgeInsets.only(top: 2),
          height: 3,
          width: 3,
          decoration: pw.BoxDecoration(
            color: PdfColors.black,
            shape: pw.BoxShape.circle,
          ),
        ),
        pw.SizedBox(width: 4),
        pw.Expanded(
          child: pw.Text(
            "Managed accounning teams and erwured that all accounting rocords were complete and aceerate.",
            style: pw.TextStyle(fontSize: 8,font: openSansRegular,color: PdfColors.grey800),
          ),
        ),
      ],
    ),
    pw.Row(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Container(
          margin: const pw.EdgeInsets.only(top: 2),
          height: 3,
          width: 3,
          decoration: pw.BoxDecoration(
            color: PdfColors.black,
            shape: pw.BoxShape.circle,
          ),
        ),
        pw.SizedBox(width: 4),
        pw.Expanded(
          child: pw.Text(
            "Remained peodosional and discroes when handling sereitiee or private financ ial matter,",
            style: pw.TextStyle(fontSize: 8,font: openSansRegular,color: PdfColors.grey800),
          ),
        ),
      ],
    ),
    pw.Row(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Container(
          margin: const pw.EdgeInsets.only(top: 2),
          height: 3,
          width: 3,
          decoration: pw.BoxDecoration(
            color: PdfColors.black,
            shape: pw.BoxShape.circle,
          ),
        ),
        pw.SizedBox(width: 4),
        pw.Expanded(
          child: pw.Text(
            "Woeked clencly wih junice staff members while aiding them in the progrewion of their careers.",
            style: pw.TextStyle(fontSize: 8,font: openSansRegular,color: PdfColors.grey800),
          ),
        ),
      ],
    ),
    pw.Row(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Container(
          margin: const pw.EdgeInsets.only(top: 2),
          height: 3,
          width: 3,
          decoration: pw.BoxDecoration(
            color: PdfColors.black,
            shape: pw.BoxShape.circle,
          ),
        ),
        pw.SizedBox(width: 4),
        pw.Expanded(
          child: pw.Text(
            "Projected Funune tends based on analysis work.",
            style: pw.TextStyle(fontSize: 8,font: openSansRegular,color: PdfColors.grey800),
          ),
        ),
      ],
    ),
  ],
)

                             
                            ],
                          ),
                        ),
                      
                      ],
                    ),
                  ],
                ),
              ),
              pw.SizedBox(height: size.height * 0.0005),
              pw.Divider(),
              pw.Container(
                child: pw.Column(
                  children: [
                    pw.Row(
                      children: [
                        pw.Text("EDUCATION",
                            style: pw.TextStyle(
                                fontSize: 12, fontWeight: pw.FontWeight.bold,font: bold)),
                      ]
                    ),
                    pw.SizedBox(height: size.height * 0.02),
                    pw.Row(
                      mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: pw.CrossAxisAlignment.start,
                      children: [
                        pw.Container(
                          width: size.width * 0.35,
                          child: pw.Column(
                            mainAxisAlignment: pw.MainAxisAlignment.start,
                            crossAxisAlignment: pw.CrossAxisAlignment.start,
                            children: [
                              pw.Text("Jul 2009 - Jul 2013",
                                  style: pw.TextStyle(fontSize: 8,font: openSansRegular,color: PdfColors.grey800)),
                            ],
                          ),
                        ),
                        pw.Container(
                          width: size.width * 0.99,
                          child: pw.Column(
                            mainAxisAlignment: pw.MainAxisAlignment.start,
                            crossAxisAlignment: pw.CrossAxisAlignment.start,
                            children: [
                              pw.Row(
                            mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,

                                children: [
                                  pw.Text(
                                      "Master of Accountancy, St. Joseph's College",
                                      style: pw.TextStyle(
                                          fontSize: 10,
                                          fontWeight: pw.FontWeight.bold,font: bold)),
                                          pw.Text("New York",
                                  style: pw.TextStyle(fontSize: 8,font: openSansRegular,)),
                                ],
                              ),
                              pw.SizedBox(height: size.height * 0.01),
                             
                                  pw.Row(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Container(
          margin: const pw.EdgeInsets.only(top: 2),
          height: 3,
          width: 3,
          decoration: pw.BoxDecoration(
            color: PdfColors.black,
            shape: pw.BoxShape.circle,
          ),
        ),
        pw.SizedBox(width: 4),
        pw.Expanded(
          child: pw.Text(
            "Graduatod with High Honons.",
            style: pw.TextStyle(fontSize: 8,font: openSansRegular,color: PdfColors.grey800),
          ),
        ),
      ],
    ),
                            ],
                          ),
                        ),
                       
                      ],
                    ),
                    pw.SizedBox(height: size.height * 0.02),
                    pw.Row(
                      mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: pw.CrossAxisAlignment.start,
                      children: [
                        pw.Container(
                          width: size.width * 0.35,
                          child: pw.Column(
                            mainAxisAlignment: pw.MainAxisAlignment.start,
                            crossAxisAlignment: pw.CrossAxisAlignment.start,
                            children: [
                              pw.Text("Sep 2006 - May 2008",
                                  style: pw.TextStyle(fontSize: 8,font: openSansRegular,color: PdfColors.grey800)),
                            ],
                          ),
                        ),
                        pw.Container(
                          width: size.width * 0.99,
                          child: pw.Column(
                            mainAxisAlignment: pw.MainAxisAlignment.start,
                            crossAxisAlignment: pw.CrossAxisAlignment.start,
                            children: [
                              pw.Row(
                            mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,

                                children: [
                                  pw.Text(
                                      "Bachelor of Finance, University of Pennsylvania",
                                      style: pw.TextStyle(
                                          fontSize: 10,
                                          fontWeight: pw.FontWeight.bold,font: bold)),
                                          pw.Text("Philadelpha",
                                  style: pw.TextStyle(fontSize: 8,font: openSansRegular)),
                                ],
                              ),
                              pw.SizedBox(height: size.height * 0.01),
                               pw.Row(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Container(
          margin: const pw.EdgeInsets.only(top: 2),
          height: 3,
          width: 3,
          decoration: pw.BoxDecoration(
            color: PdfColors.black,
            shape: pw.BoxShape.circle,
          ),
        ),
        pw.SizedBox(width: 4),
        pw.Expanded(
          child: pw.Text(
            "Graduatod with High Honons.",
            style: pw.TextStyle(fontSize: 8,font: openSansRegular,color: PdfColors.grey800),
          ),
        ),
      ],
    ),
      pw.Row(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Container(
          margin: const pw.EdgeInsets.only(top: 2),
          height: 3,
          width: 3,
          decoration: pw.BoxDecoration(
            color: PdfColors.black,
            shape: pw.BoxShape.circle,
          ),
        ),
        pw.SizedBox(width: 4),
        pw.Expanded(
          child: pw.Text(
            "Graduatod with High Honons.",
            style: pw.TextStyle(fontSize: 8,font: openSansRegular,color: PdfColors.grey800),
          ),
        ),
      ],
    ),
                            ],
                          ),
                        ),
                        
                      ],
                    ),
                    pw.Divider(),
                    pw.Row(
                      mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: pw.CrossAxisAlignment.start,
                      children: [
                        pw.Column(
                          children: [
                            pw.Container(
                              width: size.width * 0.35,

                              child: pw.Text("SKILLS",
                                  style: pw.TextStyle(
                                      fontSize: 12,
                                      fontWeight: pw.FontWeight.bold,font: bold)),
                            ),
                          ],
                        ),
                        // pw.SizedBox(width:size.width*0.22),

                        pw.Container(
                              width: size.width * 0.90,

                          child: pw.Column(
                            mainAxisAlignment: pw.MainAxisAlignment.start,
                            crossAxisAlignment: pw.CrossAxisAlignment.start,
                            children: [
                              pw.Text("Financial Reporting",
                                  style: pw.TextStyle(fontSize: 8,font: openSansRegular,color: PdfColors.grey800)),
                    pw.SizedBox(height: size.height * 0.01),

                              pw.Text("Budgeting & Forecasting",
                                  style: pw.TextStyle(fontSize: 8,font: openSansRegular,color: PdfColors.grey800)),
                    pw.SizedBox(height: size.height * 0.01),

                              pw.Text("Interpersonal Skills",
                                  style: pw.TextStyle(fontSize: 8,font: openSansRegular,color: PdfColors.grey800)),
                    pw.SizedBox(height: size.height * 0.01),

                            ],
                          ),
                        ),
                        pw.Container(
                          // width: size.width * 0.10,
                          child: pw.Column(
                            children: [
                              pw.Text("Expert", style: pw.TextStyle(fontSize: 8,font: openSansRegular,color: PdfColors.grey800)),
                    pw.SizedBox(height: size.height * 0.01),

                              pw.Text("Expert", style: pw.TextStyle(fontSize: 8,font: openSansRegular,color: PdfColors.grey800)),
                    pw.SizedBox(height: size.height * 0.01),

                              pw.Text("Expert", style: pw.TextStyle(fontSize: 8,font: openSansRegular,color: PdfColors.grey800)),
                            ],
                          ),
                        ),
                      ],
                    ),
                    pw.Divider(),
                    pw.Row(
                      mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: pw.CrossAxisAlignment.start,
                      children: [
                        pw.Column(
                          children: [
                            pw.Container(
                          width: size.width * 0.35,

                              child: pw.Text("REFERENCES",
                                  style: pw.TextStyle(
                                      fontSize: 12,
                                      fontWeight: pw.FontWeight.bold,font: bold)),
                            ),
                          ],
                        ),
                        pw.Container(
                          width: size.width * 0.99,
                          child: pw.Column(
                            mainAxisAlignment: pw.MainAxisAlignment.start,
                            crossAxisAlignment: pw.CrossAxisAlignment.start,
                            children: [
                              pw.Text("LeAnne Gaines from Dubone Partnership",
                                  style: pw.TextStyle(
                                      fontSize: 8,
                                      fontWeight: pw.FontWeight.bold,font: bold)),
                    pw.SizedBox(height: size.height * 0.01),

                              pw.Text("gaincs@dbp.com . 917-988-1212",
                                  style: pw.TextStyle(fontSize: 8,font: openSansRegular,color: PdfColors.grey800)),
                    pw.SizedBox(height: size.height * 0.02),

                              pw.Text(
                                  "Jeffrey Ringer from Huntington Associates",
                                  style: pw.TextStyle(
                                      fontSize: 8,
                                      fontWeight: pw.FontWeight.bold,font: bold)),
                    pw.SizedBox(height: size.height * 0.01),

                              pw.Text("ringer@huntingpicom - 267-348-9533",
                                  style: pw.TextStyle(fontSize: 8,font: openSansRegular,color: PdfColors.grey800)),
                    pw.SizedBox(height: size.height * 0.02),

                              pw.Text("Liam Olsen from Huntington Associates",
                                  style: pw.TextStyle(
                                      fontSize: 8,
                                      fontWeight: pw.FontWeight.bold,font: bold)),
                    pw.SizedBox(height: size.height * 0.01),

                              pw.Text("Iolsengyhuntingpa.com - 913-278-8787",
                                  style: pw.TextStyle(fontSize: 8,font: openSansRegular,color: PdfColors.grey800)),
                    pw.SizedBox(height: size.height * 0.005),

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
                
                )
                )



               

            ],
          ),
        ),
      ),
    );
  }
}