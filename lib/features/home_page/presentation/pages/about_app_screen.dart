import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:ur_comfort_app/common/size.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:ur_comfort_app/common/app_bar/seond_app_bar.dart';

class AboutAppPage extends StatelessWidget {
  static String name = "about_app_page";
  static String path = "/about_app_page";

  const AboutAppPage({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: SecondAppBar(title: "حول التطبيق"),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            sectionTitle('📱 عن التطبيق', textTheme),
            const SizedBox(height: 8),
            sectionText(
              '''سوقك – كل شي بدك ياه، صار بين إيديك!
✔ تصفح الإعلانات
✔ أنشئ إعلانك خلال دقائق
✔ تواصل مباشر 
✔ فلترة دقيقة حسب الموقع، السعر، والفئة
✔ تصميم أنيق وسهل الاستخدام
✔ وقسم خاص للإعلانات التعليمية: مدارس، معاهد، روضات 

🎯 لماذا سوقك؟

سواء كنت عم تشتري أو تبيع، أو حتى عم تدور على مدرسة لأولادك، تطبيق سوقك مصمَّم ليقدملك تجربة مريحة، سريعة وآمنة.
سوقك... سوق بإيدك!''',
              textTheme,
            ),

            const SizedBox(height: 24),
            sectionTitle('🔒 سياسة الخصوصية', textTheme),
            const SizedBox(height: 8),
            sectionText(
              '''نحن نحترم خصوصيتك. لا نقوم بجمع أو تخزين أي بيانات شخصية من المستخدمين.

❌ لا نقوم بـ:
- تسجيل بيانات المستخدم
- طلب صلاحيات غير ضرورية
- استخدام ملفات تعريف الارتباط أو أدوات التتبع

✅ نستخدم فقط:
- اتصال الإنترنت لعرض المحتوى
''',
              textTheme,
            ),
          ],
        ),
      ),
    );
  }

  Widget sectionTitle(String text, TextTheme theme) {
    return Text(
      text,
      style: theme.titleMedium!.copyWith(fontWeight: FontWeight.w500),
    )
        .animate(delay: (180).ms)
        .fade(duration: 300.ms)
        .slideX(begin: 0.2, curve: Curves.easeOut);
  }

  Widget sectionText(String text, TextTheme theme) {
    return Text(
      text,
      style: theme.bodyMedium!.copyWith(fontWeight: FontWeight.w500),
      textAlign: TextAlign.start,
    )
        .animate(delay: (180).ms)
        .fade(duration: 300.ms)
        .slideX(begin: 0.2, curve: Curves.easeOut);
  }

  Widget _linkRow(String title, String url, TextStyle style) {
    return GestureDetector(
      onTap: () async {
        final uri = Uri.parse(url);
        if (await canLaunchUrl(uri)) {
          await launchUrl(uri, mode: LaunchMode.externalApplication);
        } else {
          debugPrint("❌ Cannot launch URL: $url");
        }
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 2.0),
        child: Text("🔗 $title", style: style),
      ),
    );
  }
}
