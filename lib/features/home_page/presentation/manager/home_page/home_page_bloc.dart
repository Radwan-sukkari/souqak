import 'package:bloc/bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:ur_comfort_app/features/home_page/data/models/category_model.dart';
import 'package:ur_comfort_app/features/home_page/data/models/compettions_model.dart';
import 'package:ur_comfort_app/features/home_page/data/models/urgent_discount_model.dart';
import 'package:ur_comfort_app/features/home_page/domain/use_cases/ad_use_case.dart';
import 'package:ur_comfort_app/features/home_page/domain/use_cases/category_use_case.dart';
import 'package:ur_comfort_app/features/home_page/domain/use_cases/competition_use_case.dart';
import 'package:ur_comfort_app/features/home_page/domain/use_cases/urgent_discount_use_case.dart';

import '../../../../../core/bloc/app_state_bloc.dart';
import '../../../data/models/ad_model.dart';

part 'home_page_event.dart';

part 'home_page_state.dart';

@injectable
class HomePageBloc extends Bloc<HomePageEvent, HomePageState> {
  final AdUseCase adUseCase;
  final CategoryUseCase categoryUseCase;
  final UrgentDiscountUseCase urgentDiscountUseCase;
  final CompetitionsUseCase competitionsUseCase;

  HomePageBloc(this.adUseCase, this.categoryUseCase, this.urgentDiscountUseCase, this.competitionsUseCase)
    : super(const HomePageState()) {
    on<AdEvent>(adEvent);
    on<CategoryEvent>(categoryEvent);
    on<UrgentEvent>(urgentEvent);
    on<DiscountEvent>(discountEvent);
    on<CompetitionEvent>(competitionEvent);
  }

  Future<void> adEvent(AdEvent event, Emitter<HomePageState> emit) async {
    emit(state.copWith(adState: const BlocStateData.loading()));
    final ad = await adUseCase();
    ad.fold(
      (l) {
        emit(state.copWith(adState: const BlocStateData.failed()));
      },
      (r) {
        emit(state.copWith(adState: BlocStateData.success(r)));
      },
    );
  }
  Future<void> competitionEvent(CompetitionEvent event, Emitter<HomePageState> emit) async {
    emit(state.copWith(competitionState: const BlocStateData.loading()));
    final competition = await competitionsUseCase();
    competition.fold(
          (l) {
        emit(state.copWith(competitionState: const BlocStateData.failed()));
      },
          (r) {
        emit(state.copWith(competitionState: BlocStateData.success(r)));
      },
    );
  }

  Future<void> categoryEvent(
    CategoryEvent event,
    Emitter<HomePageState> emit,
  ) async {
    emit(state.copWith(categoryState: const BlocStateData.loading()));
    final category = await categoryUseCase();
    category.fold(
      (l) {
        emit(state.copWith(categoryState: const BlocStateData.failed()));
      },
      (r) {
        emit(state.copWith(categoryState: BlocStateData.success(r)));
      },
    );
  }

  Future<void> urgentEvent(
    UrgentEvent event,
    Emitter<HomePageState> emit,
  ) async {
    emit(state.copWith(urgentState: const BlocStateData.loading()));
    final urgent = await urgentDiscountUseCase(1,event.type);
    urgent.fold(
      (l) {
        emit(state.copWith(urgentState: const BlocStateData.failed()));
      },
      (r) {
        emit(state.copWith(urgentState: BlocStateData.success(r)));
      },
    );
  }

  Future<void> discountEvent(
    DiscountEvent event,
    Emitter<HomePageState> emit,
  ) async {
    emit(state.copWith(discountState: const BlocStateData.loading()));
    final discount = await urgentDiscountUseCase(0,event.type);
    discount.fold(
      (l) {
        emit(state.copWith(discountState: const BlocStateData.failed()));
      },
      (r) {
        emit(state.copWith(discountState: BlocStateData.success(r)));
      },
    );
  }
}
