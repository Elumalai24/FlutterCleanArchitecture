import 'package:flutter_clean_arc_workout/domain/entity/user_enitity.dart';
import 'package:flutter_clean_arc_workout/domain/repositories/user_repo.dart';

class GetUser {
  final UserRepository userRepository;
  GetUser(this.userRepository);
  Future<UserEntity> getUser(){
    return userRepository.getUser();
  }
}