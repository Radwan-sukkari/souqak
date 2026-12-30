import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:ur_comfort_app/common/app_bar/seond_app_bar.dart';
import 'package:ur_comfort_app/features/filters/presentation/manager/filters/filters_bloc.dart';
import 'package:ur_comfort_app/features/home_page/data/models/urgent_discount_model.dart';
import 'package:ur_comfort_app/generated/assets.dart';
import '../../../../common/shimmer/search/search_list_shimmer.dart';
import '../../../../common/size.dart';
import '../widgets/search_app_bar.dart';
import '../widgets/search_widget/search_widget.dart';

class SearchPage extends StatefulWidget {
  static const String name = "search_page";
  static const String path = "/search_page";

  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  static const _pageSize = 8;

  final PagingController<int, UrgentDiscount> _pagingController =
      PagingController(firstPageKey: 1);

  final TextEditingController _searchController = TextEditingController();
  Timer? _debounce;

  String _searchQuery = '';
  bool _showInitialMessage = true;

  @override
  void initState() {
    super.initState();

    _pagingController.addPageRequestListener((pageKey) {
      if (!_showInitialMessage) {
        _loadMoreData(pageKey);
      }
    });

    // ضمان أن bloc موجود بالفعل في الشجرة ثم إرسال الحدث
    WidgetsBinding.instance.addPostFrameCallback((_) {
      // لا نقوم بالبحث الآن لأنه لا يوجد نص بحث بعد
      // فقط نجهز الصفحة، البحث يبدأ بعد إدخال المستخدم
    });
  }

  void _onSearchChanged(String value) {
    if (_debounce?.isActive ?? false) _debounce!.cancel();
    _debounce = Timer(const Duration(milliseconds: 500), () {
      final query = value.trim();
      if (query.isNotEmpty) {
        setState(() {
          _searchQuery = query;
          _showInitialMessage = false;
        });
        _pagingController.refresh();
      }
    });
  }

  void _loadMoreData(int pageKey) {
    context.read<FiltersBloc>().add(
      FiltersAndSearchEvent(
        type: "",
        page: pageKey,
        perPage: _pageSize,
        searchText: _searchQuery,
      ),
    );
  }

  @override
  void dispose() {
    _pagingController.dispose();
    _debounce?.cancel();
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<FiltersBloc, FiltersState>(
      listener: (context, state) {
        final dataState = state.filtersState;

        if (dataState.isSuccess) {
          final newItems = dataState.data?.data ?? [];
          final isLastPage = newItems.length < _pageSize;
          if (isLastPage) {
            _pagingController.appendLastPage(newItems);
          } else {
            final nextPageKey = (_pagingController.nextPageKey ?? 1) + 1;
            _pagingController.appendPage(newItems, nextPageKey);
          }
        } else if (dataState.isFailed) {
          _pagingController.error = 'حدث خطأ أثناء تحميل النتائج';
        }
      },
      child: Scaffold(
        appBar: SecondAppBar(title: "البحث"),
        backgroundColor: Colors.white,
        body: SafeArea(
          child: Padding(
            padding: REdgeInsets.all(13),
            child: Column(
              children: [
                SearchAppBar(
                  onChanged: _onSearchChanged,
                  controller: _searchController,
                ),
                SizedBox(height: 16.h),
                Expanded(
                  child:
                      _showInitialMessage
                          ? Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Image.asset(
                                  Assets.imagesStartSearch,
                                  width: width(200),
                                  height: height(200),
                                ),
                                Text(
                                  "ابدأ بالبحث لعرض النتائج",
                                  style: Theme.of(
                                    context,
                                  ).textTheme.bodyLarge!.copyWith(
                                    color: Theme.of(
                                      context,
                                    ).colorScheme.primary.withValues(alpha: 0.65),
                                  ),
                                ),
                              ],
                            ),
                          )
                          : PagedListView<int, UrgentDiscount>(
                            pagingController: _pagingController,
                            builderDelegate:
                                PagedChildBuilderDelegate<UrgentDiscount>(
                                  itemBuilder:
                                      (context, item, index) =>
                                          SearchWidget(urgentDiscount: item)
                                              .animate(
                                                delay: (50 * index).ms,
                                              ) // Apply delay directly
                                              .fade(duration: 100.ms)
                                              .slideX(
                                                begin: 0.2,
                                                curve: Curves.easeOut,
                                              ),
                                  firstPageProgressIndicatorBuilder:
                                      (_) => SearchListShimmer(),
                                  newPageProgressIndicatorBuilder:
                                      (_) => const Center(
                                        child: CircularProgressIndicator(),
                                      ),
                                  noItemsFoundIndicatorBuilder:
                                      (_) => Center(
                                        child: Column(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            SvgPicture.asset(
                                              Assets.svgsEmpty,
                                              height: height(200),
                                              width: width(200),
                                            ),
                                            Text(
                                              'لا توجد نتائج مطابقة',
                                              style: Theme.of(
                                                context,
                                              ).textTheme.bodyMedium?.copyWith(
                                                color: Theme.of(context)
                                                    .colorScheme
                                                    .primary
                                                    .withValues(alpha: 0.65),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                  noMoreItemsIndicatorBuilder:
                                      (_) => Center(
                                        child: Text(
                                          'لا توجد المزيد من النتائج',
                                          style: Theme.of(context)
                                              .textTheme
                                              .bodyMedium
                                              ?.copyWith(color: Colors.grey),
                                        ),
                                      ),
                                ),
                          ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
