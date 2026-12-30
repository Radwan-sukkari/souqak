part of 'detail_bloc.dart';

class DetailState {
  final BlocStateData<DetailModel> detailState;
  final BlocStateData<TeachersAndImagesClassModel> teachersAndImagesClassState;
  final BlocStateData<ContactUsModel>contactState;

  const DetailState({
    this.detailState = const BlocStateData.init(),
    this.teachersAndImagesClassState = const BlocStateData.init(),
    this.contactState=const BlocStateData.init(),
  });

  copWith({
    BlocStateData<DetailModel>? detailState,
    BlocStateData<TeachersAndImagesClassModel>? teachersAndImagesClassState,
     BlocStateData<ContactUsModel>?contactState,

  }) => DetailState(
    detailState: detailState ?? this.detailState,
    teachersAndImagesClassState:
        teachersAndImagesClassState ?? this.teachersAndImagesClassState,
    contactState: contactState ?? this.contactState,
  );
}
