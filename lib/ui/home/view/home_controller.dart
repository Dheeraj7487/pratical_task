import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';

class HomeController extends GetxController {

  List taskData = [
    {
      'taskName' : 'Task 1',
      'taskDescription' : 'Task 1 Description',
      'taskTime' : DateTime(0, 1, 1, 0, 01, 0),
      'prority' : "High"
    },
    {
      'taskName' : 'Task 2',
      'taskDescription' : 'Task 2 Description',
      'taskTime' :DateTime(0, 1, 1, 0, 10, 0),
      'prority' : "Low"
    },
    {
      'taskName' : 'Task 3',
      'taskDescription' : 'Task 3 Description',
      'taskTime' : DateTime(0, 1, 1, 0, 2, 0),
      'prority' : "Medium"
    }
  ];

  RxBool isLocationAhm = false.obs;

  Future<void> checkLocation() async {
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      isLocationAhm.value =false;
      return;
    }

    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        isLocationAhm.value =false;
        return;
      }
    }
    if (permission == LocationPermission.deniedForever) {
      isLocationAhm.value =false;
      return;
    }

    Position position = await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high,
    );

    List<Placemark> placemarks = await placemarkFromCoordinates(
      position.latitude,
      position.longitude,
    );

    String? city = placemarks.first.locality;
    bool isAhmedabad = city?.toLowerCase().contains("ahmedabad") ?? false;
    isLocationAhm.value =isAhmedabad;
  }

  @override
  void onInit() {
    checkLocation();
    super.onInit();
  }
}
