// lib/login/login_page/login_page_model.dart
import 'package:flutter/material.dart';
import '/flutter_flow/flutter_flow_model.dart';
import 'package:firebase_auth/firebase_auth.dart';

class LoginPageModel extends FlutterFlowModel {
  /// Form key
  final formKey = GlobalKey<FormState>();

  /// Text controllers & focus nodes
  TextEditingController? emailController;
  FocusNode? emailFocusNode;
  String? Function(BuildContext, String?)? emailValidator;

  TextEditingController? passwordController;
  FocusNode? passwordFocusNode;
  String? Function(BuildContext, String?)? passwordValidator;

  /// Password visibility toggle
  bool passwordVisibility = false;

  @override
  void initState(BuildContext context) {
    passwordVisibility = false;

    emailController ??= TextEditingController();
    emailFocusNode ??= FocusNode();
    emailValidator = _emailValidator;

    passwordController ??= TextEditingController();
    passwordFocusNode ??= FocusNode();
    passwordValidator = _passwordValidator;
  }

  // 🔹 Email validator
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

  // 🔹 Password validator
  String? _passwordValidator(BuildContext context, String? value) {
    if (value == null || value.isEmpty) {
      return 'Password is required';
    }
    if (value.length < 6) {
      return 'Password must be at least 6 characters';
    }
    return null;
  }

  /// 🔹 Firebase login method
  Future<User?> signInWithEmailPassword({
    required String email,
    required String password,
  }) async {
    try {
      final credential = await FirebaseAuth.instance
          .signInWithEmailAndPassword(email: email, password: password);
      return credential.user;
    } on FirebaseAuthException catch (e) {
      debugPrint('Login error: ${e.code} → ${e.message}');
      rethrow;
    }
  }

  @override
  void dispose() {
    emailController?.dispose();
    emailFocusNode?.dispose();

    passwordController?.dispose();
    passwordFocusNode?.dispose();
  }
}
