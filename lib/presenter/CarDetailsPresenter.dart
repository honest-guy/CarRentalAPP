import '../contracts/car_details_view.dart';
import '../data/CarRepository.dart';
import '../models/car_model.dart';

class CarDetailsPresenter {
  final CarDetailsView view;
  final CarRepository repository;

  CarDetailsPresenter(this.view, this.repository);

  void loadCarDetails(String carId) async {
    view.showLoading();

    final car = await repository.getCarById(carId);

    view.hideLoading();
    view.showCarDetails(car);
  }

  void onBookClicked(CarModel car) {
    if (car.availability != "Available") {
      view.showBookingDisabled();
      return;
    }

    view.showBookingSheet(car);
  }
}
