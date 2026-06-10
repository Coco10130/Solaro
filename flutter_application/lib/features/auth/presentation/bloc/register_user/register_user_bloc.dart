import 'package:bloc/bloc.dart';

import '../../../domain/entity/register_user_entity.dart';
import '../../../domain/usecases/register_use_case.dart';
import 'register_user_event.dart';
import 'register_user_state.dart';

class RegisterUserBloc extends Bloc<RegisterUserEvent, RegisterUserState> {
  final RegisterUseCase registerUseCase;

  RegisterUserBloc({required this.registerUseCase})
    : super(const RegisterUserState(status: RegisterUserStateStatus.initial)) {
    on<RegisterUser>(_onRegisterUser);

    on<RegisterUserTermsChanged>((event, emit) {
      emit(state.copyWith(isTermsAccepted: event.isAccepted));
    });

    on<RegisterUserFullNameChanged>((event, emit) {
      String? fullNameError;

      if (event.fullName.trim().isEmpty) {
        fullNameError = 'Full name is required';
      }

      emit(
        state.copyWith(
          status: RegisterUserStateStatus.initial,
          fullName: event.fullName,
          fullNameError: fullNameError,
        ),
      );
    });

    on<RegisterUserEmailChanged>((event, emit) {
      String? emailError;

      if (event.email.trim().isEmpty) {
        emailError = 'Email is required';
      } else {
        final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');

        if (!emailRegex.hasMatch(event.email)) {
          emailError = 'Invalid email address';
        }
      }

      emit(
        state.copyWith(
          status: RegisterUserStateStatus.initial,
          email: event.email,
          emailError: emailError,
        ),
      );
    });

    on<RegisterUserPasswordChanged>((event, emit) {
      String? passwordError;

      if (event.password.isEmpty) {
        passwordError = 'Password is required';
      } else if (event.password.length < 8) {
        passwordError = 'Password must be at least 8 characters';
      }

      emit(
        state.copyWith(
          status: RegisterUserStateStatus.initial,
          password: event.password,
          passwordError: passwordError,
        ),
      );
    });

    on<RegisterUserConfirmPasswordChanged>((event, emit) {
      String? confirmPasswordError;

      if (event.confirmPassword.isEmpty) {
        confirmPasswordError = 'Confirm password is required';
      } else if (event.confirmPassword != state.password) {
        confirmPasswordError = 'Passwords do not match';
      }

      emit(
        state.copyWith(
          status: RegisterUserStateStatus.initial,
          confirmPassword: event.confirmPassword,
          confirmPasswordError: confirmPasswordError,
        ),
      );
    });
  }

  Future<void> _onRegisterUser(
    RegisterUser event,
    Emitter<RegisterUserState> emit,
  ) async {
    // Final safety check
    if (state.fullNameError != null ||
        state.emailError != null ||
        state.passwordError != null ||
        state.confirmPasswordError != null) {
      return;
    }

    // Empty fields safety
    if (state.fullName == null ||
        state.email == null ||
        state.password == null ||
        state.confirmPassword == null) {
      return;
    }

    if (!state.isTermsAccepted) return;

    emit(state.copyWith(status: RegisterUserStateStatus.loading));

    try {
      final result = await registerUseCase(
        params: RegisterUserEntity(
          fullName: state.fullName!,
          email: state.email!,
          password: state.password!,
          confirmPassword: state.confirmPassword!,
        ),
      );

      result.fold(
        (failure) {
          emit(
            state.copyWith(
              status: RegisterUserStateStatus.failure,
              errorMessage: failure.toString(),
            ),
          );
        },
        (_) {
          emit(state.copyWith(status: RegisterUserStateStatus.success));
        },
      );
    } catch (error) {
      emit(
        state.copyWith(
          status: RegisterUserStateStatus.failure,
          errorMessage: error.toString(),
        ),
      );
    }
  }
}
