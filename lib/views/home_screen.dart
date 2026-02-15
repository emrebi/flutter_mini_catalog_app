import 'package:flutter/material.dart';
import 'package:mini_catalog_app/components/product_card.dart';
import 'package:mini_catalog_app/models/product_model.dart';
import 'package:mini_catalog_app/services/api_service.dart';
import 'package:mini_catalog_app/views/cart_screen.dart';
import 'package:mini_catalog_app/views/product_detail_screen.dart';
import 'package:mini_catalog_app/views/wish_list_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  TextEditingController searchController = TextEditingController();

  ApiService apiService = ApiService();
  bool isLoading = false;
  String errorMessage = "";
  List<Data> allProducts = [];
  List<Data> displayedProducts = [];
  Set<int> cartIds = {};
  Set<int> wishlistIds = {};

  Future<void> fetchProducts() async {
    try {
      setState(() {
        isLoading = true;
      });

      ProductModel data = await apiService.fetchProducts();
      setState(() {
        allProducts = data.data ?? [];
        displayedProducts = allProducts;
      });
    } catch (e) {
      setState(() {
        errorMessage = "Failed to load products.";
      });
    } finally {
      setState(() {
        isLoading = false;
      });
    }
  }

  //   Future<void> fetchProducts() async {
  //     setState(() {
  //       isLoading = true;
  //       errorMessage = "";
  //     });

  //     //MOCK DATA
  //     await Future.delayed(Duration(seconds: 1));

  //    List<Data> mockData = [
  //   Data(
  //     id: 1,
  //     name: "Classic Diamond Engagement Ring",
  //     tagline: "Forever begins here.",
  //     description:
  //         "A brilliant round-cut diamond set in 18k white gold. Crafted for timeless proposals and unforgettable moments.",
  //     price: "\$1,950",
  //     image:
  //         "https://images.unsplash.com/photo-1605100804763-247f67b3557e?w=800&q=80",
  //   ),
  //   Data(
  //     id: 2,
  //     name: "Minimal Gold Band Ring",
  //     tagline: "Pure simplicity.",
  //     description:
  //         "A handcrafted 14k solid gold band with a smooth polished finish. Perfect for stacking or wearing solo.",
  //     price: "\$320",
  //     image:
  //         "https://images.unsplash.com/photo-1603561596112-0a132b757442?w=800&q=80",
  //   ),
  //   Data(
  //     id: 3,
  //     name: "Layered Gold Necklace",
  //     tagline: "Modern elegance.",
  //     description:
  //         "Triple-layer gold plated necklace designed for contemporary style lovers. Lightweight and comfortable.",
  //     price: "\$260",
  //     image:
  //         "https://images.unsplash.com/photo-1515562141207-7a88fb7ce338?w=800&q=80",
  //   ),
  //   Data(
  //     id: 4,
  //     name: "Pearl Drop Earrings",
  //     tagline: "Grace in every detail.",
  //     description:
  //         "Freshwater pearls hanging from sterling silver hooks. Ideal for weddings and formal occasions.",
  //     price: "\$185",
  //     image:
  //         "https://images.unsplash.com/photo-1535556116002-6281ff3e9f62?w=800&q=80",
  //   ),
  //   Data(
  //     id: 5,
  //     name: "Emerald Statement Ring",
  //     tagline: "Bold & radiant.",
  //     description:
  //         "Emerald-cut green gemstone surrounded by micro zircons. A vintage-inspired showstopper.",
  //     price: "\$880",
  //     image:
  //         "https://images.unsplash.com/photo-1611591437281-460bfbe1220a?w=800&q=80",
  //   ),
  //   Data(
  //     id: 6,
  //     name: "Silver Charm Bracelet",
  //     tagline: "Delicate sparkle.",
  //     description:
  //         "Sterling silver bracelet featuring adjustable chain and crystal charms. Fits all wrist sizes.",
  //     price: "\$210",
  //     image:
  //         "https://images.unsplash.com/photo-1635767798747-3f8e04a0e5a7?w=800&q=80",
  //   ),
  //   Data(
  //     id: 7,
  //     name: "Rose Gold Mesh Watch",
  //     tagline: "Precision meets beauty.",
  //     description:
  //         "Slim rose gold watch with stainless steel mesh strap. Water-resistant and minimalist design.",
  //     price: "\$470",
  //     image:
  //         "https://images.unsplash.com/photo-1524592094714-0f0654e20314?w=800&q=80",
  //   ),
  //   Data(
  //     id: 8,
  //     name: "Sapphire Pendant Necklace",
  //     tagline: "Deep blue elegance.",
  //     description:
  //         "Oval sapphire gemstone set in 925 silver pendant. Includes adjustable fine chain.",
  //     price: "\$390",
  //     image:
  //         "https://images.unsplash.com/photo-1599643478518-17488fbbcd75?w=800&q=80",
  //   ),
  //   Data(
  //     id: 9,
  //     name: "Vintage Oval Ring",
  //     tagline: "Old-world charm.",
  //     description:
  //         "Oval-cut gemstone ring inspired by Victorian design. Crafted with antique detailing.",
  //     price: "\$760",
  //     image:
  //         "https://images.unsplash.com/photo-1602173574767-37ac01994b2a?w=800&q=80",
  //   ),
  //   Data(
  //     id: 10,
  //     name: "Minimalist Hoop Earrings",
  //     tagline: "Everyday essential.",
  //     description:
  //         "Lightweight gold-plated hoops with secure clasp. Designed for daily wear comfort.",
  //     price: "\$140",
  //     image:
  //         "https://images.unsplash.com/photo-1535632066927-ab7c9ab60908?w=800&q=80",
  //   ),
  //   Data(
  //     id: 11,
  //     name: "Crystal Tennis Bracelet",
  //     tagline: "Subtle sparkle.",
  //     description:
  //         "Fine crystal tennis bracelet crafted in sterling silver. Elegant for both casual and formal outfits.",
  //     price: "\$295",
  //     image:
  //         "https://images.unsplash.com/photo-1611591437281-460bfbe1220a?w=800&q=80",
  //   ),
  //   Data(
  //     id: 12,
  //     name: "Luxury Diamond Studs",
  //     tagline: "Pure brilliance.",
  //     description:
  //         "Round-cut diamond stud earrings with secure butterfly backs. A must-have classic.",
  //     price: "\$1,150",
  //     image:
  //         "https://images.unsplash.com/photo-1588444650238-006d3193641d?w=800&q=80",
  //   ),
  // ];
  //     //MOCK DATA BİTİŞİ
  //     // Mock veriyi gerçek listeye
  //     setState(() {
  //       allProducts = mockData;
  //       isLoading = false;
  //       displayedProducts = mockData;
  //     });
  //   }
  //   //MOCK DATA BİTİŞİ

  @override
  void initState() {
    fetchProducts();
    super.initState();
  }

  void _runFilter(String keyword) {
    List<Data> results = [];
    if (keyword.isEmpty) {
      results = allProducts;
    } else {
      results = allProducts
          .where(
            (product) =>
                product.name!.toLowerCase().contains(keyword.toLowerCase()) ||
                product.tagline!.toLowerCase().contains(keyword.toLowerCase()),
          )
          .toList();
    }
    // Ekranı güncelle
    setState(() {
      displayedProducts = results;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      onDrawerChanged: (isOpened) {
        if (isOpened) {
          setState(() {});
        }
      },
      drawer: Drawer(
        backgroundColor: Colors.white,

        elevation: 0,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.horizontal(right: Radius.circular(20)),
        ),
        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 24.0,
                  vertical: 30.0,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Menu",
                      style: TextStyle(
                        fontSize: 34,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      "Personal Space",
                      style: TextStyle(color: Colors.grey, fontSize: 14),
                    ),
                  ],
                ),
              ),

              const Divider(
                color: Colors.grey,
                thickness: 0.2,
                indent: 24,
                endIndent: 24,
              ),
              const SizedBox(height: 10),

              // Ana Sayfa
              ListTile(
                contentPadding: EdgeInsets.symmetric(horizontal: 24),
                leading: Icon(
                  Icons.home_outlined,
                  color: Colors.black,
                  size: 28,
                ),
                title: Text(
                  "Home",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
                ),
                onTap: () {
                  Navigator.pop(context); // Menüyü kapat
                },
              ),

              ListTile(
                contentPadding: EdgeInsets.symmetric(horizontal: 24),
                leading: Icon(
                  wishlistIds.isNotEmpty
                      ? Icons.favorite
                      : Icons.favorite_border,
                  color: wishlistIds.isNotEmpty ? Colors.red : Colors.black,
                  size: 28,
                ),
                title: Text(
                  "Wishlist",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
                ),
                trailing: wishlistIds.isNotEmpty
                    ? Container(
                        padding: EdgeInsets.all(6),
                        decoration: BoxDecoration(
                          color: Colors.red,
                          shape: BoxShape.circle,
                        ),
                        child: Text(
                          '${wishlistIds.length}',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      )
                    : null,
                onTap: () {
                  Navigator.pop(context);
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => WishListScreen(
                        products: allProducts,
                        wishlistIds: wishlistIds,
                        cartIds: cartIds,
                      ),
                    ),
                  ).then((_) {
                    _scaffoldKey.currentState?.openDrawer();
                  });
                },
              ),

              // Profil
              ListTile(
                contentPadding: EdgeInsets.symmetric(horizontal: 24),
                leading: Icon(
                  Icons.person_outline,
                  color: Colors.black,
                  size: 28,
                ),
                title: Text(
                  "Profile",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
                ),
                onTap: () {},
              ),

              Spacer(), // Alt kısmı itmek için boşluk
              // Çıkış Yap Butonu
              Padding(
                padding: const EdgeInsets.all(24.0),
                child: TextButton.icon(
                  onPressed: () {},
                  icon: Icon(Icons.logout, color: Colors.black),
                  label: Text(
                    "Log Out",
                    style: TextStyle(color: Colors.black, fontSize: 16),
                  ),
                  style: TextButton.styleFrom(
                    alignment: Alignment.centerLeft,
                    padding: EdgeInsets.zero,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(
                    onPressed: () {
                      _scaffoldKey.currentState?.openDrawer();
                    },
                    icon: Icon(Icons.menu, size: 32),
                  ),

                  Text(
                    'Discover',
                    style: TextStyle(fontSize: 34, fontWeight: FontWeight.bold),
                  ),
                  IconButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => CardScreen(
                            products: allProducts,
                            cartIds: cartIds,
                          ),
                        ),
                      );
                    },
                    icon: Icon(Icons.shopping_bag_outlined),
                    iconSize: 32,
                  ),
                ],
              ),

              Text(
                'Find your perfect device',
                style: TextStyle(color: Colors.grey),
              ),

              SizedBox(height: 14),

              Container(
                decoration: BoxDecoration(
                  color: Color(0xfff5f5f7),
                  borderRadius: BorderRadius.circular(12),
                ),

                child: TextField(
                  controller: searchController,
                  onChanged: (value) => _runFilter(value),
                  decoration: InputDecoration(
                    hintText: 'Search Products',
                    hintStyle: TextStyle(color: Colors.grey),
                    border: InputBorder.none,
                    prefixIcon: Icon(Icons.search, color: Colors.grey),
                    suffixIcon: searchController.text.isNotEmpty
                        ? IconButton(
                            onPressed: () {
                              searchController.clear();
                              _runFilter(''); //Listeyi sıfırlama
                            },
                            icon: Icon(Icons.clear, color: Colors.grey),
                          )
                        : null,
                    contentPadding: EdgeInsets.symmetric(vertical: 12),
                  ),
                ),
              ),

              SizedBox(height: 8),

              Container(
                width: double.infinity,
                height: 80,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  image: DecorationImage(
                    image: NetworkImage(
                      'https://www.wantapi.com/assets/banner.png',
                    ),
                    fit: BoxFit.fitWidth,
                  ),
                ),
              ),

              SizedBox(height: 16),

              if (isLoading)
                Center(child: CircularProgressIndicator())
              else if (errorMessage != "")
                Center(child: Text(errorMessage))
              else
                Expanded(
                  child: displayedProducts.isEmpty
                      ? Center(
                          child: Text("No products found"),
                        ) // Sonuç yoksa mesaj
                      : GridView.builder(
                          gridDelegate:
                              SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 2,
                                crossAxisSpacing: 10,
                                mainAxisSpacing: 10,
                                childAspectRatio: 0.7,
                              ),
                          itemCount: displayedProducts.length,
                          itemBuilder: (context, index) {
                            final product = displayedProducts[index];

                            return GestureDetector(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => ProductDetailScreen(
                                      product: product,
                                      cartIds: cartIds,
                                      wishlistIds: wishlistIds,
                                    ),
                                  ),
                                );
                              },
                              child: ProductCard(product: product),
                            );
                          },
                        ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
