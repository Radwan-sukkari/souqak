import 'package:flutter/material.dart';
import 'package:ur_comfort_app/common/size.dart';
import 'package:ur_comfort_app/features/home_page/presentation/widgets/main_card/main_card_list_part/main_card_list_widget_content.dart';

class MainCardListWidget extends StatelessWidget {
  final String title;
  const MainCardListWidget({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        showDialog(
          context: context,
          builder: (context) {
            return AlertDialog(
              contentPadding: EdgeInsets.zero,
              content: Stack(
                clipBehavior: Clip.none,
                children: [
                  Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Text(title, textDirection: TextDirection.rtl,style: Theme.of(context).textTheme.titleSmall,),
                  ),
                  Positioned(
                    top: -20,
                    right: 5,
                    child: InkWell(
                      onTap: () => Navigator.of(context).pop(),
                      child: Container(
                        height: 26,
                          width: 26,
                          decoration: BoxDecoration(
                            shape:
                            BoxShape.circle,
                            color: Theme.of(context).primaryColor,

                          ),
                          child: Center(child: Icon(Icons.close, size: 24, color: Colors.white))),
                    ),
                  ),
                ],
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
            );
          },
        );
      },
      child: Container(
        height: height(225),
        width: width(70),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.2),
          ),
          boxShadow: [
            BoxShadow(
              blurRadius: 0.2,
              spreadRadius: 0,
              offset: Offset(0.1, 0.1),
              color: Theme.of(context).colorScheme.shadow.withValues(alpha: 0.22),
            ),
          ],
        ),
        child: MainCardListWidgetContent(title: title),
      ),
    );
  }
}
