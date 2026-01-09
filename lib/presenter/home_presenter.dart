import 'package:car_rental_app/contracts/HomeView.dart';

class HomePresenterImpl implements HomePresenter {
  final HomeView view;

  HomePresenterImpl(this.view);

  @override
  void onPickupClicked() {
    view.moveCameraToLocation(true);
  }

  @override
  void onDropClicked() {
    view.moveCameraToLocation(false);
  }

}
