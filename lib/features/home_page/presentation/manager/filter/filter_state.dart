part of 'filter_bloc.dart';

class HomeFilterState {
  final int index;

  const HomeFilterState({required this.index, });

  factory HomeFilterState.initial() {
    return const HomeFilterState(index: 0,);
  }

  HomeFilterState copyWith({int? index, String? imageUrl}) {
    return HomeFilterState(
      index: index ?? this.index,
    );
  }

  @override
  String toString() => 'DisplayImageState(index: $index,)';
}
