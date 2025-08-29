import 'dart:convert';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class StyledMapScreen extends StatefulWidget {
  const StyledMapScreen({Key? key}) : super(key: key);

  @override
  State<StyledMapScreen> createState() => _StyledMapScreenState();
}

class _StyledMapScreenState extends State<StyledMapScreen> {
  GoogleMapController? _mapController;
  String? _mapStyle;

  final LatLng _start = LatLng(51.5075, -0.1277); // London area
  final LatLng _end = LatLng(51.5112, -0.1526);   // Nearby

  final Set<Polyline> _polylines = {};
  final Set<Marker> _markers = {};

  @override
  void initState() {
    super.initState();
    _loadMapStyle();
    _createCurvedPolyline();
  }

  Future<void> _loadMapStyle() async {
    _mapStyle = await rootBundle.loadString('assets/map_style_dark.json');
  }

  void _createCurvedPolyline() {
    final List<LatLng> arc = generateSmoothArc(_start, _end, segments: 120, arcHeight: 0.03);

    _polylines.add(Polyline(
      polylineId: const PolylineId("curve"),
      points: arc,
      width: 4,
      color: Colors.white.withOpacity(0.4),
    ));

    _markers.addAll([
      Marker(
        markerId: const MarkerId("start"),
        position: _start,
        icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueAzure),
        infoWindow: const InfoWindow(title: "Seymour Place 15", snippet: "Saxon S"),
      ),
      Marker(
        markerId: const MarkerId("end"),
        position: _end,
        icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueOrange),
        infoWindow: const InfoWindow(title: "123a Cholmley Gdns", snippet: "London"),
      ),
    ]);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          GoogleMap(
            initialCameraPosition: CameraPosition(
              target: LatLng(51.508, -0.13),
              zoom: 13,
            ),
            onMapCreated: (controller) {
              _mapController = controller;
              if (_mapStyle != null) {
                controller.setMapStyle(_mapStyle);
              }
            },
            polylines: _polylines,
            markers: _markers,
            zoomControlsEnabled: false,
            myLocationButtonEnabled: false,
          ),
          Positioned(
            top: 40,
            left: 10,
            child: IconButton(
              icon: const Icon(Icons.arrow_back, color: Colors.white),
              onPressed: () => Navigator.of(context).pop(),
            ),
          ),
        ],
      ),
    );
  }
}

/// Same function as above
List<LatLng> generateSmoothArc(LatLng start, LatLng end,
    {int segments = 100, double arcHeight = 0.2}) {
  final List<LatLng> curvePoints = [];

  final double lat1 = start.latitude;
  final double lng1 = start.longitude;
  final double lat2 = end.latitude;
  final double lng2 = end.longitude;

  for (int i = 0; i <= segments; i++) {
    double t = i / segments;

    double lat = (1 - t) * lat1 + t * lat2;
    double lng = (1 - t) * lng1 + t * lng2;

    double height = arcHeight * sin(pi * t); // arch shape
    lat += height;

    curvePoints.add(LatLng(lat, lng));
  }

  return curvePoints;
}
