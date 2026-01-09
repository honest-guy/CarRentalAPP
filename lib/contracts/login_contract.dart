
abstract class LoginView {
  void showPhoneError(String message);
  void navigateToHome();
}

abstract class LoginPresenter {
  void onProceedClicked(String phone);
}
