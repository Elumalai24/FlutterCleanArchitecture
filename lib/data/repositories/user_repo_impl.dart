import 'package:flutter_clean_arc_workout/data/model/user_model.dart';
import 'package:flutter_clean_arc_workout/domain/entity/user_enitity.dart';
import 'package:flutter_clean_arc_workout/domain/repositories/user_repo.dart';

import '../../core/network/api_service.dart';

class UserRepoImpl extends UserRepository{
  ApiService apiService;
  UserRepoImpl(this.apiService);
  @override
  Future<UserEntity> getUser()async{
    final json = await apiService.getUser();
    return UserModel.fromJson(json).toEntity();
  }
}