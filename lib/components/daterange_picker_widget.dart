import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/custom_code/widgets/index.dart' as custom_widgets;
import 'package:flutter/material.dart';
import 'daterange_picker_model.dart';
export 'daterange_picker_model.dart';

class DaterangePickerWidget extends StatefulWidget {
  const DaterangePickerWidget({
    super.key,
    required this.applicationdate,
  });

  final DateTime? applicationdate;

  @override
  State<DaterangePickerWidget> createState() => _DaterangePickerWidgetState();
}

class _DaterangePickerWidgetState extends State<DaterangePickerWidget> {
  late DaterangePickerModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => DaterangePickerModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.sizeOf(context).width * 0.5,
      height: MediaQuery.sizeOf(context).height * 0.5,
      decoration: BoxDecoration(
        color: FlutterFlowTheme.of(context).secondaryBackground,
      ),
      child: Container(
        width: MediaQuery.sizeOf(context).width * 1.0,
        height: MediaQuery.sizeOf(context).height * 1.0,
        child: custom_widgets.NewDatepicker(
          width: MediaQuery.sizeOf(context).width * 1.0,
          height: MediaQuery.sizeOf(context).height * 1.0,
          date: widget.applicationdate,
        ),
      ),
    );
  }
}
