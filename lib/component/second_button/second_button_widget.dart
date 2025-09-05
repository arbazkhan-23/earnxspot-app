import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'second_button_model.dart';
export 'second_button_model.dart';

class SecondButtonWidget extends StatefulWidget {
  const SecondButtonWidget({
    super.key,
    required this.width,
    required this.height,
    required this.radius,
    required this.text,
    required this.textcolor,
  });

  final double? width;
  final double? height;
  final double? radius;
  final String? text;
  final Color? textcolor;

  @override
  State<SecondButtonWidget> createState() => _SecondButtonWidgetState();
}

class _SecondButtonWidgetState extends State<SecondButtonWidget> {
  late SecondButtonModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => SecondButtonModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Stack(
        alignment: AlignmentDirectional(0.0, 0.0),
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(valueOrDefault<double>(
              widget!.radius,
              0.0,
            )),
            child: Image.asset(
              'assets/images/Frame_13.png',
              width: widget!.width,
              height: widget!.height,
              fit: BoxFit.fill,
            ),
          ),
          Text(
            valueOrDefault<String>(
              widget!.text,
              'text',
            ),
            style: FlutterFlowTheme.of(context).bodyMedium.override(
                  font: GoogleFonts.dmSans(
                    fontWeight: FontWeight.w500,
                    fontStyle:
                        FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                  ),
                  color: widget!.textcolor,
                  letterSpacing: 0.0,
                  fontWeight: FontWeight.w500,
                  fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                ),
          ),
        ],
      ),
    );
  }
}
