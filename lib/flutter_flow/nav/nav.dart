import 'dart:async';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '/backend/schema/structs/index.dart';

import '/flutter_flow/flutter_flow_util.dart';

import '/index.dart';

export 'package:go_router/go_router.dart';
export 'serialization_util.dart';

const kTransitionInfoKey = '__transition_info__';

GlobalKey<NavigatorState> appNavigatorKey = GlobalKey<NavigatorState>();

class AppStateNotifier extends ChangeNotifier {
  AppStateNotifier._();

  static AppStateNotifier? _instance;
  static AppStateNotifier get instance => _instance ??= AppStateNotifier._();

  bool showSplashImage = true;

  void stopShowingSplashImage() {
    showSplashImage = false;
    notifyListeners();
  }
}

GoRouter createRouter(AppStateNotifier appStateNotifier) => GoRouter(
      initialLocation: '/',
      debugLogDiagnostics: true,
      refreshListenable: appStateNotifier,
      navigatorKey: appNavigatorKey,
      errorBuilder: (context, state) => appStateNotifier.showSplashImage
          ? Builder(
              builder: (context) => Container(
                color: Colors.transparent,
                child: Image.asset(
                  'assets/images/Splash.png',
                  fit: BoxFit.cover,
                ),
              ),
            )
          : SplashPageWidget(),
      routes: [
        FFRoute(
          name: '_initialize',
          path: '/',
          builder: (context, _) => appStateNotifier.showSplashImage
              ? Builder(
                  builder: (context) => Container(
                    color: Colors.transparent,
                    child: Image.asset(
                      'assets/images/Splash.png',
                      fit: BoxFit.cover,
                    ),
                  ),
                )
              : SplashPageWidget(),
          routes: [
            FFRoute(
              name: SplashPageWidget.routeName,
              path: SplashPageWidget.routePath,
              builder: (context, params) => SplashPageWidget(),
            ),
            FFRoute(
              name: OnbordingPageWidget.routeName,
              path: OnbordingPageWidget.routePath,
              builder: (context, params) => OnbordingPageWidget(),
            ),
            FFRoute(
              name: LoginPageWidget.routeName,
              path: LoginPageWidget.routePath,
              builder: (context, params) => LoginPageWidget(),
            ),
            FFRoute(
              name: SignupPageWidget.routeName,
              path: SignupPageWidget.routePath,
              builder: (context, params) => SignupPageWidget(),
            ),
            FFRoute(
              name: ForgotPasswordPageWidget.routeName,
              path: ForgotPasswordPageWidget.routePath,
              builder: (context, params) => ForgotPasswordPageWidget(),
            ),
            FFRoute(
              name: VerifyPageWidget.routeName,
              path: VerifyPageWidget.routePath,
              builder: (context, params) => VerifyPageWidget(),
            ),
            FFRoute(
              name: ResetPasswordPageWidget.routeName,
              path: ResetPasswordPageWidget.routePath,
              builder: (context, params) => ResetPasswordPageWidget(),
            ),
            FFRoute(
              name: NotificationPageWidget.routeName,
              path: NotificationPageWidget.routePath,
              builder: (context, params) => NotificationPageWidget(),
            ),
            FFRoute(
              name: MasaladetailsPageWidget.routeName,
              path: MasaladetailsPageWidget.routePath,
              builder: (context, params) => MasaladetailsPageWidget(
                details: params.getParam(
                  'details',
                  ParamType.DataStruct,
                  isList: false,
                  structBuilder: CategformodelStruct.fromSerializableMap,
                ),
              ),
            ),
            FFRoute(
              name: WriteReviewsPageWidget.routeName,
              path: WriteReviewsPageWidget.routePath,
              builder: (context, params) => WriteReviewsPageWidget(),
            ),
            FFRoute(
              name: CheckoutPageWidget.routeName,
              path: CheckoutPageWidget.routePath,
              builder: (context, params) => CheckoutPageWidget(),
            ),
            FFRoute(
              name: OrderdetailPageWidget.routeName,
              path: OrderdetailPageWidget.routePath,
              builder: (context, params) => OrderdetailPageWidget(),
            ),
            FFRoute(
              name: CallPageWidget.routeName,
              path: CallPageWidget.routePath,
              builder: (context, params) => CallPageWidget(),
            ),
            FFRoute(
              name: AddnewcardPageWidget.routeName,
              path: AddnewcardPageWidget.routePath,
              builder: (context, params) => AddnewcardPageWidget(),
            ),
            FFRoute(
              name: FruitPageWidget.routeName,
              path: FruitPageWidget.routePath,
              builder: (context, params) => FruitPageWidget(
                name: params.getParam(
                  'name',
                  ParamType.String,
                ),
              ),
            ),
            FFRoute(
              name: MasalaPageWidget.routeName,
              path: MasalaPageWidget.routePath,
              builder: (context, params) => MasalaPageWidget(
                name: params.getParam(
                  'name',
                  ParamType.String,
                ),
              ),
            ),
            FFRoute(
              name: VegetablePageWidget.routeName,
              path: VegetablePageWidget.routePath,
              builder: (context, params) => VegetablePageWidget(
                name: params.getParam(
                  'name',
                  ParamType.String,
                ),
              ),
            ),
            FFRoute(
              name: DeodorantsPageWidget.routeName,
              path: DeodorantsPageWidget.routePath,
              builder: (context, params) => DeodorantsPageWidget(
                name: params.getParam(
                  'name',
                  ParamType.String,
                ),
              ),
            ),
            FFRoute(
              name: GroomingsPageWidget.routeName,
              path: GroomingsPageWidget.routePath,
              builder: (context, params) => GroomingsPageWidget(
                name: params.getParam(
                  'name',
                  ParamType.String,
                ),
              ),
            ),
            FFRoute(
              name: SearchPageWidget.routeName,
              path: SearchPageWidget.routePath,
              builder: (context, params) => SearchPageWidget(),
            ),
            FFRoute(
              name: BasketPageWidget.routeName,
              path: BasketPageWidget.routePath,
              builder: (context, params) => BasketPageWidget(),
            ),
            FFRoute(
              name: EditprofilePageWidget.routeName,
              path: EditprofilePageWidget.routePath,
              builder: (context, params) => EditprofilePageWidget(),
            ),
            FFRoute(
              name: SecurityPageWidget.routeName,
              path: SecurityPageWidget.routePath,
              builder: (context, params) => SecurityPageWidget(),
            ),
            FFRoute(
              name: ChangepasswordPageWidget.routeName,
              path: ChangepasswordPageWidget.routePath,
              builder: (context, params) => ChangepasswordPageWidget(),
            ),
            FFRoute(
              name: SettingPageWidget.routeName,
              path: SettingPageWidget.routePath,
              builder: (context, params) => SettingPageWidget(),
            ),
            FFRoute(
              name: AboutusPageWidget.routeName,
              path: AboutusPageWidget.routePath,
              builder: (context, params) => AboutusPageWidget(),
            ),
            FFRoute(
              name: HelpPageWidget.routeName,
              path: HelpPageWidget.routePath,
              builder: (context, params) => HelpPageWidget(),
            ),
            FFRoute(
              name: FeedbackPageWidget.routeName,
              path: FeedbackPageWidget.routePath,
              builder: (context, params) => FeedbackPageWidget(),
            ),
            FFRoute(
              name: FavouritePageWidget.routeName,
              path: FavouritePageWidget.routePath,
              builder: (context, params) => FavouritePageWidget(),
            ),
            FFRoute(
              name: PrivacypolicyPageWidget.routeName,
              path: PrivacypolicyPageWidget.routePath,
              builder: (context, params) => PrivacypolicyPageWidget(),
            ),
            FFRoute(
              name: SearchResultPageWidget.routeName,
              path: SearchResultPageWidget.routePath,
              builder: (context, params) => SearchResultPageWidget(),
            ),
            FFRoute(
              name: CategoryPageWidget.routeName,
              path: CategoryPageWidget.routePath,
              builder: (context, params) => CategoryPageWidget(),
            ),
            FFRoute(
              name: AddNewAddressPageWidget.routeName,
              path: AddNewAddressPageWidget.routePath,
              builder: (context, params) => AddNewAddressPageWidget(),
            ),
            FFRoute(
              name: MyorderPageWidget.routeName,
              path: MyorderPageWidget.routePath,
              builder: (context, params) => MyorderPageWidget(),
            ),
            FFRoute(
              name: BottomPageWidget.routeName,
              path: BottomPageWidget.routePath,
              builder: (context, params) => BottomPageWidget(),
            ),
            FFRoute(
              name: MyProfilePageWidget.routeName,
              path: MyProfilePageWidget.routePath,
              builder: (context, params) => MyProfilePageWidget(),
            )
          ].map((r) => r.toRoute(appStateNotifier)).toList(),
        ),
      ].map((r) => r.toRoute(appStateNotifier)).toList(),
    );

extension NavParamExtensions on Map<String, String?> {
  Map<String, String> get withoutNulls => Map.fromEntries(
        entries
            .where((e) => e.value != null)
            .map((e) => MapEntry(e.key, e.value!)),
      );
}

extension NavigationExtensions on BuildContext {
  void safePop() {
    // If there is only one route on the stack, navigate to the initial
    // page instead of popping.
    if (canPop()) {
      pop();
    } else {
      go('/');
    }
  }
}

extension _GoRouterStateExtensions on GoRouterState {
  Map<String, dynamic> get extraMap =>
      extra != null ? extra as Map<String, dynamic> : {};
  Map<String, dynamic> get allParams => <String, dynamic>{}
    ..addAll(pathParameters)
    ..addAll(uri.queryParameters)
    ..addAll(extraMap);
  TransitionInfo get transitionInfo => extraMap.containsKey(kTransitionInfoKey)
      ? extraMap[kTransitionInfoKey] as TransitionInfo
      : TransitionInfo.appDefault();
}

class FFParameters {
  FFParameters(this.state, [this.asyncParams = const {}]);

  final GoRouterState state;
  final Map<String, Future<dynamic> Function(String)> asyncParams;

  Map<String, dynamic> futureParamValues = {};

  // Parameters are empty if the params map is empty or if the only parameter
  // present is the special extra parameter reserved for the transition info.
  bool get isEmpty =>
      state.allParams.isEmpty ||
      (state.allParams.length == 1 &&
          state.extraMap.containsKey(kTransitionInfoKey));
  bool isAsyncParam(MapEntry<String, dynamic> param) =>
      asyncParams.containsKey(param.key) && param.value is String;
  bool get hasFutures => state.allParams.entries.any(isAsyncParam);
  Future<bool> completeFutures() => Future.wait(
        state.allParams.entries.where(isAsyncParam).map(
          (param) async {
            final doc = await asyncParams[param.key]!(param.value)
                .onError((_, __) => null);
            if (doc != null) {
              futureParamValues[param.key] = doc;
              return true;
            }
            return false;
          },
        ),
      ).onError((_, __) => [false]).then((v) => v.every((e) => e));

  dynamic getParam<T>(
    String paramName,
    ParamType type, {
    bool isList = false,
    StructBuilder<T>? structBuilder,
  }) {
    if (futureParamValues.containsKey(paramName)) {
      return futureParamValues[paramName];
    }
    if (!state.allParams.containsKey(paramName)) {
      return null;
    }
    final param = state.allParams[paramName];
    // Got parameter from `extras`, so just directly return it.
    if (param is! String) {
      return param;
    }
    // Return serialized value.
    return deserializeParam<T>(
      param,
      type,
      isList,
      structBuilder: structBuilder,
    );
  }
}

class FFRoute {
  const FFRoute({
    required this.name,
    required this.path,
    required this.builder,
    this.requireAuth = false,
    this.asyncParams = const {},
    this.routes = const [],
  });

  final String name;
  final String path;
  final bool requireAuth;
  final Map<String, Future<dynamic> Function(String)> asyncParams;
  final Widget Function(BuildContext, FFParameters) builder;
  final List<GoRoute> routes;

  GoRoute toRoute(AppStateNotifier appStateNotifier) => GoRoute(
        name: name,
        path: path,
        pageBuilder: (context, state) {
          fixStatusBarOniOS16AndBelow(context);
          final ffParams = FFParameters(state, asyncParams);
          final page = ffParams.hasFutures
              ? FutureBuilder(
                  future: ffParams.completeFutures(),
                  builder: (context, _) => builder(context, ffParams),
                )
              : builder(context, ffParams);
          final child = page;

          final transitionInfo = state.transitionInfo;
          return transitionInfo.hasTransition
              ? CustomTransitionPage(
                  key: state.pageKey,
                  child: child,
                  transitionDuration: transitionInfo.duration,
                  transitionsBuilder:
                      (context, animation, secondaryAnimation, child) =>
                          PageTransition(
                    type: transitionInfo.transitionType,
                    duration: transitionInfo.duration,
                    reverseDuration: transitionInfo.duration,
                    alignment: transitionInfo.alignment,
                    child: child,
                  ).buildTransitions(
                    context,
                    animation,
                    secondaryAnimation,
                    child,
                  ),
                )
              : MaterialPage(key: state.pageKey, child: child);
        },
        routes: routes,
      );
}

class TransitionInfo {
  const TransitionInfo({
    required this.hasTransition,
    this.transitionType = PageTransitionType.fade,
    this.duration = const Duration(milliseconds: 300),
    this.alignment,
  });

  final bool hasTransition;
  final PageTransitionType transitionType;
  final Duration duration;
  final Alignment? alignment;

  static TransitionInfo appDefault() => TransitionInfo(hasTransition: false);
}

class RootPageContext {
  const RootPageContext(this.isRootPage, [this.errorRoute]);
  final bool isRootPage;
  final String? errorRoute;

  static bool isInactiveRootPage(BuildContext context) {
    final rootPageContext = context.read<RootPageContext?>();
    final isRootPage = rootPageContext?.isRootPage ?? false;
    final location = GoRouterState.of(context).uri.toString();
    return isRootPage &&
        location != '/' &&
        location != rootPageContext?.errorRoute;
  }

  static Widget wrap(Widget child, {String? errorRoute}) => Provider.value(
        value: RootPageContext(true, errorRoute),
        child: child,
      );
}

extension GoRouterLocationExtension on GoRouter {
  String getCurrentLocation() {
    final RouteMatch lastMatch = routerDelegate.currentConfiguration.last;
    final RouteMatchList matchList = lastMatch is ImperativeRouteMatch
        ? lastMatch.matches
        : routerDelegate.currentConfiguration;
    return matchList.uri.toString();
  }
}
