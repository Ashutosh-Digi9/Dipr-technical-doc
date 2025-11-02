import '/flutter_flow/flutter_flow_util.dart';
import 'invoice_details_widget.dart' show InvoiceDetailsWidget;
import 'package:flutter/material.dart';

class InvoiceDetailsModel extends FlutterFlowModel<InvoiceDetailsWidget> {
  ///  State fields for stateful widgets in this component.

  // State field(s) for Column widget.
  ScrollController? columnController;
  // State field(s) for name widget.
  FocusNode? nameFocusNode1;
  TextEditingController? nameTextController1;
  String? Function(BuildContext, String?)? nameTextController1Validator;
  // State field(s) for name widget.
  FocusNode? nameFocusNode2;
  TextEditingController? nameTextController2;
  String? Function(BuildContext, String?)? nameTextController2Validator;
  // State field(s) for mob widget.
  FocusNode? mobFocusNode;
  TextEditingController? mobTextController;
  String? Function(BuildContext, String?)? mobTextControllerValidator;
  // State field(s) for RoNo widget.
  FocusNode? roNoFocusNode;
  TextEditingController? roNoTextController;
  String? Function(BuildContext, String?)? roNoTextControllerValidator;
  // State field(s) for newspaper widget.
  FocusNode? newspaperFocusNode;
  TextEditingController? newspaperTextController;
  String? Function(BuildContext, String?)? newspaperTextControllerValidator;
  // State field(s) for bilno widget.
  FocusNode? bilnoFocusNode1;
  TextEditingController? bilnoTextController1;
  String? Function(BuildContext, String?)? bilnoTextController1Validator;
  // State field(s) for bilno widget.
  FocusNode? bilnoFocusNode2;
  TextEditingController? bilnoTextController2;
  String? Function(BuildContext, String?)? bilnoTextController2Validator;
  // State field(s) for invoiceamount widget.
  FocusNode? invoiceamountFocusNode;
  TextEditingController? invoiceamountTextController;
  String? Function(BuildContext, String?)? invoiceamountTextControllerValidator;

  @override
  void initState(BuildContext context) {
    columnController = ScrollController();
  }

  @override
  void dispose() {
    columnController?.dispose();
    nameFocusNode1?.dispose();
    nameTextController1?.dispose();

    nameFocusNode2?.dispose();
    nameTextController2?.dispose();

    mobFocusNode?.dispose();
    mobTextController?.dispose();

    roNoFocusNode?.dispose();
    roNoTextController?.dispose();

    newspaperFocusNode?.dispose();
    newspaperTextController?.dispose();

    bilnoFocusNode1?.dispose();
    bilnoTextController1?.dispose();

    bilnoFocusNode2?.dispose();
    bilnoTextController2?.dispose();

    invoiceamountFocusNode?.dispose();
    invoiceamountTextController?.dispose();
  }
}
