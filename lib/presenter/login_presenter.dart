import 'package:car_rental_app/contracts/login_contract.dart';


class LoginPresenter {
  final LoginView view;

  LoginPresenter(this.view);

  void onProceedClicked(String phone) {
    if (phone.isEmpty) {
      view.showPhoneError("Phone number is required");
      return;
    }

    if (phone.length != 10) {
      view.showPhoneError("Enter a valid 10-digit phone number");
      return;
    }

    // OTP logic later (API/Firebase)
    view.navigateToHome();
  }
}

