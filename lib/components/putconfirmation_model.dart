import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'putconfirmation_widget.dart' show PutconfirmationWidget;
import 'package:flutter/material.dart';

class PutconfirmationModel extends FlutterFlowModel<PutconfirmationWidget> {
  ///  State fields for stateful widgets in this component.

  // Stores action output result for [Custom Action - generateSign] action in Button widget.
  String? signedPdf;
  // Stores action output result for [Backend Call - Read Document] action in Button widget.
  InvoiceRequestRecord? invoiceDataPutup;
  // Stores action output result for [Backend Call - Read Document] action in Button widget.
  UsersRecord? userPutup;
  // Stores action output result for [Custom Action - generateSignforwarded] action in Button widget.
  String? signedPdfforward;
  // Stores action output result for [Backend Call - Read Document] action in Button widget.
  InvoiceRequestRecord? invoiceForwarded;
  // Stores action output result for [Backend Call - Read Document] action in Button widget.
  UsersRecord? userForwarded;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
