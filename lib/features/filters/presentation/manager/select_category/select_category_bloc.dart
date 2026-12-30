import 'package:bloc/bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:flutter/foundation.dart';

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
