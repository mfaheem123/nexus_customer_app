// import 'package:flutter/material.dart';
// import 'dart:convert';
// import 'package:flutter/services.dart' show rootBundle;
// import 'package:maplibre_gl/maplibre_gl.dart';
//
// class OsmMapScreen extends StatefulWidget {
//   const OsmMapScreen({super.key});
//
//   @override
//   State<OsmMapScreen> createState() => _OsmMapScreenState();
// }
//
// class _OsmMapScreenState extends State<OsmMapScreen> {
//   String? _mapStyle;
//
//   @override
//   void initState() {
//     super.initState();
//     _loadMapStyle();
//   }
//
//   Future<void> _loadMapStyle() async {
//     final style = await rootBundle.loadString('assets/map_style_dark.json');
//     setState(() {
//       _mapStyle = style;
//     });
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     if (_mapStyle == null) {
//       return const Scaffold(
//         body: Center(child: CircularProgressIndicator()),
//       );
//     }
//
//     return Scaffold(
//       body: MaplibreMap(
//         styleString: _mapStyle!, // fixed null issue
//         initialCameraPosition: const CameraPosition(
//           target: LatLng(24.8607, 67.0011), // Karachi
//           zoom: 13,
//         ),
//         myLocationEnabled: true,
//         myLocationTrackingMode: MyLocationTrackingMode.tracking, // fixed enum
//       ),
//     );
//   }
// }
