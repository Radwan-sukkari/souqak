import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:ur_comfort_app/common/size.dart';
import 'package:ur_comfort_app/features/home_page/presentation/manager/home_page/home_page_bloc.dart';
import 'package:ur_comfort_app/features/home_page/presentation/pages/see_all_page.dart';
import 'package:ur_comfort_app/features/home_page/presentation/widgets/main_card/main_card_list_view.dart';
import 'package:ur_comfort_app/features/home_page/presentation/widgets/title_before_cards_home_page_widget.dart';
import 'package:ur_comfort_app/generated/assets.dart';
import '../../../../common/app_bar/home_page_app_bar.dart';
import '../../../../core/di/injection.dart';
import '../widgets/ad/app_ad.dart';
import '../widgets/category_widgets/category_list_view.dart';
import '../widgets/competitions/competitions_carousel_slider.dart';
import '../widgets/filters_cards/filters_home_page_list_view.dart';
import '../widgets/home_page_search_bar.dart';
import 'all_category_items_page.dart';

class HomePageScreen extends StatefulWidget {
  static String name = "home_page_screen";
  static String path = "/home_page_screen";

  const HomePageScreen({super.key});

  @override
  State<HomePageScreen> createState() => _HomePageScreenState();
}

class _HomePageScreenState extends State<HomePageScreen> {
  late HomePageBloc homePageBloc;
  String type = "";

  Future<void> _onRefresh() async {
    homePageBloc.add(AdEvent());
    homePageBloc.add(CategoryEvent());
    homePageBloc.add(UrgentEvent(type: type));
    homePageBloc.add(DiscountEvent(type: type));
    homePageBloc.add(CompetitionEvent());
  }

  @override
  void initState() {
    homePageBloc = getIt<HomePageBloc>();
    homePageBloc.add(AdEvent());
    homePageBloc.add(CategoryEvent());
    homePageBloc.add(UrgentEvent(type: ''));
    homePageBloc.add(DiscountEvent(type: ''));
    homePageBloc.add(CompetitionEvent());

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [BlocProvider.value(value: homePageBloc)],
      child: Scaffold(
        appBar: HomePageAppBar(),
        body: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: width(15),
              vertical: height(15),
            ),
            child: RefreshIndicator(
              onRefresh: _onRefresh,
              child: SingleChildScrollView(
                child: Column(
                  spacing: height(20),
                  children: [
                    HomePageSearchBar(),
                    AppAd(),
                    TitleBeforeCardsHomePageWidget(title: 'الفئات'),
                    CategoryListView(excludeCondition: ""),
                    TitleBeforeCardsHomePageWidget(
                      title: "فلترة البيع العاجل و الخصومات",
                    ),
                    FiltersHomePageListView(
                      onChanged: (value) {
                        setState(() {
                          type = value;
                        });
                      },
                    ),

                    TitleBeforeCardsHomePageWidget(
                      title: "للبيع العاجل",
                      isSeeAll: true,
                      seeAllFun: () {
                        context.pushNamed(
                          AllCategoryItemsPage.name,
                          queryParameters: {
                            "title": "للبيع العاجل",
                            "type": type,
                            "isUrgent": "1",
                          },
                        );
                      },
                    ),
                    MainCardListView(isHomePage: true, isUrgent: true),
                    TitleBeforeCardsHomePageWidget(
                      title: "الخصومات",
                      isSeeAll: true,
                      seeAllFun: () {
                        context.pushNamed(
                          AllCategoryItemsPage.name,
                          queryParameters: {
                            "title": "الخصومات",
                            "type": type,
                            "isUrgent": "0",
                          },
                        );
                      },
                    ),
                    MainCardListView(isHomePage: true, isUrgent: false),
                    TitleBeforeCardsHomePageWidget(title: "المسابقات"),
                    CompetitionsCarouselSlider(),
                    SizedBox(height: height(5)),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
