import '/backend/api_requests/api_calls.dart';
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'select_departmentof_invoice_widget.dart'
    show SelectDepartmentofInvoiceWidget;
import 'package:flutter/material.dart';

class SelectDepartmentofInvoiceModel
    extends FlutterFlowModel<SelectDepartmentofInvoiceWidget> {
  ///  State fields for stateful widgets in this component.

  // Stores action output result for [Backend Call - Read Document] action in selectDepartmentofInvoice widget.
  ApprovedAddRecord? aprrovedadd;
  // Stores action output result for [Firestore Query - Query a collection] action in selectDepartmentofInvoice widget.
  UsersEmailRecord? useremails;
  // Stores action output result for [Backend Call - Read Document] action in Button widget.
  UsersRecord? vendorRef;
  // Stores action output result for [Backend Call - API (acceptthreefive)] action in Button widget.
  ApiCallResponse? sendmail;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
