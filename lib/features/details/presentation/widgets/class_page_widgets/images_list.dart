import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ur_comfort_app/features/details/data/models/detail_model.dart';
import 'package:ur_comfort_app/features/details/presentation/widgets/class_page_widgets/small_image_widget.dart';

import '../../../../../common/size.dart';
import '../../manager/image_display/display_image_bloc.dart';
import '../../pages/class_page.dart';

class ImagesList extends StatelessWidget {
  final List<PrimaryImage>media;
  const ImagesList({super.key, required this.media});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height(80),
      child: BlocBuilder<DisplayImageBloc, DisplayImageState>(
        builder: (context, state) {
          return ListView.builder(
            itemCount: media.length,
            scrollDirection: Axis.horizontal,
            itemBuilder: (context, index) {
              final imagePath = media[index].url;
              final isSelected = state.index == index;
              final isVideo = imagePath.endsWith('.mp4');
              return SmallImageWidget(imagePath: imagePath, index: index, isSelected: isSelected, isVideo: isVideo,);

            },
          );
        },
      ),
    );
  }
}
