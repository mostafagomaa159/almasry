import 'package:flutter_bloc/flutter_bloc.dart';
import 'sign_up_state.dart';

class SignUpCubit extends Cubit<SignUpState> {
  SignUpCubit() : super(SignUpInitial());

  bool isPasswordVisible = false;

  void togglePassword() {
    isPasswordVisible = !isPasswordVisible;
    emit(PasswordVisibilityChanged());
  }

  void signUp() {
    emit(SignUpLoading());

    Future.delayed(const Duration(seconds: 2), () {
      emit(SignUpSuccess());
    });
  }
}
