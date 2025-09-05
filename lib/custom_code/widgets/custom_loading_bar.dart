// Automatic FlutterFlow imports
import '/backend/schema/structs/index.dart';
import '/actions/actions.dart' as action_blocks;
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom widgets
import '/custom_code/actions/index.dart'; // Imports custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart';
// Begin custom widget code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'index.dart'; // Imports other custom widgets

import 'dart:ui';

class CustomLoadingBar extends StatefulWidget {
  const CustomLoadingBar({
    super.key,
    this.width,
    this.height,
    this.size,
    this.loadercolor,
  });

  final double? width;
  final double? height;
  final double? size;
  final Color? loadercolor;
  @override
  State<CustomLoadingBar> createState() => _CustomLoadingBarState();
}

class _CustomLoadingBarState extends State<CustomLoadingBar> {
  @override
  Widget build(BuildContext context) {
    return CircularProgressIndicator(
      strokeWidth: widget.size ?? 4.0, // Default size if none is provided
      valueColor: AlwaysStoppedAnimation<Color>(
          widget.loadercolor!), // Set the color to white
    );
  }
}
