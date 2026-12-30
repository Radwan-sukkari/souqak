import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:ur_comfort_app/common/size.dart';
import 'package:ur_comfort_app/core/bloc/bloc_state_data_builder.dart';
import 'package:ur_comfort_app/features/details/data/models/contact_us_model.dart';
import 'package:ur_comfort_app/features/details/presentation/manager/detail/detail_bloc.dart';
import 'package:ur_comfort_app/generated/assets.dart';

import '../../../../../common/shimmer/contact_us/contact_us_shimmer.dart';
import '../../../../../core/bloc/app_state_bloc.dart';

class ContactUsRow extends StatelessWidget {
  const ContactUsRow({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocSelector<DetailBloc, DetailState, BlocStateData<ContactUsModel>>(
      selector: (state) => state.contactState,
      builder: (context, state) {
        return BlocStateDataBuilder(
          data: state,
          onLoading: const ContactUsShimmer(),
          onSuccess:
              (data) => Row(
                mainAxisAlignment: MainAxisAlignment.center,
                spacing: width(12),
                children: [
                  // 📞 اتصال
                  AnimatedPressButton(
                    icon: const Icon(Icons.call, size: 20, color: Colors.white),
                    gradient: const LinearGradient(
                      colors: [Color(0xFFEF5350), Color(0xFFE53935)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    onPressed: () async {
                      final phone = state.data?.phone ?? "";
                      if (await canLaunchUrl(Uri.parse('tel:$phone'))) {
                        await launchUrl(Uri.parse('tel:$phone'));
                      } else if (context.mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('تعذر إجراء الاتصال')),
                        );
                      }
                    },
                  ),

                  // 💬 واتساب
                  AnimatedPressButton(
                    icon: SvgPicture.asset(
                      Assets.svgsWhatsApp,
                      height: 20,
                      width: 20,
                      colorFilter: const ColorFilter.mode(Colors.white, BlendMode.srcIn),
                    ),
                    gradient: const LinearGradient(
                      colors: [Color(0xFF25D366), Color(0xFF128C7E)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    onPressed: () async {
                      final whatApp =
                          data?.whatsapp?.replaceAll('+', '').trim();
                      final url = 'https://wa.me/$whatApp';
                      if (whatApp != null &&
                          whatApp.isNotEmpty &&
                          await canLaunchUrl(Uri.parse(url))) {
                        await launchUrl(
                          Uri.parse(url),
                          mode: LaunchMode.externalApplication,
                        );
                      } else if (context.mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('تعذر فتح واتساب')),
                        );
                      }
                    },
                  ),

                  // 📸 إنستغرام
                  AnimatedPressButton(
                    icon: Container(
                      margin: EdgeInsets.only(top: 2),
                      child: Image.asset(
                        Assets.imagesInstagram,
                        height: 80,
                        color: Theme.of(context).colorScheme.onPrimary,
                      ),
                    ),
                    gradient: const LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        Color(0xFFF58529),
                        Color(0xFFDD2A7B),
                        Color(0xFF8134AF),
                        Color(0xFF515BD4),
                      ],
                    ),
                    onPressed: () async {
                      final insta = data?.instagram ?? '';
                      if (insta.isNotEmpty &&
                          await canLaunchUrl(Uri.parse(insta))) {
                        await launchUrl(
                          Uri.parse(insta),
                          mode: LaunchMode.externalApplication,
                        );
                      } else if (context.mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('تعذر فتح انستغرام')),
                        );
                      }
                    },
                  ),

                  // ✈️ تيلجرام
                  AnimatedPressButton(
                    icon: Image.asset(
                      Assets.imagesTelegram,
                      height: 80,
                      color: Theme.of(context).colorScheme.onPrimary,
                    ),
                    gradient: const LinearGradient(
                      colors: [Color(0xFF0088CC), Color(0xFF1E9FFF)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    onPressed: () async {
                      final telegram = data?.telegram ?? 'https://t.me/';
                      if (telegram.isNotEmpty &&
                          await canLaunchUrl(Uri.parse(telegram))) {
                        await launchUrl(
                          Uri.parse(telegram),
                          mode: LaunchMode.externalApplication,
                        );
                      } else if (context.mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('تعذر فتح تيلجرام')),
                        );
                      }
                    },
                  ),
                ],
              ),
        );
      },
    );
  }
}

class AnimatedPressButton extends StatefulWidget {
  final Widget icon;
  final Gradient gradient;
  final VoidCallback onPressed;

  const AnimatedPressButton({
    super.key,
    required this.icon,
    required this.gradient,
    required this.onPressed,
  });

  @override
  State<AnimatedPressButton> createState() => _AnimatedPressButtonState();
}

class _AnimatedPressButtonState extends State<AnimatedPressButton> {
  bool _isPressed = false;

  void _onTapDown(TapDownDetails details) {
    setState(() => _isPressed = true);
  }

  void _onTapUp(TapUpDetails details) async {
    setState(() => _isPressed = false);
    await Future.delayed(const Duration(milliseconds: 80));
    widget.onPressed();
  }

  void _onTapCancel() {
    setState(() => _isPressed = false);
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedScale(
      scale: _isPressed ? 0.9 : 1.0,
      duration: const Duration(milliseconds: 120),
      curve: Curves.easeOut,
      child: GestureDetector(
        onTapDown: _onTapDown,
        onTapUp: _onTapUp,
        onTapCancel: _onTapCancel,
        child: Container(
          height: height(55),
          width: width(55),
          decoration: BoxDecoration(
            gradient: widget.gradient,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.15),
                blurRadius: 6,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: Center(child: widget.icon),
        ),
      ),
    );
  }
}
