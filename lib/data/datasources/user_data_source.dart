import 'package:flutter_clean_arc_workout/domain/entity/user_enitity.dart';

abstract class UserDataSource {
  Future<UserEntity> getUser();
}