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

import 'package:firebase_storage/firebase_storage.dart';

import 'package:flutter_cache_manager/file.dart';

import 'package:path_provider/path_provider.dart';
import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import 'package:intl/intl.dart';
import 'package:flutter/services.dart' show rootBundle; // Import to load assets

String convertNumberToWords(int number) {
  const ones = [
    '',
    'One',
    'Two',
    'Three',
    'Four',
    'Five',
    'Six',
    'Seven',
    'Eight',
    'Nine',
    'Ten',
    'Eleven',
    'Twelve',
    'Thirteen',
    'Fourteen',
    'Fifteen',
    'Sixteen',
    'Seventeen',
    'Eighteen',
    'Nineteen'
  ];
  const tens = [
    '',
    '',
    'Twenty',
    'Thirty',
    'Forty',
    'Fifty',
    'Sixty',
    'Seventy',
    'Eighty',
    'Ninety'
  ];
  const thousands = ['', 'Thousand', 'Lakh', 'Crore'];

  if (number == 0) {
    return 'Zero';
  }

  String result = '';
  int place = 0;

  while (number > 0) {
    if (number % 1000 != 0) {
      result = '${convertHundreds(number % 1000)} ${thousands[place]} $result';
    }
    number ~/= 1000;
    place++;
  }

  return result.trim();
}

String convertHundreds(int number) {
  const ones = [
    '',
    'One',
    'Two',
    'Three',
    'Four',
    'Five',
    'Six',
    'Seven',
    'Eight',
    'Nine',
    'Ten',
    'Eleven',
    'Twelve',
    'Thirteen',
    'Fourteen',
    'Fifteen',
    'Sixteen',
    'Seventeen',
    'Eighteen',
    'Nineteen'
  ];
  const tens = [
    '',
    '',
    'Twenty',
    'Thirty',
    'Forty',
    'Fifty',
    'Sixty',
    'Seventy',
    'Eighty',
    'Ninety'
  ];

  String result = '';

  if (number >= 100) {
    result += '${ones[number ~/ 100]} Hundred ';
    number %= 100;
  }
  if (number >= 20) {
    result += '${tens[number ~/ 10]} ';
    number %= 10;
  }
  if (number > 0) {
    result += ones[number];
  }

  return result.trim();
}

Future<String> generatePdfNotesheet(
  List<ListofapprovedStruct> values,
  String vendorname,
  DocumentReference approvedRef,
) async {
  final pdf = pw.Document();

  // Load the custom font
  final fontData = await rootBundle.load('fonts/Roboto-Regular.ttf');
  final customFont = pw.Font.ttf(fontData);

  // Get the current date in the desired format
  final currentDate = DateFormat('dd-MM-yyyy').format(DateTime.now());

  // / Fetch feedback fields and total amount from the approvedRef document safely with null checks
  final approvedSnapshot = await approvedRef.get();
  final data = approvedSnapshot.data() as Map<String, dynamic>?;

  // Ensure 'data' is not null and safely access fields
  final feedbackAssistant =
      (data != null && data.containsKey('assitantFeedback'))
          ? data['assitantFeedback']
          : '';
  final notesheetNo = (data != null && data.containsKey('notesheetString'))
      ? data['notesheetString']
      : '';
  final feedbackDeputy = (data != null && data.containsKey('FeedbackDeputy'))
      ? data['FeedbackDeputy']
      : '';
  final feedbackDirector =
      (data != null && data.containsKey('feedbackDirector'))
          ? data['feedbackDirector']
          : '';
  final feedbackFao = (data != null && data.containsKey('feedbackFao'))
      ? data['feedbackFao']
      : '';
  final feedbackUnderSecretary =
      (data != null && data.containsKey('feedbackUnderSecretary'))
          ? data['feedbackUnderSecretary']
          : '';
  final feedbackSc = (data != null && data.containsKey('feedbacksc'))
      ? data['feedbacksc']
      : '';
  final totalAmount = (data != null && data.containsKey('TotalAmount'))
      ? data['TotalAmount'].toString()
      : '0';

  // Initialize the serial number counter
  int serialNumber = 1;

  // List to store table rows after fetching data asynchronously
  List<pw.TableRow> tableRows = [
    // Table Header
    pw.TableRow(
      decoration: pw.BoxDecoration(color: PdfColors.grey300),
      children: [
        pw.Padding(
          padding: pw.EdgeInsets.all(4),
          child: pw.Text('Sl No.',
              style: pw.TextStyle(
                  fontSize: 12,
                  font: customFont,
                  fontWeight: pw.FontWeight.bold)),
        ),
        pw.Padding(
          padding: pw.EdgeInsets.all(4),
          child: pw.Text('Bill No',
              style: pw.TextStyle(
                  fontSize: 12,
                  font: customFont,
                  fontWeight: pw.FontWeight.bold)),
        ),
        pw.Padding(
          padding: pw.EdgeInsets.all(4),
          child: pw.Text('Date',
              style: pw.TextStyle(
                  fontSize: 12,
                  font: customFont,
                  fontWeight: pw.FontWeight.bold)),
        ),
        pw.Padding(
          padding: pw.EdgeInsets.all(4),
          child: pw.Text('Total Amount',
              style: pw.TextStyle(
                  fontSize: 12,
                  font: customFont,
                  fontWeight: pw.FontWeight.bold)),
        ),
      ],
    ),
  ];

  // Fetch 'billno' for each entry asynchronously
  for (final value in values) {
    // Get the 'invoice request' reference from the ListofapprovedStruct
    final invoiceRequestRef = value.invoiceref;

    // Query the 'billno' from the invoice request document
    String billNo = '';
    if (invoiceRequestRef != null) {
      final invoiceSnapshot = await invoiceRequestRef.get();
      final invoiceData = invoiceSnapshot.data() as Map<String, dynamic>?;
      if (invoiceData != null && invoiceData.containsKey('billno')) {
        billNo = invoiceData['billno'] ?? '';
      }
    }

    // Add a row for the current entry to the table
    tableRows.add(
      pw.TableRow(
        children: [
          pw.Padding(
            padding: pw.EdgeInsets.all(4),
            child: pw.Text((serialNumber++).toString(),
                style: pw.TextStyle(fontSize: 10, font: customFont)),
          ),
          pw.Padding(
            padding: pw.EdgeInsets.all(4),
            child: pw.Text(billNo,
                style: pw.TextStyle(fontSize: 10, font: customFont)),
          ),
          pw.Padding(
            padding: pw.EdgeInsets.all(4),
            child: pw.Text(
              value.date != null
                  ? DateFormat('dd/MM/yyyy').format(value.date!)
                  : '',
              style: pw.TextStyle(fontSize: 10, font: customFont),
            ),
          ),
          pw.Padding(
            padding: pw.EdgeInsets.all(4),
            child: pw.Text(value.amount != null ? value.amount.toString() : '',
                style: pw.TextStyle(fontSize: 10, font: customFont)),
          ),
        ],
      ),
    );
  }

  // Add Total Amount Row
  tableRows.add(
    pw.TableRow(
      children: [
        pw.Padding(
          padding: pw.EdgeInsets.all(4),
          child:
              pw.Text('', style: pw.TextStyle(fontSize: 10, font: customFont)),
        ),
        pw.Padding(
          padding: pw.EdgeInsets.all(4),
          child:
              pw.Text('', style: pw.TextStyle(fontSize: 10, font: customFont)),
        ),
        pw.Padding(
          padding: pw.EdgeInsets.all(4),
          child: pw.Text('Total Amount:',
              style: pw.TextStyle(
                  fontSize: 12,
                  font: customFont,
                  fontWeight: pw.FontWeight.bold)),
        ),
        pw.Padding(
          padding: pw.EdgeInsets.all(4),
          child: pw.Text(totalAmount,
              style: pw.TextStyle(
                  fontSize: 12,
                  font: customFont,
                  fontWeight: pw.FontWeight.bold)),
        ),
      ],
    ),
  );
  String amountInWords = convertNumberToWords(int.parse(totalAmount));
  // Add a page to the PDF document
  pdf.addPage(
    pw.MultiPage(
      pageFormat: PdfPageFormat.a4,
      build: (pw.Context context) {
        List<pw.Widget> content = [];

        // Centered Header Content
        content.add(
          pw.Column(
            crossAxisAlignment:
                pw.CrossAxisAlignment.center, // Center align content
            mainAxisAlignment: pw.MainAxisAlignment
                .center, // Center align vertically within the column
            children: [
              pw.Text(
                'Notesheet Details',
                style: pw.TextStyle(
                  fontSize: 24,
                  fontWeight: pw.FontWeight.bold,
                  font: customFont,
                ),
                textAlign: pw.TextAlign.center,
              ),
              pw.SizedBox(height: 8),
              pw.Text(
                'Notesheet No : $notesheetNo',
                style: pw.TextStyle(font: customFont),
                textAlign: pw.TextAlign.center,
              ),
              pw.SizedBox(height: 8),
              pw.Text(
                'Sub:- Advertisements bills for the : $vendorname',
                style: pw.TextStyle(font: customFont),
                textAlign: pw.TextAlign.center,
              ),
              pw.Text(
                'w.e.f.  $currentDate',
                style: pw.TextStyle(font: customFont),
                textAlign: pw.TextAlign.center,
              ),
              pw.SizedBox(height: 16),
            ],
          ),
        );

        // Add table to content
        content.add(
          pw.Table(
            border: pw.TableBorder.all(color: PdfColors.grey, width: 0.5),
            columnWidths: {
              0: pw.FixedColumnWidth(40), // Sl No column width
              1: pw.FlexColumnWidth(), // Bill No column
              2: pw.FlexColumnWidth(), // Date column
              3: pw.FlexColumnWidth(), // Total Amount column
            },
            children: tableRows,
          ),
        );

        // Add feedback entries to the last page
        // Feedback Section
        // Add feedback entries to the last page
        content.add(pw.SizedBox(height: 16));
        content.add(pw.Text(
          'Amount in Words: $amountInWords',
          style: pw.TextStyle(
              fontSize: 14, fontWeight: pw.FontWeight.bold, font: customFont),
        ));
        content.addAll([
          pw.SizedBox(height: 16),
          pw.Text(
            'Remarks',
            style: pw.TextStyle(
              fontSize: 20,
              fontWeight: pw.FontWeight.bold,
              font: customFont,
            ),
          ),
          pw.SizedBox(height: 8),
          if (feedbackAssistant.isNotEmpty) ...[
            pw.Text(
              'Assistant:',
              style: pw.TextStyle(
                font: customFont,
                fontSize: 14,
                fontWeight: pw.FontWeight.bold,
              ),
            ),
            pw.Text(
              feedbackAssistant,
              style: pw.TextStyle(
                font: customFont,
                fontSize: 12,
              ),
            ),
            pw.SizedBox(height: 8),
          ],
          if (feedbackDeputy.isNotEmpty) ...[
            pw.Text(
              'Deputy:',
              style: pw.TextStyle(
                font: customFont,
                fontSize: 14,
                fontWeight: pw.FontWeight.bold,
              ),
            ),
            pw.Text(
              feedbackDeputy,
              style: pw.TextStyle(
                font: customFont,
                fontSize: 12,
              ),
            ),
            pw.SizedBox(height: 8),
          ],
          if (feedbackFao.isNotEmpty) ...[
            pw.Text(
              'Director:',
              style: pw.TextStyle(
                font: customFont,
                fontSize: 14,
                fontWeight: pw.FontWeight.bold,
              ),
            ),
            pw.Text(
              feedbackFao,
              style: pw.TextStyle(
                font: customFont,
                fontSize: 12,
              ),
            ),
            pw.SizedBox(height: 8),
          ],
          if (feedbackDirector.isNotEmpty) ...[
            pw.Text(
              'FAO:',
              style: pw.TextStyle(
                font: customFont,
                fontSize: 14,
                fontWeight: pw.FontWeight.bold,
              ),
            ),
            pw.Text(
              feedbackDirector,
              style: pw.TextStyle(
                font: customFont,
                fontSize: 12,
              ),
            ),
            pw.SizedBox(height: 8),
          ],
          if (feedbackUnderSecretary.isNotEmpty) ...[
            pw.Text(
              'Under Secretary:',
              style: pw.TextStyle(
                font: customFont,
                fontSize: 14,
                fontWeight: pw.FontWeight.bold,
              ),
            ),
            pw.Text(
              feedbackUnderSecretary,
              style: pw.TextStyle(
                font: customFont,
                fontSize: 12,
              ),
            ),
            pw.SizedBox(height: 8),
          ],
          if (feedbackSc.isNotEmpty) ...[
            pw.Text(
              'SC:',
              style: pw.TextStyle(
                font: customFont,
                fontSize: 14,
                fontWeight: pw.FontWeight.bold,
              ),
            ),
            pw.Text(
              feedbackSc,
              style: pw.TextStyle(
                font: customFont,
                fontSize: 12,
              ),
            ),
            pw.SizedBox(height: 8),
          ],
        ]);
        return content;
      },
    ),
  );

  // Save PDF to file or print it directly
  // Save the PDF file to Firebase Storage
  final storageRef = FirebaseStorage.instance.ref();
  final pdfData = await pdf.save();
  final fileName = 'notesheet_${DateTime.now().millisecondsSinceEpoch}.pdf';
  final fileRef = storageRef.child('notesheets/$fileName');
  await fileRef.putData(pdfData);

  // Get the public URL for the uploaded file
  final fileUrl = await fileRef.getDownloadURL();
  return fileUrl;
}
