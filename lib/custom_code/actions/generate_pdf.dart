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

import 'index.dart'; // Imports other custom actions

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import 'package:intl/intl.dart';

Future generatePdf(
  List<AdvertisementRecord> values,
  List<NewspaperJobAllocationRecord> newspaperjob,
) async {
  final pdf = pw.Document();
  final today = DateFormat('yyyy-MM-dd').format(DateTime.now());

  // Fetch user names mapped to their references
  Future<Map<String, String>> fetchUserNamesWithRefs(
      List<DocumentReference> refs) async {
    Map<String, String> userMap = {};
    await Future.wait(refs.map((ref) async {
      final doc = await ref.get();
      final data = doc.data() as Map<String, dynamic>;
      userMap[ref.path] = data['display_name'] as String;
    }));
    return userMap;
  }

  // Fetch RO Numbers strictly mapped to newspaper user references with adRef filtering
  Future<Map<String, String>> fetchRoNumbersWithRefs(
      List<DocumentReference> approvedRefs, String advertisementId) async {
    Map<String, String> roNumberMap = {};
    for (var job in newspaperjob) {
      if (job.newspaperrefuserref != null && job.adref != null) {
        final newspaperPath = job.newspaperrefuserref!.path;
        final adPath = job.adref!.path;

        // Ensure the advertisement reference matches the current advertisement ID
        if (approvedRefs.any((ref) => ref.path == newspaperPath) &&
            values.any((ad) =>
                ad.reference.path == adPath &&
                ad.advertisementId == advertisementId)) {
          roNumberMap[newspaperPath] =
              job.ronumber ?? ''; // Assign correct RO Number
        }
      }
    }
    return roNumberMap;
  }

  List<List<String>> advertisementData = [];
  int srNo = 1;

  for (var record in values) {
    // Fetch alloted newspapers
    final allotedTo = record.allotednewspapers != null
        ? await fetchUserNamesWithRefs(record.allotednewspapers!)
        : {};

    // Fetch acknowledged newspapers (approved newspapers)
    final approvedBy = record.approvednewspaperslocal != null
        ? await fetchUserNamesWithRefs(record.approvednewspaperslocal!)
        : {};

    // Fetch RO Numbers mapped to each acknowledged newspaper user reference (filtered by adRef)
    final roNumbersMap = record.approvednewspaperslocal != null
        ? await fetchRoNumbersWithRefs(
            record.approvednewspaperslocal!, record.advertisementId ?? '')
        : {};

    // Ensure proper matching of Acknowledged By and RO Number
    List<String> acknowledgeBy = [];

    for (var ref in record.approvednewspaperslocal ?? []) {
      if (approvedBy.containsKey(ref.path) &&
          roNumbersMap.containsKey(ref.path)) {
        acknowledgeBy
            .add("${approvedBy[ref.path]!} ( ${roNumbersMap[ref.path]!} )");
      }
    }

    // Fetch rejected newspapers
    final rejectedBy = record.rejectednewspapers != null
        ? await fetchUserNamesWithRefs(record.rejectednewspapers!)
        : {};

    advertisementData.add(<String>[
      srNo.toString(),
      record.advertisementId ?? '',
      record.dateOfApproval != null
          ? DateFormat('d MMMM yyyy').format(record.dateOfApproval!)
          : '',
      record.departmentName ?? '',
      allotedTo.values.join(', '),
      acknowledgeBy.join(
          ', '), // Strictly mapped Acknowledged By + RO Number (filtered by adRef)
      rejectedBy.values.join(', '),
    ]);
    srNo++;
  }

  final tableHeaders = <String>[
    'Sr. No.',
    'Advertisement Number',
    'Date',
    'Department Type',
    'Alloted To',
    'Acknowledged By (RO Number)',
    'Rejected By',
  ];

  final tableWidths = <int, pw.FlexColumnWidth>{
    0: pw.FlexColumnWidth(1),
    1: pw.FlexColumnWidth(2),
    2: pw.FlexColumnWidth(2),
    3: pw.FlexColumnWidth(2),
    4: pw.FlexColumnWidth(3),
    5: pw.FlexColumnWidth(4), // Increased width for RO Numbers
    6: pw.FlexColumnWidth(3),
  };

  pdf.addPage(pw.MultiPage(
    pageFormat: PdfPageFormat.a4,
    build: (pw.Context context) {
      return [
        pw.Header(
          level: 1,
          child: pw.Row(
              mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
              children: [
                pw.Text('Approved Advertisements - DIPR',
                    style: pw.TextStyle(fontSize: 14)),
                pw.Text(today, style: pw.TextStyle(fontSize: 10)),
              ]),
        ),
        pw.Table.fromTextArray(
          context: context,
          cellAlignment: pw.Alignment.centerLeft,
          headerStyle:
              pw.TextStyle(fontWeight: pw.FontWeight.bold, fontSize: 9),
          cellStyle: pw.TextStyle(fontSize: 8),
          headerDecoration: pw.BoxDecoration(color: PdfColors.grey300),
          cellHeight: 25,
          cellPadding: pw.EdgeInsets.symmetric(horizontal: 2.0, vertical: 1.0),
          headers: tableHeaders,
          data: advertisementData,
          columnWidths: tableWidths,
        ),
      ];
    },
  ));

  // Generate the PDF
  await Printing.layoutPdf(
      onLayout: (PdfPageFormat format) async => pdf.save());
}
