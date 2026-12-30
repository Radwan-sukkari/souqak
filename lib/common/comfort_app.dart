import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../core/const/app_l10n.dart';
import '../core/router/app_router.dart';
import '../core/theme/app_theme.dart';

class ComfortApp extends StatelessWidget {
  ComfortApp({super.key});

  final appTheme = const AppTheme().light();

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(412, 917),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (_, __) => MaterialApp.router(
        routerConfig: router,
        debugShowCheckedModeBanner: false,
        theme: appTheme.copyWith(
          textTheme: appTheme.textTheme.apply(
            fontFamily: "Cairo-Regular",
          ),
        ),
        builder: (context, child) {
          return MediaQuery(
            data: MediaQuery.of(context).copyWith(textScaler: TextScaler.noScaling),
            child: child!,
          );
        },
        supportedLocales: AppLocalizations.supportedLocales,
        locale: const Locale("ar"),
        localizationsDelegates: AppLocalizations.localizationDelegates,
      ),
    );
  }
}
