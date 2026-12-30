import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/services.dart';
import 'package:injectable/injectable.dart';
import 'package:ur_comfort_app/features/home_page/data/models/category_model.dart';
import 'package:ur_comfort_app/features/home_page/data/models/compettions_model.dart';
import 'package:ur_comfort_app/features/home_page/data/models/urgent_discount_model.dart';
import '../../../../core/api/dio_consumer.dart';
import '../../../../core/api/end_points.dart';
import '../../../../core/errors/exceptions.dart';
import '../../../../generated/assets.dart';
import '../models/ad_model.dart';

@injectable
class HomeDataSource extends DioConsumer {
  HomeDataSource({required super.dio});

  Future<AdModel> ad() async {
    Response homePage = await get(EndPoints.ad);

    if (homePage.statusCode == 200) {
      return AdModel.fromJson(homePage.data);
    } else {
      throw ServerException();
    }
  }

  Future<CategoryModel> category() async {
    final String response = await rootBundle.loadString(Assets.jsonCategory);
    final data = json.decode(response);
    final model = CategoryModel.fromJson(data);
    return model;
  }

  Future<UrgentDiscountModel>urgentDiscount(int isUrgent, String type) async {
    Response homePage = await get(
      EndPoints.urgentDiscount,
      queryParams: {
        if (isUrgent == 1) "isUrgent": 1 else "discount": 1,
        if (type.isNotEmpty) "type": type,
      },
    );
    if (homePage.statusCode == 200) {
      return UrgentDiscountModel.fromJson(homePage.data);
    } else {
      throw ServerException();
    }
  }

  Future<CompetitionModel> competition() async {
    Response homePage = await get(EndPoints.competition);

    if (homePage.statusCode == 200) {
      return CompetitionModel.fromJson(homePage.data);
    } else {
      throw ServerException();
    }
  }

  Future<void> sendFcmToken(String token) async {
    Response response = await post(EndPoints.fcmToken, data: {
      "token": token,
    });

    if (response.statusCode != 204) {
      throw ServerException();
    }
  }

}
