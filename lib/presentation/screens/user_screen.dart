import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_clean_arc_workout/presentation/bloc/user_bloc/user_bloc.dart';

import '../../domain/usecases/get_user.dart';

class UserScreen extends StatelessWidget {
  final GetUser getUser;

  const UserScreen({super.key, required this.getUser});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
      UserBloc(getUser)
        ..add(LoadUserEvent()),
      child: Scaffold(appBar: AppBar(),
        body: BlocBuilder<UserBloc, UserState>(
          builder: (context, state) {

            if(state is UserLoaded){
              final user = state.user;
              return Center(child: Text(user.name));
            }

            return Center(child: CircularProgressIndicator(),);

          },
        ),
      ),
    );
  }
}
