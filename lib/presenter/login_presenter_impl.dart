import 'package:car_rental_app/contracts/login_contract.dart';

class LoginPresenterImpl implements LoginPresenter {
  final LoginView view;

  LoginPresenterImpl(this.view);

  @override
  void onProceedClicked(String phone) {
    final isValid = RegExp(r'^\d{10}$').hasMatch(phone);

    if (!isValid) {
      view.showPhoneError("Enter 10 digit mobile number");
      return;
    } else {
      view.navigateToHome();
    }
  }
}

