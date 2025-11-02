import '/flutter_flow/flutter_flow_util.dart';
import 'caseworker_reject_feedback_widget.dart'
    show CaseworkerRejectFeedbackWidget;
import 'package:flutter/material.dart';

class CaseworkerRejectFeedbackModel
    extends FlutterFlowModel<CaseworkerRejectFeedbackWidget> {
  ///  State fields for stateful widgets in this component.

  final formKey = GlobalKey<FormState>();
  // State field(s) for Column widget.
  ScrollController? columnController;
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

  @override
  void initState(BuildContext context) {
    columnController = ScrollController();
    textControllerValidator = _textControllerValidator;
  }

  @override
  void dispose() {
    columnController?.dispose();
    textFieldFocusNode?.dispose();
    textController?.dispose();
  }
}
