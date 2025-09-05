import '/backend/api_requests/api_calls.dart';
import '/backend/api_requests/api_manager.dart';
import '/backend/schema/structs/index.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/custom_code/actions/index.dart' as actions;
import '/index.dart';
import 'package:flutter/material.dart';

Future refreshToken(BuildContext context) async {
  bool? hasExpiredRefreshToken;
  ApiCallResponse? apiResultxqt;
  bool? hasExpired;
  ApiCallResponse? apiResultpx9;

  hasExpiredRefreshToken = await actions.checkTokenisValid(
    FFAppState().UserInfo.refreshToken,
  );
  if (hasExpiredRefreshToken!) {
    apiResultxqt = await LogoutCall.call(
      refreshToken: FFAppState().UserInfo.refreshToken,
      authToken: FFAppState().UserInfo.accessToken,
    );

    if ((apiResultxqt?.succeeded ?? true)) {
      FFAppState().UserInfo = UserDataStruct();

      context.goNamed(OnBoarding2Widget.routeName);
    }
  } else {
    hasExpired = await actions.checkTokenisValid(
      FFAppState().UserInfo.accessToken,
    );
    if (hasExpired!) {
      apiResultpx9 = await RefreshTokenCall.call(
        refresh: FFAppState().UserInfo.refreshToken,
      );

      if ((apiResultpx9?.succeeded ?? true)) {
        FFAppState().updateUserInfoStruct(
          (e) => e
            ..accessToken = RefreshTokenCall.newAccesToken(
              (apiResultpx9?.jsonBody ?? ''),
            ),
        );
      }
    }
  }
}
