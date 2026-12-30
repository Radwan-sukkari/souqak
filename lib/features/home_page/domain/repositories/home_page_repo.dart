import 'package:ur_comfort_app/features/home_page/data/models/category_model.dart';
import 'package:ur_comfort_app/features/home_page/data/models/compettions_model.dart';
import 'package:ur_comfort_app/features/home_page/data/models/urgent_discount_model.dart';

import '../../../../core/const/data_response.dart';
import '../../data/models/ad_model.dart';

abstract class HomeRepo {
  DataResponse<AdModel> ad();

  DataResponse<CategoryModel> category();

  DataResponse<UrgentDiscountModel> urgentDiscount(int isUrgent,String type);

DataResponse<CompetitionModel>competition();
}
