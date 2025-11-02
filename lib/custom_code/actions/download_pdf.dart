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

import 'package:http/http.dart' as http;
import 'dart:io';
import 'package:path_provider/path_provider.dart';

Future downloadPdf(String? pdfurl) async {
  if (pdfurl == null || pdfurl.isEmpty) {
    print('PDF URL is empty');
    return;
  }

  try {
    // Fetch the PDF file from the URL
    final response = await http.get(Uri.parse(pdfurl));

    // Check if the response is successful
    if (response.statusCode == 200) {
      // Get the downloads directory
      final directory = await getDownloadsDirectory();

      if (directory == null) {
        print('Failed to get the downloads directory');
        return;
      }

      // Create the file path with the desired file name
      final fileName = pdfurl
          .split('/')
          .last; // Use the last part of the URL as the file name
      final filePath = '${directory.path}/$fileName';

      // Write the file to the directory
      final file = File(filePath);
      await file.writeAsBytes(response.bodyBytes);

      print('File downloaded to $filePath');
    } else {
      print('Failed to download the file. Status code: ${response.statusCode}');
    }
  } catch (e) {
    print('Error: $e');
  }
}

Future<Directory?> getDownloadsDirectory() async {
  if (Platform.isWindows) {
    // This is the default Downloads directory path for Windows
    final downloadsDir = Directory('${Directory.current.path}\\Downloads');
    if (await downloadsDir.exists()) {
      return downloadsDir;
    }
  } else if (Platform.isMacOS || Platform.isLinux) {
    // This is the default Downloads directory path for macOS and Linux
    final homeDir = Directory(Platform.environment['HOME']!);
    final downloadsDir = Directory('${homeDir.path}/Downloads');
    if (await downloadsDir.exists()) {
      return downloadsDir;
    }
  }
  // Fallback to application documents directory for other platforms or if Downloads doesn't exist
  return await getApplicationDocumentsDirectory();
}
