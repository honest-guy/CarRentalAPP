import '../../models/car_model.dart';

abstract class CarDetailsView {
  void showLoading();
  void hideLoading();
  void showCarDetails(CarModel car);
  void showBookingDisabled();


void showBookingSheet(CarModel car);
}