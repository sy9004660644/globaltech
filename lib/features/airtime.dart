import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';

class AirtimeScreen extends StatefulWidget {
  const AirtimeScreen({super.key});

  @override
  State<AirtimeScreen> createState() => _AirtimeScreenState();
}
class InstallationImage {

  File image;
  TextEditingController location;

  InstallationImage({
    required this.image,
    required this.location,
  });
}
class _AirtimeScreenState extends State<AirtimeScreen> {
  int currentStep = 0;
  /// BASIC DETAILS
  final vessel = TextEditingController();
  final imo = TextEditingController();
  final installationDate = TextEditingController();
  final email = TextEditingController();
  final vsatNumber = TextEditingController();
  final satImn = TextEditingController();

  /// ANTENNA
  final antennaMake = TextEditingController();
  final antennaModel = TextEditingController();
  final antennaSerial = TextEditingController();

  /// BUC
  final bucMake = TextEditingController();
  final bucModel = TextEditingController();
  final bucSerial = TextEditingController();
  final bucSize = TextEditingController();
  final bucLo = TextEditingController();

  /// LNB
  final lnbMake = TextEditingController();
  final lnbModel = TextEditingController();
  final lnbLo = TextEditingController();

  /// MODEM
  final modemMake = TextEditingController();
  final modemModel = TextEditingController();
  final modemSerial = TextEditingController();

  /// IP CONFIGURATION
  final modemIp = TextEditingController();
  final acuIp = TextEditingController();
  final firewallIp = TextEditingController();

  /// ACU
  final absPort = TextEditingController();
  final gyroFeed = TextEditingController();
  final bowOffset = TextEditingController();
  final az = TextEditingController();
  final el = TextEditingController();

  /// FIREWALL
  final eth1 = TextEditingController();
  final eth2 = TextEditingController();
  final eth3 = TextEditingController();
  final eth4 = TextEditingController();
  final eth5 = TextEditingController();

  /// VAS SERVICES
  final accessPoints = TextEditingController();
  final voipPhones = TextEditingController();
  final poeSwitch = TextEditingController();
  final lanSwitch = TextEditingController();
  final pbx = TextEditingController();
  final did = TextEditingController();
  final country = TextEditingController();
  final gtMail = TextEditingController();
  /// EMAIL LICENSE
  final emailUser = TextEditingController();
  final emailPassword = TextEditingController();

  /// VOIP CONFIG
  final phoneLocation1 = TextEditingController();
  final phoneIp1 = TextEditingController();
  final ukDid1 = TextEditingController();
  final sipUser1 = TextEditingController();
  final sipPass1 = TextEditingController();

  final phoneLocation2 = TextEditingController();
  final phoneIp2 = TextEditingController();
  final ukDid2 = TextEditingController();
  final sipUser2 = TextEditingController();
  final sipPass2 = TextEditingController();

  List<InstallationImage> vsatImages = [];
  List<InstallationImage> rackImages = [];
  List<InstallationImage> firewallImages = [];
  List<InstallationImage> accessPointImages = [];
  List<InstallationImage> voipImages = [];

  Future<void> generatePDF() async {
    final pdf = pw.Document();

    final bgImage =
    await imageFromAssetBundle('assets/images/img.png');
    final logoImage =
    await imageFromAssetBundle('assets/images/logo.png');
    final watermarkImage =
    await imageFromAssetBundle('assets/images/logo.png');

    pdf.addPage(
      pw.Page(
        clip: false,
        pageFormat: PdfPageFormat.a4,
        margin: pw.EdgeInsets.zero,

        build: (context) {
          return pw.Stack(
            children: [

              /// 🔥 BACKGROUND IMAGE
              /// FULL BACKGROUND
              pw.Positioned(
                left: -2,
                top: -2,

                child: pw.Image(
                  bgImage,

                  width: PdfPageFormat.a4.width + 4,
                  height: PdfPageFormat.a4.height + 4,

                  fit: pw.BoxFit.fill,
                ),
              ),
              /// 🔥 WHITE CONTENT BOX
              pw.Positioned(
                left: 40,
                top: 70,
                bottom: 60,

                child: pw.Container(
                  width: 260,
                  padding: const pw.EdgeInsets.all(20),

                  color: PdfColors.white,

                  child: pw.Column(
                    crossAxisAlignment:
                    pw.CrossAxisAlignment.start,

                    children: [


                      /// LOGO IMAGE
                      pw.Image(
                        logoImage,
                        width: 190,
                      ),

                      pw.SizedBox(height: 30),

                      /// TITLE
                      pw.Text(
                        "V-Sat Installation\nReport",
                        style: pw.TextStyle(
                          fontSize: 22,
                          fontWeight: pw.FontWeight.bold,
                          color: PdfColor.fromHex("#0B2D78"),
                        ),
                      ),

                      pw.Spacer(),

                      /// DETAILS SECTION
                      /// DETAILS SECTION
                      pw.Column(
                        crossAxisAlignment: pw.CrossAxisAlignment.start,
                        children: [

                          /// TOP LINE
                          pw.Container(
                            height: 1.5,
                            width: double.infinity,
                            color: PdfColors.blue900,
                          ),

                          pw.SizedBox(height: 10),

                          detailText(
                            "Vessel Name: ${vessel.text}",
                          ),

                          detailText(
                            "IMO: ${imo.text}",
                          ),

                          detailText(
                            "Date of Installation: ${installationDate.text}",
                          ),

                          detailText(
                            "Email ID: ${email.text}",
                          ),

                          detailText(
                            "V-SAT Num: ${vsatNumber.text}",
                          ),

                          detailText(
                            "Sat C IMN: ${satImn.text}",
                          ),

                          pw.SizedBox(height: 10),

                          /// BOTTOM LINE
                          pw.Container(
                            height: 1.5,
                            width: double.infinity,
                            color: PdfColors.blue900,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
    pdf.addPage(
      pw.Page(
        pageFormat: PdfPageFormat.a4,
        margin: const pw.EdgeInsets.all(40),

        build: (context) {
          return pw.Stack(
            children: [

              /// WATERMARK
              pw.Center(
                child: pw.Opacity(
                  opacity: 0.08,
                  child: pw.Image(
                    watermarkImage,
                    width: 350,
                  ),
                ),
              ),

              /// MAIN CONTENT
              pw.Column(
                crossAxisAlignment:
                pw.CrossAxisAlignment.start,

                children: [

                  /// TOP CYAN LINE
                  pw.Container(
                    height: 3,
                    width: double.infinity,
                    color: PdfColor.fromHex("#A7E3E7"),
                  ),

                  pw.SizedBox(height: 25),

                  /// TITLE
                  pw.Text(
                    "Hardware Details",
                    style: pw.TextStyle(
                      fontSize: 24,
                      fontWeight: pw.FontWeight.bold,
                      color: PdfColor.fromHex("#0B2D78"),

                      decoration:
                      pw.TextDecoration.underline,
                    ),
                  ),

                  pw.SizedBox(height: 30),

                  /// ANTENNA
                  blueHeading("Antenna"),

                  hardwareTable([
                    ["Make", antennaMake.text],
                    ["Model", antennaModel.text],
                    ["Serial No", antennaSerial.text],
                  ]),

                  pw.SizedBox(height: 30),

                  /// BUC
                  blueHeading("BUC"),

                  hardwareTable([
                    ["Make", bucMake.text],
                    ["Model", bucModel.text],
                    ["Serial No", bucSerial.text],
                    ["BUC Size", bucSize.text],
                    ["BUC LO", bucLo.text],
                  ]),

                  pw.SizedBox(height: 30),

                  /// LNB
                  blueHeading("LNB"),

                  hardwareTable([
                    ["Make", lnbMake.text],
                    ["Model", lnbModel.text],
                    ["LNB LO", lnbLo.text],
                  ]),

                  pw.SizedBox(height: 30),

                  /// MODEM
                  blueHeading("Modem"),

                  hardwareTable([
                    ["Make", modemMake.text],
                    ["Model", modemModel.text],
                    ["Serial No", modemSerial.text],
                  ]),
                ],
              ),
            ],
          );
        },
      ),
    );
    pdf.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        margin: const pw.EdgeInsets.fromLTRB(40, 30, 40, 20),

        build: (context) => [

          pw.Container(
            height: 750,

            child: pw.Stack(
              children: [

                /// WATERMARK CENTER
                pw.Positioned(
                  top: 230,
                  left: 70,

                  child: pw.Opacity(
                    opacity: 0.08,

                    child: pw.Image(
                      watermarkImage,
                      width: 350,
                    ),
                  ),
                ),

                /// MAIN CONTENT
                pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.start,

                  children: [

                    /// TOP LINE
                    pw.Container(
                      height: 3,
                      width: double.infinity,
                      color: PdfColor.fromHex("#A7E3E7"),
                    ),

                    pw.SizedBox(height: 25),

                    /// IP CONFIGURATION
                    pageHeading("IPs Configurations Details"),

                    configTable(
                      ["Equipments", "IP Address"],
                      [
                        ["Modem", modemIp.text],
                        ["ACU", acuIp.text],
                        ["Firewall", firewallIp.text],
                        ["FBB", "N/A"],
                        ["4G", "N/A"],
                        ["OneWeb", "N/A"],
                        ["Starlink", "N/A"],
                      ],
                    ),

                    pw.SizedBox(height: 25),

                    /// ACU CONFIGURATION
                    pageHeading("ACU Configurations"),

                    configTable(
                      ["", ""],
                      [
                        ["ABS Port", absPort.text],
                        ["Gyro Feed", gyroFeed.text],
                        ["Bow Offset", bowOffset.text],
                        ["Blockage Zone", "AZ: ${az.text}                   EL: ${el.text}"],
                      ],
                    ),

                    pw.SizedBox(height: 25),

                    /// FIREWALL
                    pageHeading("Firewall Configurations"),

                    configTable(
                      ["Ports", "IP Address Range"],
                      [
                        ["ETH1", eth1.text],
                        ["ETH2", eth2.text],
                        ["ETH3", eth3.text],
                        ["ETH4", eth4.text],
                        ["ETH5", eth5.text],
                      ],
                    ),

                    pw.SizedBox(height: 25),



                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
    pdf.addPage(
      pw.Page(
        pageFormat: PdfPageFormat.a4,
        margin: const pw.EdgeInsets.all(40),

        build: (context) {

          return pw.Stack(
            children: [

              /// WATERMARK
              pw.Positioned(
                top: 220,
                left: 70,

                child: pw.Opacity(
                  opacity: 0.08,

                  child: pw.Image(
                    watermarkImage,
                    width: 350,
                  ),
                ),
              ),

              /// MAIN CONTENT
              pw.Column(
                crossAxisAlignment:
                pw.CrossAxisAlignment.start,

                children: [

                  /// TOP LINE
                  pw.Container(
                    height: 3,
                    width: double.infinity,
                    color: PdfColor.fromHex("#A7E3E7"),
                  ),

                  pw.SizedBox(height: 25),

                  /// TITLE
                  pageHeading("VAS Services"),

                  configTable(
                    ["Service", "Details"],
                    [

                      ["Access Points", accessPoints.text],

                      ["VoIP Phones", voipPhones.text],

                      ["PoE Lan Switch", poeSwitch.text],

                      ["LAN Switch", lanSwitch.text],

                      ["PBX and DID", ""],

                      ["GTMailPlus", gtMail.text],
                    ],
                  ),
                ],
              ),
            ],
          );
        },
      ),
    );
    pdf.addPage(
      pw.Page(
        pageFormat: PdfPageFormat.a4,
        margin: const pw.EdgeInsets.all(40),

        build: (context) {

          return pw.Stack(
            children: [

              /// WATERMARK
              pw.Positioned(
                top: 250,
                left: 90,

                child: pw.Opacity(
                  opacity: 0.08,

                  child: pw.Image(
                    watermarkImage,
                    width: 350,
                  ),
                ),
              ),

              /// MAIN CONTENT
              pw.Column(
                crossAxisAlignment:
                pw.CrossAxisAlignment.start,

                children: [

                  /// TOP LINE
                  pw.Container(
                    height: 3,
                    width: double.infinity,
                    color: PdfColor.fromHex("#A7E3E7"),
                  ),

                  pw.SizedBox(height: 25),

                  /// EMAIL LICENSE
                  pw.Text(
                    "Email License Details",
                    style: pw.TextStyle(
                      fontSize: 18,
                      color: PdfColor.fromHex("#0B2D78"),
                    ),
                  ),

                  pw.SizedBox(height: 10),

                  configTable(
                    ["UserName", "Password"],
                    [
                      [
                        emailUser.text.isEmpty ? "NA" : emailUser.text,
                        emailPassword.text.isEmpty ? "NA" : emailPassword.text,
                      ],
                    ],
                  ),

                  pw.SizedBox(height: 40),

                  /// VOIP CONFIG
                  pw.Text(
                    "VOIP Phone Configuration",
                    style: pw.TextStyle(
                      fontSize: 18,
                      color: PdfColor.fromHex("#0B2D78"),
                    ),
                  ),

                  pw.SizedBox(height: 10),

                  pw.Table(
                    border: pw.TableBorder.all(
                      width: 0.8,
                      color: PdfColor.fromHex("#33A1FF"),
                    ),

                    columnWidths: {
                      0: const pw.FlexColumnWidth(2),
                      1: const pw.FlexColumnWidth(1.8),
                      2: const pw.FlexColumnWidth(1.5),
                      3: const pw.FlexColumnWidth(2),
                      4: const pw.FlexColumnWidth(2),
                    },

                    children: [

                      /// HEADER
                      pw.TableRow(
                        children: [

                          tableHeader("Phone Location"),
                          tableHeader("Phone IP"),
                          tableHeader("UK DID"),
                          tableHeader("SIP Username"),
                          tableHeader("SIP Password"),
                        ],
                      ),

                      /// ROW 1
                      voipRow([
                        phoneLocation1.text,
                        phoneIp1.text,
                        ukDid1.text,
                        sipUser1.text,
                        sipPass1.text,
                      ]),

                      /// ROW 2
                      voipRow([
                        phoneLocation2.text,
                        phoneIp2.text,
                        ukDid2.text,
                        sipUser2.text,
                        sipPass2.text,
                      ]),
                    ],
                  ),
                ],
              ),
            ],
          );
        },
      ),
    );
    addImageSectionToPdf(
      pdf,
      "1. V-SAT",
      vsatImages,
      watermarkImage,
    );

    addImageSectionToPdf(
      pdf,
      "2. Rack",
      rackImages,
      watermarkImage,
    );

    addImageSectionToPdf(
      pdf,
      "3. Firewall",
      firewallImages,
      watermarkImage,
    );

    addImageSectionToPdf(
      pdf,
      "4. Access Point",
      accessPointImages,
      watermarkImage,
    );

    addImageSectionToPdf(
      pdf,
      "5. VoIP",
      voipImages,
      watermarkImage,
    );
    await Printing.layoutPdf(
      onLayout: (format) async => pdf.save(),
  );
}

  Future<void> pickSectionImage(
      List<InstallationImage> targetList,
      ) async {

    final result = await FilePicker.platform.pickFiles(
      type: FileType.image,
    );

    if (result != null) {

      final file = File(
        result.files.single.path!,
      );

      setState(() {

        targetList.add(
          InstallationImage(
            image: file,
            location: TextEditingController(),
          ),
        );
      });
    }
  }
  pw.Widget sectionTitle(String title) {
    return pw.Container(
      width: double.infinity,
      padding: const pw.EdgeInsets.all(6),
      color: PdfColors.grey300,
      child: pw.Text(
        title,
        style: pw.TextStyle(
          fontWeight: pw.FontWeight.bold,
          fontSize: 12,
        ),
      ),
    );
  }

  pw.Widget detailsTable(List<List<String>> rows) {
    return pw.Table(
      border: pw.TableBorder.all(width: 0.5),
      children: rows.map((row) {
        return pw.TableRow(
          children: [
            tableCell(row[0], bold: true),
            tableCell(row[1]),
          ],
        );
      }).toList(),
    );
  }

  pw.Widget hardwareBox(String title, List<List<String>> rows) {
    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.SizedBox(height: 10),

        pw.Text(
          title,
          style: pw.TextStyle(
            fontWeight: pw.FontWeight.bold,
            fontSize: 11,
          ),
        ),

        pw.SizedBox(height: 5),

        detailsTable(rows),
      ],
    );
  }

  pw.Widget tableCell(String text, {
    bool bold = false,
  }) {
    return pw.Padding(
      padding: const pw.EdgeInsets.all(6),
      child: pw.Text(
        text,
        style: pw.TextStyle(
          fontWeight:
          bold ? pw.FontWeight.bold : pw.FontWeight.normal,
          fontSize: 9,
        ),
      ),
    );
  }

  Widget input(String label, TextEditingController controller) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: TextField(
        controller: controller,
        decoration: InputDecoration(
          labelText: label,
          border: const OutlineInputBorder(),
        ),
      ),
    );
  }
  pw.Widget detailText(String text) {
    return pw.Padding(
      padding: const pw.EdgeInsets.only(bottom: 8),
      child: pw.Text(
        text,
        style: pw.TextStyle(
          fontSize: 11,
          fontWeight: pw.FontWeight.bold,

          /// SAME COLOR AS TITLE
          color: PdfColor.fromHex("#0B2D78"),
        ),
      ),
    );
  }
  pw.Widget blueHeading(String text) {
    return pw.Padding(
      padding: const pw.EdgeInsets.only(bottom: 10),
      child: pw.Text(
        text,
        style: pw.TextStyle(
          fontSize: 20,
          fontWeight: pw.FontWeight.bold,
          color: PdfColor.fromHex("#0B2D78"),
        ),
      ),
    );
  }
  pw.Widget hardwareTable(List<List<String>> rows) {
    return pw.Table(
      border: pw.TableBorder.all(
        width: 0.8,
        color: PdfColor.fromHex("#33A1FF"),
      ),

      columnWidths: {
        0: const pw.FlexColumnWidth(2),
        1: const pw.FlexColumnWidth(4),
      },

      children: List.generate(rows.length, (index) {

        final row = rows[index];

        return pw.TableRow(
          decoration: pw.BoxDecoration(
            color: index % 2 == 1
                ? PdfColor.fromHex("#BFE8FF")
                : PdfColors.white,
          ),

          children: [

            /// LEFT TITLE
            pw.Padding(
              padding: const pw.EdgeInsets.all(5),
              child: pw.Text(
                row[0],
                style: pw.TextStyle(
                  fontWeight: pw.FontWeight.bold,
                  fontSize: 11,
                  color: PdfColor.fromHex("#0B2D78"),
                ),
              ),
            ),

            /// RIGHT VALUE
            pw.Padding(
              padding: const pw.EdgeInsets.all(5),
              child: pw.Text(
                row[1],
                style: pw.TextStyle(
                  fontSize: 11,
                  color: PdfColor.fromHex("#0B2D78"),
                ),
              ),
            ),
          ],
        );
      }),
    );
  }
  pw.Widget pageHeading(String text) {
    return pw.Padding(
      padding: const pw.EdgeInsets.only(bottom: 12),
      child: pw.Text(
        text,
        style: pw.TextStyle(
          fontSize: 22,
          fontWeight: pw.FontWeight.bold,
          color: PdfColor.fromHex("#0B2D78"),
        ),
      ),
    );
  }
  pw.Widget configTable(
      List<String> headers,
      List<List<String>> rows,
      ) {
    return pw.Table(
      border: pw.TableBorder.all(
        width: 0.8,
        color: PdfColor.fromHex("#33A1FF"),
      ),

      columnWidths: {
        0: const pw.FlexColumnWidth(2),
        1: const pw.FlexColumnWidth(2),
      },

      children: [

        /// HEADER
        pw.TableRow(
          decoration: pw.BoxDecoration(
            color: PdfColors.white,
          ),

          children: headers.map((e) {
            return pw.Padding(
              padding: const pw.EdgeInsets.symmetric(
                vertical: 6,
                horizontal: 5,
              ),

              child: pw.Text(
                e,
                textAlign: pw.TextAlign.center,

                style: pw.TextStyle(
                  fontWeight: pw.FontWeight.bold,
                  fontSize: 10,
                  color: PdfColor.fromHex("#0B2D78"),
                ),
              ),
            );
          }).toList(),
        ),

        /// ROWS
        ...List.generate(rows.length, (index) {

          final row = rows[index];

          return pw.TableRow(
            decoration: pw.BoxDecoration(
              color: index % 2 == 0
                  ? PdfColor.fromHex("#BFE8FF")
                  : PdfColors.white,
            ),

            children: [

              /// LEFT SIDE
              pw.Padding(
                padding: const pw.EdgeInsets.symmetric(
                  vertical: 6,
                  horizontal: 5,
                ),

                child: pw.Center(
                  child: pw.Text(
                    row[0],
                    textAlign: pw.TextAlign.center,

                    style: pw.TextStyle(
                      fontSize: 10,
                      color: PdfColor.fromHex("#0B2D78"),
                    ),
                  ),
                ),
              ),

              /// RIGHT SIDE
              pw.Padding(
                padding: const pw.EdgeInsets.symmetric(
                  vertical: 6,
                  horizontal: 5,
                ),

                child: pw.Center(
                  child: pw.Text(

                    row[0] == "PBX and DID"
                        ? "PBX: ${pbx.text}   DID: ${did.text}   Base Country:${country.text}  "
                        : row[1],

                    softWrap: true,
                    textAlign: pw.TextAlign.center,

                    style: pw.TextStyle(
                      fontSize: 9,
                      fontWeight: pw.FontWeight.bold,
                      color: PdfColor.fromHex("#0B2D78"),
                    ),
                  ),
                ),
              ),
            ],
          );
        }),
      ],
    );
  }
  pw.Widget tableHeader(String text) {
    return pw.Padding(
      padding: const pw.EdgeInsets.all(5),

      child: pw.Text(
        text,
        textAlign: pw.TextAlign.center,

        style: pw.TextStyle(
          fontSize: 9,
          fontWeight: pw.FontWeight.bold,
          color: PdfColor.fromHex("#0B2D78"),
        ),
      ),
    );
  }

  pw.TableRow voipRow(List<String> data) {

    return pw.TableRow(
      decoration: pw.BoxDecoration(
        color: PdfColor.fromHex("#BFE8FF"),
      ),

      children: data.map((e) {

        return pw.Padding(
          padding: const pw.EdgeInsets.all(5),

          child: pw.Text(
            e,
            textAlign: pw.TextAlign.center,

            style: pw.TextStyle(
              fontSize: 9,
              color: PdfColor.fromHex("#0B2D78"),
            ),
          ),
        );
      }).toList(),
    );
  }
  void addImageSectionToPdf(
      pw.Document pdf,
      String title,
      List<InstallationImage> images,
      pw.ImageProvider watermarkImage,
      ) {

    if (images.isEmpty) return;

    pdf.addPage(

      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        margin: const pw.EdgeInsets.all(30),

        build: (context) {

          return [

            pw.Center(
              child: pw.Opacity(
                opacity: 0.08,

                child: pw.Image(
                  watermarkImage,
                  width: 300,
                ),
              ),
            ),

            pw.Container(
              height: 3,
              width: double.infinity,
              color: PdfColor.fromHex("#A7E3E7"),
            ),

            pw.SizedBox(height: 20),

            pageHeading(title),

            ...images.asMap().entries.map((entry) {

              final index = entry.key;
              final item = entry.value;

              final memoryImage =
              pw.MemoryImage(
                item.image.readAsBytesSync(),
              );

              return pw.Column(
                crossAxisAlignment:
                pw.CrossAxisAlignment.start,

                children: [

                  pw.SizedBox(height: 20),

                  pw.Text(
                    "${index + 1}. ${item.location.text}",

                    style: pw.TextStyle(
                      fontSize: 16,
                      fontWeight:
                      pw.FontWeight.bold,
                      color:
                      PdfColor.fromHex("#0B2D78"),
                    ),
                  ),

                  pw.SizedBox(height: 10),

                  pw.Container(
                    height: 300,
                    width: double.infinity,

                    decoration: pw.BoxDecoration(
                      border: pw.Border.all(),
                    ),

                    child: pw.Image(
                      memoryImage,
                      fit: pw.BoxFit.contain,
                    ),
                  ),
                ],
              );
            }).toList(),
          ];
        },
      ),
    );
  }
  Widget imageSection(
      String title,
      List<InstallationImage> images,
      ) {

    return Card(
      margin: const EdgeInsets.only(bottom: 20),

      child: Padding(
        padding: const EdgeInsets.all(12),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [

            /// TITLE + ADD BUTTON
            Row(
              mainAxisAlignment:
              MainAxisAlignment.spaceBetween,

              children: [

                Text(
                  title,

                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                ElevatedButton(
                  onPressed: () =>
                      pickSectionImage(images),

                  child: const Text("Add Image"),
                ),
              ],
            ),

            const SizedBox(height: 10),

            /// IMAGE LIST
            ...images.map((img) {

              return Card(
                child: Padding(
                  padding: const EdgeInsets.all(10),

                  child: Column(
                    children: [

                      /// IMAGE PREVIEW
                      Image.file(
                        img.image,
                        height: 180,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),

                      const SizedBox(height: 10),

                      /// LOCATION
                      TextField(
                        controller: img.location,

                        decoration: const InputDecoration(
                          labelText: "Location",
                          border: OutlineInputBorder(),
                        ),
                      ),

                      const SizedBox(height: 10),

                      /// REMOVE BUTTON
                      TextButton(
                        onPressed: () {
                          setState(() {
                            images.remove(img);
                          });
                        },

                        child: const Text(
                          "Remove Image",
                          style: TextStyle(
                            color: Colors.red,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }).toList(),
          ],
        ),
      ),
    );
  }
  Future<void> pickDate() async {

    final DateTime? picked =
    await showDatePicker(

      context: context,

      initialDate: DateTime.now(),

      firstDate: DateTime(2020),

      lastDate: DateTime(2100),
    );

    if (picked != null) {

      setState(() {

        installationDate.text =
        "${picked.day}/"
            "${picked.month}/"
            "${picked.year}";
      });
    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("VSAT Installation Report"),
      ),

        body: Stepper(

          currentStep: currentStep,

          onStepContinue: () {

            if (currentStep < 5) {

              setState(() {
                currentStep++;
              });

            }
          },

          onStepCancel: () {

            if (currentStep > 0) {

              setState(() {
                currentStep--;
              });

            }
          },

          onStepTapped: (step) {

            setState(() {
              currentStep = step;
            });
          },

          steps: [

            /// STEP 1
            Step(
              title: const Text("Basic Details"),
              isActive: currentStep >= 0,

              content: Column(
                children: [

                  input("Vessel Name", vessel),
                  input("IMO", imo),
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 6),

                    child: TextField(

                      controller: installationDate,

                      readOnly: true,

                      onTap: pickDate,

                      decoration: InputDecoration(

                        labelText: "Installation Date",

                        prefixIcon: const Icon(
                          Icons.calendar_month,
                        ),

                        border: OutlineInputBorder(
                          borderRadius:
                          BorderRadius.circular(12),
                        ),

                        filled: true,

                        fillColor: Colors.grey.shade100,
                      ),
                    ),
                  ),
                  input("Email ID", email),
                  input("VSAT Number", vsatNumber),
                  input("Sat C IMN", satImn),

                ],
              ),
            ),

            /// STEP 2
            Step(
              title: const Text("Hardware Details"),
              isActive: currentStep >= 1,

              content: Column(
                children: [

                  /// ANTENNA
                  const Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      "ANTENNA",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),

                  const SizedBox(height: 10),

                  DropdownButtonFormField<String>(
                    decoration: const InputDecoration(
                      labelText: "Antenna Make",
                      border: OutlineInputBorder(),
                    ),

                    items: const [

                      DropdownMenuItem(
                        value: "INTELLIAN",
                        child: Text("INTELLIAN"),
                      ),

                      DropdownMenuItem(
                        value: "COBHAM",
                        child: Text("COBHAM"),
                      ),

                      DropdownMenuItem(
                        value: "ORBIT",
                        child: Text("ORBIT"),
                      ),

                      DropdownMenuItem(
                        value: "SEATEL",
                        child: Text("SEATEL"),
                      ),
                    ],

                    onChanged: (value) {
                      antennaMake.text = value!;
                    },
                  ),

                  const SizedBox(height: 10),

                  DropdownButtonFormField<String>(
                    decoration: const InputDecoration(
                      labelText: "Antenna Model",
                      border: OutlineInputBorder(),
                    ),

                    items: const [

                      DropdownMenuItem(
                        value: "v60",
                        child: Text("v60"),
                      ),

                      DropdownMenuItem(
                        value: "v65",
                        child: Text("v65"),
                      ),

                      DropdownMenuItem(
                        value: "v85NX",
                        child: Text("v85NX"),
                      ),

                      DropdownMenuItem(
                        value: "GX100",
                        child: Text("GX100"),
                      ),
                    ],

                    onChanged: (value) {
                      antennaModel.text = value!;
                    },
                  ),

                  const SizedBox(height: 10),

                  input("Antenna Serial", antennaSerial),

                  const SizedBox(height: 30),

                  /// BUC
                  const Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      "BUC",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),

                  const SizedBox(height: 10),

                  DropdownButtonFormField<String>(
                    decoration: const InputDecoration(
                      labelText: "BUC Make",
                      border: OutlineInputBorder(),
                    ),

                    items: const [

                      DropdownMenuItem(
                        value: "JRC",
                        child: Text("JRC"),
                      ),

                      DropdownMenuItem(
                        value: "Advantech",
                        child: Text("Advantech"),
                      ),

                      DropdownMenuItem(
                        value: "NJRC",
                        child: Text("NJRC"),
                      ),

                      DropdownMenuItem(
                        value: "Comtech",
                        child: Text("Comtech"),
                      ),
                    ],

                    onChanged: (value) {
                      bucMake.text = value!;
                    },
                  ),

                  const SizedBox(height: 10),

                  DropdownButtonFormField<String>(
                    decoration: const InputDecoration(
                      labelText: "BUC Model",
                      border: OutlineInputBorder(),
                    ),

                    items: const [

                      DropdownMenuItem(
                        value: "NJT8376UN",
                        child: Text("NJT8376UN"),
                      ),

                      DropdownMenuItem(
                        value: "NJT5678",
                        child: Text("NJT5678"),
                      ),

                      DropdownMenuItem(
                        value: "XICOM",
                        child: Text("XICOM"),
                      ),
                    ],

                    onChanged: (value) {
                      bucModel.text = value!;
                    },
                  ),

                  const SizedBox(height: 10),

                  input("BUC Serial", bucSerial),

                  const SizedBox(height: 10),

                  DropdownButtonFormField<String>(
                    decoration: const InputDecoration(
                      labelText: "BUC Size",
                      border: OutlineInputBorder(),
                    ),

                    items: const [

                      DropdownMenuItem(
                        value: "4W",
                        child: Text("4W"),
                      ),

                      DropdownMenuItem(
                        value: "6W",
                        child: Text("6W"),
                      ),

                      DropdownMenuItem(
                        value: "8W",
                        child: Text("8W"),
                      ),

                      DropdownMenuItem(
                        value: "16W",
                        child: Text("16W"),
                      ),
                    ],

                    onChanged: (value) {
                      bucSize.text = value!;
                    },
                  ),

                  const SizedBox(height: 10),

                  DropdownButtonFormField<String>(
                    decoration: const InputDecoration(
                      labelText: "BUC LO",
                      border: OutlineInputBorder(),
                    ),

                    items: const [

                      DropdownMenuItem(
                        value: "12.8 GHz",
                        child: Text("12.8 GHz"),
                      ),

                      DropdownMenuItem(
                        value: "13.05 GHz",
                        child: Text("13.05 GHz"),
                      ),

                      DropdownMenuItem(
                        value: "14 GHz",
                        child: Text("14 GHz"),
                      ),
                    ],

                    onChanged: (value) {
                      bucLo.text = value!;
                    },
                  ),

                  const SizedBox(height: 30),

                  /// LNB
                  const Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      "LNB",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),

                  const SizedBox(height: 10),

                  DropdownButtonFormField<String>(
                    decoration: const InputDecoration(
                      labelText: "LNB Make",
                      border: OutlineInputBorder(),
                    ),

                    items: const [

                      DropdownMenuItem(
                        value: "Norsat",
                        child: Text("Norsat"),
                      ),

                      DropdownMenuItem(
                        value: "Global PLL",
                        child: Text("Global PLL"),
                      ),

                      DropdownMenuItem(
                        value: "NJRC",
                        child: Text("NJRC"),
                      ),

                      DropdownMenuItem(
                        value: "Intellian",
                        child: Text("Intellian"),
                      ),
                    ],

                    onChanged: (value) {
                      lnbMake.text = value!;
                    },
                  ),

                  const SizedBox(height: 10),

                  DropdownButtonFormField<String>(
                    decoration: const InputDecoration(
                      labelText: "LNB Model",
                      border: OutlineInputBorder(),
                    ),

                    items: const [

                      DropdownMenuItem(
                        value: "GlobalPLL",
                        child: Text("GlobalPLL"),
                      ),

                      DropdownMenuItem(
                        value: "3200 Series",
                        child: Text("3200 Series"),
                      ),

                      DropdownMenuItem(
                        value: "Gold Series",
                        child: Text("Gold Series"),
                      ),
                    ],

                    onChanged: (value) {
                      lnbModel.text = value!;
                    },
                  ),

                  const SizedBox(height: 10),

                  DropdownButtonFormField<String>(
                    decoration: const InputDecoration(
                      labelText: "LNB LO",
                      border: OutlineInputBorder(),
                    ),

                    items: const [

                      DropdownMenuItem(
                        value: "9.75 GHz",
                        child: Text("9.75 GHz"),
                      ),

                      DropdownMenuItem(
                        value: "10.6 GHz",
                        child: Text("10.6 GHz"),
                      ),

                      DropdownMenuItem(
                        value: "11.3 GHz",
                        child: Text("11.3 GHz"),
                      ),

                      DropdownMenuItem(
                        value: "11.6 GHz",
                        child: Text("11.6 GHz"),
                      ),
                    ],

                    onChanged: (value) {
                      lnbLo.text = value!;
                    },
                  ),

                  const SizedBox(height: 30),

                  /// MODEM
                  const Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      "MODEM",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),

                  const SizedBox(height: 10),

                  DropdownButtonFormField<String>(
                    decoration: const InputDecoration(
                      labelText: "Modem Make",
                      border: OutlineInputBorder(),
                    ),

                    items: const [

                      DropdownMenuItem(
                        value: "iDirect",
                        child: Text("iDirect"),
                      ),

                      DropdownMenuItem(
                        value: "Comtech",
                        child: Text("Comtech"),
                      ),

                      DropdownMenuItem(
                        value: "Hughes",
                        child: Text("Hughes"),
                      ),

                      DropdownMenuItem(
                        value: "Gilat",
                        child: Text("Gilat"),
                      ),
                    ],

                    onChanged: (value) {
                      modemMake.text = value!;
                    },
                  ),

                  const SizedBox(height: 10),

                  DropdownButtonFormField<String>(
                    decoration: const InputDecoration(
                      labelText: "Modem Model",
                      border: OutlineInputBorder(),
                    ),

                    items: const [

                      DropdownMenuItem(
                        value: "X7",
                        child: Text("X7"),
                      ),

                      DropdownMenuItem(
                        value: "X5",
                        child: Text("X5"),
                      ),

                      DropdownMenuItem(
                        value: "Evolution",
                        child: Text("Evolution"),
                      ),

                      DropdownMenuItem(
                        value: "HT2000",
                        child: Text("HT2000"),
                      ),

                      DropdownMenuItem(
                        value: "IQ200",
                        child: Text("IQ200"),
                      ),
                    ],

                    onChanged: (value) {
                      modemModel.text = value!;
                    },
                  ),

                  const SizedBox(height: 10),

                  input("Modem Serial", modemSerial),

                ],
              ),
            ),

            /// STEP 3
            Step(
              title: const Text("Configuration"),
              isActive: currentStep >= 2,

              content: Column(
                children: [

                  input("Modem IP", modemIp),
                  input("ACU IP", acuIp),
                  input("Firewall IP", firewallIp),

                  const SizedBox(height: 20),

                  input("ABS Port", absPort),
                  input("Gyro Feed", gyroFeed),
                  input("Bow Offset", bowOffset),
                  input("AZ", az),
                  input("EL", el),

                  const SizedBox(height: 20),

                  input("ETH1", eth1),
                  input("ETH2", eth2),
                  input("ETH3", eth3),
                  input("ETH4", eth4),
                  input("ETH5", eth5),

                ],
              ),
            ),

            /// STEP 4
            Step(
              title: const Text("VAS Services"),
              isActive: currentStep >= 3,

              content: Column(
                children: [

                  DropdownButtonFormField<String>(
                    decoration: const InputDecoration(
                      labelText: "Access Points",
                      border: OutlineInputBorder(),
                    ),

                    items: const [

                      DropdownMenuItem(
                        value: "1",
                        child: Text("1"),
                      ),

                      DropdownMenuItem(
                        value: "2",
                        child: Text("2"),
                      ),

                      DropdownMenuItem(
                        value: "3",
                        child: Text("3"),
                      ),

                      DropdownMenuItem(
                        value: "4",
                        child: Text("4"),
                      ),
                    ],

                    onChanged: (value) {
                      accessPoints.text = value!;
                    },
                  ),

                  const SizedBox(height: 10),

                  DropdownButtonFormField<String>(
                    decoration: const InputDecoration(
                      labelText: "VoIP Phones",
                      border: OutlineInputBorder(),
                    ),

                    items: const [

                      DropdownMenuItem(
                        value: "1",
                        child: Text("1"),
                      ),

                      DropdownMenuItem(
                        value: "2",
                        child: Text("2"),
                      ),

                      DropdownMenuItem(
                        value: "3",
                        child: Text("3"),
                      ),
                    ],

                    onChanged: (value) {
                      voipPhones.text = value!;
                    },
                  ),

                  const SizedBox(height: 10),

                  DropdownButtonFormField<String>(
                    decoration: const InputDecoration(
                      labelText: "PoE Lan Switch",
                      border: OutlineInputBorder(),
                    ),

                    items: const [

                      DropdownMenuItem(
                        value: "Installed",
                        child: Text("Installed"),
                      ),

                      DropdownMenuItem(
                        value: "Not Installed",
                        child: Text("Not Installed"),
                      ),
                    ],

                    onChanged: (value) {
                      poeSwitch.text = value!;
                    },
                  ),

                  const SizedBox(height: 10),

                  DropdownButtonFormField<String>(
                    decoration: const InputDecoration(
                      labelText: "LAN Switch",
                      border: OutlineInputBorder(),
                    ),

                    items: const [

                      DropdownMenuItem(
                        value: "Installed",
                        child: Text("Installed"),
                      ),

                      DropdownMenuItem(
                        value: "Not Installed",
                        child: Text("Not Installed"),
                      ),
                    ],

                    onChanged: (value) {
                      lanSwitch.text = value!;
                    },
                  ),

                  const SizedBox(height: 10),

                  input("PBX", pbx),

                  const SizedBox(height: 10),

                  input("DID", did),

                  const SizedBox(height: 10),

                  DropdownButtonFormField<String>(
                    decoration: const InputDecoration(
                      labelText: "Country",
                      border: OutlineInputBorder(),
                    ),

                    items: const [

                      DropdownMenuItem(
                        value: "UK",
                        child: Text("UK"),
                      ),

                      DropdownMenuItem(
                        value: "India",
                        child: Text("India"),
                      ),

                      DropdownMenuItem(
                        value: "USA",
                        child: Text("USA"),
                      ),

                      DropdownMenuItem(
                        value: "Singapore",
                        child: Text("Singapore"),
                      ),
                    ],

                    onChanged: (value) {
                      country.text = value!;
                    },
                  ),

                  const SizedBox(height: 10),

                  DropdownButtonFormField<String>(
                    decoration: const InputDecoration(
                      labelText: "GTMailPlus",
                      border: OutlineInputBorder(),
                    ),

                    items: const [

                      DropdownMenuItem(
                        value: "Active",
                        child: Text("Active"),
                      ),

                      DropdownMenuItem(
                        value: "Inactive",
                        child: Text("Inactive"),
                      ),

                      DropdownMenuItem(
                        value: "N/A",
                        child: Text("N/A"),
                      ),
                    ],

                    onChanged: (value) {
                      gtMail.text = value!;
                    },
                  ),

                ],
              ),
            ),

            /// STEP 5
            Step(
              title: const Text("Email & VOIP"),
              isActive: currentStep >= 4,

              content: Column(
                children: [

                  input("Email Username", emailUser),
                  input("Email Password", emailPassword),

                  const SizedBox(height: 20),

                  ExpansionTile(

                    title: const Text(
                      "VOIP Phone 1",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    children: [

                      DropdownButtonFormField<String>(

                        decoration: const InputDecoration(
                          labelText: "Phone Location 1",
                          border: OutlineInputBorder(),
                        ),

                        items: const [

                          DropdownMenuItem(
                            value: "Bridge",
                            child: Text("Bridge"),
                          ),

                          DropdownMenuItem(
                            value: "Captain Cabin",
                            child: Text("Captain Cabin"),
                          ),

                          DropdownMenuItem(
                            value: "Engine Control Room",
                            child: Text("Engine Control Room"),
                          ),

                          DropdownMenuItem(
                            value: "CCR",
                            child: Text("CCR"),
                          ),

                          DropdownMenuItem(
                            value: "Office",
                            child: Text("Office"),
                          ),
                        ],

                        onChanged: (value) {

                          phoneLocation1.text = value!;

                        },
                      ),
                      input("Phone IP 1", phoneIp1),
                      input("UK DID 1", ukDid1),
                      input("SIP Username 1", sipUser1),
                      input("SIP Password 1", sipPass1),

                    ],
                  ),

                  const SizedBox(height: 10),

                  ExpansionTile(

                    title: const Text(
                      "VOIP Phone 2",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    children: [

                      DropdownButtonFormField<String>(

                        decoration: const InputDecoration(
                          labelText: "Phone Location 2",
                          border: OutlineInputBorder(),
                        ),

                        items: const [

                          DropdownMenuItem(
                            value: "Bridge",
                            child: Text("Bridge"),
                          ),

                          DropdownMenuItem(
                            value: "Captain Cabin",
                            child: Text("Captain Cabin"),
                          ),

                          DropdownMenuItem(
                            value: "Engine Control Room",
                            child: Text("Engine Control Room"),
                          ),

                          DropdownMenuItem(
                            value: "CCR",
                            child: Text("CCR"),
                          ),

                          DropdownMenuItem(
                            value: "Office",
                            child: Text("Office"),
                          ),
                        ],

                        onChanged: (value) {

                          phoneLocation2.text = value!;

                        },
                      ),
                      input("Phone IP 2", phoneIp2),
                      input("UK DID 2", ukDid2),
                      input("SIP Username 2", sipUser2),
                      input("SIP Password 2", sipPass2),

                    ],
                  ),

                ],
              ),
            ),

            /// STEP 6
            Step(
              title: const Text("Images & PDF"),
              isActive: currentStep >= 5,

              content: Column(
                children: [

                  imageSection(
                    "1. V-SAT",
                    vsatImages,
                  ),

                  imageSection(
                    "2. Rack",
                    rackImages,
                  ),

                  imageSection(
                    "3. Firewall",
                    firewallImages,
                  ),

                  imageSection(
                    "4. Access Point",
                    accessPointImages,
                  ),

                  imageSection(
                    "5. VoIP",
                    voipImages,
                  ),

                  const SizedBox(height: 20),

                  SizedBox(
                    width: double.infinity,

                    height: 50,

                    child: ElevatedButton.icon(

                      onPressed: generatePDF,

                      icon: const Icon(Icons.picture_as_pdf),

                      label: const Text(
                        "Generate PDF",
                        style: TextStyle(fontSize: 16),
                      ),
                    ),
                  )

                ],
              ),
            ),
          ],
        )
    );
  }
}




