import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/custom_code/widgets/index.dart' as custom_widgets;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'app_button_model.dart';
export 'app_button_model.dart';

class AppButtonWidget extends StatefulWidget {
  const AppButtonWidget({
    super.key,
    required this.width,
    required this.height,
    required this.radius,
    required this.isWhite,
    required this.text,
    required this.action,
    required this.textColor,
  });

  final double? width;
  final double? height;
  final double? radius;
  final bool? isWhite;
  final String? text;
  final Future Function()? action;
  final Color? textColor;

  @override
  State<AppButtonWidget> createState() => _AppButtonWidgetState();
}

class _AppButtonWidgetState extends State<AppButtonWidget> {
  late AppButtonModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => AppButtonModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      splashColor: Colors.transparent,
      focusColor: Colors.transparent,
      hoverColor: Colors.transparent,
      highlightColor: Colors.transparent,
      onTap: () async {
        _model.isLoading = true;
        safeSetState(() {});
        await widget.action?.call();
        _model.isLoading = false;
        safeSetState(() {});
      },
      child: Container(
        width: valueOrDefault<double>(
          widget!.width,
          343.0,
        ),
        height: valueOrDefault<double>(
          widget!.height,
          45.0,
        ),
        child: Stack(
          alignment: AlignmentDirectional(0.0, 0.0),
          children: [
            if (!widget!.isWhite!)
              ClipRRect(
                borderRadius: BorderRadius.circular(valueOrDefault<double>(
                  widget!.radius,
                  0.0,
                )),
                child: Image.asset(
                  'assets/images/greenButton.png',
                  width: widget!.width,
                  height: widget!.height,
                  fit: BoxFit.fill,
                ),
              ),
            if (widget!.isWhite ?? true)
              ClipRRect(
                borderRadius: BorderRadius.circular(valueOrDefault<double>(
                  widget!.radius,
                  0.0,
                )),
                child: Image.asset(
                  'assets/images/whiteButton.png',
                  width: widget!.width,
                  height: widget!.height,
                  fit: BoxFit.fill,
                ),
              ),
            Align(
              alignment: AlignmentDirectional(0.0, 0.0),
              child: Builder(
                builder: (context) {
                  if (_model.isLoading) {
                    return Container(
                      width: 30.0,
                      height: 30.0,
                      child: custom_widgets.CustomLoadingBar(
                        width: 30.0,
                        height: 30.0,
                        size: 4.0,
                        loadercolor: widget!.isWhite!
                            ? Color(0xFF0ACA87)
                            : FlutterFlowTheme.of(context).secondaryBackground,
                      ),
                    );
                  } else {
                    return Text(
                      valueOrDefault<String>(
                        widget!.text,
                        'text',
                      ),
                      style: FlutterFlowTheme.of(context).bodyMedium.override(
                            font: GoogleFonts.dmSans(
                              fontWeight: FontWeight.w500,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .fontStyle,
                            ),
                            color: widget!.textColor,
                            letterSpacing: 0.0,
                            fontWeight: FontWeight.w500,
                            fontStyle: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .fontStyle,
                          ),
                    );
                  }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
