import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_data_table.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'dart:async';
import 'under_secretary_dashboard_widget.dart'
    show UnderSecretaryDashboardWidget;
import 'package:flutter/material.dart';

class UnderSecretaryDashboardModel
    extends FlutterFlowModel<UnderSecretaryDashboardWidget> {
  ///  Local state fields for this page.

  DateTime? filterdate;

  ///  State fields for stateful widgets in this page.

  // State field(s) for Column widget.
  ScrollController? columnController1;
  // State field(s) for TabBar widget.
  TabController? tabBarController;
  int get tabBarCurrentIndex =>
      tabBarController != null ? tabBarController!.index : 0;
  int get tabBarPreviousIndex =>
      tabBarController != null ? tabBarController!.previousIndex : 0;

  // State field(s) for Column widget.
  ScrollController? columnController2;
  // State field(s) for PaginatedDataTable widget.
  final paginatedDataTableController1 =
      FlutterFlowDataTableController<ApprovedAddRecord>();
  // State field(s) for Column widget.
  ScrollController? columnController3;
  // State field(s) for PaginatedDataTable widget.
  final paginatedDataTableController2 =
      FlutterFlowDataTableController<ApprovedAddRecord>();
  // State field(s) for Column widget.
  ScrollController? columnController4;
  // State field(s) for PaginatedDataTable widget.
  final paginatedDataTableController3 =
      FlutterFlowDataTableController<ApprovedAddRecord>();
  // State field(s) for Column widget.
  ScrollController? columnController5;
  DateTime? datePicked;
  Completer<List<ApprovedAddRecord>>? firestoreRequestCompleter;
  // State field(s) for PaginatedDataTable widget.
  final paginatedDataTableController4 =
      FlutterFlowDataTableController<ApprovedAddRecord>();
  // State field(s) for PaginatedDataTable widget.
  final paginatedDataTableController5 =
      FlutterFlowDataTableController<ApprovedAddRecord>();
  // State field(s) for Column widget.
  ScrollController? columnController6;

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
    tabBarController?.dispose();
    columnController2?.dispose();
    paginatedDataTableController1.dispose();
    columnController3?.dispose();
    paginatedDataTableController2.dispose();
    columnController4?.dispose();
    paginatedDataTableController3.dispose();
    columnController5?.dispose();
    paginatedDataTableController4.dispose();
    paginatedDataTableController5.dispose();
    columnController6?.dispose();
  }

  /// Additional helper methods.
  Future waitForFirestoreRequestCompleted({
    double minWait = 0,
    double maxWait = double.infinity,
  }) async {
    final stopwatch = Stopwatch()..start();
    while (true) {
      await Future.delayed(Duration(milliseconds: 50));
      final timeElapsed = stopwatch.elapsedMilliseconds;
      final requestComplete = firestoreRequestCompleter?.isCompleted ?? false;
      if (timeElapsed > maxWait || (requestComplete && timeElapsed > minWait)) {
        break;
      }
    }
  }
}
