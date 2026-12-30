import 'package:bloc/bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:ur_comfort_app/features/details/data/models/contact_us_model.dart';
import 'package:ur_comfort_app/features/details/data/models/detail_model.dart';
import 'package:ur_comfort_app/features/details/data/models/teachers_and_images_class_model.dart';
import 'package:ur_comfort_app/features/details/domain/use_cases/contact_us_use_case.dart';
import 'package:ur_comfort_app/features/details/domain/use_cases/deatil_use_case.dart';
import 'package:ur_comfort_app/features/details/domain/use_cases/teacher_and_image_class_use_case.dart';

import '../../../../../core/bloc/app_state_bloc.dart';

part 'detail_event.dart';
part 'detail_state.dart';
@injectable
class DetailBloc extends Bloc<DetailEvent, DetailState> {
  final DetailUseCase detailUseCase;
  final TeachersAndImagesClassUseCase teachersAndImagesClassUseCase;
  final ContactUsUseCase contactUsUseCase;
  DetailBloc(this.detailUseCase, this.teachersAndImagesClassUseCase, this.contactUsUseCase) : super(DetailState()) {
    on<GetDetailEvent>(getDetailEvent);
    on<TeacherAndImageClassEvent>(teacherAndImageClassEvent);
    on<ContactUsEvent>(contactUsEvent);
  }



  Future<void> getDetailEvent(GetDetailEvent event, Emitter<DetailState> emit) async {
    emit(state.copWith(detailState: const BlocStateData.loading()));
    final detail = await
    detailUseCase(event.slug);
    detail.fold(
          (l) {
        emit(state.copWith(detailState: const BlocStateData.failed()));
      },
          (r) {
        emit(state.copWith(detailState: BlocStateData.success(r)));
      },
    );
  }

  Future<void> teacherAndImageClassEvent(TeacherAndImageClassEvent event, Emitter<DetailState> emit) async {
    emit(state.copWith(teachersAndImagesClassState: const BlocStateData.loading()));
    final teacherAndImageClass = await
    teachersAndImagesClassUseCase(event.classId);
    teacherAndImageClass.fold(
          (l) {
        emit(state.copWith(teachersAndImagesClassState: const BlocStateData.failed()));
      },
          (r) {
        emit(state.copWith(teachersAndImagesClassState: BlocStateData.success(r)));
      },
    );
  }
  Future<void> contactUsEvent(ContactUsEvent event, Emitter<DetailState> emit) async {
    emit(state.copWith(contactState: const BlocStateData.loading()));
    final teacherAndImageClass = await
    contactUsUseCase();
    teacherAndImageClass.fold(
          (l) {
        emit(state.copWith(contactState: const BlocStateData.failed()));
      },
          (r) {
        emit(state.copWith(contactState: BlocStateData.success(r)));
      },
    );
  }

}
