import 'package:bloc/bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:ur_comfort_app/generated/assets.dart';

part 'display_image_event.dart';

part 'display_image_state.dart';

@injectable
class DisplayImageBloc extends Bloc<DisplayImageEvent, DisplayImageState> {
  DisplayImageBloc() : super(DisplayImageState(index: -1, imageUrl: Assets.imagesLogo)) {
    on<ShowImageEvent>((event, emit) {
      emit(DisplayImageState(index: event.index, imageUrl: event.url));
    });
  }
}
