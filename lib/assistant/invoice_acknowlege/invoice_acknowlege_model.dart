import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_data_table.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'invoice_acknowlege_widget.dart' show InvoiceAcknowlegeWidget;
import 'package:flutter/material.dart';

class InvoiceAcknowlegeModel extends FlutterFlowModel<InvoiceAcknowlegeWidget> {
  ///  Local state fields for this page.

  bool isAdded = false;

  bool approove = false;

  bool reject = false;

  List<String> invoiveUrl = [];
  void addToInvoiveUrl(String item) => invoiveUrl.add(item);
  void removeFromInvoiveUrl(String item) => invoiveUrl.remove(item);
  void removeAtIndexFromInvoiveUrl(int index) => invoiveUrl.removeAt(index);
  void insertAtIndexInInvoiveUrl(int index, String item) =>
      invoiveUrl.insert(index, item);
  void updateInvoiveUrlAtIndex(int index, Function(String) updateFn) =>
      invoiveUrl[index] = updateFn(invoiveUrl[index]);

  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // State field(s) for Column widget.
  ScrollController? columnController1;
  // Stores action output result for [Backend Call - Read Document] action in Button widget.
  InvoiceRequestRecord? url;
  // State field(s) for Column widget.
  ScrollController? columnController2;
  // State field(s) for PaginatedDataTable widget.
  final paginatedDataTableController =
      FlutterFlowDataTableController<ListofapprovedStruct>();
  // State field(s) for Column widget.
  ScrollController? columnController3;
  // State field(s) for Column widget.
  ScrollController? columnController4;
  // State field(s) for Column widget.
  ScrollController? columnController5;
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
  ApprovedAddRecord? notesheetrefAllReject;
  // Stores action output result for [Backend Call - Read Document] action in Button widget.
  UsersRecord? rejectedVendorUserData;
  // Stores action output result for [Backend Call - Read Document] action in Button widget.
  ApprovedAddRecord? notesheetrefall;
  // Stores action output result for [Firestore Query - Query a collection] action in Button widget.
  AdmindataRecord? budgetDeatils;
  // Stores action output result for [Backend Call - Read Document] action in Button widget.
  UsersRecord? vendorRef2;
  // State field(s) for Column widget.
  ScrollController? columnController6;
  // State field(s) for Column widget.
  ScrollController? columnController7;
  // State field(s) for Column widget.
  ScrollController? columnController8;
  // State field(s) for Column widget.
  ScrollController? columnController9;
  // State field(s) for Column widget.
  ScrollController? columnController10;

  @override
  void initState(BuildContext context) {
    columnController1 = ScrollController();
    columnController2 = ScrollController();
    columnController3 = ScrollController();
    columnController4 = ScrollController();
    columnController5 = ScrollController();
    textControllerValidator = _textControllerValidator;
    columnController6 = ScrollController();
    columnController7 = ScrollController();
    columnController8 = ScrollController();
    columnController9 = ScrollController();
    columnController10 = ScrollController();
  }

  @override
  void dispose() {
    columnController1?.dispose();
    columnController2?.dispose();
    paginatedDataTableController.dispose();
    columnController3?.dispose();
    columnController4?.dispose();
    columnController5?.dispose();
    textFieldFocusNode?.dispose();
    textController?.dispose();

    columnController6?.dispose();
    columnController7?.dispose();
    columnController8?.dispose();
    columnController9?.dispose();
    columnController10?.dispose();
  }
}
