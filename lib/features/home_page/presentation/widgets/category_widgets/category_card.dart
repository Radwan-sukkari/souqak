import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:ur_comfort_app/common/size.dart';
import 'package:ur_comfort_app/features/home_page/data/models/category_model.dart';
import 'package:ur_comfort_app/features/home_page/presentation/pages/all_category_items_page.dart';

import 'category_card_container_content.dart';

class CategoryCard extends StatelessWidget {
  final int index;
  final Category category;

  const CategoryCard({super.key, required this.index, required this.category});


  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
          context.pushNamed(
          AllCategoryItemsPage.name,
          queryParameters: {
            'type': category.idName,
            "title":category.title
          },
        );

      },
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal:index==0?0.0:8,vertical: 8),
        child: Container(
          height: height(95),
          width: width(80),
          decoration: BoxDecoration(
            color:Colors.white,
            borderRadius: BorderRadius.circular(8),
            boxShadow: [
              BoxShadow(
                blurRadius: 4.0,
                spreadRadius: 0,
                offset: Offset(0, 1),
                color: Theme.of(context).colorScheme.shadow.withValues(alpha: 0.22),
              ),
            ],
          ),
          child: CategoryCardContainerContent(category: category,),
        ),
      ),
    );
  }
}
