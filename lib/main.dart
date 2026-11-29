import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:provider/provider.dart';
import 'package:chef_ai/core/localization/locale_provider.dart';
import 'package:chef_ai/core/routing/app_router.dart';
import 'package:chef_ai/core/theme/app_theme.dart';
import 'package:chef_ai/core/theme/theme_provider.dart';
import 'package:chef_ai/features/ai_kitchen/provider/ai_provider.dart';
import 'package:chef_ai/features/explore/provider/explore_provider.dart';
import 'package:chef_ai/features/home/provider/home_provider.dart';
import 'package:chef_ai/features/saved/provider/saved_provider.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  try {
    await dotenv.load(fileName: '.env');
  } catch (_) {}

  runApp(const ChefAIApp());
}

class ChefAIApp extends StatelessWidget {
  const ChefAIApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ThemeProvider()..loadTheme()),
        ChangeNotifierProvider(create: (_) => LocaleProvider()..loadLocale()),
        ChangeNotifierProvider(create: (_) => HomeProvider()),
        ChangeNotifierProvider(create: (_) => ExploreProvider()),
        ChangeNotifierProvider(create: (_) => AiKitchenProvider()),
        ChangeNotifierProvider(create: (_) => SavedProvider()..loadSaved()),
      ],
      child: Consumer2<ThemeProvider, LocaleProvider>(
        builder: (context, themeProvider, localeProvider, _) {
          return MaterialApp.router(
            debugShowCheckedModeBanner: false,
            title: 'ChefAI',
            theme: AppTheme.lightTheme(localeProvider.locale),
            darkTheme: AppTheme.darkTheme(localeProvider.locale),
            themeMode: themeProvider.themeMode,
            locale: localeProvider.locale,
            supportedLocales: const [Locale('en'), Locale('ar')],
            localizationsDelegates: const [
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            routerConfig: AppRouter.router,
          );
        },
      ),
    );
  }
}