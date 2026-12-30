import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:ur_comfort_app/common/app_bar/seond_app_bar.dart';
import 'package:ur_comfort_app/features/filters/presentation/manager/filters/filters_bloc.dart';
import 'package:ur_comfort_app/features/home_page/data/models/urgent_discount_model.dart';
import 'package:ur_comfort_app/generated/assets.dart';
import '../../../../common/shimmer/search/search_list_shimmer.dart';
import '../../../search/presentation/widgets/search_widget/search_widget.dart';

class FiltersResultPage extends StatefulWidget {
  static const String name = "filters_result_page";
  static const String path = "/filters_result_page";

  final List<List> filters;
  final String type;
  int? minPrice;
  int? maxPrice;
  String? address;
  final List?schoolClasses;

  FiltersResultPage({
    super.key,
    required this.filters,
    required this.type,
    this.maxPrice,
    this.minPrice,
    this.address,
    this.schoolClasses,
  });

  @override
  State<FiltersResultPage> createState() => _FiltersResultPageState();
}

class _FiltersResultPageState extends State<FiltersResultPage> {
  static const _pageSize = 10;

  final PagingController<int, UrgentDiscount> _pagingController =
      PagingController(firstPageKey: 1);

  @override
  void initState() {
    super.initState();
print("list ${widget.filters}");
    _pagingController.addPageRequestListener((pageKey) {
      _loadMoreData(pageKey);
    });
  }

  void _loadMoreData(int pageKey) {
    context.read<FiltersBloc>().add(
      FiltersAndSearchEvent(
        type: widget.type,
        page: pageKey,
        perPage: _pageSize,
        filters: widget.filters,
        searchText: widget.address ?? "",
        //
        minPrice: widget.minPrice,
        maxPrice: widget.maxPrice,
        schoolClasses: widget.schoolClasses
      ),
    );
  }

  @override
  void dispose() {
    _pagingController.dispose();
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
        appBar: SecondAppBar(title: "نتائج الفلتلرة"),
        backgroundColor: Colors.white,
        body: SafeArea(
          child: Padding(
            padding: REdgeInsets.all(13),
            child: PagedListView<int, UrgentDiscount>(
              pagingController: _pagingController,
              builderDelegate: PagedChildBuilderDelegate<UrgentDiscount>(
                itemBuilder:
                    (context, item, index) =>
                        SearchWidget(urgentDiscount: item),
                firstPageProgressIndicatorBuilder: (_) => SearchListShimmer(),
                newPageProgressIndicatorBuilder:
                    (_) => const Center(child: CircularProgressIndicator()),
                noItemsFoundIndicatorBuilder:
                    (_) => Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          SvgPicture.asset(
                            Assets.svgsEmpty,
                            height: 200,
                            width: 200,
                          ),
                          Text(
                            "لا توجد نتائج مطابقة",
                            style: Theme.of(
                              context,
                            ).textTheme.bodyMedium?.copyWith(
                              color: Theme.of(
                                context,
                              ).colorScheme.primary.withOpacity(0.55),
                            ),
                          ),
                        ],
                      ),
                    ),
                noMoreItemsIndicatorBuilder:
                    (_) => Center(
                      child: Text(
                        'لا توجد المزيد من النتائج',
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: Theme.of(context).colorScheme.primary,
                        ),
                      ),
                    ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
