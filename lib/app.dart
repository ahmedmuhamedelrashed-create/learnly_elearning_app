import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:go_router/go_router.dart';

import 'core/di/injection.dart';
import 'core/router/app_router.dart';
import 'core/theme/app_theme.dart';
import 'features/catalog/presentation/cubit/catalog_cubit.dart';
import 'features/learning/presentation/cubit/enrolments_cubit.dart';
import 'features/settings/domain/app_settings.dart';
import 'features/settings/presentation/cubit/settings_cubit.dart';
import 'l10n/generated/app_localizations.dart';

class App extends StatefulWidget {
  const App({super.key});

  @override
  State<App> createState() => _AppState();
}

class _AppState extends State<App> {
  // Created once: rebuilding the router on a language change would reset
  // navigation to the initial location.
  late final GoRouter _router = buildRouter();
  final _messengerKey = GlobalKey<ScaffoldMessengerState>();

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider.value(value: sl<SettingsCubit>()),
        BlocProvider.value(value: sl<EnrolmentsCubit>()),
        BlocProvider.value(value: sl<CatalogCubit>()),
      ],
      child: BlocBuilder<SettingsCubit, AppSettings>(
        builder: (context, settings) => MaterialApp.router(
          scaffoldMessengerKey: _messengerKey,
          routerConfig: _router,
          locale: settings.locale, // drives text AND direction (RTL for ar)
          supportedLocales: AppLocalizations.supportedLocales,
          localizationsDelegates: const [
            AppLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          theme: AppTheme.light(),
          darkTheme: AppTheme.dark(),
          themeMode: settings.themeMode,
          builder: (context, child) =>
              BlocListener<EnrolmentsCubit, EnrolmentsState>(
                listenWhen: (a, b) => a.saveFailures != b.saveFailures,
                listener: (context, _) => _messengerKey.currentState
                  ?..hideCurrentSnackBar()
                  ..showSnackBar(
                    SnackBar(
                      content: Text(AppLocalizations.of(context).saveFailed),
                    ),
                  ),
                child: child!,
              ),
        ),
      ),
    );
  }
}
