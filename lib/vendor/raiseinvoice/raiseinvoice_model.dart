import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'raiseinvoice_widget.dart' show RaiseinvoiceWidget;
import 'package:flutter/material.dart';

class RaiseinvoiceModel extends FlutterFlowModel<RaiseinvoiceWidget> {
  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // State field(s) for Column widget.
  ScrollController? columnController1;
  // State field(s) for Column widget.
  ScrollController? columnController2;
  // State field(s) for name widget.
  FocusNode? nameFocusNode;
  TextEditingController? nameTextController;
  String? Function(BuildContext, String?)? nameTextControllerValidator;
  String? _nameTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Field is required';
    }

    return null;
  }

  // State field(s) for dept widget.
  FocusNode? deptFocusNode;
  TextEditingController? deptTextController;
  String? Function(BuildContext, String?)? deptTextControllerValidator;
  String? _deptTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Field is required';
    }

    return null;
  }

  // State field(s) for mob widget.
  FocusNode? mobFocusNode;
  TextEditingController? mobTextController;
  String? Function(BuildContext, String?)? mobTextControllerValidator;
  String? _mobTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Field is required';
    }

    if (val.length < 10) {
      return 'Requires at least 10 characters.';
    }

    return null;
  }

  // State field(s) for RoNo widget.
  FocusNode? roNoFocusNode1;
  TextEditingController? roNoTextController1;
  String? Function(BuildContext, String?)? roNoTextController1Validator;
  String? _roNoTextController1Validator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Field is required';
    }

    return null;
  }

  // State field(s) for newspaper widget.
  FocusNode? newspaperFocusNode;
  TextEditingController? newspaperTextController;
  String? Function(BuildContext, String?)? newspaperTextControllerValidator;
  String? _newspaperTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Field is required';
    }

    return null;
  }

  // State field(s) for RoNo widget.
  FocusNode? roNoFocusNode2;
  TextEditingController? roNoTextController2;
  String? Function(BuildContext, String?)? roNoTextController2Validator;
  // State field(s) for bilno widget.
  FocusNode? bilnoFocusNode;
  TextEditingController? bilnoTextController;
  String? Function(BuildContext, String?)? bilnoTextControllerValidator;
  String? _bilnoTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Field is required';
    }

    return null;
  }

  // State field(s) for invoiceamount widget.
  FocusNode? invoiceamountFocusNode;
  TextEditingController? invoiceamountTextController;
  String? Function(BuildContext, String?)? invoiceamountTextControllerValidator;
  String? _invoiceamountTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Field is required';
    }

    return null;
  }

  bool isDataUploading_uploadDataCwm = false;
  FFUploadedFile uploadedLocalFile_uploadDataCwm =
      FFUploadedFile(bytes: Uint8List.fromList([]));
  String uploadedFileUrl_uploadDataCwm = '';

  bool isDataUploading_uploadDataNc9 = false;
  FFUploadedFile uploadedLocalFile_uploadDataNc9 =
      FFUploadedFile(bytes: Uint8List.fromList([]));
  String uploadedFileUrl_uploadDataNc9 = '';

  // Stores action output result for [Backend Call - Create Document] action in Button widget.
  InvoiceRequestRecord? invoiceref;

  @override
  void initState(BuildContext context) {
    columnController1 = ScrollController();
    columnController2 = ScrollController();
    nameTextControllerValidator = _nameTextControllerValidator;
    deptTextControllerValidator = _deptTextControllerValidator;
    mobTextControllerValidator = _mobTextControllerValidator;
    roNoTextController1Validator = _roNoTextController1Validator;
    newspaperTextControllerValidator = _newspaperTextControllerValidator;
    bilnoTextControllerValidator = _bilnoTextControllerValidator;
    invoiceamountTextControllerValidator =
        _invoiceamountTextControllerValidator;
  }

  @override
  void dispose() {
    columnController1?.dispose();
    columnController2?.dispose();
    nameFocusNode?.dispose();
    nameTextController?.dispose();

    deptFocusNode?.dispose();
    deptTextController?.dispose();

    mobFocusNode?.dispose();
    mobTextController?.dispose();

    roNoFocusNode1?.dispose();
    roNoTextController1?.dispose();

    newspaperFocusNode?.dispose();
    newspaperTextController?.dispose();

    roNoFocusNode2?.dispose();
    roNoTextController2?.dispose();

    bilnoFocusNode?.dispose();
    bilnoTextController?.dispose();

    invoiceamountFocusNode?.dispose();
    invoiceamountTextController?.dispose();
  }
}
