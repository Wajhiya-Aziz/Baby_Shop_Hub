import 'package:flutter/material.dart';
import '/flutter_flow/flutter_flow_model.dart';
import 'package:firebase_auth/firebase_auth.dart';

class SignupPageModel extends FlutterFlowModel {
  /// Form key
  final formKey = GlobalKey<FormState>();

  /// Text controllers & focus nodes
  TextEditingController? textController1;
  FocusNode? textFieldFocusNode1;
  String? Function(BuildContext, String?)? textController1Validator;

  TextEditingController? textController2;
  FocusNode? textFieldFocusNode2;
  String? Function(BuildContext, String?)? textController2Validator;

  TextEditingController? textController3;
  FocusNode? textFieldFocusNode3;
  String? Function(BuildContext, String?)? textController3Validator;

  TextEditingController? textController4;
  FocusNode? textFieldFocusNode4;
  String? Function(BuildContext, String?)? textController4Validator;

  /// Password visibility toggle
  bool passwordVisibility = false;

  @override
  void initState(BuildContext context) {
    passwordVisibility = false;

    textController1Validator = _firstNameValidator;
    textController2Validator = _lastNameValidator;
    textController3Validator = _emailValidator;
    textController4Validator = _passwordValidator;
  }

  // Validators
  String? _firstNameValidator(BuildContext context, String? value) {
    if (value == null || value.isEmpty) {
      return 'First name is required';
    }
    return null;
  }

  String? _lastNameValidator(BuildContext context, String? value) {
    if (value == null || value.isEmpty) {
      return 'Last name is required';
    }
    return null;
  }

  String? _emailValidator(BuildContext context, String? value) {
    if (value == null || value.isEmpty) {
      return 'Email is required';
    }
    final emailRegex = RegExp(r'^[^@]+@[^@]+\.[^@]+');
    if (!emailRegex.hasMatch(value)) {
      return 'Enter a valid email address';
    }
    return null;
  }

  String? _passwordValidator(BuildContext context, String? value) {
    if (value == null || value.isEmpty) {
      return 'Password is required';
    }
    if (value.length < 6) {
      return 'Password must be at least 6 characters';
    }
    return null;
  }

  /// Register method
  Future<User?> registerWithEmailPassword({
    required String email,
    required String password,
    required String firstName,
    required String lastName,
  }) async {
    try {
      final credential = await FirebaseAuth.instance
          .createUserWithEmailAndPassword(email: email, password: password);
      return credential.user;
    } catch (e) {
      debugPrint('Registration error: $e');
      rethrow;
    }
  }

  @override
  void dispose() {
    textController1?.dispose();
    textFieldFocusNode1?.dispose();

    textController2?.dispose();
    textFieldFocusNode2?.dispose();

    textController3?.dispose();
    textFieldFocusNode3?.dispose();

    textController4?.dispose();
    textFieldFocusNode4?.dispose();
  }
}
