import 'package:firebase_project/model/Product_Model.dart';
import 'package:firebase_project/screen/cart/cart_data.dart';
import 'package:firebase_project/screen/cart/check_out.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  double getTotal(List<CartItem> items) {
    double total = 0;
    for (var item in items) {
      total += item.product.price * item.quantity;
    }
    return total;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue.shade50,

      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Text('My Cart', style: GoogleFonts.poppins()),
      ),

      body: ValueListenableBuilder(
        valueListenable: CartData.cartItems,
        builder: (context, List<CartItem> items, _) {
          if (items.isEmpty) {
            return const Center(child: Text("Cart is Empty"));
          }

          return Column(
            children: [
              Expanded(
                child: ListView.builder(
                  itemCount: items.length,
                  itemBuilder: (context, index) {
                    final cartItem = items[index];

                    return Card(
                      margin: const EdgeInsets.all(10),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: ListTile(
                        leading: CircleAvatar(
                          backgroundImage: AssetImage(cartItem.product.image),
                        ),

                        title: Text(cartItem.product.name),

                        subtitle: Text(
                          "Rs ${cartItem.product.price} x ${cartItem.quantity}",
                        ),

                        // 🔥 QUANTITY CONTROLS
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                              icon: const Icon(Icons.remove),
                              onPressed: () {
                                final updated = List<CartItem>.from(items);

                                if (updated[index].quantity > 1) {
                                  updated[index].quantity--;
                                } else {
                                  updated.removeAt(index);
                                }

                                CartData.cartItems.value = updated;
                              },
                            ),

                            Text(cartItem.quantity.toString()),

                            IconButton(
                              icon: const Icon(Icons.add),
                              onPressed: () {
                                final updated = List<CartItem>.from(items);

                                updated[index].quantity++;

                                CartData.cartItems.value = updated;
                              },
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),

              // 💰 TOTAL
              Container(
                padding: const EdgeInsets.all(20),
                width: double.infinity,
                color: Colors.white,
                child: Text(
                  "Total: Rs ${getTotal(items)}",
                  style: GoogleFonts.poppins(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              // 🔥 CHECKOUT BUTTON
              Container(
                padding: const EdgeInsets.all(20),
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    padding: const EdgeInsets.symmetric(vertical: 15),
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => CheckoutScreen()),
                    );
                  },
                  child: Text(
                    "Checkout",
                    style: GoogleFonts.poppins(color: Colors.white),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
