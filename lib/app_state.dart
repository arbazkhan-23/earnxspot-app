import 'package:flutter/material.dart';
import '/backend/schema/structs/index.dart';
import '/backend/api_requests/api_manager.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'flutter_flow/flutter_flow_util.dart';

class FFAppState extends ChangeNotifier {
  static FFAppState _instance = FFAppState._internal();

  factory FFAppState() {
    return _instance;
  }

  FFAppState._internal();

  static void reset() {
    _instance = FFAppState._internal();
  }

  Future initializePersistedState() async {
    prefs = await SharedPreferences.getInstance();
    _safeInit(() {
      if (prefs.containsKey('ff_UserInfo')) {
        try {
          final serializedData = prefs.getString('ff_UserInfo') ?? '{}';
          _UserInfo =
              UserDataStruct.fromSerializableMap(jsonDecode(serializedData));
        } catch (e) {
          print("Can't decode persisted data type. Error: $e.");
        }
      }
    });
  }

  void update(VoidCallback callback) {
    callback();
    notifyListeners();
  }

  late SharedPreferences prefs;

  String _name = '';
  String get name => _name;
  set name(String value) {
    _name = value;
  }

  List<String> _countries = ['All', 'USA', 'Africa', 'New Zealand', 'India'];
  List<String> get countries => _countries;
  set countries(List<String> value) {
    _countries = value;
  }

  void addToCountries(String value) {
    countries.add(value);
  }

  void removeFromCountries(String value) {
    countries.remove(value);
  }

  void removeAtIndexFromCountries(int index) {
    countries.removeAt(index);
  }

  void updateCountriesAtIndex(
    int index,
    String Function(String) updateFn,
  ) {
    countries[index] = updateFn(_countries[index]);
  }

  void insertAtIndexInCountries(int index, String value) {
    countries.insert(index, value);
  }

  List<String> _categories = [
    'All',
    'Technology',
    'LifeStyle',
    'Travel',
    'News'
  ];
  List<String> get categories => _categories;
  set categories(List<String> value) {
    _categories = value;
  }

  void addToCategories(String value) {
    categories.add(value);
  }

  void removeFromCategories(String value) {
    categories.remove(value);
  }

  void removeAtIndexFromCategories(int index) {
    categories.removeAt(index);
  }

  void updateCategoriesAtIndex(
    int index,
    String Function(String) updateFn,
  ) {
    categories[index] = updateFn(_categories[index]);
  }

  void insertAtIndexInCategories(int index, String value) {
    categories.insert(index, value);
  }

  List<String> _adds = [];
  List<String> get adds => _adds;
  set adds(List<String> value) {
    _adds = value;
  }

  void addToAdds(String value) {
    adds.add(value);
  }

  void removeFromAdds(String value) {
    adds.remove(value);
  }

  void removeAtIndexFromAdds(int index) {
    adds.removeAt(index);
  }

  void updateAddsAtIndex(
    int index,
    String Function(String) updateFn,
  ) {
    adds[index] = updateFn(_adds[index]);
  }

  void insertAtIndexInAdds(int index, String value) {
    adds.insert(index, value);
  }

  String _copyCode = 'aBCdeFgH12!2asdd12';
  String get copyCode => _copyCode;
  set copyCode(String value) {
    _copyCode = value;
  }

  bool _opacity = false;
  bool get opacity => _opacity;
  set opacity(bool value) {
    _opacity = value;
  }

  bool _show = false;
  bool get show => _show;
  set show(bool value) {
    _show = value;
  }

  List<String> _eventType = ['All', 'Cars', 'Fashion', 'News', 'Ai'];
  List<String> get eventType => _eventType;
  set eventType(List<String> value) {
    _eventType = value;
  }

  void addToEventType(String value) {
    eventType.add(value);
  }

  void removeFromEventType(String value) {
    eventType.remove(value);
  }

  void removeAtIndexFromEventType(int index) {
    eventType.removeAt(index);
  }

  void updateEventTypeAtIndex(
    int index,
    String Function(String) updateFn,
  ) {
    eventType[index] = updateFn(_eventType[index]);
  }

  void insertAtIndexInEventType(int index, String value) {
    eventType.insert(index, value);
  }

  List<String> _taskCategory = [
    'All',
    'Technology',
    'Ai',
    'News',
    'Food',
    'Games'
  ];
  List<String> get taskCategory => _taskCategory;
  set taskCategory(List<String> value) {
    _taskCategory = value;
  }

  void addToTaskCategory(String value) {
    taskCategory.add(value);
  }

  void removeFromTaskCategory(String value) {
    taskCategory.remove(value);
  }

  void removeAtIndexFromTaskCategory(int index) {
    taskCategory.removeAt(index);
  }

  void updateTaskCategoryAtIndex(
    int index,
    String Function(String) updateFn,
  ) {
    taskCategory[index] = updateFn(_taskCategory[index]);
  }

  void insertAtIndexInTaskCategory(int index, String value) {
    taskCategory.insert(index, value);
  }

  String _PhoneNumber = '';
  String get PhoneNumber => _PhoneNumber;
  set PhoneNumber(String value) {
    _PhoneNumber = value;
  }

  String _CountryCode = '';
  String get CountryCode => _CountryCode;
  set CountryCode(String value) {
    _CountryCode = value;
  }

  UserDataStruct _UserInfo = UserDataStruct();
  UserDataStruct get UserInfo => _UserInfo;
  set UserInfo(UserDataStruct value) {
    _UserInfo = value;
    prefs.setString('ff_UserInfo', value.serialize());
  }

  void updateUserInfoStruct(Function(UserDataStruct) updateFn) {
    updateFn(_UserInfo);
    prefs.setString('ff_UserInfo', _UserInfo.serialize());
  }

  String _CategoryFilter = 'All';
  String get CategoryFilter => _CategoryFilter;
  set CategoryFilter(String value) {
    _CategoryFilter = value;
  }

  String _LocationFilter = 'All';
  String get LocationFilter => _LocationFilter;
  set LocationFilter(String value) {
    _LocationFilter = value;
  }

  String _RatingFilter = 'All';
  String get RatingFilter => _RatingFilter;
  set RatingFilter(String value) {
    _RatingFilter = value;
  }
}

void _safeInit(Function() initializeField) {
  try {
    initializeField();
  } catch (_) {}
}

Future _safeInitAsync(Function() initializeField) async {
  try {
    await initializeField();
  } catch (_) {}
}
