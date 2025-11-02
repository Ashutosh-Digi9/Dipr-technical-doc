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

Future<dynamic> docreferencetojson(DocumentReference adref) async {
  // Add your function code here!
  try {
    return <String, dynamic>{
      'id': adref.id, // Document ID
      'path': adref.path, // Full document path: e.g. "collection/docId"
      'collection': adref.parent.path // Parent collection path
    };
  } catch (e) {
    // Return a structured error for easier debugging in FF
    return <String, dynamic>{
      'error': true,
      'message': e.toString(),
    };
  }
}
