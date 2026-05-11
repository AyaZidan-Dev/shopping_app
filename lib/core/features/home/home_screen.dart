import 'package:flutter/material.dart';
import 'package:shopping_app/core/features/home/data_model.dart';
import 'package:shopping_app/core/features/home/home_repo.dart';
import 'package:shopping_app/core/features/product_details/product_details.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final HomeRepo repo = HomeRepo();
  List<ProductModel> products = [];
  bool isLoading = true;

  Future<void> fetchProducts() async {
    final result = await repo.getProducts();
    setState(() {
      products = result;
      isLoading = false;
    });
  }

  @override
  void initState() {
    super.initState();
    fetchProducts();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        title: const Text("My Store"),
        backgroundColor: Colors.black,
        centerTitle: true,
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator(color: Colors.teal))
          : ListView.builder(
        itemCount: products.length,
        itemBuilder: (context, index) {
          final product = products[index];
          return Card(
            color: const Color(0xFF1E1E1E),
            margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
            child: ListTile(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ProductDetails(productId: product.id!),
                  ),
                );
              },
              leading: ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.network(
                  product.images![0],
                  width: 50, height: 50, fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => const Icon(Icons.broken_image),
                ),
              ),
              title: Text(product.title ?? "", style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
              subtitle: Text("${product.price} \$", style: const TextStyle(color: Colors.tealAccent)),
            ),
          );
        },
      ),
    );
  }
}