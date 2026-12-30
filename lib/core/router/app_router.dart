import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:ur_comfort_app/features/details/presentation/pages/class_page.dart';
import 'package:ur_comfort_app/features/details/presentation/pages/details_page.dart';
import 'package:ur_comfort_app/features/details/presentation/pages/schools_detail_page.dart';
import 'package:ur_comfort_app/features/filters/presentation/pages/filter_page.dart';
import 'package:ur_comfort_app/features/home_page/presentation/pages/about_app_screen.dart';
import 'package:ur_comfort_app/features/home_page/presentation/pages/ad_detail.dart';
import 'package:ur_comfort_app/features/home_page/presentation/pages/all_category_items_page.dart';
import 'package:ur_comfort_app/features/home_page/presentation/pages/competitions_detail.dart';
import 'package:ur_comfort_app/features/home_page/presentation/pages/see_all_page.dart';
import 'package:ur_comfort_app/features/search/presentation/pages/search_page.dart';
import 'package:ur_comfort_app/splash_screen.dart';

import '../../features/filters/presentation/manager/filters/filters_bloc.dart';
import '../../features/filters/presentation/pages/filters_result_page.dart';
import '../../features/home_page/data/models/ad_model.dart';
import '../../features/home_page/data/models/compettions_model.dart';
import '../../features/home_page/presentation/pages/home_page_screen.dart';
import '../di/injection.dart';

CustomTransitionPage customPage({
  required Widget child,
  required GoRouterState state,
  required Widget Function(BuildContext, Animation<double>, Animation<double>, Widget) transition,
}) {
  return CustomTransitionPage(
    key: state.pageKey,
    child: child,
    transitionsBuilder: transition,
  );
}

final GoRouter router = GoRouter(
  initialLocation: SplashScreen.path,
  routes: [
    GoRoute(
      path: HomePageScreen.path,
      name: HomePageScreen.name,
      routes: [

        GoRoute(
          path: AdDetail.path,
          name: AdDetail.name,
          pageBuilder: (context, state) {
            final ad = state.extra as Ad;
            return customPage(
              child: AdDetail(ad: ad),
              state: state,
              transition: (context, animation, _, child) {
                return ScaleTransition(
                  scale: animation.drive(Tween(begin: 0.9, end: 1.0).chain(CurveTween(curve: Curves.easeOut))),
                  child: child,
                );
              },
            );
          },
        ),

        GoRoute(
          path: SearchPage.path,
          name: SearchPage.name,
          pageBuilder: (context, state) {
            return customPage(
              child: BlocProvider.value(
                value: getIt<FiltersBloc>(),
                child: const SearchPage(),
              ),
              state: state,
              transition: (context, animation, _, child) {
                return SlideTransition(
                  position: animation.drive(Tween(begin: const Offset(1, 0), end: Offset.zero)
                      .chain(CurveTween(curve: Curves.easeInOut))),
                  child: child,
                );
              },
            );
          },
        ),

        GoRoute(
          path: AllCategoryItemsPage.path,
          name: AllCategoryItemsPage.name,
          pageBuilder: (context, state) {
            final String type = state.uri.queryParameters['type'] ?? "";
            final String title = state.uri.queryParameters['title'] ?? "";
            final String? isUrgentString = state.uri.queryParameters['isUrgent'];
            final int? isUrgent = isUrgentString != null ? int.tryParse(isUrgentString) : null;

            return customPage(
              child: AllCategoryItemsPage(type: type, title: title, isUrgent: isUrgent),
              state: state,
              transition: (context, animation, _, child) {
                return FadeTransition(opacity: animation, child: child);
              },
            );
          },
        ),

        GoRoute(
          path: FiltersResultPage.path,
          name: FiltersResultPage.name,
          pageBuilder: (context, state) {
            final extra = state.extra as Map<String, dynamic>?;
            final List<List> filters = extra?['filters'] ?? [];
            final String type = extra?['type'] ?? "";
            final int? minPrice = extra?['minPrice'] as int?;
            final int? maxPrice = extra?['maxPrice'] as int?;
            final String? address = extra?['address'] as String?;
final List? schoolClasses = extra?['schoolClasses'] as List?;
            return customPage(
              child: BlocProvider.value(
                value: getIt<FiltersBloc>(),
                child: FiltersResultPage(
                  filters: filters,
                  type: type,
                  minPrice: minPrice,
                  maxPrice: maxPrice,
                  address: address,
                  schoolClasses: schoolClasses,
                ),
              ),
              state: state,
              transition: (context, animation, _, child) {
                return SlideTransition(
                  position: animation.drive(Tween(begin: const Offset(0, 1), end: Offset.zero)
                      .chain(CurveTween(curve: Curves.ease))),
                  child: child,
                );
              },
            );
          },
        ),

        GoRoute(
          path: FilterPage.path,
          name: FilterPage.name,
          pageBuilder: (context, state) {
            return customPage(
              child: FilterPage(),
              state: state,
              transition: (context, animation, _, child) {
                return FadeTransition(opacity: animation, child: child);
              },
            );
          },
        ),

        GoRoute(
          path: DetailsPage.path,
          name: DetailsPage.name,
          pageBuilder: (context, state) {
            final bool isSchool = state.uri.queryParameters['isSchool']?.toLowerCase() == 'true';
            final slug = state.uri.queryParameters['slug'] ?? "";
            final url = state.uri.queryParameters['url'] ?? "";

            return customPage(
              child: DetailsPage(isSchool: isSchool, slug: slug, url: url,),
              state: state,
              transition: (context, animation, _, child) {
                return SlideTransition(
                  position: animation.drive(Tween(begin: const Offset(-1, 0), end: Offset.zero)
                      .chain(CurveTween(curve: Curves.ease))),
                  child: child,
                );
              },
            );
          },
        ),

        GoRoute(
          path: SchoolsDetailsPage.path,
          name: SchoolsDetailsPage.name,
          routes: [
            GoRoute(
              path: ClassPage.path,
              name: ClassPage.name,
              pageBuilder: (context, state) {
                final String title = state.uri.queryParameters['title'] ?? "";
                final idString = state.uri.queryParameters["id"] ?? '0';
                final id = int.tryParse(idString) ?? 0;
                return customPage(
                  child: ClassPage(id: id, title: title),
                  state: state,
                  transition: (context, animation, _, child) {
                    return FadeTransition(opacity: animation, child: child);
                  },
                );
              },
            ),
          ],
          pageBuilder: (context, state) {
            final slug = state.uri.queryParameters['slug'] ?? "";
            return customPage(
              child: SchoolsDetailsPage(slug: slug),
              state: state,
              transition: (context, animation, _, child) {
                return SlideTransition(
                  position: animation.drive(Tween(begin: const Offset(0, 1), end: Offset.zero)
                      .chain(CurveTween(curve: Curves.easeOut))),
                  child: child,
                );
              },
            );
          },
        ),

        GoRoute(
          path: SeeAllPage.path,
          name: SeeAllPage.name,
          pageBuilder: (context, state) {
            final String type = state.uri.queryParameters['type'] ?? "";
            final String title = state.uri.queryParameters['title'] ?? "";
            return customPage(
              child: SeeAllPage(title: title, type: type),
              state: state,
              transition: (context, animation, _, child) {
                return FadeTransition(opacity: animation, child: child);
              },
            );
          },
        ),
      ],
      builder: (context, state) => HomePageScreen(),
    ),

    GoRoute(
      path: SplashScreen.path,
      builder: (context, state) => const SplashScreen(),
    ),

    GoRoute(
      path: CompetitionsDetail.path,
      name: CompetitionsDetail.name,
      pageBuilder: (context, state) {
        final competition = state.extra as Competition;

        return customPage(
          child: CompetitionsDetail(competition: competition),
          state: state,
          transition: (context, animation, _, child) {
            return ScaleTransition(
              scale: animation.drive(
                Tween(begin: 0.9, end: 1.0).chain(
                  CurveTween(curve: Curves.easeOut),
                ),
              ),
              child: child,
            );
          },
        );
      },
    ),
    GoRoute(
      path: AboutAppPage.path,
      name: AboutAppPage.name,
      pageBuilder: (context, state) {
        return customPage(
          child: AboutAppPage(),
          state: state,
          transition: (context, animation, _, child) {
            return ScaleTransition(
              scale: animation.drive(Tween(begin: 0.9, end: 1.0).chain(CurveTween(curve: Curves.easeOut))),
              child: child,
            );
          },
        );
      },
    ),


  ],
);
