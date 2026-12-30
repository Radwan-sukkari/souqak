import 'dart:async';
import 'dart:io';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import '../router/app_router.dart';

Future<T> throwAppException<T>(
    FutureOr<T> Function() call, {
      int maxRetries = 2, // عدد المحاولات قبل الفشل النهائي
      Duration retryDelay = const Duration(seconds: 2), // الوقت بين المحاولات
    }) async {
  int attempt = 0;

  while (true) {
    try {
      return await call();
    } on DioException catch (e) {
      attempt++;

      // 🧠 نتحقق من نوع الخطأ — إذا كان timeout أو network error فقط
      final isTimeoutError = e.type == DioExceptionType.connectionTimeout ||
          e.type == DioExceptionType.receiveTimeout ||
          e.type == DioExceptionType.sendTimeout;
      final isNetworkError = e.error is SocketException;

      if (isTimeoutError || isNetworkError) {
        // نعيد المحاولة
        final message = "فشل الاتصال... المحاولة رقم $attempt";
        showMessage(message);
        print("🔁 Retry attempt #$attempt (timeout/network)");

        if (attempt > maxRetries) {
          showMessage("فشل الاتصال بعد $attempt محاولات");
          rethrow;
        }

        await Future.delayed(retryDelay);
        continue;
      }

      // ❌ أخطاء أخرى (مثل parsing أو unauthorized)
      final backendMessage = e.response?.data?['arMessage'] ??
          "حدث خطأ غير متوقع في الخادم.";
      showMessage(backendMessage);
      print("❌ Dio error (non-retryable): ${e.message}");
      rethrow;
    } on SocketException {
      attempt++;
      showMessage("لا يوجد اتصال بالإنترنت. المحاولة رقم $attempt...");
      print("❌ No internet connection");

      if (attempt > maxRetries) {
        showMessage("فشل الاتصال بعد $attempt محاولات");
        rethrow;
      }

      await Future.delayed(retryDelay);
    } catch (e) {
      // 🧩 أخطاء مثل parsing أو أي Exception غير متوقعة
      print("⚠️ Unexpected error: $e");
      showMessage("حدث خطأ غير متوقع، الرجاء المحاولة لاحقًا.");
      rethrow;
    }
  }
}

void showMessage(String message, {bool isSuccess = false}) {
  final context = router.routerDelegate.navigatorKey.currentContext;
  if (context == null) return;

  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      backgroundColor: isSuccess ? Colors.green : const Color(0xff910000),
      duration: const Duration(milliseconds: 1500),
      behavior: SnackBarBehavior.floating,
      content: Text(message),
    ),
  );
}
