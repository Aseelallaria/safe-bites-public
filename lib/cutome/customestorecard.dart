import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../model/stores.dart';

class StoreCard extends StatelessWidget {
  final Store store;
  final VoidCallback onMapPressed;
  const StoreCard({super.key, required this.store, required this.onMapPressed});
  void _launchURL() async {
    final Uri url = Uri.parse(store.link);
    if (await canLaunchUrl(url)) {
      await launchUrl(url, mode: LaunchMode.externalApplication);
    }
  }
  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      margin: const EdgeInsets.all(16),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Image.network(store.logo_url, height: 50),
            const SizedBox(height: 10),
            Text(store.name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
            const SizedBox(height: 6),
            /*InkWell(
              onTap: _launchURL,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.open_in_new, size: 16),
                  const SizedBox(width: 4),
                  Text(store.link, style: const TextStyle(color: Colors.blue)),
                ],
              ),
            ),*/
            const Divider(height: 20),
            Row(
              children: [
                const Icon(Icons.location_on, size: 16),
                const SizedBox(width: 4),
                Expanded(child: Text(store.location_text, softWrap: true)),
              ],
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: onMapPressed,
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xFFFFC6CA),
              ),
              child: const Text("View on Map"),
            ),

          ],
        ),
      ),
    );
  }
}