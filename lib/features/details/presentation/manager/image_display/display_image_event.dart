part of 'display_image_bloc.dart';

abstract class DisplayImageEvent {}

class ShowImageEvent extends DisplayImageEvent {
  final int index;
  final String url;

  ShowImageEvent({required this.index, required this.url});
}
