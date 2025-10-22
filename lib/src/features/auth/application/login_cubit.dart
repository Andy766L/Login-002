// In lib/src/features/auth/application/login_cubit.dart

import 'package:flutter_bloc/flutter_bloc.dart';
import 'login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  LoginCubit() : super(const LoginState());

  void toggleRememberMe(bool newValue) {
    // Emite un nuevo estado con el valor actualizado de 'isRememberMeChecked'
    emit(state.copyWith(isRememberMeChecked: newValue));
  }
}