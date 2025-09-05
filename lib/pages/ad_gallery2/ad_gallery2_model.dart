import '/component/second_button/second_button_widget.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_timer.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/actions/actions.dart' as action_blocks;
import 'ad_gallery2_widget.dart' show AdGallery2Widget;
import 'package:stop_watch_timer/stop_watch_timer.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class AdGallery2Model extends FlutterFlowModel<AdGallery2Widget> {
  ///  Local state fields for this page.

  bool timer = true;

  bool isLiked = false;

  ///  State fields for stateful widgets in this page.

  // State field(s) for Timer widget.
  final timerInitialTimeMs = 5000;
  int timerMilliseconds = 5000;
  String timerValue = StopWatchTimer.getDisplayTime(
    5000,
    hours: false,
    minute: false,
    milliSecond: false,
  );
  FlutterFlowTimerController timerController =
      FlutterFlowTimerController(StopWatchTimer(mode: StopWatchMode.countDown));

  // Model for secondButton component.
  late SecondButtonModel secondButtonModel;

  @override
  void initState(BuildContext context) {
    secondButtonModel = createModel(context, () => SecondButtonModel());
  }

  @override
  void dispose() {
    timerController.dispose();
    secondButtonModel.dispose();
  }
}
