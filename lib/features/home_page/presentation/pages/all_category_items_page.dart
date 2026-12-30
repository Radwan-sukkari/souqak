import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:ur_comfort_app/common/app_bar/seond_app_bar.dart';
import 'package:ur_comfort_app/common/shimmer/second_card/second_card_list_view.dart';
import 'package:ur_comfort_app/common/shimmer/second_card/second_card_widge_shimmer.dart';
import 'package:ur_comfort_app/core/di/injection.dart';
import 'package:ur_comfort_app/features/filters/presentation/manager/filters/filters_bloc.dart';
import 'package:ur_comfort_app/features/home_page/data/models/urgent_discount_model.dart';
import 'package:ur_comfort_app/features/home_page/presentation/widgets/main_card/main_card.dart';
import '../../../../common/pagination.dart';
import '../../../../common/size.dart';
import '../../../../generated/assets.dart';

class AllCategoryItemsPage extends StatefulWidget {
  static String name = "all_category_items_page";
  static String path = "/all_category_items_page";
  final String type;
  final String title;
  int? isUrgent;

  AllCategoryItemsPage({
    super.key,
    required this.type,
    required this.title,
    this.isUrgent,
  });

  @override
  State<AllCategoryItemsPage> createState() => _AllCategoryItemsPageState();
}

class _AllCategoryItemsPageState extends State<AllCategoryItemsPage> {
  static const _pageSize = 8;
  final _pagingController = PagingController<int, UrgentDiscount>(
    firstPageKey: 1,
  );
  late FiltersBloc filterBloc;

  @override
  void initState() {
    print(" is Urgent ${widget.isUrgent}");
    super.initState();
    filterBloc = getIt<FiltersBloc>();
  }

  void _loadItems(int pageKey) {
    filterBloc.add(
      FiltersAndSearchEvent(
        isUrgent: widget.isUrgent,
        type: widget.type,
        searchText: '',
        page: pageKey,
        perPage: _pageSize,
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
    return BlocProvider.value(
      value: filterBloc,
      child: BlocListener<FiltersBloc, FiltersState>(
        listener: (context, state) {
          if (state.filtersState.isSuccess) {
            final newItems = state.filtersState.data?.data ?? [];
            final isLastPage = newItems.length < _pageSize;
            if (isLastPage) {
              _pagingController.appendLastPage(newItems);
            } else {
              final nextPageKey = (_pagingController.nextPageKey ?? 1) + 1;
              _pagingController.appendPage(newItems, nextPageKey);
            }
          } else if (state.filtersState.isFailed) {
            _pagingController.error =
                state.filtersState.isFailed ?? 'Error loading data';
          }
        },
        child: Scaffold(
          appBar: SecondAppBar(title: widget.title),
          body: Padding(
            padding: const EdgeInsets.all(12.0),
            child: RefreshIndicator(
              onRefresh: () async {
                _pagingController.refresh();
              },
              child:
              GenericPagedListView<UrgentDiscount>(
                customFirstLoadingWidget: SecondCardListViewShimmer(),
                controller: _pagingController,
                onPageRequest: _loadItems,
                itemBuilder: (context, item, index) => Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: SizedBox(
                    height: height(260),
                    child: MainCard(
                      isHomePage: false,
                      urgentDiscount: item,
                    ),
                  ),
                ),
              )

            ),
          ),
        ),
      ),
    );
  }
}
