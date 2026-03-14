import 'package:flutter/material.dart';
import 'package:panara_dialogs/panara_dialogs.dart';
import 'package:copy8/services/openfoodservice.dart';

class ProductCheckScreen extends StatefulWidget {
  @override
  _ProductCheckScreenState createState() => _ProductCheckScreenState();
}

class _ProductCheckScreenState extends State<ProductCheckScreen> {
  final _controller = TextEditingController();
  bool _isLoading = false;

  void _searchProduct() async {
    final query = _controller.text.trim();

    if (query.isEmpty) {
      PanaraInfoDialog.show(
        context,
        title: "Empty Search",
        message: "Please enter a product name first.",
        buttonText: "OK",
        onTapDismiss: () => Navigator.pop(context),
        panaraDialogType: PanaraDialogType.warning,
      );
      return;
    }

    setState(() => _isLoading = true);

    final service = OpenFoodService();
    final result = await service.isProductWheatFree(query);

    setState(() => _isLoading = false);

    if (result == true) {
      PanaraInfoDialog.show(
        context,
        title: "Result",
        message: "this product is gluten-free and safe ✅",
        buttonText: "ok",
        onTapDismiss: () => Navigator.pop(context),
        panaraDialogType: PanaraDialogType.success,
      );
    } else if (result == false) {
      PanaraInfoDialog.show(
        context,
        title: "Result",
        message: "This product contains gluten or is not safe ❌",
        buttonText: "ok",
        onTapDismiss: () => Navigator.pop(context),
        panaraDialogType: PanaraDialogType.error,
      );
    } else {
      PanaraInfoDialog.show(
        context,
        title: "No data",
        message: "no information found for this product 🤔",
        buttonText: "ok",
        onTapDismiss: () => Navigator.pop(context),
        panaraDialogType: PanaraDialogType.warning,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Product Search')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _controller,
              decoration: InputDecoration(
                labelText: 'Enter product name',
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 16),
            ElevatedButton(
              onPressed: _isLoading ? null : _searchProduct,
              child: Icon(Icons.search, size: 30),
            ),
            SizedBox(height: 20),
            if (_isLoading) CircularProgressIndicator(),
          ],
        ),
      ),
    );
  }
}
