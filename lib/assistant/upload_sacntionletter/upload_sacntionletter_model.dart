import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_data_table.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'upload_sacntionletter_widget.dart' show UploadSacntionletterWidget;
import 'package:flutter/material.dart';

class UploadSacntionletterModel
    extends FlutterFlowModel<UploadSacntionletterWidget> {
  ///  Local state fields for this page.

  int? selectedno = 10;

  ///  State fields for stateful widgets in this page.

  // State field(s) for Column widget.
  ScrollController? columnController1;
  bool isDataUploading_uploadDataWaz = false;
  FFUploadedFile uploadedLocalFile_uploadDataWaz =
      FFUploadedFile(bytes: Uint8List.fromList([]));
  String uploadedFileUrl_uploadDataWaz = '';

  // Stores action output result for [Backend Call - Read Document] action in Button widget.
  ApprovedAddRecord? notesheetref;
  // Stores action output result for [Backend Call - Read Document] action in Button widget.
  UsersRecord? userRef;
  // State field(s) for PaginatedDataTable widget.
  final paginatedDataTableController =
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

  @override
  void initState(BuildContext context) {
    columnController1 = ScrollController();
    columnController2 = ScrollController();
    columnController3 = ScrollController();
    columnController4 = ScrollController();
    columnController5 = ScrollController();
    columnController6 = ScrollController();
    columnController7 = ScrollController();
  }

  @override
  void dispose() {
    columnController1?.dispose();
    paginatedDataTableController.dispose();
    columnController2?.dispose();
    columnController3?.dispose();
    columnController4?.dispose();
    columnController5?.dispose();
    columnController6?.dispose();
    columnController7?.dispose();
  }
}
