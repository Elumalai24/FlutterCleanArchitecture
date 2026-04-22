import 'package:flutter_clean_arc_workout/core/network/api_service.dart';
import 'package:flutter_clean_arc_workout/data/datasources/user_data_source.dart';
import 'package:flutter_clean_arc_workout/data/model/user_model.dart';
import 'package:flutter_clean_arc_workout/domain/entity/user_enitity.dart';

class UserDataSourceImpl implements UserDataSource{
  final ApiService service;
  UserDataSourceImpl(this.service);
  @override
  Future<UserEntity> getUser()async{
    final json = await service.getUser();
    return UserModel.fromJson(json).toEntity();
  }
}