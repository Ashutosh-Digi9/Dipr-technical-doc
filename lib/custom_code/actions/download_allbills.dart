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

import 'dart:io';
import 'dart:typed_data';
import 'package:path_provider/path_provider.dart';
import 'package:http/http.dart' as http;
import 'package:syncfusion_flutter_pdf/pdf.dart';

Future<String> downloadAllbills(List<String> listOfbills) async {
  try {
    // Create an empty PDF document to store the merged pages
    PdfDocument mergedDocument = PdfDocument();
    PdfSection section = mergedDocument.sections!.add();

    for (String url in listOfbills) {
      // Download each PDF from the given URL
      final response = await http.get(Uri.parse(url));
      if (response.statusCode == 200) {
        final Uint8List pdfBytes = response.bodyBytes;

        // Load the downloaded PDF
        PdfDocument document = PdfDocument(inputBytes: pdfBytes);

        // Copy pages from the downloaded PDF to the merged document
        for (int i = 0; i < document.pages.count; i++) {
          PdfPage importedPage = document.pages[i];
          section.pages
              .add()
              .graphics
              .drawPdfTemplate(importedPage.createTemplate(), Offset.zero);
        }

        // Dispose of the document after merging
        document.dispose();
      }
    }

    // Save the merged document as bytes
    List<int> bytes = mergedDocument.saveSync();

    // Get the temporary directory to store the merged PDF file
    final tempDir = await getTemporaryDirectory();
    final mergedPdfPath = '${tempDir.path}/merged_bills.pdf';

    // Write the merged PDF to a file
    final file = File(mergedPdfPath);
    await file.writeAsBytes(bytes);

    // Dispose of the final document
    mergedDocument.dispose();

    return mergedPdfPath;
  } catch (e) {
    print('Error merging PDFs: $e');
    return '';
  }
}
