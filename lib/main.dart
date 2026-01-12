import 'package:flutter/material.dart';

List<Map<String, dynamic>> cartItems = [];
final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

void main() {
  runApp( BlinkitCloneApp());
}

// ---------------- PRODUCT MODEL ----------------
class Product {
  String name;
  String price;
  String qty;

  Product({
    required this.name,
    required this.price,
    required this.qty,
  });
}

// Example product list
List<Product> allProducts = [
  Product(name: "Amul Milk", price: "₹28", qty: "500 ml"),
  Product(name: "Bananas", price: "₹65", qty: "1 Dozen"),
  Product(name: "Bread", price: "₹40", qty: "400 g"),
  Product(name: "Eggs", price: "₹75", qty: "12 pcs"),
];

// ---------------- MAIN APP ----------------
class BlinkitCloneApp extends StatelessWidget {
  BlinkitCloneApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      navigatorKey: navigatorKey,
      debugShowCheckedModeBanner: false,
      title: "Blinkit UI Clone",
      theme: ThemeData(
        primaryColor: Colors.green,
        useMaterial3: true,
      ),
      home: const MainScreen(),
    );
  }
}

// ---------------- MAIN SCREEN ----------------
class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int currentIndex = 0;

  final pages =  [
    BlinkitHomeScreen(),
    CartScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        selectedItemColor: Colors.green,
        unselectedItemColor: Colors.grey,
        onTap: (index) {
          setState(() {
            currentIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart),
            label: "Cart",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: "Profile",
          ),
        ],
      ),
    );
  }
}

// ---------------- HOME SCREEN ----------------
class BlinkitHomeScreen extends StatefulWidget {
   BlinkitHomeScreen({super.key});
   

  

  @override
  State<BlinkitHomeScreen> createState() => _BlinkitHomeScreenState();
}

class _BlinkitHomeScreenState extends State<BlinkitHomeScreen> {
  TextEditingController searchController = TextEditingController();
String searchQuery = "";

List<Product> filteredProducts = List.from(allProducts);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        backgroundColor: Colors.green,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Text("Delivery in 10 minutes",
                style: TextStyle(color: Colors.white, fontSize: 16)),
            Text("Home • Your Address",
                style: TextStyle(color: Colors.white70, fontSize: 13)),
          ],
        ),
        actions: [
          Stack(
            children: [
              IconButton(
                icon: const Icon(Icons.shopping_cart),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const CartScreen()),
                  );
                },
              ),
              if (cartItems.isNotEmpty)
                Positioned(
                  right: 6,
                  top: 6,
                  child: Container(
                    padding: const EdgeInsets.all(3),
                    decoration: BoxDecoration(
                      color: Colors.red,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    constraints: const BoxConstraints(
                      minWidth: 18,
                      minHeight: 18,
                    ),
                    child: Text(
                      cartItems.length.toString(),
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                )
            ],
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // Search Bar
           Padding(
  padding: const EdgeInsets.all(12),
  child: Container(
    padding: const EdgeInsets.symmetric(horizontal: 12),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(12),
    ),
    height: 50,
    child: Row(
      children: [
        const Icon(Icons.search),
        const SizedBox(width: 8),
        Expanded(
          child: TextField(
            controller: searchController,
            decoration: const InputDecoration(
              hintText: "Search for milk, bread and more...",
              border: InputBorder.none,
            ),
            onChanged: (value) {
              setState(() {
                searchQuery = value.toLowerCase();
                filteredProducts = allProducts.where((product) {
                  return product.name.toLowerCase().contains(searchQuery);
                }).toList();
              });
            },
          ),
        ),
      ],
    ),
  ),
),

            const Padding(
              padding: EdgeInsets.all(12),
              child: Text("Categories",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            ),

            SizedBox(
              height: 90,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  categoryTile("Fruits", Icons.apple),
                  categoryTile("Vegetables", Icons.grass),
                  categoryTile("Dairy", Icons.local_drink),
                  categoryTile("Snacks", Icons.fastfood),
                  categoryTile("Bakery", Icons.cake),
                ],
              ),
            ),

            const Padding(
              padding: EdgeInsets.all(12),
              child: Text("Popular Products",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            ),

            // Products Grid
            GridView.count(
  padding: const EdgeInsets.all(12),
  crossAxisCount: 2,
  shrinkWrap: true,
  physics: const NeverScrollableScrollPhysics(),
  childAspectRatio: 0.75,
  children: filteredProducts.map((p) => productCard(p)).toList(),
),

          ],
        ),
      ),
    );
  }
}

// ---------------- CART SCREEN ----------------
class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {

  double getTotalPrice() {
    double total = 0;
    for (var item in cartItems) {
      double price = double.parse(item["price"].replaceAll("₹", "").trim());
      total += price * item["count"];
    }
    return total;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("My Cart")),
      body: cartItems.isEmpty
          ? const Center(child: Text("Your cart is empty"))
          : Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    itemCount: cartItems.length,
                    itemBuilder: (context, index) {
                      final item = cartItems[index];
                      return Card(
                        margin: const EdgeInsets.all(8),
                        child: ListTile(
                          title: Text(item["name"]),
                          subtitle: Text(item["qty"]),
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(
                                icon: const Icon(Icons.remove),
                                onPressed: () {
                                  setState(() {
                                    item["count"]--;
                                    if (item["count"] == 0) {
                                      cartItems.removeAt(index);
                                    }
                                  });
                                },
                              ),
                              Text(item["count"].toString(), style: const TextStyle(fontSize: 18)),
                              IconButton(
                                icon: const Icon(Icons.add),
                                onPressed: () {
                                  setState(() {
                                    item["count"]++;
                                  });
                                },
                              ),
                              IconButton(
                                icon: const Icon(Icons.delete, color: Colors.red),
                                onPressed: () {
                                  setState(() {
                                    cartItems.removeAt(index);
                                  });
                                },
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
                Container(
                  padding: const EdgeInsets.all(16),
                  color: Colors.green.shade50,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text("Total Price",
                          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                      Text("₹${getTotalPrice().toStringAsFixed(2)}",
                          style: const TextStyle(
                              fontSize: 20, fontWeight: FontWeight.bold, color: Colors.green)),
                    ],
                  ),
                ),
              ],
            ),
    );
  }
}

// ---------------- PROFILE SCREEN ----------------
class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  String userName = "Mayank";
  String phone = "+91XXXXXXXXXX";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Profile"),
        backgroundColor: Colors.green,
      ),

      body: SingleChildScrollView(
        child: Column(
          children: [

            // PROFILE HEADER
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              color: Colors.green.shade50,
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 35,
                    backgroundColor: Colors.green,
                    child: const Icon(Icons.person, color: Colors.white, size: 35),
                  ),
                  const SizedBox(width: 15),

                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(userName,
                          style: const TextStyle(
                              fontSize: 18, fontWeight: FontWeight.bold)),
                      Text(phone,
                          style: const TextStyle(color: Colors.grey)),
                    ],
                  )
                ],
              ),
            ),

            const SizedBox(height: 10),

            // ACCOUNT OPTIONS
            profileTile(Icons.shopping_bag, "My Orders", "Check your past orders"),
            profileTile(Icons.location_on, "My Addresses", "Manage delivery locations"),
            profileTile(Icons.payment, "Payment Methods", "UPI / Cards / Wallets"),
            profileTile(Icons.headset_mic, "Help & Support", "Contact customer care"),
            profileTile(Icons.info, "About App", "Version 1.0.0"),

            const SizedBox(height: 10),

            // LOGOUT BUTTON
            Padding(
              padding: const EdgeInsets.all(12),
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,
                      padding: const EdgeInsets.all(14)),
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("Logged out successfully")),
                    );
                  },
                  child: const Text("Logout",
                      style: TextStyle(
                          fontSize: 16, fontWeight: FontWeight.bold)),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget profileTile(IconData icon, String title, String subtitle) {
    return Card(
      child: ListTile(
        leading: Icon(icon, color: Colors.green),
        title: Text(title),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: () {},
      ),
    );
  }
}


// ---------------- HELPER WIDGETS ----------------
Widget categoryTile(String title, IconData icon) {
  return Padding(
    padding: const EdgeInsets.symmetric(horizontal: 8),
    child: Column(
      children: [
        CircleAvatar(
          radius: 28,
          backgroundColor: Colors.green.shade100,
          child: Icon(icon, color: Colors.green),
        ),
        const SizedBox(height: 6),
        Text(title),
      ],
    ),
  );
}

Widget productCard(Product p) {
  return Card(
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    child: Padding(
      padding: const EdgeInsets.all(10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Spacer(),
          const Icon(Icons.shopping_bag, size: 40),
          const Spacer(),

          Text(p.name, style: const TextStyle(fontWeight: FontWeight.bold)),
          Text(p.qty, style: const TextStyle(color: Colors.grey)),

          const SizedBox(height: 6),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                p.price,
                style: const TextStyle(
                    fontWeight: FontWeight.bold, fontSize: 16),
              ),

              GestureDetector(
                onTap: () {
                  int index = cartItems.indexWhere(
                      (item) => item["name"] == p.name);

                  if (index == -1) {
                    cartItems.add({
                      "name": p.name,
                      "price": p.price,
                      "qty": p.qty,
                      "count": 1,
                    });
                  } else {
                    cartItems[index]["count"]++;
                  }

                  ScaffoldMessenger.of(navigatorKey.currentContext!)
                      .showSnackBar(
                    SnackBar(
                      content: Text("${p.name} added to cart"),
                      duration: Duration(seconds: 1),
                    ),
                  );
                },
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.green,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Text("ADD",
                      style: TextStyle(color: Colors.white)),
                ),
              ),
            ],
          ),
        ],
      ),
    ),
  );
}
class PaymentSuccessScreen extends StatefulWidget {
  const PaymentSuccessScreen({super.key});

  @override
  State<PaymentSuccessScreen> createState() => _PaymentSuccessScreenState();
}

class _PaymentSuccessScreenState extends State<PaymentSuccessScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController controller;
  late Animation<double> scaleAnimation;

  @override
  void initState() {
    super.initState();

    controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );

    scaleAnimation =
        CurvedAnimation(parent: controller, curve: Curves.elasticOut);

    controller.forward();

    // Auto close after 2 sec
    Future.delayed(const Duration(seconds: 2), () {
      Navigator.pop(context);
    });
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: ScaleTransition(
          scale: scaleAnimation,
          child: Container(
            padding: const EdgeInsets.all(25),
            decoration: const BoxDecoration(
              color: Colors.green,
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.check,
              color: Colors.white,
              size: 80,
            ),
          ),
        ),
      ),
    );
  }
}
