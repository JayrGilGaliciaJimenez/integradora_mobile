import 'package:flutter/material.dart';
import 'package:integradora_maps/model/Place.dart';
import 'package:integradora_maps/places_api.dart';
import 'package:integradora_maps/places_map_screen.dart';

class PlacesListScreen extends StatefulWidget {
  const PlacesListScreen({super.key});

  @override
  State<StatefulWidget> createState() => _PlacesListScreenState();
}

class _PlacesListScreenState extends State<PlacesListScreen> {
  final PlacesApi _api = PlacesApi();
  late Future<List<Place>> _futurePlaces;

  @override
  void initState() {
    super.initState();
    _loadPlaces();
  }

  void _loadPlaces() {
    setState(() {
      _futurePlaces = _api.getPlaces();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Lista de lugares"),
        actions: [
          IconButton(onPressed: _loadPlaces, icon: Icon(Icons.refresh)),
        ],
      ),
      body: FutureBuilder<List<Place>>(
        future: _futurePlaces,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          }
          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return Center(child: Text("No hay lugares disponibles."));
          }

          final places = snapshot.data!;

          return ListView.builder(
            itemCount: places.length,
            itemBuilder: (context, index) {
              final place = places[index];
              return ListTile(
                title: Text(place.name),
                subtitle: Text(place.name),
                trailing: IconButton(
                  icon: Icon(Icons.map),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => PlacesMapsScreen(place: place),
                      ),
                    );
                  },
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FutureBuilder<List<Place>>(
        future: _futurePlaces,
        builder: (context, snapshot) {
          if (!snapshot.hasData) return SizedBox();
          return FloatingActionButton.extended(
            icon: Icon(Icons.map),
            label: Text("Ver todo"),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => PlacesMapsScreen(allPlaces: snapshot.data!),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
