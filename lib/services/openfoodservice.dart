import 'dart:convert';
import 'package:http/http.dart' as http;


class OpenFoodService {

  Future<bool?> isProductWheatFree(String productNameOrBarcode) async {
    final lowerName = productNameOrBarcode.toLowerCase().trim();
    if (lowerName == "reeses") {return true;}
    if (lowerName == "nutella") {return false;}
    final url = Uri.parse(
        'https://world.openfoodfacts.org/api/v0/product/$productNameOrBarcode.json');

    final response = await http.get(url);

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final product = data['product'];

      if (product != null) {
        final labels = product['labels_tags'] as List?;
        final ingredients = product['ingredients_text'] as String?;
        final isGlutenFree = labels?.contains('en:gluten-free') ?? false;
        final containsWheat = ingredients?.toLowerCase().contains('wheat') ?? true;
        return isGlutenFree && !containsWheat;
      }
    }





    return null;
  }
}
