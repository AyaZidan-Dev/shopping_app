import 'package:flutter/material.dart';
import 'package:shopping_app/core/features/product_details/product_details_repo.dart';
import 'package:shopping_app/core/features/home/data_model.dart';

class ProductDetails extends StatefulWidget {
  final int productId;
  const ProductDetails({super.key, required this.productId});

  @override
  State<ProductDetails> createState() => _ProductDetailsState();
}

class _ProductDetailsState extends State<ProductDetails> {
  final repo = ProductDetailsRepo();
  ProductModel? product;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    fetchProduct();
  }

  Future<void> fetchProduct() async {
    try {
      final result = await repo.getProductByID(widget.productId);
      setState(() {
        product = result;
        isLoading = false;
      });
    } catch (e) {
      setState(() => isLoading = false);
      print("Error fetching product details: $e");
    }
  }

  @override
  Widget build(BuildContext context) {

    if (isLoading) {
      return const Scaffold(
        backgroundColor: Color(0xFF121212),
        body: Center(child: CircularProgressIndicator(color: Colors.teal)),
      );
    }


    final images = product?.images ?? [];

    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        title: Text(product?.title ?? "Details"),
        backgroundColor: Colors.black,
      ),
      body: product == null
          ? const Center(child: Text("Product not found", style: TextStyle(color: Colors.white)))
          : SingleChildScrollView(
        child: Column(
          children: [

            if (images.isNotEmpty)
              Image.network(
                images[0],
                width: double.infinity,
                height: 300,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) =>
                const SizedBox(height: 200, child: Icon(Icons.broken_image, size: 50)),
              ),

            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product!.title ?? "",
                    style: const TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    "\$${product!.price}",
                    style: const TextStyle(color: Colors.tealAccent, fontSize: 20),
                  ),
                  const SizedBox(height: 20),
                  Text(
                    product!.description ?? "No description available.",
                    style: const TextStyle(color: Colors.grey, fontSize: 16),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}