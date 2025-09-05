import '/component/app_button/app_button_widget.dart';
import '/flutter_flow/flutter_flow_animations.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:math';
import 'dart:ui';
import '/index.dart';
import 'on_boarding2_widget.dart' show OnBoarding2Widget;
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class OnBoarding2Model extends FlutterFlowModel<OnBoarding2Widget> {
  ///  State fields for stateful widgets in this page.

  // Model for appButton component.
  late AppButtonModel appButtonModel1;
  // Model for appButton component.
  late AppButtonModel appButtonModel2;

  @override
  void initState(BuildContext context) {
    appButtonModel1 = createModel(context, () => AppButtonModel());
    appButtonModel2 = createModel(context, () => AppButtonModel());
  }

  @override
  void dispose() {
    appButtonModel1.dispose();
    appButtonModel2.dispose();
  }
}
