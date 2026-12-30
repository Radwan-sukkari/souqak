import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../core/const/app_l10n.dart';
import '../core/router/app_router.dart';
import '../core/theme/app_theme.dart';

class ComfortApp extends StatefulWidget {
  ComfortApp({super.key});

  @override
  State<ComfortApp> createState() => _ComfortAppState();
}

class _ComfortAppState extends State<ComfortApp> {
  @override
  void initState() {
    super.initState();
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      print('وصل إشعار أثناء تشغيل التطبيق!');
      if (message.notification != null) {
        print('العنوان: ${message.notification!.title}');
        print('النص: ${message.notification!.body}');
      }
    });
  }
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
            data: MediaQuery.of(context).copyWith(textScaleFactor: 1.0),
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
