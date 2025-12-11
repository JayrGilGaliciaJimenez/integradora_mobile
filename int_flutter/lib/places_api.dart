import 'package:dio/dio.dart';
import 'package:integradora_maps/model/Place.dart';

class PlacesApi {
  final Dio _dio = Dio(BaseOptions(baseUrl: "http://10.0.2.2:3000"));

  Future<List<Place>> getPlaces() async {
    try {
      final response = await _dio.get("/places");
      final data = response.data as List;
      return data.map((json) => Place.fromJson(json)).toList();
    } catch (e) {
      print("Error obteniendo lugares: $e");
      return [];
    }
  }

  Future<void> createPlace(String name, String description, double lat, double lng) async {
    await _dio.post("/places", 
    data: {
      "name": name,
      "description": description,
      "lat": lat,
      "lng": lng,
    });
  }
}