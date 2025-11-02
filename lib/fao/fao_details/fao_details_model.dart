import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_data_table.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'fao_details_widget.dart' show FaoDetailsWidget;
import 'package:flutter/material.dart';

class FaoDetailsModel extends FlutterFlowModel<FaoDetailsWidget> {
  ///  Local state fields for this page.

  int? selectedno = 10;

  List<String> invoiceurl = [];
  void addToInvoiceurl(String item) => invoiceurl.add(item);
  void removeFromInvoiceurl(String item) => invoiceurl.remove(item);
  void removeAtIndexFromInvoiceurl(int index) => invoiceurl.removeAt(index);
  void insertAtIndexInInvoiceurl(int index, String item) =>
      invoiceurl.insert(index, item);
  void updateInvoiceurlAtIndex(int index, Function(String) updateFn) =>
      invoiceurl[index] = updateFn(invoiceurl[index]);

  ///  State fields for stateful widgets in this page.

  // State field(s) for Column widget.
  ScrollController? columnController1;
  // Stores action output result for [Backend Call - Read Document] action in Button widget.
  InvoiceRequestRecord? url;
  // Stores action output result for [Custom Action - generatePdfNotesheetwithlist] action in Button widget.
  String? urlwothlist;
  // Stores action output result for [Custom Action - generatePdfNotesheet] action in Button widget.
  String? invoiceurlsdsdd;
  // State field(s) for PaginatedDataTable widget.
  final paginatedDataTableController1 =
      FlutterFlowDataTableController<ListofapprovedStruct>();
  // State field(s) for PaginatedDataTable widget.
  final paginatedDataTableController2 =
      FlutterFlowDataTableController<ListofapprovedStruct>();
  // State field(s) for Column widget.
  ScrollController? columnController2;
  // State field(s) for Column widget.
  ScrollController? columnController3;
  // State field(s) for Column widget.
  ScrollController? columnController4;
  // State field(s) for Column widget.
  ScrollController? columnController5;
  // State field(s) for Column widget.
  ScrollController? columnController6;
  // State field(s) for Column widget.
  ScrollController? columnController7;
  // State field(s) for Column widget.
  ScrollController? columnController8;

  @override
  void initState(BuildContext context) {
    columnController1 = ScrollController();
    columnController2 = ScrollController();
    columnController3 = ScrollController();
    columnController4 = ScrollController();
    columnController5 = ScrollController();
    columnController6 = ScrollController();
    columnController7 = ScrollController();
    columnController8 = ScrollController();
  }

  @override
  void dispose() {
    columnController1?.dispose();
    paginatedDataTableController1.dispose();
    paginatedDataTableController2.dispose();
    columnController2?.dispose();
    columnController3?.dispose();
    columnController4?.dispose();
    columnController5?.dispose();
    columnController6?.dispose();
    columnController7?.dispose();
    columnController8?.dispose();
  }
}
