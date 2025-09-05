import '/component/app_button/app_button_widget.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/actions/actions.dart' as action_blocks;
import '/index.dart';
import 'payment_method_widget.dart' show PaymentMethodWidget;
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class PaymentMethodModel extends FlutterFlowModel<PaymentMethodWidget> {
  ///  Local state fields for this page.

  bool? paypal = true;

  bool? giftcard;

  String selectedgiftcard = 'Googlepay';

  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // State field(s) for carndNumber widget.
  FocusNode? carndNumberFocusNode;
  TextEditingController? carndNumberTextController;
  String? Function(BuildContext, String?)? carndNumberTextControllerValidator;
  String? _carndNumberTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Card Number is required';
    }

    return null;
  }

  // State field(s) for cardHolderName widget.
  FocusNode? cardHolderNameFocusNode;
  TextEditingController? cardHolderNameTextController;
  String? Function(BuildContext, String?)?
      cardHolderNameTextControllerValidator;
  String? _cardHolderNameTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Enter card holder name is required';
    }

    return null;
  }

  // State field(s) for expiryDate widget.
  FocusNode? expiryDateFocusNode;
  TextEditingController? expiryDateTextController;
  String? Function(BuildContext, String?)? expiryDateTextControllerValidator;
  String? _expiryDateTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Enter expiry date is required';
    }

    return null;
  }

  // State field(s) for cvv widget.
  FocusNode? cvvFocusNode;
  TextEditingController? cvvTextController;
  String? Function(BuildContext, String?)? cvvTextControllerValidator;
  String? _cvvTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Enter cvv is required';
    }

    return null;
  }

  // Model for appButton component.
  late AppButtonModel appButtonModel;

  @override
  void initState(BuildContext context) {
    carndNumberTextControllerValidator = _carndNumberTextControllerValidator;
    cardHolderNameTextControllerValidator =
        _cardHolderNameTextControllerValidator;
    expiryDateTextControllerValidator = _expiryDateTextControllerValidator;
    cvvTextControllerValidator = _cvvTextControllerValidator;
    appButtonModel = createModel(context, () => AppButtonModel());
  }

  @override
  void dispose() {
    carndNumberFocusNode?.dispose();
    carndNumberTextController?.dispose();

    cardHolderNameFocusNode?.dispose();
    cardHolderNameTextController?.dispose();

    expiryDateFocusNode?.dispose();
    expiryDateTextController?.dispose();

    cvvFocusNode?.dispose();
    cvvTextController?.dispose();

    appButtonModel.dispose();
  }
}
