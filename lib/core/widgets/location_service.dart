import 'package:flutter/material.dart';
import 'package:location/location.dart';

class LocationService {
  Location location = new Location();

  Future<LocationData?> getLocationOnce() async {
    bool _serviceEnabled;
    PermissionStatus _permissionGranted;
    LocationData? _locationData;

    // Check if location services are enabled
    _serviceEnabled = await location.serviceEnabled();
    if (!_serviceEnabled) {
      _serviceEnabled = await location.requestService();
      if (!_serviceEnabled) {
        // Service not enabled, return null or handle it accordingly
        return null;
      }
    }

    // Check for location permissions
    _permissionGranted = await location.hasPermission();
    if (_permissionGranted == PermissionStatus.denied) {
      _permissionGranted = await location.requestPermission();
      if (_permissionGranted != PermissionStatus.granted) {
        // Permission denied, return null or handle it accordingly
        return null;
      }
    }

    // Get the location data once
    _locationData = await location.getLocation();
    return _locationData;
  }
}
