import '/flutter_flow/flutter_flow_util.dart';
import 'add_attachments_widget.dart' show AddAttachmentsWidget;
import 'package:flutter/material.dart';

class AddAttachmentsModel extends FlutterFlowModel<AddAttachmentsWidget> {
  ///  State fields for stateful widgets in this component.

  final formKey = GlobalKey<FormState>();
  bool isDataUploading_uploadDataO36 = false;
  FFUploadedFile uploadedLocalFile_uploadDataO36 =
      FFUploadedFile(bytes: Uint8List.fromList([]));
  String uploadedFileUrl_uploadDataO36 = '';

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
