import 'dart:convert';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:timeago/timeago.dart' as timeago;
import 'lat_lng.dart';
import 'place.dart';
import 'uploaded_file.dart';
import '/backend/schema/structs/index.dart';

List<dynamic> addAllinList(List<dynamic> list) {
  list.insert(0, {"id": 0, "slug": "all", "name": "All"});
  return list;
}

DateTime convertToDAteTime(String time) {
  return DateTime.parse(time);
}

List<dynamic> filterAds(
  List<dynamic> ads,
  String category,
  String location,
  String rating,
) {
  return ads
      .where((element) =>
          (category == "All") ? true : element["category"]["name"] == category)
      .where((element) =>
          (location == "All") ? true : element["country"]["name"] == location)
      .where((element) => (rating == "All")
          ? true
          : element["average_ratting"] == int.parse(rating.split(" ")[0]))
      .toList();
}
