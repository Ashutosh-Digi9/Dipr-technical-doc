import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'edit_invoice_widget.dart' show EditInvoiceWidget;
import 'package:flutter/material.dart';

class EditInvoiceModel extends FlutterFlowModel<EditInvoiceWidget> {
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

  bool isDataUploading_uploadDataBiil = false;
  FFUploadedFile uploadedLocalFile_uploadDataBiil =
      FFUploadedFile(bytes: Uint8List.fromList([]));
  String uploadedFileUrl_uploadDataBiil = '';

  bool isDataUploading_uploadDataNclip = false;
  FFUploadedFile uploadedLocalFile_uploadDataNclip =
      FFUploadedFile(bytes: Uint8List.fromList([]));
  String uploadedFileUrl_uploadDataNclip = '';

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
