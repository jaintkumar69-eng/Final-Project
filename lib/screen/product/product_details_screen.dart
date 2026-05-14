import 'package:firebase_project/screen/cart/cart_data.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';

import '../../model/Product_Model.dart';

class ProductDetailsScreen extends StatelessWidget {
  final ProductModel product;

  const ProductDetailsScreen({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue.shade50,
      appBar: AppBar(backgroundColor: Colors.blue),

      body: SingleChildScrollView(
        child: Column(
          children: [
            Image.asset(
              product.image,
              height: 300,
              width: double.infinity,
              fit: BoxFit.cover,
            ),

            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product.name,
                    style: GoogleFonts.poppins(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 10),

                  Text(
                    "Rs ${product.price}",
                    style: GoogleFonts.poppins(
                      fontSize: 24,
                      color: Colors.blue,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 20),

                  Text(
                    product.description,
                    style: GoogleFonts.poppins(fontSize: 16),
                  ),

                  const SizedBox(height: 30),

                  Lottie.network(
                    'https://assets1.lottiefiles.com/packages/lf20_jbrw3hcz.json',
                    height: 180,
                  ),

                  const SizedBox(height: 20),

                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue,
                        padding: const EdgeInsets.symmetric(vertical: 15),
                      ),
                      onPressed: () {
                        CartData.addToCart(product); // ✅ USE NEW METHOD

                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Added To Cart')),
                        );
                      },

                      child: Text(
                        'Add To Cart',
                        style: GoogleFonts.poppins(color: Colors.white),
                      ),
                    ),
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
