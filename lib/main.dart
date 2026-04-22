import 'package:flutter/material.dart';
import 'package:flutter_clean_arc_workout/data/repositories/user_repo_impl.dart';
import 'package:flutter_clean_arc_workout/domain/repositories/user_repo.dart';
import 'package:flutter_clean_arc_workout/domain/usecases/get_user.dart';
import 'package:flutter_clean_arc_workout/presentation/screens/user_screen.dart';

import 'core/network/api_service.dart';

void main(){
  ApiService service = ApiService();
  final repository = UserRepoImpl(service);
   GetUser getUser = GetUser(repository);
  runApp(MaterialApp(home: MyApp(getUser: getUser)));
}

class MyApp extends StatelessWidget {
  final GetUser getUser;
  const MyApp({super.key, required this.getUser});

  @override
  Widget build(BuildContext context) {
    return UserScreen(getUser: getUser);
  }
}
