import 'dart:io';
import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:pdf/pdf.dart';
import 'package:printing/printing.dart';
import '../vessels.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

class AbtScreen extends StatefulWidget {
  const AbtScreen({super.key});

  @override
  State<AbtScreen> createState() => _AbtScreenState();
}

class TravelData {

  final TextEditingController date =
  TextEditingController();

  final TextEditingController name =
  TextEditingController();

  final TextEditingController travelFrom =
  TextEditingController();

  final TextEditingController travelTo =
  TextEditingController();

  final TextEditingController boatFrom =
  TextEditingController();

  final TextEditingController boatTo =
  TextEditingController();

  final TextEditingController onboardFrom =
  TextEditingController();

  final TextEditingController onboardTo =
  TextEditingController();

  final TextEditingController boatReturnFrom =
  TextEditingController();

  final TextEditingController boatReturnTo =
  TextEditingController();

  final TextEditingController returnFrom =
  TextEditingController();

  final TextEditingController returnTo =
  TextEditingController();
}
class _AbtScreenState extends State<AbtScreen> {
  TextEditingController? loadingController;
  @override
  void initState() {
    super.initState();

    loadDraft();
  }

  final vessel = TextEditingController();
  final owner = TextEditingController();
  final port = TextEditingController();
  final equipment = TextEditingController();
  final serial = TextEditingController();
  final imo = TextEditingController();
  final mmsi = TextEditingController();
  final callSign = TextEditingController();
  final flag = TextEditingController();
  final jobNo = TextEditingController();
  final jobScope = TextEditingController();

  final fault = TextEditingController();
  final observed = TextEditingController();
  final action = TextEditingController();
  final status = TextEditingController();
  final recommendation = TextEditingController();

  final engineer = TextEditingController();

  List<TravelData> travels = [
    TravelData(),
  ];
  File? image;
  void fillVesselData(String vesselName) {

    final data = vesselData[vesselName];

    if (data != null) {

      vessel.text = vesselName;

      owner.text = data["owner"] ?? "";
      port.text = data["port"] ?? "";
      imo.text = data["imo"] ?? "";
      mmsi.text = data["mmsi"] ?? "";
      callSign.text = data["callSign"] ?? "";
      flag.text = data["flag"] ?? "";
      equipment.text = data["equipment"] ?? "";

      setState(() {});
    }
  }
  Future<void> clearDraft() async {

    final prefs =
    await SharedPreferences.getInstance();

    await prefs.clear();

    setState(() {

      travels = [
        TravelData(),
      ];

      image = null;

    });
  }
  Future<void> saveDraft() async {

    final prefs =
    await SharedPreferences.getInstance();

    /// MAIN DETAILS
    prefs.setString("vessel", vessel.text);
    prefs.setString("owner", owner.text);
    prefs.setString("port", port.text);
    prefs.setString("equipment", equipment.text);

    prefs.setString("fault", fault.text);
    prefs.setString("observed", observed.text);
    prefs.setString("action", action.text);
    prefs.setString("status", status.text);
    prefs.setString("recommendation", recommendation.text);

    /// TRAVEL DATA
    List<Map<String, String>> travelList =
    travels.map((item) {

      return {

        "date": item.date.text,
        "name": item.name.text,

        "travelFrom":
        item.travelFrom.text,

        "travelTo":
        item.travelTo.text,

        "boatFrom":
        item.boatFrom.text,

        "boatTo":
        item.boatTo.text,

        "onboardFrom":
        item.onboardFrom.text,

        "onboardTo":
        item.onboardTo.text,

        "boatReturnFrom":
        item.boatReturnFrom.text,

        "boatReturnTo":
        item.boatReturnTo.text,

        "returnFrom":
        item.returnFrom.text,

        "returnTo":
        item.returnTo.text,
      };

    }).toList();

    prefs.setString(
      "travels",
      jsonEncode(travelList),
    );
  }
  Future<void> loadDraft() async {

    final prefs =
    await SharedPreferences.getInstance();

    vessel.text =
        prefs.getString("vessel") ?? "";

    owner.text =
        prefs.getString("owner") ?? "";

    port.text =
        prefs.getString("port") ?? "";

    equipment.text =
        prefs.getString("equipment") ?? "";

    fault.text =
        prefs.getString("fault") ?? "";

    observed.text =
        prefs.getString("observed") ?? "";

    action.text =
        prefs.getString("action") ?? "";

    status.text =
        prefs.getString("status") ?? "";

    recommendation.text =
        prefs.getString("recommendation") ?? "";

    /// LOAD TRAVELS
    final savedTravels =
    prefs.getString("travels");

    if (savedTravels != null) {

      final decoded =
      jsonDecode(savedTravels);

      travels.clear();

      for (var item in decoded) {

        TravelData t = TravelData();

        t.date.text = item["date"];
        t.name.text = item["name"];

        t.travelFrom.text =
        item["travelFrom"];

        t.travelTo.text =
        item["travelTo"];

        t.boatFrom.text =
        item["boatFrom"];

        t.boatTo.text =
        item["boatTo"];

        t.onboardFrom.text =
        item["onboardFrom"];

        t.onboardTo.text =
        item["onboardTo"];

        t.boatReturnFrom.text =
        item["boatReturnFrom"];

        t.boatReturnTo.text =
        item["boatReturnTo"];

        t.returnFrom.text =
        item["returnFrom"];

        t.returnTo.text =
        item["returnTo"];

        travels.add(t);
      }

      setState(() {});
    }
  }
  Future<void> improveText(
      TextEditingController controller,
      ) async {
    setState(() {

      loadingController = controller;

    });
    const apiKey = String.fromEnvironment('GROQ_API_KEY');

    final response = await http.post(

      Uri.parse(
        "https://api.groq.com/openai/v1/chat/completions",
      ),

      headers: {

        "Content-Type": "application/json",

        "Authorization":
        "Bearer $apiKey",

      },

      body: jsonEncode({

        "model": "llama-3.3-70b-versatile",

        "temperature": 0.4,

        "top_p": 0.9,

        "max_tokens": 250,

        "messages": [

          {
            "role": "system",
            "content": """
You are a senior marine electronics and VSAT service engineer responsible for preparing official service reports for vessels, offshore platforms, and maritime communication systems.

Your task is to convert:
- Hinglish
- broken English
- short engineer notes
- informal maintenance comments
- troubleshooting notes
into highly professional marine engineering report language.

STRICT RULES:

1. Always return grammatically correct professional English.
2. Use proper marine engineering and technical terminology.
3. Maintain the original meaning exactly.
4. Make the report concise, technical, and professional.
5. Do not add fake troubleshooting steps or false information.
6. Use proper past tense where required.
7. Write like an official service engineer report.
8. Remove unnecessary words and repetition.
9. Improve sentence structure and readability.
10. Use formal troubleshooting language used in maritime industry.
11. If input is very short, intelligently expand it professionally while keeping same meaning.
12. Make output suitable for:
   - service reports
   - customer reports
   - offshore maintenance logs
   - class/inspection references
   - vessel communication reports

EXAMPLES:

Input:
"antenna not tracking due gps issue"

Output:
"Antenna was not tracking properly due to GPS signal issue."

Input:
"checked modem power ok"

Output:
"Checked modem power supply and found operating normally."

Input:
"internet not coming because cable loose"

Output:
"Internet connectivity issue was observed due to loose cable connection."

Always return ONLY the final professional report text without bullets, explanations, or extra formatting.
"""
          },

          {
            "role": "user",
            "content": controller.text
          }

        ]

      }),
    );

    if (response.statusCode == 200) {


      final data =
      jsonDecode(response.body);

      final improvedText =
      data["choices"][0]
      ["message"]["content"];


      setState(() {

        controller.text =
            improvedText;
        loadingController = null;

      });
      saveDraft();

    } else {

      setState(() {

        loadingController = null;


      });

      ScaffoldMessenger.of(context)
          .showSnackBar(

        const SnackBar(

          content: Text(
            "AI improvement failed",
          ),
        ),
      );

    }
  }
  Future<void> pickImage() async {
    final result = await FilePicker.platform.pickFiles(type: FileType.image);
    if (result != null) {
      setState(() {
        image = File(result.files.single.path!);
      });
    }
  }

  Future<void> generatePDF() async {
    final pdf = pw.Document();

    final headerImage =
    await imageFromAssetBundle('assets/images/header.png');

    final imageBytes = image != null ? await image!.readAsBytes() : null;

    pdf.addPage(
      pw.Page(
        pageFormat: PdfPageFormat.a4,
        margin: const pw.EdgeInsets.all(8),
        build: (context) {
          return pw.Column(
            children: [

              /// HEADER
              pw.Image(headerImage),

              pw.SizedBox(height: 5),

              /// TOP TABLE
              pw.Column(
                children: [

                  /// 🔴 ROW 1
                  pw.Row(
                    children: [
                      expandedCell("VESSEL:", vessel.text, left: true, top: true),
                      expandedCell("OWNER/AGENT:", owner.text, top: true),
                      expandedCell("PORT:", port.text, top: true),
                    ],
                  ),
                  /// 🔴 ROW 2
                  pw.Row(
                    children: [
                      expandedCell("EQUIPMENT / MODEL:", equipment.text, left: true),
                      expandedCell("S/N:", serial.text),
                    ],
                  ),
                  /// 🔴 ROW 3
                  pw.Row(
                    children: [
                      expandedCell("IMO:", imo.text, left: true, right: true),
                      expandedCell("MMSI:", mmsi.text, right: true),
                      expandedCell("CALL SIGN:", callSign.text, right: true),
                      expandedCell("FLAG/CLASS:", flag.text, right: true),
                      expandedCell("JOB NO:", jobNo.text, right: true),
                    ],
                  ),

                  /// 🔴 ROW 4
                  pw.Row(
                    children: [
                      expandedCell("JOB SCOPE:", jobScope.text, left: true),
                    ],
                  ),
                ],
              ),
              /// REPORT HEADER
              pw.Container(
                width: double.infinity,
                padding: const pw.EdgeInsets.all(3),
                decoration: pw.BoxDecoration(border: pw.Border.all()),
                child: pw.Text(
                  "ENGINEER'S REPORT   (A) FAULT REPORTED   (B) FAULT OBSERVED   (C) ACTION TAKEN   (D) STATUS   (E) RECOMMENDATION",
                  style: pw.TextStyle(fontSize: 9),
                ),
              ),

              /// 🔥 FIXED REPORT BOX (ONLY CHANGE)
              pw.Container(
                height: 240,
                width: double.infinity,
                decoration: pw.BoxDecoration(border: pw.Border.all()),
                padding: const pw.EdgeInsets.all(6),
                child: pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: [

                    if (fault.text.isNotEmpty) ...[
                      pw.Text("(A) ${fault.text}"),
                      pw.SizedBox(height: 8),
                    ],

                    if (observed.text.isNotEmpty) ...[
                      pw.Text("(B) ${observed.text}"),
                      pw.SizedBox(height: 8),
                    ],

                    if (action.text.isNotEmpty) ...[
                      pw.Text("(C) ${action.text}"),
                      pw.SizedBox(height: 8),
                    ],

                    if (status.text.isNotEmpty) ...[
                      pw.Text("(D) ${status.text}"),
                      pw.SizedBox(height: 8),
                    ],

                    if (recommendation.text.isNotEmpty) ...[
                      pw.Text("(E) ${recommendation.text}"),
                    ],
                  ],
                ),
              ),

              pw.SizedBox(height: 5),

              /// TRAVEL TABLE
              /// TRAVEL TABLE
              pw.Table(

                border: pw.TableBorder.all(),

                columnWidths: {

                    0: const pw.FlexColumnWidth(2),
                    1: const pw.FlexColumnWidth(4),

                    2: const pw.FlexColumnWidth(3),
                    3: const pw.FlexColumnWidth(4),

                    4: const pw.FlexColumnWidth(3),

                    5: const pw.FlexColumnWidth(4),

                    6: const pw.FlexColumnWidth(3),

                },

                children: [

                  /// HEADER ROW
                  pw.TableRow(

                    children: [

                      headerCell("DATE"),

                      headerCell("NAME"),

                      headerCell("TRAVEL"),

                      headerCell("BOAT TRAVEL/\nWAIT"),

                      headerCell("ONBOARD"),

                      headerCell("BOAT TRAVEL/\nWAIT"),

                      headerCell("RETURN TRAVEL"),
                    ],
                  ),

                  /// DYNAMIC ROWS
                  ...travels.map(

                        (item) {

                      return pw.TableRow(

                        children: [

                          dataCell(
                            item.date.text,
                            center: true,
                          ),

                          dataCell(
                            item.name.text,
                            center: true,
                          ),

                          dataCell(
                            "${item.travelFrom.text} - ${item.travelTo.text}",
                            center: true,
                          ),

                          dataCell(
                            "${item.boatFrom.text} - ${item.boatTo.text}",
                            center: true,
                          ),

                          dataCell(
                            "${item.onboardFrom.text} - ${item.onboardTo.text}",
                            center: true,
                          ),

                          dataCell(
                            "${item.boatReturnFrom.text} - ${item.boatReturnTo.text}",
                            center: true,
                          ),

                          dataCell(
                            "${item.returnFrom.text} - ${item.returnTo.text}",
                            center: true,
                          ),
                        ],
                      );
                    },
                  ),
                ],
              ),




              /// FOOTER (UNCHANGED)
              pw.Table(
                border: pw.TableBorder.all(),
                columnWidths: {
                  0: const pw.FlexColumnWidth(3),
                  1: const pw.FlexColumnWidth(4),
                  2: const pw.FlexColumnWidth(3),
                },
                children: [
                  pw.TableRow(children: [
                    pw.Container(
                      height: 120,
                      padding: const pw.EdgeInsets.all(5),
                      child: pw.Column(
                        mainAxisAlignment: pw.MainAxisAlignment.end,
                        children: [
                          pw.Text(
                            "MASTER/CUSTOMER\nSTAMP & SIGNATURE",
                            textAlign: pw.TextAlign.center,
                            style: pw.TextStyle(fontWeight: pw.FontWeight.bold,fontSize:12),
                          ),
                        ],
                      ),
                    ),

                    pw.Container(
                      height: 120,
                      padding: const pw.EdgeInsets.all(5),
                      child: pw.Column(
                        mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                        children: [
                          pw.Column(
                            children: [
                              pw.Text("CUSTOMER FEEDBACK",
                                  style: pw.TextStyle(fontWeight: pw.FontWeight.bold)),
                              pw.Text(
                                  "PLEASE RATE OUR SERVICE FROM 1 TO 5",
                                  style: pw.TextStyle(fontSize: 10)),
                            ],
                          ),
                          pw.Row(
                            mainAxisAlignment: pw.MainAxisAlignment.center,
                            children: [
                              pw.Text("LOW "),
                              ...List.generate(5, (i) {
                                return pw.Container(
                                  margin: const pw.EdgeInsets.symmetric(horizontal: 2),
                                  padding: const pw.EdgeInsets.all(8),
                                  decoration: pw.BoxDecoration(border: pw.Border.all()),
                                  child: pw.Text("${i + 1}",
                                      style: pw.TextStyle(fontSize: 8)),
                                );
                              }),
                              pw.Text(" HIGH"),
                            ],
                          )
                        ],
                      ),
                    ),

                    pw.Container(
                      height: 120,
                      padding: const pw.EdgeInsets.all(5),
                      child: pw.Column(
                        mainAxisAlignment: pw.MainAxisAlignment.end,
                        children: [
                          pw.Text(engineer.text,
                              style: pw.TextStyle(fontWeight: pw.FontWeight.bold,fontSize: 10)),
                          pw.SizedBox(height: 5),
                          pw.Text("ENGINEER SIGNATURE",
                              style: pw.TextStyle(fontWeight: pw.FontWeight.bold,fontSize: 9)),
                        ],
                      ),
                    ),
                  ])
                ],
              ),

              pw.SizedBox(height: 5),

              pw.Text(
                "BRANCHES : MUMBAI | CHENNAI | VISHAKAPATNAM | COCHIN | KOLKATA | GUJARAT | ODISHA",
                style: pw.TextStyle(fontSize: 9),
              ),

              pw.Text("REV. 01", style: pw.TextStyle(fontSize: 8)),
            ],
          );
        },
      ),
    );
    if (imageBytes != null) {
      pdf.addPage(
        pw.Page(
          pageFormat: PdfPageFormat.a4,
          margin: const pw.EdgeInsets.all(20),

          build: (context) {
            return pw.Center(
              child: pw.Image(
                pw.MemoryImage(imageBytes),
                fit: pw.BoxFit.contain,
              ),
            );
          },
        ),
      );
    }
    final dir =
    await getApplicationDocumentsDirectory();

    final file = File(

      "${dir.path}/"
          "${vessel.text}_report.pdf",

    );

    await file.writeAsBytes(
      await pdf.save(),
    );

    await Share.shareXFiles(

      [XFile(file.path)],

      text:
      "Marine Service Report",
    );
  }

  /// HELPERS
  pw.TableRow row(String a, String b, String c, String d) {
    return pw.TableRow(children: [
      label(a),
      value(b),
      label(c),
      value(d),
    ]);
  }

  pw.Widget label(String text) {
    return pw.Padding(
      padding: const pw.EdgeInsets.all(4),
      child: pw.Text(text, style: pw.TextStyle(fontSize: 8)),
    );
  }

  pw.Widget value(String text) {
    return pw.Padding(
      padding: const pw.EdgeInsets.all(4),
      child: pw.Text(text,
          style: pw.TextStyle(fontWeight: pw.FontWeight.bold)),
    );
  }
  pw.Widget expandedCell(
      String title,
      String value, {
        bool left = false,
        bool right = false,
        bool top = false,
      }) {
    return pw.Expanded(
      child: pw.Container(
        padding: const pw.EdgeInsets.all(4),
        decoration: pw.BoxDecoration(
          border: pw.Border(
            left: left ? pw.BorderSide(width: 0.5) : pw.BorderSide.none,
            right: pw.BorderSide(width: 0.5), // ALWAYS RIGHT → CONNECT LINES
            top: top ? pw.BorderSide(width: 0.5) : pw.BorderSide.none,
            bottom: pw.BorderSide(width: 0.5), // ALWAYS BOTTOM → FULL GRID
          ),
        ),
        child: pw.Text(
          "$title $value",
          style: pw.TextStyle(
            fontSize: 8,
            fontWeight: pw.FontWeight.bold,
          ),
        ),
      ),
    );
  }
  pw.Widget center(String text) {
    return pw.Padding(
      padding: const pw.EdgeInsets.all(3),
      child: pw.Text(
        text,
        textAlign: pw.TextAlign.center,
        style: pw.TextStyle(fontSize: 7, fontWeight: pw.FontWeight.bold),
      ),
    );
  }

  pw.Widget emptyCell({double height = 18}) {
    return pw.Container(height: height);
  }
  pw.TableRow tableHeader(List<String> titles) {
    return pw.TableRow(
      children: titles.map((e) => value(e)).toList(),
    );
  }

  pw.TableRow tableRow(List<String> values) {
    return pw.TableRow(
      children: values.map((e) => label(e)).toList(),
    );
  }

  Widget input(String label, TextEditingController c) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: TextField(
        controller: c,
        onChanged: (value) {
          saveDraft();
        },

        /// 🔴 TEXT SIZE (what user types)
        style: const TextStyle(
          fontSize: 14,   // 👈 change this (e.g. 12 / 14 / 16)
          fontWeight: FontWeight.w500,
        ),

        decoration: InputDecoration(
          labelText: label,

          /// 🔴 LABEL SIZE
          labelStyle: const TextStyle(
            fontSize: 13,
          ),

          /// 🔴 INPUT PADDING (height control)
          contentPadding: const EdgeInsets.symmetric(
            vertical: 10,
            horizontal: 12,
          ),

          border: const OutlineInputBorder(),
        ),
      ),
    );
  }
  pw.Widget headerCell(String text) {
    return pw.Container(
      height: 28,
      alignment: pw.Alignment.center,
      decoration: pw.BoxDecoration(
        border: pw.Border(
          top: pw.BorderSide(width: 0.5),
          bottom: pw.BorderSide(width: 0.5),
          left: pw.BorderSide(width: 0.5),
          right: pw.BorderSide(width: 0.5), // ✅ THIS creates line
        ),
      ),
      child: pw.Text(
        text,
        textAlign: pw.TextAlign.center,
        style: pw.TextStyle(
          fontSize: 8,
          fontWeight: pw.FontWeight.bold,
        ),
      ),
    );
  }

  pw.Widget headerSpan(String text) {
    return pw.Container(
      height: 28,
      alignment: pw.Alignment.center,
      decoration: pw.BoxDecoration(
        border: pw.Border(
          top: pw.BorderSide(width: 0.5),
          bottom: pw.BorderSide(width: 0.5),
          left: pw.BorderSide(width: 0.5),
          right: pw.BorderSide.none, // ❌ REMOVE middle line
        ),
      ),
      child: pw.Text(
        text,
        textAlign: pw.TextAlign.center,
        style: pw.TextStyle(
          fontSize: 8,
          fontWeight: pw.FontWeight.bold,
        ),
        maxLines: 2,
      ),
    );
  }
  pw.Widget headerMerge(String text, bool leftSide) {
    return pw.Container(
      height: 28,

      alignment: leftSide
          ? pw.Alignment.centerRight
          : pw.Alignment.centerLeft,

      padding: const pw.EdgeInsets.symmetric(horizontal: 2),

      decoration: pw.BoxDecoration(
        border: pw.Border(
          top: const pw.BorderSide(width: 0.5),
          bottom: const pw.BorderSide(width: 0.5),

          left: leftSide
              ? const pw.BorderSide(width: 0.5)
              : pw.BorderSide.none,

          right: !leftSide
              ? const pw.BorderSide(width: 0.5)
              : pw.BorderSide.none,
        ),
      ),

      child: pw.Text(
        text,
        style: pw.TextStyle(
          fontSize: 8,
          fontWeight: pw.FontWeight.bold,
        ),
        softWrap: false,
      ),
    );
  }
  pw.Widget centerMerge(String text, bool leftSide) {
    return pw.Container(
      height: 28,
      alignment: pw.Alignment.center,

      decoration: pw.BoxDecoration(
        border: pw.Border(
          top: const pw.BorderSide(width: 0.5),
          bottom: const pw.BorderSide(width: 0.5),

          left: leftSide
              ? const pw.BorderSide(width: 0.5)
              : pw.BorderSide.none,

          right: !leftSide
              ? const pw.BorderSide(width: 0.5)
              : pw.BorderSide.none,
        ),
      ),

      child: pw.Text(
        text,
        textAlign: pw.TextAlign.center,
        style: pw.TextStyle(
          fontSize: 8,
          fontWeight: pw.FontWeight.bold,
        ),
        softWrap: false,
      ),
    );
  }
  pw.Widget mergedEmpty() {
    return pw.Container(
      height: 28,
      decoration: pw.BoxDecoration(
        border: pw.Border(
          top: const pw.BorderSide(width: 0.5),
          bottom: const pw.BorderSide(width: 0.5),
          right: const pw.BorderSide(width: 0.5),
        ),
      ),
    );
  }
  pw.Widget dataCell(
      String text, {
        bool center = false,
        bool removeLeft = false,
        bool removeRight = false,
      }) {
    return pw.Container(
      height: 30,
      alignment:
      center ? pw.Alignment.center : pw.Alignment.centerLeft,
      padding: const pw.EdgeInsets.symmetric(horizontal: 4),

      decoration: pw.BoxDecoration(
        border: pw.Border(

          /// LEFT BORDER
          left: removeLeft
              ? pw.BorderSide.none
              : const pw.BorderSide(width: 0.5),

          /// RIGHT BORDER
          right: removeRight
              ? pw.BorderSide.none
              : const pw.BorderSide(width: 0.5),

          /// ONLY BOTTOM BORDER
          bottom: const pw.BorderSide(width: 0.5),

          /// REMOVE TOP BORDER
          top: pw.BorderSide.none,
        ),
      ),

      child: pw.Text(
        text,
        textAlign:
        center ? pw.TextAlign.center : pw.TextAlign.left,
        style: pw.TextStyle(
          fontSize: 8,
          fontWeight: pw.FontWeight.bold,
        ),
      ),
    );
  }
  pw.Widget empty() {
    return pw.Container(
      height: 28,
      decoration: pw.BoxDecoration(
        border: pw.Border(
          top: pw.BorderSide(width: 0.5),
          bottom: pw.BorderSide(width: 0.5),
          right: pw.BorderSide(width: 0.5),
          left: pw.BorderSide.none, // ❌ REMOVE middle line
        ),
      ),
    );
  }

  pw.Widget emtyCell({double height = 18}) {
    return pw.Container(height: height);
  }
  pw.Widget headerFull(String text) {
    return pw.Container(
      height: 28,
      alignment: pw.Alignment.center,
      decoration: pw.BoxDecoration(
        border: pw.Border.all(width: 0.5),
      ),
      child: pw.Text(
        text,
        textAlign: pw.TextAlign.center,
        style: pw.TextStyle(fontSize: 8, fontWeight: pw.FontWeight.bold),
      ),
    );
  }


  pw.Widget smallBox({bool removeLeft = false, bool removeRight = false}) {
    return pw.Container(
      height: 12,
      decoration: pw.BoxDecoration(
        border: pw.Border(
          top: pw.BorderSide(width: 0.5),
          bottom: pw.BorderSide(width: 0.5),
          left: removeLeft ? pw.BorderSide.none : pw.BorderSide(width: 0.5),
          right: removeRight ? pw.BorderSide.none : pw.BorderSide(width: 0.5),
        ),
      ),
    );
  }
  Widget dateInput(
      TextEditingController c,
      ) {
    return TextField(

      controller: c,


      readOnly: true,

      decoration: const InputDecoration(
        labelText: "Date",
        border: OutlineInputBorder(),
        suffixIcon:
        Icon(Icons.calendar_month),
      ),

      onTap: () async {

        final picked =
        await showDatePicker(
          context: context,
          initialDate: DateTime.now(),
          firstDate: DateTime(2020),
          lastDate: DateTime(2100),
        );

        if (picked != null) {

          c.text =
          "${picked.day}/"
              "${picked.month}/"
              "${picked.year}";
          saveDraft();

        }
      },
    );
  }
  Widget timeInput(
      String label,
      TextEditingController c,
      ) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),

      child: TextField(
        controller: c,
        onChanged: (value) {
          saveDraft();
        },
        readOnly: false,

        decoration: InputDecoration(
          labelText: label,

          border: const OutlineInputBorder(),

          suffixIcon: const Icon(
            Icons.access_time,
          ),
        ),

        onTap: () async {

          final pickedTime =
          await showTimePicker(
            context: context,
            initialTime: TimeOfDay.now(),
          );

          if (pickedTime != null) {

            c.text =
            "${pickedTime.hour.toString().padLeft(2, '0')}:"
                "${pickedTime.minute.toString().padLeft(2, '0')}";
            saveDraft();


          }
        },
      ),
    );
  }
  Widget travelRow(
      String title,
      TextEditingController from,
      TextEditingController to,
      ) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),

      child: Row(
        children: [

          SizedBox(
            width: 110,
            child: Text(
              title,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          Expanded(
            child: timeInput("From", from),
          ),

          const SizedBox(width: 10),

          Expanded(
            child: timeInput("To", to),
          ),
        ],
      ),
    );
  }
  Widget aiInput(
      String label,
      TextEditingController c,

      ) {

    return Padding(

      padding: const EdgeInsets.symmetric(
        vertical: 6,
      ),

      child: Column(

        children: [

          TextField(

            controller: c,
            onChanged: (value) {
              saveDraft();
            },

            maxLines: 4,

            decoration: InputDecoration(

              labelText: label,

              border: const OutlineInputBorder(),

              alignLabelWithHint: true,

            ),
          ),

          const SizedBox(height: 5),

          Align(

            alignment: Alignment.centerRight,

            child: loadingController == c

                ? const CircularProgressIndicator()

                : ElevatedButton.icon(

              onPressed: () {

                improveText(c);

              },

              icon: const Icon(
                Icons.auto_fix_high,
              ),

              label: const Text(
                "Improve with AI",
              ),
            ),
          ),
        ],
      ),
    );
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("APT Report")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [

            ElevatedButton(

            onPressed: () {

      showDialog(
      context: context,
      builder: (_) {

      final newVessel = TextEditingController();

      return AlertDialog(

      title: const Text("Add Vessel"),

      content: TextField(
      controller: newVessel,
      decoration: const InputDecoration(
      hintText: "Enter Vessel Name",
      ),
      ),

      actions: [

      TextButton(

      onPressed: () {

      vesselData[newVessel.text] = {

      "owner": "",
      "port": "",
      "imo": "",
      "mmsi": "",
      "callSign": "",
      "flag": "",
      "equipment": "",

      };

      setState(() {});

      Navigator.pop(context);

      },

      child: const Text("Save"),
      )

      ],
      );
      },
      );

      },

        child: const Text("Add Vessel"),

      ),

        const SizedBox(height: 10),

            DropdownButtonFormField<String>(

              decoration: const InputDecoration(
                labelText: "Select Vessel",
                border: OutlineInputBorder(),
              ),

              items: vesselData.keys.map((vesselName) {

                return DropdownMenuItem(
                  value: vesselName,
                  child: Text(vesselName),
                );

              }).toList(),

              onChanged: (value) {

                if (value != null) {
                  fillVesselData(value);
                }

              },

            ),
            input("Owner", owner),
            input("Port", port),
            input("Equipment / Model", equipment),
            input("Serial No", serial),
            input("IMO", imo),
            input("MMSI", mmsi),
            input("Call Sign", callSign),
            input("Flag/Class", flag),
            input("Job No", jobNo),
            input("Job Scope", jobScope),

            aiInput("Fault Reported", fault),
            aiInput("Fault Observed", observed),
            aiInput("Action Taken", action),
            aiInput("Status", status),
            aiInput("Recommendation", recommendation),
            input("Engineer Name", engineer),
            const SizedBox(height: 15),



            const SizedBox(height: 15),

            ListView.builder(

              shrinkWrap: true,

              physics:
              const NeverScrollableScrollPhysics(),

              itemCount: travels.length,

              itemBuilder: (context, index) {

                final item = travels[index];

                return Card(

                  margin:
                  const EdgeInsets.symmetric(
                    vertical: 10,
                  ),

                  child: Padding(

                    padding:
                    const EdgeInsets.all(12),

                    child: Column(

                      children: [

                        Row(
                          children: [

                            Expanded(
                              child: dateInput(
                                item.date,
                              ),
                            ),

                            const SizedBox(width: 10),

                            Expanded(
                              child: input(
                                "Engineer Name",
                                item.name,
                              ),
                            ),
                          ],
                        ),

                        travelRow(
                          "Travel",
                          item.travelFrom,
                          item.travelTo,
                        ),

                        travelRow(
                          "Boat Travel",
                          item.boatFrom,
                          item.boatTo,
                        ),

                        travelRow(
                          "Onboard",
                          item.onboardFrom,
                          item.onboardTo,
                        ),

                        travelRow(
                          "Boat Return",
                          item.boatReturnFrom,
                          item.boatReturnTo,
                        ),

                        travelRow(
                          "Return",
                          item.returnFrom,
                          item.returnTo,
                        ),

                        Align(
                          alignment: Alignment.centerRight,

                          child: IconButton(

                            onPressed: () {

                              if (travels.length > 1) {

                                setState(() {

                                  travels.removeAt(index);

                                });

                                saveDraft();
                              }
                            },

                            icon: const Icon(
                              Icons.delete,
                              color: Colors.red,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),

            ElevatedButton(
              onPressed: pickImage,
              child: const Text("Attach Image"),
            ),

            if (image != null)
              Image.file(image!, height: 120),

            const SizedBox(height: 20),
            ElevatedButton.icon(

              onPressed: () {

                setState(() {

                  travels.add(
                    TravelData(),
                  );

                });

                saveDraft();
              },

              icon: const Icon(Icons.add),

              label: const Text(
                "Add Day",
              ),
            ),
            ElevatedButton(
              onPressed: generatePDF,
              child: const Text("Generate PDF"),
            ),
            ElevatedButton.icon(

              onPressed: clearDraft,

              icon: const Icon(Icons.delete),

              label: const Text(
                "Clear Draft",
              ),
            ),
          ],
        ),
      ),
    );
  }
}