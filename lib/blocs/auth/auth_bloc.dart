import 'package:flutter_bloc/flutter_bloc.dart';
import '../../repositories/auth_repository.dart';

import 'auth_event.dart';
import 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {

  final AuthRepository repository;

  AuthBloc(this.repository) : super(AuthInitial()) {

    on<LoginEvent>((event, emit) async {

      emit(AuthLoading());

      try {

        final userId =
        await repository.login(event.email, event.password);

        emit(AuthSuccess(userId));

      } catch (e) {

        emit(AuthFailure(e.toString()));
      }
    });

    on<SignupEvent>((event, emit) async {

      emit(AuthLoading());

      try {

        await repository.signup(event.email, event.password);

        emit(AuthInitial());

      } catch (e) {

        emit(AuthFailure(e.toString()));
      }
    });

    on<LogoutEvent>((event, emit) {

      emit(AuthInitial());
    });
  }
}