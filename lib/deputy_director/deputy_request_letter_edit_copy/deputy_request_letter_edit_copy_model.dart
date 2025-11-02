import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import '/index.dart';
import 'deputy_request_letter_edit_copy_widget.dart'
    show DeputyRequestLetterEditCopyWidget;
import 'package:flutter/material.dart';

class DeputyRequestLetterEditCopyModel
    extends FlutterFlowModel<DeputyRequestLetterEditCopyWidget> {
  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // State field(s) for Column widget.
  ScrollController? columnController1;
  // State field(s) for Column widget.
  ScrollController? columnController2;
  // State field(s) for Column widget.
  ScrollController? columnController3;
  // State field(s) for adno widget.
  FocusNode? adnoFocusNode;
  TextEditingController? adnoTextController;
  String? Function(BuildContext, String?)? adnoTextControllerValidator;
  String? _adnoTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Field is required';
    }

    return null;
  }

  // State field(s) for Department widget.
  String? departmentValue;
  FormFieldController<String>? departmentValueController;
  // State field(s) for departmentTypemanul widget.
  FocusNode? departmentTypemanulFocusNode;
  TextEditingController? departmentTypemanulTextController;
  String? Function(BuildContext, String?)?
      departmentTypemanulTextControllerValidator;
  // State field(s) for bearingrno widget.
  FocusNode? bearingrnoFocusNode;
  TextEditingController? bearingrnoTextController;
  String? Function(BuildContext, String?)? bearingrnoTextControllerValidator;
  String? _bearingrnoTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Field is required';
    }

    if (!RegExp(kTextValidatorEmailRegex).hasMatch(val)) {
      return 'Has to be a valid email address.';
    }
    return null;
  }

  // State field(s) for typeofad widget.
  String? typeofadValue;
  FormFieldController<String>? typeofadValueController;
  // State field(s) for typeofnewspaper widget.
  String? typeofnewspaperValue;
  FormFieldController<String>? typeofnewspaperValueController;
  DateTime? datePicked;
  // State field(s) for addressedto widget.
  FocusNode? addressedtoFocusNode;
  TextEditingController? addressedtoTextController;
  String? Function(BuildContext, String?)? addressedtoTextControllerValidator;
  String? _addressedtoTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Field is required';
    }

    return null;
  }

  // State field(s) for billto widget.
  FocusNode? billtoFocusNode;
  TextEditingController? billtoTextController;
  String? Function(BuildContext, String?)? billtoTextControllerValidator;
  String? _billtoTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Field is required';
    }

    return null;
  }

  // State field(s) for subject widget.
  FocusNode? subjectFocusNode;
  TextEditingController? subjectTextController;
  String? Function(BuildContext, String?)? subjectTextControllerValidator;
  String? _subjectTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Field is required';
    }

    return null;
  }

  // State field(s) for faceandsizedd widget.
  String? faceandsizeddValue;
  FormFieldController<String>? faceandsizeddValueController;
  // State field(s) for faceandsize widget.
  FocusNode? faceandsizeFocusNode;
  TextEditingController? faceandsizeTextController;
  String? Function(BuildContext, String?)? faceandsizeTextControllerValidator;
  // State field(s) for Insertion widget.
  String? insertionValue;
  FormFieldController<String>? insertionValueController;
  // State field(s) for editionmanual widget.
  FocusNode? editionmanualFocusNode;
  TextEditingController? editionmanualTextController;
  String? Function(BuildContext, String?)? editionmanualTextControllerValidator;
  String? _editionmanualTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Field is required';
    }

    return null;
  }

  // State field(s) for Row widget.
  ScrollController? rowController;
  bool isDataUploading_uploadDataZuvvh2 = false;
  List<FFUploadedFile> uploadedLocalFiles_uploadDataZuvvh2 = [];
  List<String> uploadedFileUrls_uploadDataZuvvh2 = [];

  @override
  void initState(BuildContext context) {
    columnController1 = ScrollController();
    columnController2 = ScrollController();
    columnController3 = ScrollController();
    adnoTextControllerValidator = _adnoTextControllerValidator;
    bearingrnoTextControllerValidator = _bearingrnoTextControllerValidator;
    addressedtoTextControllerValidator = _addressedtoTextControllerValidator;
    billtoTextControllerValidator = _billtoTextControllerValidator;
    subjectTextControllerValidator = _subjectTextControllerValidator;
    editionmanualTextControllerValidator =
        _editionmanualTextControllerValidator;
    rowController = ScrollController();
  }

  @override
  void dispose() {
    columnController1?.dispose();
    columnController2?.dispose();
    columnController3?.dispose();
    adnoFocusNode?.dispose();
    adnoTextController?.dispose();

    departmentTypemanulFocusNode?.dispose();
    departmentTypemanulTextController?.dispose();

    bearingrnoFocusNode?.dispose();
    bearingrnoTextController?.dispose();

    addressedtoFocusNode?.dispose();
    addressedtoTextController?.dispose();

    billtoFocusNode?.dispose();
    billtoTextController?.dispose();

    subjectFocusNode?.dispose();
    subjectTextController?.dispose();

    faceandsizeFocusNode?.dispose();
    faceandsizeTextController?.dispose();

    editionmanualFocusNode?.dispose();
    editionmanualTextController?.dispose();

    rowController?.dispose();
  }
}
