import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'model/stores.dart';

class StoreMapPage extends StatelessWidget {
  final Store store;
  const StoreMapPage({super.key, required this.store});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Location')),
      body: FlutterMap(
        options: MapOptions(center: LatLng(store.latitude, store.longitude), zoom: 15.0),
        children: [
          TileLayer(
            urlTemplate: "https://tile.openstreetmap.org/{z}/{x}/{y}.png",
            userAgentPackageName: 'com.example.app',
          ),
          MarkerLayer(//////////base (map)
            markers: [
              Marker(///////////anything above map
                point: LatLng(store.latitude, store.longitude),
                width: 40,
                height: 40,
                child: const Icon(Icons.location_pin, size: 40, color:Color(
                    0xffb91200)),
              ),
            ],
          ),
        ],
      ),
    );
  }
}