// Automatic FlutterFlow imports
import '/backend/schema/structs/index.dart';
import '/actions/actions.dart' as action_blocks;
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart';
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'index.dart'; // Imports other custom actions

import 'package:http/http.dart' as http;
import 'package:http_parser/http_parser.dart';
import 'package:mime/mime.dart';

Future<dynamic> patchUserProfile(FFUploadedFile imageFile) async {
  // Add your function code here!
  final uri = Uri.parse(
      'https://7a923d971a1a.ngrok-free.app/api/v1/users/update_user/');
  try {
    final request = http.MultipartRequest('PATCH', uri);

    // File (only if provided)
    if (imageFile != null && imageFile.bytes != null) {
      final guessedMime = lookupMimeType(imageFile.name ?? 'file.jpg',
              headerBytes: imageFile.bytes) ??
          'application/octet-stream';
      final mediaType = MediaType.parse(guessedMime);

      request.files.add(http.MultipartFile.fromBytes(
        'profile_picture', // <-- backend field name
        imageFile.bytes!,
        filename: imageFile.name ?? 'upload.jpg',
        contentType: mediaType,
      ));
    }

    // Headers
    request.headers['accept'] = 'application/json';

    if (FFAppState().UserInfo.accessToken != null &&
        FFAppState().UserInfo.accessToken.isNotEmpty) {
      request.headers['Authorization'] =
          'Bearer ${FFAppState().UserInfo.accessToken}';
    }

    final streamed = await request.send();
    final resp = await http.Response.fromStream(streamed);

    Map<String, dynamic>? bodyJson;
    try {
      bodyJson = resp.body.isNotEmpty ? jsonDecode(resp.body) : null;
    } catch (_) {
      bodyJson = {'raw': resp.body};
    }

    final ok = resp.statusCode >= 200 && resp.statusCode < 300;

    return {
      'statusCode': resp.statusCode,
      'ok': ok,
      'success': true,
      'body': bodyJson,
      'headers': resp.headers,
    };
  } catch (e, st) {
    debugPrint('❌ PATCH error: $e\n$st');
    return {
      'statusCode': 0,
      'ok': false,
      'error': e.toString(),
    };
  }
}
