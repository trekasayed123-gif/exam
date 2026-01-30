import 'package:exam/provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';


import 'cart_provider.dart';

class CatalogScreen extends StatelessWidget {
  CatalogScreen({super.key});

  final List<Product> products = [
    Product(
      name: "TV",
      image: "assets/images/televtion.png",
      price: 32899,
      rating: 4.5,
      details:" Samsung 65-Inch Neo QLED 4K Smart TV QA6.."
    ),
    Product(
      name: "Apple",
      image: "assets/images/lab.png",
      price: 51000,
      rating: 4.5,
      details:" Apple 2025 MacBook Air 13-inch Laptop with.."
    ),
    Product(
      name: "Polar Ignite",
      image: "assets/images/smart.png",
      price: 19500,
      rating: 4.5,
      details: "POLAR Ignite 3 GPS Smartwatch iPhone ...."
    ),
    Product(
      name: "Anker",
      image: "assets/images/head phone.png",
      price: 3950,
      rating: 4.5,
      details: "POLAR Ignite 3 GPS Smartwatch iPhone .."
    ),
    Product(
      name: "JBL ",
      image: "assets/images/bage.png",
      price: 1899,
      rating: 4.5,
      details: "JBL Go 4 Portable Bluetooth Speaker with I."
    ),
    Product(
      name: "HONOR ",
      image: "assets/images/phone.png",
      price: 21999,
      rating: 4.5,
      details: "HONOR 400 5G Smartphone, 200MP AI .."
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final cartCount = context.watch<CartProvider>().count;

    return Scaffold(
      appBar: AppBar(
          leadingWidth: 86,
        leading: Padding(
          padding:  EdgeInsets.only(left: 16),
          child: Container(

            width: 150,
            height: 70,
            child: Image.asset(
              "assets/images/logo.png",
              width: double.infinity,
              height: double.infinity,
              fit: BoxFit.contain,
            ),
          ),
        ),
        actions: [
          Stack(
            children: [
              IconButton(
                icon: const Icon(Icons.shopping_bag_outlined),
                onPressed: () {
                  Navigator.pushNamed(context, '/cart');
                },
              ),
              if (cartCount > 0)
                Positioned(
                  right: 6,
                  top: 6,
                  child: CircleAvatar(
                    radius: 10,
                    backgroundColor: Colors.red,
                    child: Text(
                      cartCount.toString(),
                      style: const TextStyle(
                        fontSize: 12,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),

      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Recommendations",style: TextStyle(fontWeight: FontWeight.w500,fontSize: 16,),),
            SizedBox(height: 12,),
            Expanded(
              child: GridView.builder(
                itemCount: products.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 12,
                  crossAxisSpacing: 12,
                  childAspectRatio: 0.68,
                ),
                itemBuilder: (context, index) {
                  final product = products[index];

                  return Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.2),
                          blurRadius: 6,
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [


                        Expanded(
                          child: Center(
                            child: Image.asset(
                              product.image,
                              fit: BoxFit.contain,
                            ),
                          ),
                        ),

                        const SizedBox(height: 8),


                        Text(
                          product.details,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontWeight: FontWeight.w600,
                          ),
                        ),

                        const SizedBox(height: 4),


                        Row(
                          children: [
                            const Icon(Icons.star, size: 16, color: Colors.orange),
                            const SizedBox(width: 4),
                            Text(product.rating.toString()),
                          ],
                        ),

                        const SizedBox(height: 6),

                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              "${product.price} EGP",
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            IconButton(
                              icon: const Icon(Icons.add_shopping_cart),
                              onPressed: () {
                                context.read<CartProvider>().addProduct(product);

                                showAddToCartSheet(context, product);
                              },
                            ),
                          ],
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
void showAddToCartSheet(BuildContext context, Product product) {
  showModalBottomSheet(
    context: context,
    backgroundColor: Colors.white,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(
        top: Radius.circular(24),
      ),
    ),
    builder: (context) {
      return Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            Text(
              product.details,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),

            const SizedBox(height: 8),
            Row(
              children: const [
                Text(
                  "Added to cart",
                  style: TextStyle(color: Colors.grey),
                ),
                SizedBox(width: 6),
                Icon(Icons.check_circle, color: Colors.green, size: 18),
              ],
            ),

            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              height: 48,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                  Navigator.pushNamed(context, '/cart');
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor:Color(0XFF004AAC) ,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text(
                  "View Cart",
                  style: TextStyle(fontSize: 16,color: Color(0XFFffffff))),
                ),
              ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              height: 48,
              child: OutlinedButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: Color(0XFF004AAC)),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text(
                  "Continue Shopping",
                  style: TextStyle(fontSize: 16, color: Color(0XFF004AAC)),
                ),
              ),
            ),
          ],
        ),
      );
    },
  );
}

