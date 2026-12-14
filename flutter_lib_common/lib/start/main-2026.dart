import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_lib_common/i18n/provider/tl-locale-delegate.dart';
import 'package:flutter_lib_common/i18n/provider/tl-localizations.dart';
import 'package:flutter_lib_common/themes/main.dart';
import 'package:flutter_lib_common/widget/page-not-found.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:provider/provider.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

class MyApp2026 extends StatelessWidget {
  final Map<String, WidgetBuilder> visitRoutes;
  final Map<String, WidgetBuilder> authRoutes;

  final Map config;

  const MyApp2026(this.visitRoutes, this.authRoutes, this.config);

  @override
  Widget build(BuildContext context) {
    print('MyApp build');
    int theme = config['theme'] ?? 1;
    String language = config['language'] ?? 'zh-CN';

    TLThemes themes = TLThemes();
    themes.changeTheme(theme);
    TlLocalizations localizations = TlLocalizations(Locale("zh", 'CN'));
    if (language == 'zh-CN') {
      localizations = TlLocalizations(Locale("zh", 'CN'));
    } else if (language == 'en-US') {
      localizations = TlLocalizations(Locale("en", 'US'));
    }

    return MultiProvider(
      providers: [
        ChangeNotifierProvider.value(value: themes),
        ChangeNotifierProvider(
          create: (BuildContext context) {
            return localizations;
          },
        )
      ],
      builder: (BuildContext context, Widget? child) {
        print('MultiProvider build');

        // 还有其他方式触发
        // context.watch 等价Provider.of<T>(context, listen: true)
        // context.read 等价Provider.of<T>(context, listen: false)
        // Selector 只坚挺指定的数据

        // listen: true：内部会调用 context.dependOnInheritedWidgetOfExactType，把当前 Element 注册为依赖者。当 TLThemes 发出通知（notifyListeners）时，
        // 当前 Widget 会被标记为 dirty 并重建。这就是“监听”。

        // listen: false：内部改用 context.getElementForInheritedWidgetOfExactType，只拿到 Provider 实例，不注册依赖。
        // 数据变化时当前 Widget 不会因为这次调用而重建。它只负责“读”，不负责“听”。

        return Consumer2<TlLocalizations, TLThemes>(
          builder: (BuildContext ctx, TlLocalizations localizations, TLThemes themes , Widget? child) {
            print('---TlLocalizations Consumed---');
            return MaterialApp(
              title: 'Flutter Demo',
              theme: themes.theme,
              darkTheme: themes.darkTheme,
              // highContrastTheme: ,
              // highContrastDarkTheme: ,
              themeMode: themes.themeMode,// themeMode determines theme and darkTheme which be used, the default is ThemeMode.system
              initialRoute: 'home',
              routes: visitRoutes,
              // app进入任务列表菜单后的标题
              onGenerateTitle: (BuildContext context) {
                return localizations.appTitle;
              },
              // 未注册的动态路由
              onGenerateRoute: (RouteSettings settings) {
                print('---onGenerateRoute---');
                String routeName = settings.name ?? 'NotFoundPage';
                Function builder = authRoutes[routeName] ?? (BuildContext context) => NotFoundPage();
                if (settings.arguments != null) {
                  return CupertinoPageRoute(
                    settings: settings,
                    builder: (BuildContext context) {
                      return builder(context, arguments: settings.arguments);
                    },
                  );
                } else {
                  return CupertinoPageRoute(
                    settings: settings,
                    builder: (BuildContext context) {
                      return builder(context);
                    }
                  );
                }
              },
              onUnknownRoute: (RouteSettings settings) {
                print('---onUnknownRoute---');
                print(settings.toString());
                WidgetBuilder builder = authRoutes['NotFoundPage'] ?? (BuildContext context) => NotFoundPage();
                return CupertinoPageRoute(settings: settings, builder: builder);
              },
              locale: localizations.locale,
              localizationsDelegates: const [
                GlobalMaterialLocalizations.delegate,
                GlobalCupertinoLocalizations.delegate,
                GlobalWidgetsLocalizations.delegate,
                TlLocalizationsDelegate.delegate,
                RefreshLocalizations.delegate,
              ],
              localeResolutionCallback: (Locale? locale, Iterable<Locale> supportedLocales) {
                print('---localeResolutionCallback---');
                print(locale?.languageCode);
                if (locale == null) {
                  return locale;
                }
                if (locale.languageCode == 'zh') {
                  return Locale('zh', 'CN');
                } else {
                  return locale;
                }
              },
              supportedLocales: [Locale("en"), Locale("zh")],
            );
          },
        );
      },
    );
  }
}
