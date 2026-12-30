import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:ur_comfort_app/common/size.dart';
import 'package:ur_comfort_app/core/bloc/app_state_bloc.dart';
import 'package:ur_comfort_app/core/bloc/bloc_state_data_builder.dart';
import 'package:ur_comfort_app/features/details/data/models/detail_model.dart';
import 'package:ur_comfort_app/features/details/presentation/manager/detail/detail_bloc.dart';
import 'package:ur_comfort_app/features/details/presentation/widgets/detail_price/detail_price_1.dart';
import 'package:ur_comfort_app/features/details/presentation/widgets/detail_price/detail_price_2.dart';
import 'package:ur_comfort_app/features/details/presentation/widgets/detail_price/detail_price_text.dart';

import '../../../../common/shimmer/detail/detail_shimmer.dart';
import '../../../../core/di/injection.dart';
import '../../../../generated/assets.dart';
import '../widgets/back_button.dart';
import '../widgets/detail_container/detail_container.dart';
import '../widgets/detail_container/detail_container_column.dart';
import '../widgets/detail_container/detail_main_image.dart';
import '../widgets/school_detail/school_hours_work_pos.dart';

class DetailsPage extends StatefulWidget {
  final bool isSchool;
  final String slug;
  final String url;
  static String name = "detail_page";
  static String path = "/detail_page";

  const DetailsPage({
    super.key,
    required this.isSchool,
    required this.slug,
    required this.url,
  });

  @override
  State<DetailsPage> createState() => _DetailsPageState();
}

class _DetailsPageState extends State<DetailsPage> {
  late DetailBloc detailBloc;

  @override
  void initState() {
    detailBloc = getIt<DetailBloc>();
    detailBloc.add(GetDetailEvent(slug: widget.slug));
    detailBloc.add(ContactUsEvent());
    super.initState();
    print(widget.isSchool);
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: detailBloc,
      child: Scaffold(
        body: BlocSelector<DetailBloc, DetailState, BlocStateData<DetailModel>>(
          selector: (state) => state.detailState,
          builder: (context, state) {

            return BlocStateDataBuilder(
              data: state,
              onFailed: DetailShimmer(isSchool: widget.isSchool),
              onLoading: DetailShimmer(isSchool: widget.isSchool),
              onSuccess:
                  (state) => Stack(
                    clipBehavior: Clip.none,
                    children: [
                      DetailMainImage(
                        url:widget.isSchool ? state?.data.school?.primaryImage?.url ?? Assets.imagesLogo :    state!.data.primaryImage?.url ?? Assets.imagesLogo,
                      ),
                      DetailContainerBackGround(),
                      DetailContainerColumn(
                        isSchool: widget.isSchool,
                        urgentDiscount: state!.data,
                        iconUrl: widget.url,
                      ),
                      if (!widget.isSchool) DetailPrice1(),
                      if (!widget.isSchool) DetailPrice2(),
                      if (!widget.isSchool)
                        DetailPriceText(price: state?.data.price ?? 0),
                      if (widget.isSchool)
                        SchoolHoursWorkPos(
                          workingHour:
                              " الدوام من  ${state?.data.school?.workingDuration} " ??
                              "لايوجد ساعات محددة للدوام",
                        ),
                      BackDetailButton(),
                      // Content column
                    ],
                  ),
            );
          },
        ),
      ),
    );
  }
}
