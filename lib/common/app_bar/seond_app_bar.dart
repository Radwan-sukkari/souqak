import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:ur_comfort_app/common/size.dart';
import 'package:ur_comfort_app/generated/assets.dart';

class SecondAppBar extends StatelessWidget  implements PreferredSizeWidget {
  final String title;
  const SecondAppBar({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      centerTitle: true,
      title: Padding(
        padding:  EdgeInsets.only(top: height(5)),
        child: Text(title,style: Theme.of(context).textTheme.titleLarge!.copyWith(
          color: Theme.of(context).colorScheme.primary,
          fontWeight: FontWeight.w500
        )),
      ),
      leading: Padding(
        padding: EdgeInsets.only(top: height(14)),
        child: Image.asset(Assets.imagesLogo),
      ),
      actions: [
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: GestureDetector(
            onTap: (){
              context.pop();
            },
              child: Icon(Icons.arrow_forward_ios_outlined,color: Theme.of(context).colorScheme.primary,size: 27,)),
        )
      ],
    );
  }
  @override
  Size get preferredSize => Size.fromHeight(kToolbarHeight + 10); // ← هذا السطر هو المهم

}
