// Automatic FlutterFlow imports
import '/backend/backend.dart';
import '/backend/schema/structs/index.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart';
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import 'package:intl/intl.dart';
import 'package:http/http.dart' as http;

// Function to build the signature section with a network image
// Main function to generate the release order PDF
// Main function to generate the release order PDF
Future generateReleaseOrderPDf(
  DocumentReference values,
  String roNumber,
) async {
  final pdf = pw.Document();
  final today = DateFormat('d MMMM yyyy').format(DateTime.now());

  // Fetch advertisement record data
  final recordSnapshot = await values.get();
  final record = recordSnapshot.data() as Map<String, dynamic>;

  // Fetch the image
  final response = await http.get(Uri.parse(
      'https://firebasestorage.googleapis.com/v0/b/dipr-6b4e7.appspot.com/o/images.png?alt=media&token=f7ea9797-9b72-4895-9422-8ce7131d5837'));
  final image =
      response.statusCode == 200 ? pw.MemoryImage(response.bodyBytes) : null;

  // Build the PDF with the signature section

  pdf.addPage(pw.Page(
    pageFormat: PdfPageFormat.a4,
    build: (pw.Context context) {
      return pw.Padding(
        padding: const pw.EdgeInsets.all(20),
        child: pw.Column(
          crossAxisAlignment: pw.CrossAxisAlignment.start,
          children: [
            if (image != null)
              pw.Center(
                child: pw.Image(image, width: 200, height: 200),
              ),
            pw.Align(
              alignment: pw.Alignment.topRight,
              child: pw.Text('Date: $today',
                  style: pw.TextStyle(
                    fontSize: 20,
                  )),
            ),
            pw.SizedBox(height: 10),
            pw.Align(
              alignment: pw.Alignment.center,
              child: pw.Text('Release Order',
                  style: pw.TextStyle(
                      fontSize: 22, fontWeight: pw.FontWeight.bold)),
            ),
            pw.Text(roNumber, style: pw.TextStyle(fontSize: 12)),
            pw.SizedBox(height: 10),
            pw.Divider(),
            pw.SizedBox(height: 20),
            buildKeyValue('Advertisement Number:', record['AdvertisementId']),
            buildKeyValue('Department:', record['Department_name']),
            buildKeyValue(
                'Type of Advertisement:', record['TypeOfAdvertisement']),
            buildKeyValue('Type of Newspaper:', 'Local Newspaper'),
            buildKeyValue(
                'Application Date:',
                record['DateOfApplication'] != null
                    ? DateFormat('d MMMM yyyy').format(
                        (record['DateOfApplication'] as Timestamp).toDate())
                    : ''),
            // Updated logic for 'Date of Publication'
            buildKeyValue(
              'Date of Publication:',
              record['publicationdateList'] != null &&
                      (record['publicationdateList'] as List).isNotEmpty
                  ? (record['publicationdateList'].length == 1
                      ? DateFormat('d MMMM yyyy').format(
                          (record['publicationdateList'].first as Timestamp)
                              .toDate())
                      : '${DateFormat('d MMMM yyyy').format((record['publicationdateList'].first as Timestamp).toDate())} - ${DateFormat('d MMMM yyyy').format((record['publicationdateList'].last as Timestamp).toDate())}')
                  : (record['DateOfPublishing'] != null
                      ? DateFormat('d MMMM yyyy').format(
                          (record['DateOfPublishing'] as Timestamp).toDate())
                      : ''),
            ),
            buildKeyValue('Bill Addressed to:', record['AddressTo']),
            buildKeyValue('Billing Address:', record['Bill_to']),
            buildKeyValue('Subject:', record['Subject']),
            buildKeyValue('Type face and size:', record['type_face_size']),
            buildKeyValue('Insertion:', record['Insertion']),
            buildKeyValue('Edition:', record['Edition']),
            pw.SizedBox(height: 10),
            pw.Divider(),
            pw.SizedBox(height: 10),
            pw.Text(
              'Information and Public Relations,',
              style: pw.TextStyle(
                fontSize: 12,
                color: PdfColors.black,
              ),
            ),
            pw.Text(
              'Govt. of Arunachal Pradesh, Naharlagun (A.P)',
              style: pw.TextStyle(
                fontSize: 12,
                color: PdfColors.black,
              ),
            ),
          ],
        ),
      );
    },
  ));

  // Generate the PDF
  await Printing.layoutPdf(
      onLayout: (PdfPageFormat format) async => pdf.save());
}

// Function to build key-value pairs in the document
pw.Widget buildKeyValue(String key, String? value) {
  return pw.Padding(
    padding: const pw.EdgeInsets.symmetric(vertical: 4),
    child: pw.Row(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Expanded(
          child: pw.Text(key,
              style:
                  pw.TextStyle(fontSize: 12, fontWeight: pw.FontWeight.bold)),
        ),
        pw.SizedBox(width: 10),
        pw.Expanded(
          child: pw.Text(value ?? '',
              textAlign: pw.TextAlign.right, style: pw.TextStyle(fontSize: 12)),
        ),
      ],
    ),
  );
}
