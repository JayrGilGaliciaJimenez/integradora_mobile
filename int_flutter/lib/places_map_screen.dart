import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:integradora_maps/model/Place.dart';

class PlacesMapsScreen extends StatefulWidget {
  final Place? place;
  final List<Place>? allPlaces;

  const PlacesMapsScreen({super.key, this.place, this.allPlaces});

  @override
  State<StatefulWidget> createState() => _PlacesMapScreenState();
}

class _PlacesMapScreenState extends State<PlacesMapsScreen> {
  final Set<Marker> _markers = {};
  late CameraPosition _initialPosition;

  @override
  void initState() {
    super.initState();
    _setupMap();
  }

  void _setupMap() {
    if (widget.place != null) {
      final p = widget.place!;
      _initialPosition = CameraPosition(target: LatLng(p.lat, p.lng), zoom: 16);
      _markers.add(
        Marker(
          markerId: MarkerId(p.id),
          position: LatLng(p.lat, p.lng),
          infoWindow: InfoWindow(title: p.name, snippet: p.description),
        ),
      );
    } else if (widget.allPlaces != null && widget.allPlaces!.isNotEmpty) {
      final first = widget.allPlaces![0];
      _initialPosition = CameraPosition(target: LatLng(first.lat, first.lng), zoom: 12);
      for (var p in widget.allPlaces!) {
        _markers.add(
          Marker(
            markerId: MarkerId(p.id),
            position: LatLng(p.lat, p.lng),
            infoWindow: InfoWindow(title: p.name, snippet: p.description),
          ),
        );
      } 
    } else {
      _initialPosition = CameraPosition(target: LatLng(0, 0), zoom: 2);
    }
  } 

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("mapa")),
      body: GoogleMap(
        initialCameraPosition: _initialPosition,
        markers: _markers,
        myLocationEnabled: true
        ),
    );
  }
}
