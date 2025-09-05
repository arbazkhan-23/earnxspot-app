import '/backend/api_requests/api_calls.dart';
import '/component/app_button/app_button_widget.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/actions/actions.dart' as action_blocks;
import '/index.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import 'phone_number_verification_widget.dart'
    show PhoneNumberVerificationWidget;
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class PhoneNumberVerificationModel
    extends FlutterFlowModel<PhoneNumberVerificationWidget> {
  ///  Local state fields for this page.

  String otp = '00000';

  bool failedOtp = false;

  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // State field(s) for PinCode widget.
  TextEditingController? pinCodeController;
  FocusNode? pinCodeFocusNode;
  String? Function(BuildContext, String?)? pinCodeControllerValidator;
  // Model for appButton component.
  late AppButtonModel appButtonModel;
  // Stores action output result for [Backend Call - API (Otp Verify)] action in appButton widget.
  ApiCallResponse? oTPVerify;

  @override
  void initState(BuildContext context) {
    pinCodeController = TextEditingController();
    appButtonModel = createModel(context, () => AppButtonModel());
  }

  @override
  void dispose() {
    pinCodeFocusNode?.dispose();
    pinCodeController?.dispose();

    appButtonModel.dispose();
  }
}
