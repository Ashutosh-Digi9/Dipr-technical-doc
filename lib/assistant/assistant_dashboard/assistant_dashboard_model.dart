import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_data_table.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'assistant_dashboard_widget.dart' show AssistantDashboardWidget;
import 'dart:async';
import 'package:flutter/material.dart';

class AssistantDashboardModel
    extends FlutterFlowModel<AssistantDashboardWidget> {
  ///  Local state fields for this page.

  int? rejected = 0;

  int? approved = 0;

  int? pending = 0;

  bool iscolor = true;

  DateTime? filterdate;

  ///  State fields for stateful widgets in this page.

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
      FlutterFlowDataTableController<InvoiceRequestRecord>();
  // State field(s) for PaginatedDataTable widget.
  final paginatedDataTableController2 =
      FlutterFlowDataTableController<ListofapprovedStruct>();
  // State field(s) for Column widget.
  ScrollController? columnController2;
  // State field(s) for PaginatedDataTable widget.
  final paginatedDataTableController3 =
      FlutterFlowDataTableController<ApprovedAddRecord>();
  // State field(s) for Column widget.
  ScrollController? columnController3;
  DateTime? datePicked1;
  Completer<List<ApprovedAddRecord>>? firestoreRequestCompleter1;
  // State field(s) for PaginatedDataTable widget.
  final paginatedDataTableController4 =
      FlutterFlowDataTableController<ApprovedAddRecord>();
  // State field(s) for PaginatedDataTable widget.
  final paginatedDataTableController5 =
      FlutterFlowDataTableController<ApprovedAddRecord>();
  // State field(s) for Column widget.
  ScrollController? columnController4;
  // State field(s) for PaginatedDataTable widget.
  final paginatedDataTableController6 =
      FlutterFlowDataTableController<ApprovedAddRecord>();
  // State field(s) for TabBar widget.
  TabController? tabBarController2;
  int get tabBarCurrentIndex2 =>
      tabBarController2 != null ? tabBarController2!.index : 0;
  int get tabBarPreviousIndex2 =>
      tabBarController2 != null ? tabBarController2!.previousIndex : 0;

  // State field(s) for Column widget.
  ScrollController? columnController5;
  // State field(s) for PaginatedDataTable widget.
  final paginatedDataTableController7 =
      FlutterFlowDataTableController<ApprovedAddRecord>();
  // State field(s) for Column widget.
  ScrollController? columnController6;
  DateTime? datePicked2;
  Completer<List<ApprovedAddRecord>>? firestoreRequestCompleter2;
  // State field(s) for PaginatedDataTable widget.
  final paginatedDataTableController8 =
      FlutterFlowDataTableController<ApprovedAddRecord>();
  // State field(s) for PaginatedDataTable widget.
  final paginatedDataTableController9 =
      FlutterFlowDataTableController<ApprovedAddRecord>();

  @override
  void initState(BuildContext context) {
    columnController1 = ScrollController();
    columnController2 = ScrollController();
    columnController3 = ScrollController();
    columnController4 = ScrollController();
    columnController5 = ScrollController();
    columnController6 = ScrollController();
  }

  @override
  void dispose() {
    columnController1?.dispose();
    tabBarController1?.dispose();
    paginatedDataTableController1.dispose();
    paginatedDataTableController2.dispose();
    columnController2?.dispose();
    paginatedDataTableController3.dispose();
    columnController3?.dispose();
    paginatedDataTableController4.dispose();
    paginatedDataTableController5.dispose();
    columnController4?.dispose();
    paginatedDataTableController6.dispose();
    tabBarController2?.dispose();
    columnController5?.dispose();
    paginatedDataTableController7.dispose();
    columnController6?.dispose();
    paginatedDataTableController8.dispose();
    paginatedDataTableController9.dispose();
  }

  /// Additional helper methods.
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
}
