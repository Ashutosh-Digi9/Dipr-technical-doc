import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'deputy_sendagainfeedback_widget.dart'
    show DeputySendagainfeedbackWidget;
import 'package:flutter/material.dart';

class DeputySendagainfeedbackModel
    extends FlutterFlowModel<DeputySendagainfeedbackWidget> {
  ///  State fields for stateful widgets in this component.

  final formKey = GlobalKey<FormState>();
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController;
  String? Function(BuildContext, String?)? textControllerValidator;
  String? _textControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Field is required';
    }

    return null;
  }

  // Stores action output result for [Backend Call - Read Document] action in Button widget.
  InvoiceRequestRecord? invoicedata;
  // Stores action output result for [Backend Call - Read Document] action in Button widget.
  UsersRecord? vendorname;

  @override
  void initState(BuildContext context) {
    textControllerValidator = _textControllerValidator;
  }

  @override
  void dispose() {
    textFieldFocusNode?.dispose();
    textController?.dispose();
  }
}
