part of 'select_category_bloc.dart';

@immutable

class SelectCategoryState {
  final int index;
  final String selectedIdName;

  const SelectCategoryState({
    required this.index,
    required this.selectedIdName,
  });

  factory SelectCategoryState.initial() {
    return const SelectCategoryState(index: 0, selectedIdName: "estate");
  }

  SelectCategoryState copyWith({int? index, String? selectedIdName}) {
    return SelectCategoryState(
      index: index ?? this.index,
      selectedIdName: selectedIdName ?? this.selectedIdName,
    );
  }
}
