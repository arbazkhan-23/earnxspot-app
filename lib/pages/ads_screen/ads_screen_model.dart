import '/component/second_button/second_button_widget.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_timer.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/instant_timer.dart';
import 'dart:ui';
import '/actions/actions.dart' as action_blocks;
import 'ads_screen_widget.dart' show AdsScreenWidget;
import 'package:stop_watch_timer/stop_watch_timer.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:percent_indicator/percent_indicator.dart';
import 'package:provider/provider.dart';

class AdsScreenModel extends FlutterFlowModel<AdsScreenWidget> {
  ///  Local state fields for this page.

  bool istimer = true;

  bool isLiked = false;

  ///  State fields for stateful widgets in this page.

  InstantTimer? instantTimer;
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
    instantTimer?.cancel();
    timerController.dispose();
    secondButtonModel.dispose();
  }
}
