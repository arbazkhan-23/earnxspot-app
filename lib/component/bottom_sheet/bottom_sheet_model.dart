import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'bottom_sheet_widget.dart' show BottomSheetWidget;
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class BottomSheetModel extends FlutterFlowModel<BottomSheetWidget> {
  ///  Local state fields for this component.

  List<dynamic> allLocations = [];
  void addToAllLocations(dynamic item) => allLocations.add(item);
  void removeFromAllLocations(dynamic item) => allLocations.remove(item);
  void removeAtIndexFromAllLocations(int index) => allLocations.removeAt(index);
  void insertAtIndexInAllLocations(int index, dynamic item) =>
      allLocations.insert(index, item);
  void updateAllLocationsAtIndex(int index, Function(dynamic) updateFn) =>
      allLocations[index] = updateFn(allLocations[index]);

  List<dynamic> allCategory = [];
  void addToAllCategory(dynamic item) => allCategory.add(item);
  void removeFromAllCategory(dynamic item) => allCategory.remove(item);
  void removeAtIndexFromAllCategory(int index) => allCategory.removeAt(index);
  void insertAtIndexInAllCategory(int index, dynamic item) =>
      allCategory.insert(index, item);
  void updateAllCategoryAtIndex(int index, Function(dynamic) updateFn) =>
      allCategory[index] = updateFn(allCategory[index]);

  List<String> allRating = [
    'All',
    '1 Star',
    '2 Star',
    '3 Star',
    '4 Star',
    '5 Star'
  ];
  void addToAllRating(String item) => allRating.add(item);
  void removeFromAllRating(String item) => allRating.remove(item);
  void removeAtIndexFromAllRating(int index) => allRating.removeAt(index);
  void insertAtIndexInAllRating(int index, String item) =>
      allRating.insert(index, item);
  void updateAllRatingAtIndex(int index, Function(String) updateFn) =>
      allRating[index] = updateFn(allRating[index]);

  String cats = 'All';

  String locs = 'All';

  String rats = 'All';

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
