abstract class RegisterStates {}

class RegisterInitialState extends RegisterStates {}

class RegisterLodingState extends RegisterStates {}

class RegisterSuccessState extends RegisterStates {}

class RegisterErrorState extends RegisterStates {
  final String error;

  RegisterErrorState(this.error);
}

class RegisterChangePasswordVisibiltyState extends RegisterStates {}

class CreateUserSuccessState extends RegisterStates {
  final String uId;

  CreateUserSuccessState(this.uId);
}

class CreateUserErrorState extends RegisterStates {
  final String error;

  CreateUserErrorState(this.error);
}
