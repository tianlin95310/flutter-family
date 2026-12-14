import 'package:flutter/material.dart';
import 'package:flutter_lib_common/i18n/riverpod/tl-locale-delegate.dart';
import 'package:flutter_lib_common/i18n/riverpod/tl-localizations.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

import '../themes/main-riverpod-m3.dart';

class MyAppRiverPod extends StatelessWidget {
  final RouterConfig<Object> _routerConfig;
  final Map config;

  const MyAppRiverPod(this.config, this._routerConfig);

  @override
  Widget build(BuildContext context) {
    print('MyApp build');
    return ProviderScope(
      child: Consumer(
        builder: (BuildContext ctx, WidgetRef ref, Widget? child) {
          final themes = ref.watch(themeNotifierProvider);
          final locale = ref.watch(localeNotifierProvider);
          print('---themes | locale Consumed---$themes, $locale');
          return MaterialApp.router(
            routerConfig: _routerConfig,
            title: 'Flutter Demo',
            theme: themes.theme,
            // highContrastTheme: ,
            // highContrastDarkTheme: ,
            darkTheme: themes.darkTheme,
            themeMode: themes.themeMode,
            // themeMode determines theme and darkTheme which be used, the default is ThemeMode.system
            // initialRoute: 'home',
            // routes: visitRoutes,
            // app进入任务列表菜单后的标题
            onGenerateTitle: (BuildContext context) {
              return TlLocalizationsRP.of(context).appTitle;
            },
            // 未注册的动态路由
            // onGenerateRoute: (RouteSettings settings) {
            //   print('---onGenerateRoute---');
            //   String routeName = settings.name ?? 'NotFoundPage';
            //   Function builder = authRoutes[routeName] ?? (BuildContext context) => NotFoundPage();
            //   if (settings.arguments != null) {
            //     return CupertinoPageRoute(
            //       settings: settings,
            //       builder: (BuildContext context) {
            //         return builder(context, arguments: settings.arguments);
            //       },
            //     );
            //   } else {
            //     return CupertinoPageRoute(
            //         settings: settings,
            //         builder: (BuildContext context) {
            //           return builder(context);
            //         });
            //   }
            // },
            // onUnknownRoute: (RouteSettings settings) {
            //   print('---onUnknownRoute---');
            //   print(settings.toString());
            //   WidgetBuilder builder = authRoutes['NotFoundPage'] ?? (BuildContext context) => NotFoundPage();
            //   return CupertinoPageRoute(settings: settings, builder: builder);
            // },
            locale: locale,
            localizationsDelegates: const [
              GlobalMaterialLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              TlLocalizationsDelegateRP.delegate,
              RefreshLocalizations.delegate,
            ],
            localeResolutionCallback: (Locale? locale, Iterable<Locale> supportedLocales) {
              print('---localeResolutionCallback---');
              print(locale?.languageCode);
              if (locale == null) {
                return locale;
              }
              if (locale.languageCode == 'zh') {
                return const Locale('zh', 'CN');
              } else {
                return locale;
              }
            },
            supportedLocales: [const Locale("en"), const Locale("zh")],
          );
        },
      ),
    );
  }
}
