import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'caseworker_select_newspapers_manually_widget.dart'
    show CaseworkerSelectNewspapersManuallyWidget;
import 'package:flutter/material.dart';

class CaseworkerSelectNewspapersManuallyModel
    extends FlutterFlowModel<CaseworkerSelectNewspapersManuallyWidget> {
  ///  Local state fields for this page.

  bool isClicked = false;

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

  // State field(s) for Column widget.
  ScrollController? columnController1;
  // State field(s) for Column widget.
  ScrollController? columnController2;
  // State field(s) for CheckboxListTile widget.
  Map<UsersRecord, bool> checkboxListTileValueMap1 = {};
  List<UsersRecord> get checkboxListTileCheckedItems1 =>
      checkboxListTileValueMap1.entries
          .where((e) => e.value)
          .map((e) => e.key)
          .toList();

  // State field(s) for CheckboxListTile widget.
  Map<UsersRecord, bool> checkboxListTileValueMap2 = {};
  List<UsersRecord> get checkboxListTileCheckedItems2 =>
      checkboxListTileValueMap2.entries
          .where((e) => e.value)
          .map((e) => e.key)
          .toList();

  // State field(s) for CheckboxListTile widget.
  Map<UsersRecord, bool> checkboxListTileValueMap3 = {};
  List<UsersRecord> get checkboxListTileCheckedItems3 =>
      checkboxListTileValueMap3.entries
          .where((e) => e.value)
          .map((e) => e.key)
          .toList();

  // Stores action output result for [Firestore Query - Query a collection] action in Button widget.
  JoblogicRecord? joblogicdocumentone;
  // Stores action output result for [Backend Call - Create Document] action in Button widget.
  NewspaperJobAllocationRecord? ronumber;
  // Stores action output result for [Backend Call - Read Document] action in Button widget.
  UsersRecord? useref;
  // Stores action output result for [Firestore Query - Query a collection] action in Button widget.
  JoblogicRecord? joblogicdocument1;
  // Stores action output result for [Backend Call - Create Document] action in Button widget.
  NewspaperJobAllocationRecord? ro2;

  @override
  void initState(BuildContext context) {
    columnController1 = ScrollController();
    columnController2 = ScrollController();
  }

  @override
  void dispose() {
    columnController1?.dispose();
    columnController2?.dispose();
  }
}
