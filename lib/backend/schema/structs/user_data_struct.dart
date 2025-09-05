// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class UserDataStruct extends BaseStruct {
  UserDataStruct({
    String? userName,
    String? phoneNumber,
    String? accessToken,
    int? id,
    String? refreshToken,
    String? isActive,
    String? dateJoined,
    String? profilePicture,
  })  : _userName = userName,
        _phoneNumber = phoneNumber,
        _accessToken = accessToken,
        _id = id,
        _refreshToken = refreshToken,
        _isActive = isActive,
        _dateJoined = dateJoined,
        _profilePicture = profilePicture;

  // "UserName" field.
  String? _userName;
  String get userName => _userName ?? '';
  set userName(String? val) => _userName = val;

  bool hasUserName() => _userName != null;

  // "PhoneNumber" field.
  String? _phoneNumber;
  String get phoneNumber => _phoneNumber ?? '';
  set phoneNumber(String? val) => _phoneNumber = val;

  bool hasPhoneNumber() => _phoneNumber != null;

  // "AccessToken" field.
  String? _accessToken;
  String get accessToken => _accessToken ?? '';
  set accessToken(String? val) => _accessToken = val;

  bool hasAccessToken() => _accessToken != null;

  // "Id" field.
  int? _id;
  int get id => _id ?? 0;
  set id(int? val) => _id = val;

  void incrementId(int amount) => id = id + amount;

  bool hasId() => _id != null;

  // "RefreshToken" field.
  String? _refreshToken;
  String get refreshToken => _refreshToken ?? '';
  set refreshToken(String? val) => _refreshToken = val;

  bool hasRefreshToken() => _refreshToken != null;

  // "IsActive" field.
  String? _isActive;
  String get isActive => _isActive ?? '';
  set isActive(String? val) => _isActive = val;

  bool hasIsActive() => _isActive != null;

  // "DateJoined" field.
  String? _dateJoined;
  String get dateJoined => _dateJoined ?? '';
  set dateJoined(String? val) => _dateJoined = val;

  bool hasDateJoined() => _dateJoined != null;

  // "profilePicture" field.
  String? _profilePicture;
  String get profilePicture => _profilePicture ?? '';
  set profilePicture(String? val) => _profilePicture = val;

  bool hasProfilePicture() => _profilePicture != null;

  static UserDataStruct fromMap(Map<String, dynamic> data) => UserDataStruct(
        userName: data['UserName'] as String?,
        phoneNumber: data['PhoneNumber'] as String?,
        accessToken: data['AccessToken'] as String?,
        id: castToType<int>(data['Id']),
        refreshToken: data['RefreshToken'] as String?,
        isActive: data['IsActive'] as String?,
        dateJoined: data['DateJoined'] as String?,
        profilePicture: data['profilePicture'] as String?,
      );

  static UserDataStruct? maybeFromMap(dynamic data) =>
      data is Map ? UserDataStruct.fromMap(data.cast<String, dynamic>()) : null;

  Map<String, dynamic> toMap() => {
        'UserName': _userName,
        'PhoneNumber': _phoneNumber,
        'AccessToken': _accessToken,
        'Id': _id,
        'RefreshToken': _refreshToken,
        'IsActive': _isActive,
        'DateJoined': _dateJoined,
        'profilePicture': _profilePicture,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'UserName': serializeParam(
          _userName,
          ParamType.String,
        ),
        'PhoneNumber': serializeParam(
          _phoneNumber,
          ParamType.String,
        ),
        'AccessToken': serializeParam(
          _accessToken,
          ParamType.String,
        ),
        'Id': serializeParam(
          _id,
          ParamType.int,
        ),
        'RefreshToken': serializeParam(
          _refreshToken,
          ParamType.String,
        ),
        'IsActive': serializeParam(
          _isActive,
          ParamType.String,
        ),
        'DateJoined': serializeParam(
          _dateJoined,
          ParamType.String,
        ),
        'profilePicture': serializeParam(
          _profilePicture,
          ParamType.String,
        ),
      }.withoutNulls;

  static UserDataStruct fromSerializableMap(Map<String, dynamic> data) =>
      UserDataStruct(
        userName: deserializeParam(
          data['UserName'],
          ParamType.String,
          false,
        ),
        phoneNumber: deserializeParam(
          data['PhoneNumber'],
          ParamType.String,
          false,
        ),
        accessToken: deserializeParam(
          data['AccessToken'],
          ParamType.String,
          false,
        ),
        id: deserializeParam(
          data['Id'],
          ParamType.int,
          false,
        ),
        refreshToken: deserializeParam(
          data['RefreshToken'],
          ParamType.String,
          false,
        ),
        isActive: deserializeParam(
          data['IsActive'],
          ParamType.String,
          false,
        ),
        dateJoined: deserializeParam(
          data['DateJoined'],
          ParamType.String,
          false,
        ),
        profilePicture: deserializeParam(
          data['profilePicture'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'UserDataStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is UserDataStruct &&
        userName == other.userName &&
        phoneNumber == other.phoneNumber &&
        accessToken == other.accessToken &&
        id == other.id &&
        refreshToken == other.refreshToken &&
        isActive == other.isActive &&
        dateJoined == other.dateJoined &&
        profilePicture == other.profilePicture;
  }

  @override
  int get hashCode => const ListEquality().hash([
        userName,
        phoneNumber,
        accessToken,
        id,
        refreshToken,
        isActive,
        dateJoined,
        profilePicture
      ]);
}

UserDataStruct createUserDataStruct({
  String? userName,
  String? phoneNumber,
  String? accessToken,
  int? id,
  String? refreshToken,
  String? isActive,
  String? dateJoined,
  String? profilePicture,
}) =>
    UserDataStruct(
      userName: userName,
      phoneNumber: phoneNumber,
      accessToken: accessToken,
      id: id,
      refreshToken: refreshToken,
      isActive: isActive,
      dateJoined: dateJoined,
      profilePicture: profilePicture,
    );
