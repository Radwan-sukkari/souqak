import 'package:flutter/material.dart';
import 'package:ur_comfort_app/common/size.dart';

class MainButton extends StatelessWidget {
  final VoidCallback fun;

  const MainButton({super.key, required this.fun});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: fun,
      child: Container(
        height: height(50),
        width: width(357),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.primary,
          borderRadius: BorderRadius.circular(4),
          boxShadow: [
            BoxShadow(
              offset: Offset(0, 4),
              blurRadius: 8.3,
              color: Theme.of(context).colorScheme.onPrimary,
            ),
          ],
        ),
        child: Center(
          child: Text(
            "تطبيق الفلترة",
            style: Theme.of(context).textTheme.titleLarge!.copyWith(
              color: Theme.of(context).colorScheme.onPrimary,
            ),
          ),
        ),
      ),
    );
  }
}
