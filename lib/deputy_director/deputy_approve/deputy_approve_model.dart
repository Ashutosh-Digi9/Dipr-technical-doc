import '/backend/api_requests/api_calls.dart';
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'deputy_approve_widget.dart' show DeputyApproveWidget;
import 'package:flutter/material.dart';

class DeputyApproveModel extends FlutterFlowModel<DeputyApproveWidget> {
  ///  Local state fields for this component.

  List<String> newspaperName = [];
  void addToNewspaperName(String item) => newspaperName.add(item);
  void removeFromNewspaperName(String item) => newspaperName.remove(item);
  void removeAtIndexFromNewspaperName(int index) =>
      newspaperName.removeAt(index);
  void insertAtIndexInNewspaperName(int index, String item) =>
      newspaperName.insert(index, item);
  void updateNewspaperNameAtIndex(int index, Function(String) updateFn) =>
      newspaperName[index] = updateFn(newspaperName[index]);

  ///  State fields for stateful widgets in this component.

  // Stores action output result for [Firestore Query - Query a collection] action in Button widget.
  List<NewspaperJobAllocationRecord>? documents;
  // Stores action output result for [Backend Call - API (automaticAllocationTest)] action in Button widget.
  ApiCallResponse? automaticaloocationsss;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
