import 'dart:convert';
import 'dart:typed_data';
import '../schema/structs/index.dart';

import 'package:flutter/foundation.dart';

import '/flutter_flow/flutter_flow_util.dart';
import 'api_manager.dart';

export 'api_manager.dart' show ApiCallResponse;

const _kPrivateApiFunctionName = 'ffPrivateApiCall';

/// Start Users Calls Group Code

class UsersCallsGroup {
  static String getBaseUrl({
    String? authToken = '',
  }) =>
      'https://8e8e110e794d.ngrok-free.app/api/v1/users';
  static Map<String, String> headers = {
    'accept': 'application/json',
    'Authorization': 'Bearer [auth_token]',
    'Content-Type': 'application/json',
  };
  static UserReadCall userReadCall = UserReadCall();
  static UsersListCall usersListCall = UsersListCall();
}

class UserReadCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
  }) async {
    final baseUrl = UsersCallsGroup.getBaseUrl(
      authToken: authToken,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'User Read',
      apiUrl: '${baseUrl}/me',
      callType: ApiCallType.GET,
      headers: {
        'accept': 'application/json',
        'Authorization': 'Bearer ${authToken}',
        'Content-Type': 'application/json',
      },
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class UsersListCall {
  Future<ApiCallResponse> call({
    int? page,
    String? authToken = '',
  }) async {
    final baseUrl = UsersCallsGroup.getBaseUrl(
      authToken: authToken,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'Users List',
      apiUrl: '${baseUrl}/?page=${page}',
      callType: ApiCallType.GET,
      headers: {
        'accept': 'application/json',
        'Authorization': 'Bearer ${authToken}',
        'Content-Type': 'application/json',
      },
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

/// End Users Calls Group Code

class SignUPCall {
  static Future<ApiCallResponse> call({
    String? fullName = '',
    String? phoneNumber = '',
    String? password = '',
  }) async {
    final ffApiRequestBody = '''
{
  "full_name": "${escapeStringForJson(fullName)}",
  "phone_number": "${escapeStringForJson(phoneNumber)}",
  "password": "${escapeStringForJson(password)}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'Sign UP',
      apiUrl: 'https://8e8e110e794d.ngrok-free.app/api/v1/users/',
      callType: ApiCallType.POST,
      headers: {
        'accept': 'application/json',
        'Content-Type': 'application/json',
        'X-CSRFTOKEN':
            'X6coEiGBwI52ZeCvcDKebUzrI2gsw76PZVXn4kEhJ8c5awFhd8n8dAxV9qcq3dx6',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class LoginCall {
  static Future<ApiCallResponse> call({
    String? phoneNumber = '',
    String? password = '',
  }) async {
    final ffApiRequestBody = '''
{
  "phone_number": "${escapeStringForJson(phoneNumber)}",
  "password": "${escapeStringForJson(password)}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'Login',
      apiUrl: 'https://8e8e110e794d.ngrok-free.app/api/v1/authenticate/',
      callType: ApiCallType.POST,
      headers: {
        'accept': 'application/json',
        'Content-Type': 'application/json',
        'X-CSRFTOKEN':
            'oS3WxBbiEwOyEZSqv1wlJKDUg1Yomujq3q9Qc046ejFb2tk7hpUiuHO7REWoEwvg',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static String? accountVerify(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.error''',
      ));
  static List<String>? notExist(dynamic response) => (getJsonField(
        response,
        r'''$.non_field_errors''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
}

class OtpVerifyCall {
  static Future<ApiCallResponse> call({
    String? phoneNumber = '',
    String? otp = '',
    String? otpType = '',
  }) async {
    final ffApiRequestBody = '''
{
  "phone_number": "${escapeStringForJson(phoneNumber)}",
  "otp": "${escapeStringForJson(otp)}",
  "otp_type": "${escapeStringForJson(otpType)}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'Otp Verify',
      apiUrl: 'https://8e8e110e794d.ngrok-free.app/api/v1/users/verify_user/',
      callType: ApiCallType.POST,
      headers: {
        'accept': 'application/json',
        'Content-Type': 'application/json',
        'X-CSRFTOKEN':
            'oS3WxBbiEwOyEZSqv1wlJKDUg1Yomujq3q9Qc046ejFb2tk7hpUiuHO7REWoEwvg',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static int? id(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data.id''',
      ));
  static String? name(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.full_name''',
      ));
  static String? accessToken(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.access_token''',
      ));
  static String? refreshToken(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.refresh_token''',
      ));
  static String? phoneNumber(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.data.phone_number''',
      ));
  static bool? isActive(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.data.is_active''',
      ));
  static String? dateJoined(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.data.date_joined''',
      ));
  static String? profilePicture(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.data.profile_picture''',
      ));
}

class UpdateUserCall {
  static Future<ApiCallResponse> call({
    String? fullName = '',
    String? authToken = '',
  }) async {
    final ffApiRequestBody = '''
{
  "full_name": "${escapeStringForJson(fullName)}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'Update User ',
      apiUrl: 'https://8e8e110e794d.ngrok-free.app/api/v1/users/update_user/',
      callType: ApiCallType.PATCH,
      headers: {
        'accept': 'application/json',
        'Content-Type': 'application/json',
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class ForgotPasswordCall {
  static Future<ApiCallResponse> call({
    String? phoneNumber = '',
  }) async {
    final ffApiRequestBody = '''
{
  "phone_number": "${escapeStringForJson(phoneNumber)}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'Forgot Password',
      apiUrl:
          'https://8e8e110e794d.ngrok-free.app/api/v1/users/send_password_forgot_request/',
      callType: ApiCallType.POST,
      headers: {
        'accept': 'application/json',
        'Content-Type': 'application/json',
        'X-CSRFTOKEN':
            'qcDooMAN0UupGtOsE4BeU0Q80QNf6GBaPKFj8CBgHQL2MHczSZ9bKeHNhK1Iyde3',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static List<String>? invalidNumber(dynamic response) => (getJsonField(
        response,
        r'''$.phone_number''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
}

class UpdatePasswordCall {
  static Future<ApiCallResponse> call({
    String? phoneNumber = '',
    String? password = '',
    String? confirmPassword = '',
  }) async {
    final ffApiRequestBody = '''
{
  "phone_number": "${escapeStringForJson(phoneNumber)}",
  "password": "${escapeStringForJson(password)}",
  "confirm_password": "${escapeStringForJson(confirmPassword)}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'Update Password',
      apiUrl:
          'https://8e8e110e794d.ngrok-free.app/api/v1/users/set_new_password/',
      callType: ApiCallType.POST,
      headers: {
        'accept': 'application/json',
        'Content-Type': 'application/json',
        'X-CSRFTOKEN':
            'GllcomFK3VXB7R5xvuAB9MTXMGkAyub85Tn78cGdKReed5tEJp8yZ0KC3Ay301O1',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class GetADsCall {
  static Future<ApiCallResponse> call({
    String? authToken = '',
  }) async {
    return ApiManager.instance.makeApiCall(
      callName: 'Get ADs',
      apiUrl: 'https://8e8e110e794d.ngrok-free.app/api/v1/ads/',
      callType: ApiCallType.GET,
      headers: {
        'accept': 'application/json',
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class GetCategoryCall {
  static Future<ApiCallResponse> call({
    String? authToken = '',
  }) async {
    return ApiManager.instance.makeApiCall(
      callName: 'Get Category',
      apiUrl: 'https://8e8e110e794d.ngrok-free.app/api/v1/categories/',
      callType: ApiCallType.GET,
      headers: {
        'accept': 'application/json',
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class GetCountryCall {
  static Future<ApiCallResponse> call({
    String? authToken = '',
  }) async {
    return ApiManager.instance.makeApiCall(
      callName: 'Get  Country',
      apiUrl: 'https://8e8e110e794d.ngrok-free.app/api/v1/countries/',
      callType: ApiCallType.GET,
      headers: {
        'accept': 'application/json',
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class GetPointsPackCall {
  static Future<ApiCallResponse> call({
    String? authToken = '',
  }) async {
    return ApiManager.instance.makeApiCall(
      callName: 'Get Points Pack',
      apiUrl: 'https://8e8e110e794d.ngrok-free.app/api/v1/point-packs/',
      callType: ApiCallType.GET,
      headers: {
        'accept': 'application/json',
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class LogoutCall {
  static Future<ApiCallResponse> call({
    String? refreshToken = '',
    String? authToken = '',
  }) async {
    final ffApiRequestBody = '''
{
  "refresh": "${escapeStringForJson(refreshToken)}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'Logout',
      apiUrl: 'https://8e8e110e794d.ngrok-free.app/api/v1/logout/',
      callType: ApiCallType.POST,
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class RefreshTokenCall {
  static Future<ApiCallResponse> call({
    String? refresh = '',
  }) async {
    final ffApiRequestBody = '''
{
  "refresh": "${escapeStringForJson(refresh)}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'Refresh Token',
      apiUrl: 'https://7a923d971a1a.ngrok-free.app/api/v1/token/refresh/',
      callType: ApiCallType.POST,
      headers: {
        'accept': 'application/json',
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static String? newAccesToken(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.access''',
      ));
}

class ApiPagingParams {
  int nextPageNumber = 0;
  int numItems = 0;
  dynamic lastResponse;

  ApiPagingParams({
    required this.nextPageNumber,
    required this.numItems,
    required this.lastResponse,
  });

  @override
  String toString() =>
      'PagingParams(nextPageNumber: $nextPageNumber, numItems: $numItems, lastResponse: $lastResponse,)';
}

String _toEncodable(dynamic item) {
  return item;
}

String _serializeList(List? list) {
  list ??= <String>[];
  try {
    return json.encode(list, toEncodable: _toEncodable);
  } catch (_) {
    if (kDebugMode) {
      print("List serialization failed. Returning empty list.");
    }
    return '[]';
  }
}

String _serializeJson(dynamic jsonVar, [bool isList = false]) {
  jsonVar ??= (isList ? [] : {});
  try {
    return json.encode(jsonVar, toEncodable: _toEncodable);
  } catch (_) {
    if (kDebugMode) {
      print("Json serialization failed. Returning empty json.");
    }
    return isList ? '[]' : '{}';
  }
}

String? escapeStringForJson(String? input) {
  if (input == null) {
    return null;
  }
  return input
      .replaceAll('\\', '\\\\')
      .replaceAll('"', '\\"')
      .replaceAll('\n', '\\n')
      .replaceAll('\t', '\\t');
}
