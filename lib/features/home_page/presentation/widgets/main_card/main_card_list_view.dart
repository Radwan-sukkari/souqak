import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:ur_comfort_app/common/size.dart';
import 'package:ur_comfort_app/core/bloc/app_state_bloc.dart';
import 'package:ur_comfort_app/core/bloc/bloc_state_data_builder.dart';
import 'package:ur_comfort_app/features/home_page/data/models/urgent_discount_model.dart';
import 'package:ur_comfort_app/features/home_page/presentation/manager/home_page/home_page_bloc.dart';
import 'package:ur_comfort_app/features/home_page/presentation/widgets/main_card/main_card.dart';
import 'package:ur_comfort_app/generated/assets.dart';
import '../../../../../common/shimmer/main_card/main_card_list_shimmer.dart';

class MainCardListView extends StatelessWidget {
  final bool isHomePage;
  final bool isUrgent;

  const MainCardListView({
    super.key,
    required this.isHomePage,
    required this.isUrgent,
  });

  @override
  Widget build(BuildContext context) {
    return BlocSelector<
      HomePageBloc,
      HomePageState,
      BlocStateData<UrgentDiscountModel>
    >(
      selector: (state) => isUrgent ? state.urgentState : state.discountState,
      builder: (context, state) {
        return BlocStateDataBuilder(
          data: state,
          onLoading: MainCardListShimmer(),
          onSuccess: (state) {
            if (state!.data.isEmpty) {
              return SizedBox(
                height: height(293),
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SvgPicture.asset(
                        Assets.svgsEmpty,
                        height: height(200),
                        width: width(200),
                      ),
                      SizedBox(height: 16),
                      Text(
                        'لايوجد بيانات للفئة المختارة',
                        style: TextStyle(fontSize: 16, color: Colors.grey[600]),
                      ),
                    ],
                  ),
                ),
              );
            }

            return SizedBox(
              height: height(293),
              child: ListView.builder(
                clipBehavior: Clip.none,
                physics: BouncingScrollPhysics(),
                scrollDirection: Axis.horizontal,
                itemCount: state.data.length,
                itemExtent: width(220),
                itemBuilder: (context, index) {
                  return RepaintBoundary(
                    child: MainCard(
                          isHomePage: isHomePage,
                          urgentDiscount: state.data[index],
                        )
                        .animate(delay: (200 * index).ms) // Apply delay directly
                        .fade(duration: 300.ms)
                        .slideX(begin: 0.2, curve: Curves.easeInOut),
                  );
                },
              ),
            );
          },
        );
      },
    );
  }
}
