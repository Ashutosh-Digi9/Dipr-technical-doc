import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import '/index.dart';
import 'caseworker_request_letter_widget.dart'
    show CaseworkerRequestLetterWidget;
import 'package:flutter/material.dart';

class CaseworkerRequestLetterModel
    extends FlutterFlowModel<CaseworkerRequestLetterWidget> {
  ///  Local state fields for this page.

  String? pdfUrl;

  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // State field(s) for Column widget.
  ScrollController? columnController1;
  // State field(s) for Column widget.
  ScrollController? columnController2;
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

  // State field(s) for typeDepartment widget.
  String? typeDepartmentValue;
  FormFieldController<String>? typeDepartmentValueController;
  // State field(s) for departmentType widget.
  FocusNode? departmentTypeFocusNode;
  TextEditingController? departmentTypeTextController;
  String? Function(BuildContext, String?)?
      departmentTypeTextControllerValidator;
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

  // State field(s) for DropDown widget.
  String? dropDownValue1;
  FormFieldController<String>? dropDownValueController1;
  // State field(s) for DropDown widget.
  String? dropDownValue2;
  FormFieldController<String>? dropDownValueController2;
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

  // State field(s) for billtotextfield widget.
  FocusNode? billtotextfieldFocusNode;
  TextEditingController? billtotextfieldTextController;
  String? Function(BuildContext, String?)?
      billtotextfieldTextControllerValidator;
  String? _billtotextfieldTextControllerValidator(
      BuildContext context, String? val) {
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

  // State field(s) for faceandsize widget.
  String? faceandsizeValue;
  FormFieldController<String>? faceandsizeValueController;
  // State field(s) for faceandsizemanual widget.
  FocusNode? faceandsizemanualFocusNode;
  TextEditingController? faceandsizemanualTextController;
  String? Function(BuildContext, String?)?
      faceandsizemanualTextControllerValidator;
  String? _faceandsizemanualTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Field is required';
    }

    return null;
  }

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

  bool isDataUploading_uploadDataZkp = false;
  List<FFUploadedFile> uploadedLocalFiles_uploadDataZkp = [];
  List<String> uploadedFileUrls_uploadDataZkp = [];

  // Stores action output result for [Backend Call - Create Document] action in Button widget.
  AdvertisementRecord? advertiseRefCaseworkerDraft;
  // Stores action output result for [Backend Call - Create Document] action in Button widget.
  AdvertisementRecord? advertiseRefCaseworker;

  @override
  void initState(BuildContext context) {
    columnController1 = ScrollController();
    columnController2 = ScrollController();
    adnoTextControllerValidator = _adnoTextControllerValidator;
    bearingrnoTextControllerValidator = _bearingrnoTextControllerValidator;
    addressedtoTextControllerValidator = _addressedtoTextControllerValidator;
    billtotextfieldTextControllerValidator =
        _billtotextfieldTextControllerValidator;
    subjectTextControllerValidator = _subjectTextControllerValidator;
    faceandsizemanualTextControllerValidator =
        _faceandsizemanualTextControllerValidator;
    editionmanualTextControllerValidator =
        _editionmanualTextControllerValidator;
  }

  @override
  void dispose() {
    columnController1?.dispose();
    columnController2?.dispose();
    adnoFocusNode?.dispose();
    adnoTextController?.dispose();

    departmentTypeFocusNode?.dispose();
    departmentTypeTextController?.dispose();

    bearingrnoFocusNode?.dispose();
    bearingrnoTextController?.dispose();

    addressedtoFocusNode?.dispose();
    addressedtoTextController?.dispose();

    billtotextfieldFocusNode?.dispose();
    billtotextfieldTextController?.dispose();

    subjectFocusNode?.dispose();
    subjectTextController?.dispose();

    faceandsizemanualFocusNode?.dispose();
    faceandsizemanualTextController?.dispose();

    editionmanualFocusNode?.dispose();
    editionmanualTextController?.dispose();
  }
}
