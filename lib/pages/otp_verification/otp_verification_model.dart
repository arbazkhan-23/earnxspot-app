import '/backend/api_requests/api_calls.dart';
import '/backend/schema/structs/index.dart';
import '/component/app_button/app_button_widget.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/index.dart';
import 'otp_verification_widget.dart' show OtpVerificationWidget;
import 'package:pin_code_fields/pin_code_fields.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class OtpVerificationModel extends FlutterFlowModel<OtpVerificationWidget> {
  ///  Local state fields for this page.

  String otp = '00000';

  bool failedotp = false;

  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // State field(s) for PinCode widget.
  TextEditingController? pinCodeController;
  FocusNode? pinCodeFocusNode;
  String? Function(BuildContext, String?)? pinCodeControllerValidator;
  // Model for appButton component.
  late AppButtonModel appButtonModel;
  // Stores action output result for [Backend Call - API (Otp Verify)] action in appButton widget.
  ApiCallResponse? success;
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
