import 'package:latlong2/latlong.dart';
import 'dart:math';

List<LatLng> createCurvedPolyline(LatLng p1, LatLng p2, {double curvature = 0.2}) {
  final double lat1 = p1.latitude;
  final double lng1 = p1.longitude;
  final double lat2 = p2.latitude;
  final double lng2 = p2.longitude;

  final double deltaLat = lat2 - lat1;
  final double deltaLng = lng2 - lng1;

  final double midLat = (lat1 + lat2) / 2;
  final double midLng = (lng1 + lng2) / 2;

  final double curveLat = midLat + curvature * deltaLng;
  final double curveLng = midLng - curvature * deltaLat;

  return [
    p1,
    LatLng(curveLat, curveLng),
    p2,
  ];
}
