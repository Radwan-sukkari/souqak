part of 'detail_bloc.dart';

abstract class DetailEvent {}
class GetDetailEvent extends DetailEvent {
  final String slug;

  GetDetailEvent({required this.slug});
}
class TeacherAndImageClassEvent extends DetailEvent{
  final int classId;

  TeacherAndImageClassEvent({required this.classId});
}
class ContactUsEvent extends DetailEvent{

}
