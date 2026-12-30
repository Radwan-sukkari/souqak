import 'package:injectable/injectable.dart';
import 'package:ur_comfort_app/features/details/domain/repositories/detail_repo.dart';

import '../../../../core/const/data_response.dart';
import '../../data/models/contact_us_model.dart';
@lazySingleton
class ContactUsUseCase {
  final DetailRepo detailRepo;

  ContactUsUseCase({required this.detailRepo});
  DataResponse<ContactUsModel>call()=>detailRepo.contact();


}
