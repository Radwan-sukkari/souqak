import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'common/comfort_app.dart';
import 'core/di/injection.dart';
import 'firebase_options.dart';

void main() async {

  configureDependencies();
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  // طلب صلاحيات الإشعارات (مهم في iOS)
  await FirebaseMessaging.instance.requestPermission();
  // الحصول   رمز الجهاز (FCM Token)
  String? token = await FirebaseMessaging.instance.getToken();
  print('رمز الجهاز FCM Token: $token');

  runApp(ComfortApp());
}