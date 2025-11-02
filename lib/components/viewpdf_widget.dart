import '/flutter_flow/flutter_flow_util.dart';
import '/custom_code/widgets/index.dart' as custom_widgets;
import 'package:flutter/material.dart';
import 'viewpdf_model.dart';
export 'viewpdf_model.dart';

class ViewpdfWidget extends StatefulWidget {
  const ViewpdfWidget({
    super.key,
    required this.pdfUrl,
  });

  final String? pdfUrl;

  @override
  State<ViewpdfWidget> createState() => _ViewpdfWidgetState();
}

class _ViewpdfWidgetState extends State<ViewpdfWidget> {
  late ViewpdfModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ViewpdfModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      controller: _model.columnController,
      child: Column(
        mainAxisSize: MainAxisSize.max,
        children: [
          Container(
            decoration: BoxDecoration(),
            child: Container(
              width: MediaQuery.sizeOf(context).width * 1.0,
              height: MediaQuery.sizeOf(context).height * 1.0,
              child: custom_widgets.SynfusionflutterPdf(
                width: MediaQuery.sizeOf(context).width * 1.0,
                height: MediaQuery.sizeOf(context).height * 1.0,
                pdfurl: widget.pdfUrl!,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
