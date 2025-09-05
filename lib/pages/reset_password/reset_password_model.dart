import '/backend/api_requests/api_calls.dart';
import '/component/app_button/app_button_widget.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/actions/actions.dart' as action_blocks;
import '/index.dart';
import 'reset_password_widget.dart' show ResetPasswordWidget;
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class ResetPasswordModel extends FlutterFlowModel<ResetPasswordWidget> {
  ///  Local state fields for this page.

  bool obscure = true;

  ///  State fields for stateful widgets in this page.

  // State field(s) for newpass widget.
  FocusNode? newpassFocusNode;
  TextEditingController? newpassTextController;
  late bool newpassVisibility;
  String? Function(BuildContext, String?)? newpassTextControllerValidator;
  // State field(s) for confirmnewpass widget.
  FocusNode? confirmnewpassFocusNode;
  TextEditingController? confirmnewpassTextController;
  late bool confirmnewpassVisibility;
  String? Function(BuildContext, String?)?
      confirmnewpassTextControllerValidator;
  // Model for appButton component.
  late AppButtonModel appButtonModel;
  // Stores action output result for [Backend Call - API (Update Password)] action in appButton widget.
  ApiCallResponse? updated;

  @override
  void initState(BuildContext context) {
    newpassVisibility = false;
    confirmnewpassVisibility = false;
    appButtonModel = createModel(context, () => AppButtonModel());
  }

  @override
  void dispose() {
    newpassFocusNode?.dispose();
    newpassTextController?.dispose();

    confirmnewpassFocusNode?.dispose();
    confirmnewpassTextController?.dispose();

    appButtonModel.dispose();
  }
}
