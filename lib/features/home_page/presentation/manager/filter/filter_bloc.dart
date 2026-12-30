import 'package:bloc/bloc.dart';

part 'filter_event.dart';
part 'filter_state.dart';

class HomeFilterBloc extends Bloc<HomeFilterEvent, HomeFilterState> {
  HomeFilterBloc() : super(HomeFilterState(index: 0)) {
    on<FilterHomeEvent>((event, emit) {
      emit(HomeFilterState(index: event.index,));
    });
  }
}
