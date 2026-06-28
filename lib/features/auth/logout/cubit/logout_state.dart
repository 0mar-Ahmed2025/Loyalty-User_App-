abstract class LogoutStates {}

class LogoutInitialState extends LogoutStates {}

class LogoutSuccessState extends LogoutStates {
  String message;
  LogoutSuccessState({required this.message});
}

class LogoutErrorState extends LogoutStates {
  String error;
  LogoutErrorState({required this.error});
}
