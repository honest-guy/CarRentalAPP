abstract class HomeView {
  void moveCameraToLocation(bool isPickup);
  void showLocationError(String message);
}


abstract class HomePresenter {
  void onPickupClicked();
  void onDropClicked();
}
