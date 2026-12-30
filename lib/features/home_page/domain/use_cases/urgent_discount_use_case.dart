import 'package:injectable/injectable.dart';
import 'package:ur_comfort_app/features/home_page/domain/repositories/home_page_repo.dart';

import '../../../../core/const/data_response.dart';
import '../../data/models/urgent_discount_model.dart';
@lazySingleton
class UrgentDiscountUseCase {
  final HomeRepo homeRepo;

  UrgentDiscountUseCase({required this.homeRepo});

  DataResponse<UrgentDiscountModel> call(int isUrgent,String type) =>
      homeRepo.urgentDiscount(isUrgent,type);
}
