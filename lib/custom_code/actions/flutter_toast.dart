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

import 'package:google_fonts/google_fonts.dart';

import '../../component/notification_container/notification_container_widget.dart';
import 'index.dart'; // Imports other custom actions

Future flutterToast(BuildContext context, String? message, Color? textcolor,
    Color? backgroundcolor, String? title, String? time) async {
  final overlay = Overlay.of(context);
  if (overlay == null) return;

  final animationController = AnimationController(
    vsync: Navigator.of(context),
    duration: const Duration(milliseconds: 300),
  );

  final animation = CurvedAnimation(
    parent: animationController,
    curve: Curves.easeOutCubic,
  );

  final slideAnimation = Tween<Offset>(
    begin: const Offset(0, -1), // Start fully above the screen
    end: const Offset(0, 0), // Slide to top edge (0 = top)
  ).animate(animation);

  final overlayEntry = OverlayEntry(
    builder: (_) => Positioned(
      top: 0,
      left: 0,
      right: 0,
      child: SafeArea(
        child: AnimatedBuilder(
          animation: animation,
          builder: (context, child) => SlideTransition(
            position: slideAnimation,
            child: Material(
              color: Colors.transparent,
              child: NotificationContainerWidget(
                title: title,
                time: time,
              ),
            ),
          ),
        ),
      ),
    ),
  );

  overlay.insert(overlayEntry);
  animationController.forward();

  await Future.delayed(const Duration(seconds: 3));

  await animationController.reverse();
  overlayEntry.remove();
  animationController.dispose();
}
