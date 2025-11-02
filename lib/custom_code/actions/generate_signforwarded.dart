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

import 'package:syncfusion_flutter_pdf/pdf.dart' as sf_pdf;
import 'package:http/http.dart' as http;
import 'dart:typed_data';
import 'package:firebase_storage/firebase_storage.dart'; // Firebase Storage import
import 'dart:ui' as ui; // For image handling

Future<String> generateSignforwarded(String billUrl) async {
  // Generate a random code for the watermark
  String code = generateRandomCode();
  String signatureDate = DateTime.now().toString();

  // Fetch PDF from the URL
  final response = await http.get(Uri.parse(billUrl));
  if (response.statusCode == 200) {
    final Uint8List pdfBytes = response.bodyBytes;

    // Load the existing PDF document using syncfusion_flutter_pdf
    final sf_pdf.PdfDocument document =
        sf_pdf.PdfDocument(inputBytes: pdfBytes);

    // // Download the green tick image
    // final tickResponse = await http.get(Uri.parse(
    //     'https://firebasestorage.googleapis.com/v0/b/dipr-6b4e7.appspot.com/o/Green-Tick-Vector-PNG-Pic.png?alt=media&token=958ef790-10bb-474a-bd6b-46fdfdfc4aa4'));
    // Uint8List tickImageBytes;
    // if (tickResponse.statusCode == 200) {
    //   tickImageBytes = tickResponse.bodyBytes;
    // } else {
    //   throw Exception('Failed to load tick image');
    // }

    // Create tick image object for reuse
    // final sf_pdf.PdfBitmap tickImage = sf_pdf.PdfBitmap(tickImageBytes);

    // Loop through all pages and add the watermark
    for (int i = 0; i < document.pages.count; i++) {
      final sf_pdf.PdfPage page = document.pages[i];
      final sf_pdf.PdfGraphics graphics = page.graphics;

      // Create a left-aligned format for the watermark
      // final sf_pdf.PdfStringFormat centerAlignFormat = sf_pdf.PdfStringFormat(
      //   alignment: sf_pdf.PdfTextAlignment.center,
      //   lineAlignment: sf_pdf.PdfVerticalAlignment.middle,
      // );

      // final sf_pdf.PdfSolidBrush blueBrushNew =
      //     sf_pdf.PdfSolidBrush(sf_pdf.PdfColor(0, 0, 255));
      // graphics.drawString(
      //   'Certified that the advertisement was carried as per the Specification \nand rate of DIPR/Restricted to',
      //   sf_pdf.PdfStandardFont(sf_pdf.PdfFontFamily.helvetica, 8),
      //   brush: blueBrushNew,
      //   bounds: Rect.fromLTWH(
      //       50, page.size.height - 100, 600, 40), // Adjusted to align lower
      // );
      // Add tick image to bottom-left corner
      // graphics.drawImage(
      //     tickImage, Rect.fromLTWH(20, page.size.height - 70, 20, 20));

      // Adjusted position of signature text to align slightly lower
      // graphics.drawString(
      //   'Digitally signed by Deputy Director',
      //   sf_pdf.PdfStandardFont(sf_pdf.PdfFontFamily.helvetica, 12,
      //       style: sf_pdf.PdfFontStyle.bold),
      //   brush: sf_pdf.PdfBrushes.black,
      //   bounds: Rect.fromLTWH(
      //       50, page.size.height - 70, 400, 40), // Adjusted to align lower
      // );

      // final sf_pdf.PdfSolidBrush blueBrush =
      //     sf_pdf.PdfSolidBrush(sf_pdf.PdfColor(0, 0, 255));
      // // Adjust the "For Director" text to keep the alignment
      // graphics.drawString(
      //   'For Director\nInformation and Public Relations,\nGovt. of Arunachal Pradesh, Naharlagun (A.P)',
      //   sf_pdf.PdfStandardFont(sf_pdf.PdfFontFamily.helvetica, 12),
      //   brush: blueBrush,
      //   bounds: Rect.fromLTWH(-30, page.size.height - 55, 400, 60),
      //   format: centerAlignFormat,
      // );
      graphics.drawString(
        'Forwarded Bill',
        sf_pdf.PdfStandardFont(sf_pdf.PdfFontFamily.helvetica, 12,
            style: sf_pdf.PdfFontStyle.bold),
        brush: sf_pdf.PdfBrushes.black,
        bounds: Rect.fromLTWH(page.size.width - 180, 10, 150,
            30), // Positioning it at the top-right corner
      );
    }

    // Save the modified PDF
    final List<int> bytes = await document.save();

    // Convert the List<int> to Uint8List
    final Uint8List updatedPdfBytes = Uint8List.fromList(bytes);

    // Upload the updated PDF to Firebase Storage
    final storageRef = FirebaseStorage.instance
        .ref()
        .child('updated_pdfs/${DateTime.now().millisecondsSinceEpoch}.pdf');
    final uploadTask = await storageRef.putData(updatedPdfBytes);

    // Get the download URL of the uploaded PDF
    final downloadUrl = await storageRef.getDownloadURL();

    // Return the download URL of the updated PDF
    return downloadUrl;
  } else {
    throw Exception('Failed to load PDF');
  }
}

String generateRandomCode() {
  final random = DateTime.now().millisecondsSinceEpoch.toString();
  return random;
}
// Set your action name, define your arguments and return parameter,
// and then add the boilerplate code using the green button on the right!
