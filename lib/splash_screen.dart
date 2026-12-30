import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:go_router/go_router.dart';
import 'package:ur_comfort_app/common/size.dart';
import 'package:ur_comfort_app/features/home_page/data/data_sources/home_data_source.dart';
import 'package:ur_comfort_app/features/home_page/presentation/pages/home_page_screen.dart';
import 'package:ur_comfort_app/core/di/injection.dart';

class SplashScreen extends StatefulWidget {
  static const String name = 'splash_screen';
  static const String path = '/splash_screen';

  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  final HomeDataSource _homeDataSource = getIt<HomeDataSource>();

  @override
  void initState() {
    super.initState();
    _initializeApp();
  }

  Future<void> _initializeApp() async {
    try {
      // إرسال FCM token
      String? token = await FirebaseMessaging.instance.getToken();
      debugPrint('FCM Token: $token');
      if (token != null) {
        await _homeDataSource.sendFcmToken(token);
      }

      // ✅ فقط المسابقات

    } catch (e) {
      debugPrint('خطأ أثناء التحميل الأولي: $e');
    }

    await Future.delayed(const Duration(milliseconds: 1600));
    if (mounted) {
      context.goNamed(HomePageScreen.name);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(
                "assets/images/splash.png",
                height: height(400),
                width: width(320),
              )
                  .animate()
                  .shimmer(duration: 700.ms, delay: 300.ms, color: Colors.white.withOpacity(0.8))
                  .slide(begin: const Offset(-1, 0), duration: 700.ms, curve: Curves.easeOut)
                  .fadeIn(duration: 700.ms),
            ],
          ),
        ),
      ),
    );
  }
}
