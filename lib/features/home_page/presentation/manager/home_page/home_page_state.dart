part of 'home_page_bloc.dart';

class HomePageState {
  final BlocStateData<AdModel> adState;
  final BlocStateData<CategoryModel> categoryState;
  final BlocStateData<UrgentDiscountModel> urgentState;
  final BlocStateData<UrgentDiscountModel> discountState;
  final BlocStateData<CompetitionModel> competitionState;


  const HomePageState({
    this.adState = const BlocStateData.init(),
    this.categoryState = const BlocStateData.init(),
    this.urgentState = const BlocStateData.init(),
    this.discountState = const BlocStateData.init(),
    this.competitionState=const BlocStateData.init(),
  });

  copWith({
    BlocStateData<AdModel>? adState,
    BlocStateData<CategoryModel>? categoryState,
    BlocStateData<UrgentDiscountModel>? urgentState,
    BlocStateData<UrgentDiscountModel>? discountState,
    BlocStateData<CompetitionModel>? competitionState
  }) => HomePageState(
    adState: adState ?? this.adState,
    categoryState: categoryState ?? this.categoryState,
    urgentState: urgentState ?? this.urgentState,
    discountState: discountState ?? this.discountState,
    competitionState: competitionState ?? this.competitionState
  );
}
