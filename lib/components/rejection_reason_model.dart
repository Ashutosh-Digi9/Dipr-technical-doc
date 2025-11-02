import '/backend/api_requests/api_calls.dart';
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'rejection_reason_widget.dart' show RejectionReasonWidget;
import 'package:flutter/material.dart';

class RejectionReasonModel extends FlutterFlowModel<RejectionReasonWidget> {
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
  AdvertisementRecord? advtdoc;
  // Stores action output result for [Firestore Query - Query a collection] action in Button widget.
  JoblogicRecord? latestronumberjobdocument;
  // Stores action output result for [Backend Call - Create Document] action in Button widget.
  NewspaperJobAllocationRecord? newlyAllotedVendorDoc;
  // Stores action output result for [Backend Call - Read Document] action in Button widget.
  UsersRecord? newlyallotednewspaper;
  // Stores action output result for [Backend Call - Read Document] action in Button widget.
  UsersRecord? newVendorDetails;
  // Stores action output result for [Backend Call - API (releaseOrderEmail)] action in Button widget.
  ApiCallResponse? sendmail1;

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
