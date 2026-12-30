import 'package:bloc/bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:meta/meta.dart';
import 'package:ur_comfort_app/features/filters/presentation/manager/filters/filters_bloc.dart';

part 'select_category_event.dart';
part 'select_category_state.dart';
@injectable
class SelectCategoryBloc extends Bloc<SelectCategoryEvent, SelectCategoryState> {
  SelectCategoryBloc() : super(SelectCategoryState.initial()) {
    on<FilterHomeEvent>((event, emit) {
      emit(SelectCategoryState(
        index: event.index,
        selectedIdName: event.idName,
      ));
    });
  }
}
