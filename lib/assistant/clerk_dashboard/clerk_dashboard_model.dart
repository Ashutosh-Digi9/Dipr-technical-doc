import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'clerk_dashboard_widget.dart' show ClerkDashboardWidget;
import 'package:flutter/material.dart';

class ClerkDashboardModel extends FlutterFlowModel<ClerkDashboardWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for Column widget.
  ScrollController? columnController;

  @override
  void initState(BuildContext context) {
    columnController = ScrollController();
  }

  @override
  void dispose() {
    columnController?.dispose();
  }
}
