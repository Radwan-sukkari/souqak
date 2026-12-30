import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:ur_comfort_app/common/size.dart';

import '../generated/assets.dart';

class GenericPagedListView<T> extends StatelessWidget {
  final PagingController<int, T> controller;
  final void Function(int) onPageRequest;
  final Widget Function(BuildContext, T, int) itemBuilder;
  final String noItemsText;
  final String errorText;
  final Widget? customFirstLoadingWidget; // 👈 new optional param

  const GenericPagedListView({
    super.key,
    required this.controller,
    required this.onPageRequest,
    required this.itemBuilder,
    this.noItemsText = 'لا توجد عناصر',
    this.errorText = 'حدث خطأ ما',
    this.customFirstLoadingWidget, // 👈 add to constructor
  });

  @override
  Widget build(BuildContext context) {
    controller.addPageRequestListener(onPageRequest);

    return PagedListView<int, T>(
      pagingController: controller,
      builderDelegate: PagedChildBuilderDelegate<T>(
        itemBuilder: itemBuilder,
        firstPageProgressIndicatorBuilder: (_) =>
            Center(child: customFirstLoadingWidget ?? const CircularProgressIndicator()),
        newPageProgressIndicatorBuilder: (_) =>
        const Center(child: CircularProgressIndicator()),
        noItemsFoundIndicatorBuilder: (_) =>
            Center(child: SizedBox(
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
                    const SizedBox(height: 16),
                    Text(
                      'لا يوجد بيانات ',
                      style: TextStyle(fontSize: 16, color: Colors.grey[600]),
                    ),
                  ],
                ),
              ),
            )),
        firstPageErrorIndicatorBuilder: (_) =>
        customFirstLoadingWidget??    Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(errorText),
              const SizedBox(height: 8),
              ElevatedButton(
                onPressed: () => controller.refresh(),
                child: const Text('إعادة المحاولة'),
              ),
            ],
          ),
        ),
        newPageErrorIndicatorBuilder: (_) => Center(
          child: ElevatedButton(
            onPressed: () => controller.retryLastFailedRequest(),
            child: const Text('إعادة المحاولة'),
          ),
        ),
      ),
    );
  }
}
