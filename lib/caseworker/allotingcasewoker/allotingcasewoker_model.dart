import '/backend/api_requests/api_calls.dart';
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_data_table.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'allotingcasewoker_widget.dart' show AllotingcasewokerWidget;
import 'package:flutter/material.dart';

class AllotingcasewokerModel extends FlutterFlowModel<AllotingcasewokerWidget> {
  ///  Local state fields for this page.

  bool isvisible = false;

  List<String> newspaperName = [];
  void addToNewspaperName(String item) => newspaperName.add(item);
  void removeFromNewspaperName(String item) => newspaperName.remove(item);
  void removeAtIndexFromNewspaperName(int index) =>
      newspaperName.removeAt(index);
  void insertAtIndexInNewspaperName(int index, String item) =>
      newspaperName.insert(index, item);
  void updateNewspaperNameAtIndex(int index, Function(String) updateFn) =>
      newspaperName[index] = updateFn(newspaperName[index]);

  ///  State fields for stateful widgets in this page.

  // State field(s) for PaginatedDataTable widget.
  final paginatedDataTableController =
      FlutterFlowDataTableController<DocumentReference>();
  // Stores action output result for [Firestore Query - Query a collection] action in Button widget.
  JoblogicRecord? joblogic;
  // Stores action output result for [Backend Call - Create Document] action in Button widget.
  NewspaperJobAllocationRecord? outputVar;
  // Stores action output result for [Backend Call - Read Document] action in Button widget.
  UsersRecord? vendoremail;
  // Stores action output result for [Backend Call - API (releaseOrderEmail)] action in Button widget.
  ApiCallResponse? sendmail1;
  // Stores action output result for [Backend Call - Read Document] action in Button widget.
  AdvertisementRecord? adv1;
  // Stores action output result for [Firestore Query - Query a collection] action in Button widget.
  JoblogicRecord? joblogicdeputy;
  // Stores action output result for [Backend Call - Create Document] action in Button widget.
  NewspaperJobAllocationRecord? outputVardeputy;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    paginatedDataTableController.dispose();
  }
}
