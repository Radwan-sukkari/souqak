import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:ur_comfort_app/core/api/dio_consumer.dart';
import 'package:ur_comfort_app/features/details/data/models/contact_us_model.dart';
import 'package:ur_comfort_app/features/details/data/models/detail_model.dart';
import 'package:ur_comfort_app/features/details/data/models/teachers_and_images_class_model.dart';

import '../../../../core/api/end_points.dart';
import '../../../../core/errors/exceptions.dart';
@injectable
class DetailDataSource extends DioConsumer{
  DetailDataSource({required super.dio});

  Future<DetailModel> detail(String slug) async {
    Response detail = await get("${EndPoints.detail}/$slug");


    if (detail.statusCode == 200) {
      return DetailModel.fromJson(detail.data);
    } else {
      throw ServerException();
    }
  }

  Future<TeachersAndImagesClassModel> teachersAndImageClass(int classId) async {
    Response teachersAndImageClass = await get("${EndPoints.teacherAndImageClass}/$classId");


    if (teachersAndImageClass.statusCode == 200) {
      return TeachersAndImagesClassModel.fromJson(teachersAndImageClass.data);
    } else {
      throw ServerException();
    }
  }

  Future<ContactUsModel> contact() async {
    Response detail = await get(EndPoints.contactUs);


    if (detail.statusCode == 200) {
      return ContactUsModel.fromJson(detail.data);
    } else {
      throw ServerException();
    }
  }
}
