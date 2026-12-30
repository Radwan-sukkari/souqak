part of 'display_image_bloc.dart';

class DisplayImageState {
  final int index;
  final String imageUrl;

  const DisplayImageState({
    required this.index,
    required this.imageUrl,
  });

  factory DisplayImageState.initial() {
    return const DisplayImageState(
      index: 0,
      imageUrl: '',
    );
  }

  DisplayImageState copyWith({
    int? index,
    String? imageUrl,
  }) {
    return DisplayImageState(
      index: index ?? this.index,
      imageUrl: imageUrl ?? this.imageUrl,
    );
  }

  @override
  String toString() =>
      'DisplayImageState(index: $index, imageUrl: $imageUrl)';
}
