import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_data_table.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'dart:async';
import 'deputy_dashboard_widget.dart' show DeputyDashboardWidget;
import 'package:flutter/material.dart';

class DeputyDashboardModel extends FlutterFlowModel<DeputyDashboardWidget> {
  ///  Local state fields for this page.

  int isColor = 1;

  int? selectedno = 10;

  DateTime? filterdate;

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Firestore Query - Query a collection] action in Deputy_dashboard widget.
  int? deputyout;
  // State field(s) for Column widget.
  ScrollController? columnController1;
  // State field(s) for PageView widget.
  PageController? pageViewController;

  int get pageViewCurrentIndex => pageViewController != null &&
          pageViewController!.hasClients &&
          pageViewController!.page != null
      ? pageViewController!.page!.round()
      : 0;
  // State field(s) for TabBar widget.
  TabController? tabBarController1;
  int get tabBarCurrentIndex1 =>
      tabBarController1 != null ? tabBarController1!.index : 0;
  int get tabBarPreviousIndex1 =>
      tabBarController1 != null ? tabBarController1!.previousIndex : 0;

  // State field(s) for PaginatedDataTable widget.
  final paginatedDataTableController1 =
      FlutterFlowDataTableController<AdvertisementRecord>();
  // State field(s) for PaginatedDataTable widget.
  final paginatedDataTableController2 =
      FlutterFlowDataTableController<AdvertisementRecord>();
  DateTime? datePicked1;
  Completer<List<AdvertisementRecord>>? firestoreRequestCompleter2;
  // State field(s) for PaginatedDataTable widget.
  final paginatedDataTableController3 =
      FlutterFlowDataTableController<AdvertisementRecord>();
  // Stores action output result for [Firestore Query - Query a collection] action in Button widget.
  List<NewspaperJobAllocationRecord>? newspaper;
  // State field(s) for PaginatedDataTable widget.
  final paginatedDataTableController4 =
      FlutterFlowDataTableController<AdvertisementRecord>();
  // Stores action output result for [Firestore Query - Query a collection] action in Button widget.
  List<NewspaperJobAllocationRecord>? newspaperref;
  // State field(s) for TabBar widget.
  TabController? tabBarController2;
  int get tabBarCurrentIndex2 =>
      tabBarController2 != null ? tabBarController2!.index : 0;
  int get tabBarPreviousIndex2 =>
      tabBarController2 != null ? tabBarController2!.previousIndex : 0;

  // State field(s) for Column widget.
  ScrollController? columnController2;
  // State field(s) for PaginatedDataTable widget.
  final paginatedDataTableController5 =
      FlutterFlowDataTableController<ApprovedAddRecord>();
  // State field(s) for Column widget.
  ScrollController? columnController3;
  // State field(s) for PaginatedDataTable widget.
  final paginatedDataTableController6 =
      FlutterFlowDataTableController<ApprovedAddRecord>();
  // State field(s) for Column widget.
  ScrollController? columnController4;
  // State field(s) for PaginatedDataTable widget.
  final paginatedDataTableController7 =
      FlutterFlowDataTableController<ApprovedAddRecord>();
  // State field(s) for Column widget.
  ScrollController? columnController5;
  DateTime? datePicked2;
  Completer<List<ApprovedAddRecord>>? firestoreRequestCompleter1;
  // State field(s) for PaginatedDataTable widget.
  final paginatedDataTableController8 =
      FlutterFlowDataTableController<ApprovedAddRecord>();
  // State field(s) for PaginatedDataTable widget.
  final paginatedDataTableController9 =
      FlutterFlowDataTableController<ApprovedAddRecord>();
  // State field(s) for TabBar widget.
  TabController? tabBarController3;
  int get tabBarCurrentIndex3 =>
      tabBarController3 != null ? tabBarController3!.index : 0;
  int get tabBarPreviousIndex3 =>
      tabBarController3 != null ? tabBarController3!.previousIndex : 0;

  // State field(s) for Column widget.
  ScrollController? columnController6;
  // State field(s) for PaginatedDataTable widget.
  final paginatedDataTableController10 =
      FlutterFlowDataTableController<InvoiceRequestRecord>();
  // State field(s) for Column widget.
  ScrollController? columnController7;
  // State field(s) for PaginatedDataTable widget.
  final paginatedDataTableController11 =
      FlutterFlowDataTableController<InvoiceRequestRecord>();
  // State field(s) for Column widget.
  ScrollController? columnController8;
  DateTime? datePicked3;
  Completer<List<InvoiceRequestRecord>>? firestoreRequestCompleter3;
  // State field(s) for PaginatedDataTable widget.
  final paginatedDataTableController12 =
      FlutterFlowDataTableController<InvoiceRequestRecord>();
  // State field(s) for PaginatedDataTable widget.
  final paginatedDataTableController13 =
      FlutterFlowDataTableController<InvoiceRequestRecord>();
  // State field(s) for Column widget.
  ScrollController? columnController9;
  // State field(s) for PaginatedDataTable widget.
  final paginatedDataTableController14 =
      FlutterFlowDataTableController<InvoiceRequestRecord>();
  // State field(s) for Column widget.
  ScrollController? columnController10;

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
    columnController9 = ScrollController();
    columnController10 = ScrollController();
  }

  @override
  void dispose() {
    columnController1?.dispose();
    tabBarController1?.dispose();
    paginatedDataTableController1.dispose();
    paginatedDataTableController2.dispose();
    paginatedDataTableController3.dispose();
    paginatedDataTableController4.dispose();
    tabBarController2?.dispose();
    columnController2?.dispose();
    paginatedDataTableController5.dispose();
    columnController3?.dispose();
    paginatedDataTableController6.dispose();
    columnController4?.dispose();
    paginatedDataTableController7.dispose();
    columnController5?.dispose();
    paginatedDataTableController8.dispose();
    paginatedDataTableController9.dispose();
    tabBarController3?.dispose();
    columnController6?.dispose();
    paginatedDataTableController10.dispose();
    columnController7?.dispose();
    paginatedDataTableController11.dispose();
    columnController8?.dispose();
    paginatedDataTableController12.dispose();
    paginatedDataTableController13.dispose();
    columnController9?.dispose();
    paginatedDataTableController14.dispose();
    columnController10?.dispose();
  }

  /// Additional helper methods.
  Future waitForFirestoreRequestCompleted2({
    double minWait = 0,
    double maxWait = double.infinity,
  }) async {
    final stopwatch = Stopwatch()..start();
    while (true) {
      await Future.delayed(Duration(milliseconds: 50));
      final timeElapsed = stopwatch.elapsedMilliseconds;
      final requestComplete = firestoreRequestCompleter2?.isCompleted ?? false;
      if (timeElapsed > maxWait || (requestComplete && timeElapsed > minWait)) {
        break;
      }
    }
  }

  Future waitForFirestoreRequestCompleted1({
    double minWait = 0,
    double maxWait = double.infinity,
  }) async {
    final stopwatch = Stopwatch()..start();
    while (true) {
      await Future.delayed(Duration(milliseconds: 50));
      final timeElapsed = stopwatch.elapsedMilliseconds;
      final requestComplete = firestoreRequestCompleter1?.isCompleted ?? false;
      if (timeElapsed > maxWait || (requestComplete && timeElapsed > minWait)) {
        break;
      }
    }
  }

  Future waitForFirestoreRequestCompleted3({
    double minWait = 0,
    double maxWait = double.infinity,
  }) async {
    final stopwatch = Stopwatch()..start();
    while (true) {
      await Future.delayed(Duration(milliseconds: 50));
      final timeElapsed = stopwatch.elapsedMilliseconds;
      final requestComplete = firestoreRequestCompleter3?.isCompleted ?? false;
      if (timeElapsed > maxWait || (requestComplete && timeElapsed > minWait)) {
        break;
      }
    }
  }
}
