import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_clean_arc_workout/domain/entity/user_enitity.dart';

import '../../../domain/usecases/get_user.dart';
part 'user_event.dart';
part 'user_state.dart';

class UserBloc extends Bloc<UserEvent, UserState>{
  final GetUser getUser;

  UserBloc(this.getUser) : super(UserInitial()){
    on<LoadUserEvent>((event, emit)async{
      emit(UserLoading());
      final user = await getUser.getUser();
      emit(UserLoaded(user));
    });
  }
}