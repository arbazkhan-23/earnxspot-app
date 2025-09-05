import '/backend/api_requests/api_calls.dart';
import '/backend/schema/structs/index.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/upload_data.dart';
import 'dart:ui';
import '/actions/actions.dart' as action_blocks;
import '/custom_code/actions/index.dart' as actions;
import '/index.dart';
import 'account_detail_widget.dart' show AccountDetailWidget;
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class AccountDetailModel extends FlutterFlowModel<AccountDetailWidget> {
  ///  Local state fields for this page.

  bool? selectedContainer = true;

  bool? selectedContainer2;

  bool edit = false;

  ///  State fields for stateful widgets in this page.

  bool isDataUploading_profilePictureFile = false;
  FFUploadedFile uploadedLocalFile_profilePictureFile =
      FFUploadedFile(bytes: Uint8List.fromList([]));

  // Stores action output result for [Custom Action - patchUserProfile] action in Container widget.
  dynamic? profileApi;
  // Stores action output result for [Backend Call - API (User Read)] action in Container widget.
  ApiCallResponse? readUser2;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController;
  String? Function(BuildContext, String?)? textControllerValidator;
  // Stores action output result for [Backend Call - API (Update User )] action in Icon widget.
  ApiCallResponse? updateUser;
  // Stores action output result for [Backend Call - API (User Read)] action in Icon widget.
  ApiCallResponse? readUser;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    textFieldFocusNode?.dispose();
    textController?.dispose();
  }
}
