import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:ur_comfort_app/common/size.dart';
import 'package:ur_comfort_app/features/home_page/presentation/pages/about_app_screen.dart';

import '../../generated/assets.dart';

class HomePageAppBar extends StatelessWidget implements PreferredSizeWidget {
  const HomePageAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      clipBehavior: Clip.none,
      elevation: 1,
      shadowColor: Colors.black.withValues(alpha: 0.40 ),
      centerTitle: true,
      title:Padding(
        padding: const EdgeInsets.only(top: 8),
        child: Image.asset(Assets.imagesAppNamePng,height: height(160),width: width(100),),
      ),
      leading: Padding(
        padding: EdgeInsets.only(top: height(14)),
        child: Image.asset(Assets.imagesLogo),
      ),
      actions: [
        Container(
          margin: EdgeInsets.only(top: height(8),right: width(8)),
          child: IconButton(
            icon:  Icon(Icons.info_outline,size: 25,color: Theme.of(context).colorScheme.primary,),
            tooltip: 'حول التطبيق',
            onPressed: () {
              context.pushNamed(AboutAppPage.name);
            },
          ),
        ),

      ],
    );
  }
  @override
  Size get preferredSize => Size.fromHeight(kToolbarHeight + 10); // ← هذا السطر هو المهم

}
