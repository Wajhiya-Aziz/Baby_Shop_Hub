import '/flutter_flow/flutter_flow_animations.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'login_page_model.dart';
export 'login_page_model.dart';
import 'package:firebase_auth/firebase_auth.dart';

class LoginPageWidget extends StatefulWidget {
  const LoginPageWidget({super.key});

  static String routeName = 'LoginPage';
  static String routePath = 'loginPage';

  @override
  State<LoginPageWidget> createState() => _LoginPageWidgetState();
}

class _LoginPageWidgetState extends State<LoginPageWidget>
    with TickerProviderStateMixin {
  late LoginPageModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();
  final animationsMap = <String, AnimationInfo>{};

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => LoginPageModel());

    animationsMap.addAll({
      'textOnPageLoadAnimation': AnimationInfo(
        trigger: AnimationTrigger.onPageLoad,
        effectsBuilder: () => [
          MoveEffect(
            curve: Curves.easeInOut,
            delay: 120.ms,
            duration: 600.ms,
            begin: const Offset(0.0, -20.0),
            end: const Offset(0.0, 0.0),
          ),
        ],
      ),
      'textFieldOnPageLoadAnimation1': AnimationInfo(
        trigger: AnimationTrigger.onPageLoad,
        effectsBuilder: () => [
          MoveEffect(
            curve: Curves.easeInOut,
            delay: 160.ms,
            duration: 600.ms,
            begin: const Offset(0.0, -20.0),
            end: const Offset(0.0, 0.0),
          ),
        ],
      ),
      'textFieldOnPageLoadAnimation2': AnimationInfo(
        trigger: AnimationTrigger.onPageLoad,
        effectsBuilder: () => [
          MoveEffect(
            curve: Curves.easeInOut,
            delay: 160.ms,
            duration: 600.ms,
            begin: const Offset(0.0, -20.0),
            end: const Offset(0.0, 0.0),
          ),
        ],
      ),
      'richTextOnPageLoadAnimation': AnimationInfo(
        trigger: AnimationTrigger.onPageLoad,
        effectsBuilder: () => [
          MoveEffect(
            curve: Curves.easeInOut,
            delay: 100.ms,
            duration: 600.ms,
            begin: const Offset(0.0, 20.0),
            end: const Offset(0.0, 0.0),
          ),
        ],
      ),
    });
  }

  @override
  void dispose() {
    _model.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
      },
      child: Scaffold(
        key: scaffoldKey,
        backgroundColor: FlutterFlowTheme.of(context).secondaryBackground,
        body: SafeArea(
          top: true,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Title
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: Text(
                  'Log in',
                  maxLines: 1,
                  style: FlutterFlowTheme.of(context).headlineLarge.override(
                        fontFamily: FlutterFlowTheme.of(context).headlineLargeFamily,
                        fontSize: 34.0,
                        fontWeight: FontWeight.bold,
                        lineHeight: 1.5,
                        useGoogleFonts:
                            !FlutterFlowTheme.of(context).headlineLargeIsCustom,
                      ),
                ).animateOnPageLoad(animationsMap['textOnPageLoadAnimation']!),
              ),

              // Form
              Expanded(
                child: Form(
                  key: _model.formKey,
                  child: ListView(
                    padding: const EdgeInsets.fromLTRB(0, 40.0, 0, 24.0),
                    children: [
                      // Email
                    // Email
Padding(
  padding: const EdgeInsets.symmetric(horizontal: 20.0),
  child: TextFormField(
    controller: _model.emailController,
    focusNode: _model.emailFocusNode,
    autofocus: true,
    textInputAction: TextInputAction.next,
    decoration: InputDecoration(
      labelText: 'Email address',
      labelStyle: FlutterFlowTheme.of(context).labelMedium,
      hintText: 'Email address',
      enabledBorder: OutlineInputBorder(
        borderSide: BorderSide(
          color: FlutterFlowTheme.of(context).borderColor,
        ),
        borderRadius: BorderRadius.circular(12.0),
      ),
      focusedBorder: OutlineInputBorder(
        borderSide: const BorderSide(
          color: Color(0xFF2196F3),
        ),
        borderRadius: BorderRadius.circular(12.0),
      ),
      contentPadding: const EdgeInsets.symmetric(
        horizontal: 16.0,
        vertical: 13.0,
      ),
    ),
    style: FlutterFlowTheme.of(context).bodyMedium,
    keyboardType: TextInputType.emailAddress,
    cursorColor: const Color(0xFF2196F3),
    validator: (value) => _model.emailValidator?.call(context, value),
  ).animateOnPageLoad(
      animationsMap['textFieldOnPageLoadAnimation1']!),
),

// Password
Padding(
  padding: const EdgeInsets.fromLTRB(20.0, 26.0, 20.0, 0.0),
  child: TextFormField(
    controller: _model.passwordController,
    focusNode: _model.passwordFocusNode,
    obscureText: !_model.passwordVisibility,
    textInputAction: TextInputAction.done,
    decoration: InputDecoration(
      labelText: 'Password',
      hintText: 'Password',
      hintStyle: const TextStyle(
        color: Color(0xFF696969),
        fontSize: 17.0,
      ),
      enabledBorder: OutlineInputBorder(
        borderSide: BorderSide(
          color: FlutterFlowTheme.of(context).borderColor,
        ),
        borderRadius: BorderRadius.circular(12.0),
      ),
      focusedBorder: OutlineInputBorder(
        borderSide: const BorderSide(
          color: Color(0xFF2196F3),
        ),
        borderRadius: BorderRadius.circular(12.0),
      ),
      suffixIcon: InkWell(
        onTap: () => safeSetState(
          () => _model.passwordVisibility = !_model.passwordVisibility,
        ),
        child: Icon(
          _model.passwordVisibility
              ? Icons.visibility_outlined
              : Icons.visibility_off_outlined,
          color: const Color(0xFF696969),
          size: 22.0,
        ),
      ),
      contentPadding: const EdgeInsets.symmetric(
        horizontal: 16.0,
        vertical: 14.0,
      ),
    ),
    style: FlutterFlowTheme.of(context).bodyMedium,
    cursorColor: const Color(0xFF2196F3),
    validator: (value) => _model.passwordValidator?.call(context, value),
  ).animateOnPageLoad(
      animationsMap['textFieldOnPageLoadAnimation2']!),
),


                      // Forgot Password
                      Align(
                        alignment: Alignment.centerRight,
                        child: Padding(
                          padding: const EdgeInsets.fromLTRB(0.0, 16.0, 20.0, 0.0),
                          child: InkWell(
                            onTap: () async {
                              context.pushNamed(ForgotPasswordPageWidget.routeName);
                            },
                            child: const Text(
                              'Forgot password?',
                              style: TextStyle(
                                fontFamily: 'Satoshi',
                                color: Color(0xFF2196F3),
                                fontSize: 17.0,
                              ),
                            ),
                          ),
                        ),
                      ),

                      // Login Button
                      Padding(
                        padding: const EdgeInsetsDirectional.fromSTEB(
                            20.0, 48.0, 20.0, 0.0),
                        child: FFButtonWidget(
                          onPressed: () async {
                            if (_model.formKey.currentState == null ||
                                !_model.formKey.currentState!.validate()) {
                              return;
                            }

                            try {
                              final credential = await FirebaseAuth.instance
                                  .signInWithEmailAndPassword(
                                email: _model.emailController!.text.trim(),
                                password: _model.passwordController!.text.trim(),
                              );

                              if (credential.user != null) {
                                FFAppState().islogin = true;
                                FFAppState().update(() {});

                                context.goNamed(BottomPageWidget.routeName);
                              }
                            } on FirebaseAuthException catch (e) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                    content:
                                        Text(e.message ?? 'Login failed')),
                              );
                            }
                          },
                          text: 'Login',
                          options: FFButtonOptions(
                            width: 270,
                            height: 50,
                            color:Color(0xFF2196F3),
                            textStyle:
                                FlutterFlowTheme.of(context).titleMedium.override(
                                      fontFamily: 'Readex Pro',
                                      color: Colors.white,
                                    ),
                            elevation: 3,
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                      ),

                      // Guest Mode
                      Padding(
                        padding: const EdgeInsets.only(top: 24.0),
                        child: InkWell(
                          onTap: () async {
                            FFAppState().islogin = true;
                            FFAppState().update(() {});
                            context.goNamed(BottomPageWidget.routeName);
                          },
                          child: const Text(
                            'Guest Mode',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontFamily: 'Satoshi',
                              color: Color(0xFF2196F3),
                              fontSize: 17.0,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // Sign Up Text
              Align(
                alignment: Alignment.center,
                child: Padding(
                  padding:
                      const EdgeInsets.fromLTRB(0.0, 16.0, 0.0, 48.0),
                  child: InkWell(
                    onTap: () async {
                      context.pushNamed(SignupPageWidget.routeName);
                    },
                    child: RichText(
                      text: const TextSpan(
                        children: [
                          TextSpan(
                            text: 'Don’t have an account?',
                            style: TextStyle(color: Colors.black),
                          ),
                          TextSpan(
                            text: ' Sign up',
                            style: TextStyle(
                              color: Color(0xFF2196F3),
                              fontWeight: FontWeight.w500,
                              fontSize: 18.0,
                            ),
                          ),
                        ],
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ).animateOnPageLoad(
                      animationsMap['richTextOnPageLoadAnimation']!),
                ),
              ),
            ].addToStart(const SizedBox(height: 24.0)),
          ),
        ),
      ),
    );
  }
}
