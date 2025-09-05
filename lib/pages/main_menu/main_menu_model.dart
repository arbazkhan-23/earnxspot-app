import '/backend/api_requests/api_calls.dart';
import '/backend/schema/structs/index.dart';
import '/component/bottom_sheet/bottom_sheet_widget.dart';
import '/component/floating_action_button/floating_action_button_widget.dart';
import '/component/options_balls/options_balls_widget.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/actions/actions.dart' as action_blocks;
import '/flutter_flow/custom_functions.dart' as functions;
import '/flutter_flow/random_data_util.dart' as random_data;
import '/index.dart';
import 'main_menu_widget.dart' show MainMenuWidget;
import 'package:carousel_slider/carousel_slider.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class MainMenuModel extends FlutterFlowModel<MainMenuWidget> {
  ///  Local state fields for this page.

  bool? selectPlay;

  bool selectGallery = true;

  bool? fab;

  bool? coins;

  String? username;

  List<dynamic> categorylist = [];
  void addToCategorylist(dynamic item) => categorylist.add(item);
  void removeFromCategorylist(dynamic item) => categorylist.remove(item);
  void removeAtIndexFromCategorylist(int index) => categorylist.removeAt(index);
  void insertAtIndexInCategorylist(int index, dynamic item) =>
      categorylist.insert(index, item);
  void updateCategorylistAtIndex(int index, Function(dynamic) updateFn) =>
      categorylist[index] = updateFn(categorylist[index]);

  List<dynamic> countrylist = [];
  void addToCountrylist(dynamic item) => countrylist.add(item);
  void removeFromCountrylist(dynamic item) => countrylist.remove(item);
  void removeAtIndexFromCountrylist(int index) => countrylist.removeAt(index);
  void insertAtIndexInCountrylist(int index, dynamic item) =>
      countrylist.insert(index, item);
  void updateCountrylistAtIndex(int index, Function(dynamic) updateFn) =>
      countrylist[index] = updateFn(countrylist[index]);

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Backend Call - API (Get  Country)] action in mainMenu widget.
  ApiCallResponse? apiResulty80;
  // Stores action output result for [Backend Call - API (Get Category)] action in mainMenu widget.
  ApiCallResponse? categoryList;
  // State field(s) for Carousel widget.
  CarouselSliderController? carouselController;
  int carouselCurrentIndex = 0;

  // State field(s) for Carousel2 widget.
  CarouselSliderController? carousel2Controller;
  int carousel2CurrentIndex = 0;

  // Model for floatingActionButton component.
  late FloatingActionButtonModel floatingActionButtonModel;
  // Model for optionsBalls component.
  late OptionsBallsModel optionsBallsModel;
  // Stores action output result for [Backend Call - API (Logout)] action in Container widget.
  ApiCallResponse? logoutSuccess;

  @override
  void initState(BuildContext context) {
    floatingActionButtonModel =
        createModel(context, () => FloatingActionButtonModel());
    optionsBallsModel = createModel(context, () => OptionsBallsModel());
  }

  @override
  void dispose() {
    floatingActionButtonModel.dispose();
    optionsBallsModel.dispose();
  }
}
