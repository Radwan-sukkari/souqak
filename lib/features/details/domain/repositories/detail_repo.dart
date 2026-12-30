 import 'package:ur_comfort_app/core/const/data_response.dart';
import 'package:ur_comfort_app/features/details/data/models/contact_us_model.dart';
import 'package:ur_comfort_app/features/details/data/models/detail_model.dart';
import 'package:ur_comfort_app/features/details/data/models/teachers_and_images_class_model.dart';

abstract class DetailRepo{
  DataResponse<DetailModel>detail(String slug);
  DataResponse<TeachersAndImagesClassModel>teacherAndImageClass(int classId);
  DataResponse<ContactUsModel>contact();
}