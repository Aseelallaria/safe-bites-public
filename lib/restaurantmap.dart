import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

import 'model/restaurant.dart';

class RestaurantMapPage extends StatelessWidget {
  final Restaurant restaurant;
  const RestaurantMapPage({required this.restaurant});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('location')),
      body: FlutterMap(
        options: MapOptions(
          center: LatLng(restaurant.latitude, restaurant.longitude),
          zoom: 15.0,
        ),
        children: [
          TileLayer(
            urlTemplate: "https://tile.openstreetmap.org/{z}/{x}/{y}.png",
            userAgentPackageName: 'com.example.app',
          ),
          MarkerLayer(////////////base (map)
            markers: [
              Marker(////////////anything above map
                point: LatLng(restaurant.latitude, restaurant.longitude),
                width: 40,
                height: 40,
                child: Icon(Icons.location_pin, color:Color(0xffb91200), size: 40),
              )
            ],
          ),
        ],
      ),
    );
  }
}
