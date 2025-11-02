import '/flutter_flow/flutter_flow_animations.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'notification_load_model.dart';
export 'notification_load_model.dart';

class NotificationLoadWidget extends StatefulWidget {
  const NotificationLoadWidget({super.key});

  @override
  State<NotificationLoadWidget> createState() => _NotificationLoadWidgetState();
}

class _NotificationLoadWidgetState extends State<NotificationLoadWidget>
    with TickerProviderStateMixin {
  late NotificationLoadModel _model;

  final animationsMap = <String, AnimationInfo>{};

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => NotificationLoadModel());

    animationsMap.addAll({
      'iconButtonOnPageLoadAnimation': AnimationInfo(
        trigger: AnimationTrigger.onPageLoad,
        effectsBuilder: () => [
          ShimmerEffect(
            curve: Curves.easeInOut,
            delay: 0.0.ms,
            duration: 400.0.ms,
            color: FlutterFlowTheme.of(context).primary,
            angle: 0.524,
          ),
        ],
      ),
    });

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FlutterFlowIconButton(
      borderColor: Colors.transparent,
      borderRadius: 8.0,
      borderWidth: 1.0,
      buttonSize: 50.0,
      fillColor: Color(0xFFE5F4F1),
      icon: Icon(
        Icons.notifications_none,
        color: FlutterFlowTheme.of(context).primary,
        size: 30.0,
      ),
      onPressed: () {
        print('IconButton pressed ...');
      },
    ).animateOnPageLoad(animationsMap['iconButtonOnPageLoadAnimation']!);
  }
}
