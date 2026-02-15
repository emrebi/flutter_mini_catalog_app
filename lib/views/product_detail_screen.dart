import 'package:flutter/material.dart';
import 'package:mini_catalog_app/models/product_model.dart';

class ProductDetailScreen extends StatefulWidget {
  const ProductDetailScreen({
    super.key,
    required this.product,
    required this.cartIds,
    required this.wishlistIds,
  });

  final Data product;
  final Set<int> cartIds;
  final Set<int> wishlistIds;

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  @override
  Widget build(BuildContext context) {
    bool isInWishList = widget.wishlistIds.contains(widget.product.id);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text('Back', style: TextStyle(color: Colors.black)),
        leadingWidth: 20,
        backgroundColor: Colors.white,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Hero(
                tag: widget.product.id!,
                child: Image.network(
                  widget.product.image ?? "",
                  height: 350,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),

              SizedBox(height: 2),

              Padding(
                padding: EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.product.name ?? "",
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    SizedBox(height: 2),

                    Text(
                      widget.product.tagline ?? "",
                      style: TextStyle(
                        fontStyle: FontStyle.italic,
                        color: Colors.grey,
                      ),
                    ),

                    SizedBox(height: 10),

                    Text(
                      "Description",
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    SizedBox(height: 2),

                    Text(widget.product.description ?? ""),

                    SizedBox(height: 10),

                    Text(
                      widget.product.price ?? "",
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: Colors.blue.shade800,
                      ),
                    ),

                    SizedBox(height: 14),

                    Row(
                      children: [
                        ElevatedButton(
                          onPressed: () {
                            setState(() {
                              widget.cartIds.add(widget.product.id!);
                            });

                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text("Added to cart"),
                                behavior: SnackBarBehavior.floating,
                                backgroundColor: Colors.green.shade600,
                                margin: EdgeInsets.only(
                                  bottom: 70,
                                  left: 20,
                                  right: 20,
                                ),
                              ),
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.white,
                            foregroundColor: Colors.black,
                            elevation: 0,
                            padding: EdgeInsets.zero,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(4),
                              side: const BorderSide(
                                color: Color(0xFFBDBDBD),
                                width: 1,
                              ),
                            ),
                          ),
                          child: SizedBox(
                            height: 44,
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Container(
                                  width: 44,
                                  height: 44,
                                  decoration: const BoxDecoration(
                                    color: Color(0xFF2EAD3A), // yeşil
                                    borderRadius: BorderRadius.only(
                                      topLeft: Radius.circular(4),
                                      bottomLeft: Radius.circular(4),
                                    ),
                                  ),

                                  child: const Icon(
                                    Icons.shopping_cart,
                                    color: Colors.white,
                                    size: 20,
                                  ),
                                ),
                                Container(
                                  width: 1,
                                  height: 44,
                                  color: Color(0xFFBDBDBD),
                                ),
                                const SizedBox(width: 14),
                                const Text(
                                  "Add to Cart",
                                  style: TextStyle(fontSize: 16),
                                ),
                                const SizedBox(width: 16),
                              ],
                            ),
                          ),
                        ),
                        Spacer(),

                        ElevatedButton(
                          onPressed: () {
                            setState(() {
                              if (isInWishList) {
                                widget.wishlistIds.remove(widget.product.id);
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text("Removed from wishlist"),
                                    behavior: SnackBarBehavior.floating,
                                    backgroundColor: Colors.red.shade600,
                                    margin: EdgeInsets.only(
                                      bottom: 70,
                                      left: 20,
                                      right: 20,
                                    ),
                                  ),
                                );
                              } else {
                                widget.wishlistIds.add(widget.product.id!);
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text("Added to wishlist"),
                                    behavior: SnackBarBehavior.floating,
                                    backgroundColor: Colors.green.shade600,
                                    margin: EdgeInsets.only(
                                      bottom: 70,
                                      left: 20,
                                      right: 20,
                                    ),
                                  ),
                                );
                              }
                            });
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.white,
                            foregroundColor: Colors.black,
                            elevation: 0,
                            padding: EdgeInsets.zero,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(4),
                              side: const BorderSide(
                                color: Color(0xFFBDBDBD),
                                width: 1,
                              ),
                            ),
                          ),
                          child: SizedBox(
                            height: 44,
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Container(
                                  width: 44,
                                  height: 44,
                                  decoration: BoxDecoration(
                                    color: isInWishList
                                        ? Colors.red
                                        : Color(0xFF7A7A7A),
                                    borderRadius: BorderRadius.only(
                                      topLeft: Radius.circular(4),
                                      bottomLeft: Radius.circular(4),
                                    ),
                                  ),
                                  child: Icon(
                                    isInWishList
                                        ? Icons.favorite
                                        : Icons.favorite_border,
                                    color: Colors.white,
                                    size: 20,
                                  ),
                                ),

                                const SizedBox(width: 14),

                                Text(
                                  isInWishList
                                      ? "Remove Wishlist"
                                      : "Add to Wishlist",
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),

                                const SizedBox(width: 16),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
