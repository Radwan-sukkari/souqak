import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:ur_comfort_app/common/size.dart';
import 'package:ur_comfort_app/core/bloc/app_state_bloc.dart';
import 'package:ur_comfort_app/core/bloc/bloc_state_data_builder.dart';
import 'package:ur_comfort_app/features/details/data/models/teachers_and_images_class_model.dart';
import 'package:ur_comfort_app/features/details/presentation/manager/detail/detail_bloc.dart';
import 'package:ur_comfort_app/features/details/presentation/widgets/class_page_widgets/big_image.dart';
import 'package:ur_comfort_app/features/details/presentation/widgets/class_page_widgets/images_list.dart';

import '../../../../common/app_bar/seond_app_bar.dart';
import '../../../../common/shimmer/class/class_shimmer.dart';
import '../../../../core/di/injection.dart';
import '../../../../generated/assets.dart';
import '../manager/image_display/display_image_bloc.dart';
import '../widgets/class_page_widgets/teachers_in_class/teacher_in_class_list.dart';

class ClassPage extends StatefulWidget {
  final int id;
  final String title;
  static String name = "class_page";
  static String path = "/class_page";

  const ClassPage({super.key, required this.id, required this.title});

  @override
  State<ClassPage> createState() => _ClassPageState();
}

class _ClassPageState extends State<ClassPage> {
  late DetailBloc detailBloc;

  @override
  void initState() {
    print("id ______________ ${widget.id}");
    detailBloc = getIt<DetailBloc>();
    detailBloc.add(TeacherAndImageClassEvent(classId: widget.id));
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider.value(value: getIt<DisplayImageBloc>()),
        BlocProvider.value(value: detailBloc),
      ],
      child: Scaffold(
        appBar: SecondAppBar(title: widget.title),
        body: Padding(
          padding: EdgeInsets.symmetric(
            vertical: height(10),
            horizontal: width(16),
          ),
          child: SingleChildScrollView(
            child: BlocSelector<
              DetailBloc,
              DetailState,
              BlocStateData<TeachersAndImagesClassModel>
            >(
              selector: (state) => state.teachersAndImagesClassState,
              builder: (context, state) {
                return BlocStateDataBuilder(
                  data: state,
                  onLoading: ClassShimmer(),
                  onFailed: ClassShimmer(),
                  onSuccess:
                      (state) => Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        spacing: height(20),
                        children: [
                          state!.data.media.isEmpty&&state.data.teachers.isEmpty?SizedBox(
                            height: height(700),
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
                                    'لايوجد صور للصف ',
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w500,
                                      color: Colors.grey[600],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ):
                          state!.data.media.isEmpty
                              ? Container()
                              : BigImage(isVideo: true),
                     state.data.media.isEmpty ? Container() :     ImagesList(media: state.data.media),
                          state.data.teachers.isEmpty
                              ? Container()
                              : Text(
                                "الكادر",
                                style: Theme.of(
                                  context,
                                ).textTheme.titleLarge!.copyWith(
                                  color: Theme.of(context).colorScheme.shadow,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                          TeacherInClassList(teachers: state.data.teachers),
                        ],
                      ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
