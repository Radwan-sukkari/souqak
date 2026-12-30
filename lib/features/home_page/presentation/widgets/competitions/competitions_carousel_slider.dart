import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ur_comfort_app/common/size.dart';
import 'package:ur_comfort_app/core/bloc/app_state_bloc.dart';
import 'package:ur_comfort_app/core/bloc/bloc_state_data_builder.dart';
import 'package:ur_comfort_app/core/di/injection.dart';

import '../../../../../common/shimmer/competition/competition_shimmer.dart';
import '../../../data/models/compettions_model.dart';
import '../../manager/home_page/home_page_bloc.dart';
import 'competitions_card.dart';

class CompetitionsCarouselSlider extends StatelessWidget {
  final List<String> competitionTitles = [
    "دعوة 20 من اصدقائك لاستخدام هذا التطبيق",
    "احصل على خصم 50% عند دعوة 10 أصدقاء",
    "شارك في المسابقة واربح جائزة قيمة",
    "عروض خاصة للمستخدمين الجدد",
  ];

  CompetitionsCarouselSlider({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: getIt<HomePageBloc>()..add(CompetitionEvent()),
      child: BlocSelector<
        HomePageBloc,
        HomePageState,
        BlocStateData<CompetitionModel>
      >(
        selector: (state) => state.competitionState,
        builder: (context, state) {
          return BlocStateDataBuilder(
            data: state,
            onLoading: CompetitionShimmer(),
            onSuccess: (data) {
              final competitions = data!.data ?? [];

              if (competitions.isEmpty) {
                return Column(
                  children: [
                    Icon(Icons.emoji_events_outlined, size: 48, color: Theme.of(context).colorScheme.primary),
                    SizedBox(height: 8),
                    Text(
                      "لا توجد مسابقات متاحة حالياً",
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ],
                );
              }

              return Column(
                spacing: 7,
                children: [
                  CarouselSlider.builder(
                    itemCount: competitions.length,
                    options: CarouselOptions(
                      height: height(147),
                      autoPlay: true,
                      enlargeCenterPage: true,
                      viewportFraction: 1,
                      autoPlayInterval: const Duration(seconds: 3),
                      autoPlayAnimationDuration: const Duration(milliseconds: 800),
                      enableInfiniteScroll: true,
                    ),
                    itemBuilder: (context, index, realIndex) {
                      return Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 8.0),
                        child: CompetitionsCard(
                          competition: competitions[index],
                        ),
                      );
                    },
                  ),
                  Text(
                    "يمكنك الضفط على المسابقة لرؤيته بشكل أفضل",
                    style: Theme.of(context).textTheme.bodySmall!.copyWith(fontSize: 10),
                  ),
                ],
              );
            },

          );
        },
      ),
    );
  }
}
