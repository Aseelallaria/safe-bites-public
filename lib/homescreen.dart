import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:copy8/productcheckscreen.dart';
import 'package:copy8/productlistscreen.dart';
import 'package:copy8/restaurantlistscreen.dart';
import 'package:copy8/storelistscreen.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:copy8/cookbook.dart';
import 'cutome/customecards.dart';
import 'cutome/customegategories.dart';
import 'favoritespage.dart';
import 'login.dart';

class Homescreen extends StatefulWidget {
  const Homescreen({super.key});
  @override
  State<Homescreen> createState() => _HomescreenState();
}

class _HomescreenState extends State<Homescreen> {
  int myIndex = 0;
  final List<Widget> pages = [];//////////list to move between pages using  bottom navigation bar
  @override
  void initState() {
    super.initState();
    pages.addAll([
      _buildHomeContent(),
      const FavoritesPage(),
      ProductCheckScreen(),
    ]);
  }
  Widget _buildHomeContent() {
   return Container(
   padding: const EdgeInsets.fromLTRB(10, 0, 10, 10),
   child: ListView(
     children: [
       Column(///////////////////just banners
         crossAxisAlignment: CrossAxisAlignment.start,
         children: [
           const Text("  Welcome! 👋🏻 ", style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold), textAlign: TextAlign.left,),
           const SizedBox(height: 20),
           Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
             children: [
               const Text("  Recipes", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold), textAlign: TextAlign.left,),
               TextButton(
                 onPressed: () {
                   Navigator.push(
                     context,
                     MaterialPageRoute(builder: (context) => Cookbook()),///////////////real recipe here
                   );},
                 child: const Text("see more", style: TextStyle(color: Color.fromARGB(255, 79, 79, 79), fontSize: 20),),
                  ),
                ],
              ),
              const SizedBox(height: 10),
            SizedBox(height: 250,
              child: ListView(scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 3),
                children: const [
                  SimpleCard(
                    image: Image(image: AssetImage('images/card.recipe2.png'), height: 100), title: 'Grilled Chicken ', subtitle: 'gluten-free',
                    ),
                  SimpleCard(
                      image: Image(image: AssetImage('images/card.recipe3.png'), height: 100), title: 'Pesto Pasta', subtitle: 'gluten-free, vegan',
                    ),
                  SimpleCard(
                      image: Image(image: AssetImage('images/card.recipe4.png'), height: 100), title: 'Roasted Beet', subtitle: 'gluten-free, vegan',
                    ),
                  SimpleCard(
                      image: Image(image: AssetImage('images/card.recipe1.png'), height: 100), title: 'Tomato spaghetti', subtitle: 'gluten-free, vegan',
                    ),
                  ],
                ),
              ),
            const SizedBox(height: 40),
            const Text("  More categories", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold), textAlign: TextAlign.left,
              ),
              const SizedBox(height: 10),
           SingleChildScrollView(
             scrollDirection: Axis.horizontal,
             child: Row(
               children: [
                 Customegategories(icon: Icons.restaurant_menu, label: "Restaurants",
                   onPressed: () {
                     Navigator.push(
                       context,
                       MaterialPageRoute(builder: (context) => RestaurantListScreen()),
                     );},),
                 const SizedBox(width: 6),
                 Customegategories(icon: Icons.store_mall_directory, label: "Stores",
                   onPressed: () {
                     Navigator.push(
                       context,
                       MaterialPageRoute(builder: (context) => StoreListScreen()),
                     );},),
                 const SizedBox(width: 6),
                 Customegategories(icon: Icons.fastfood_sharp, label: "Products",
                   onPressed: () {
                     Navigator.push(
                       context,
                       MaterialPageRoute(builder: (context) => CategoryListScreen()),
                     );},),
               ],
             ),
           ),
         ],
          )
        ],
      ),
    );
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Image.asset('images/logo.png', width: 40, height: 40, fit: BoxFit.cover, alignment: Alignment.centerRight,),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(////////////coupon
        backgroundColor: Colors.pink[100],
        onPressed: () async {
          final snapshot = await FirebaseFirestore.instance.collection('coupons').limit(1).get();
          if (snapshot.docs.isNotEmpty) {
            final data = snapshot.docs.first.data();
            final sponsorName = data['sponser_name'] ?? '';
            final discount = data['discount'] ?? '';
            final expiryDate = data['expiry_date'] ?? '';

            showDialog(
              context: context,
              builder: (context) {
                return AlertDialog(
                  backgroundColor: Colors.pink[50],
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                  content: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text("🎉 $sponsorName 🎉",
                          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 10),
                      Text(
                        "$discount%",
                        style: const TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        expiryDate.toString(),
                        style: const TextStyle(fontSize: 16),
                      ),
                    ],
                  ),
                );
              },
            );
          } else {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text("No coupons found.")),);
          }
        },
        child: const Text("🎟️", style: TextStyle(fontSize: 40)),
      ),
      drawer: Drawer(////////////////drawer
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(color: Color(0xffffc6ca)),
              child: Text("More info", style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
            ),
            ListTile(leading: const Icon(Icons.logout_rounded), title: const Text('Log out'),
              onTap: () async {
                await FirebaseAuth.instance.signOut();
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => const Login()),
                );
              },
            ),
          ],
        ),
      ),
      body: pages[myIndex],
      bottomNavigationBar: BottomNavigationBar(////////////////bottom navigation bar
        onTap: (index) {
          setState(() {
            myIndex = index;
          });
        },
        currentIndex: myIndex,
        elevation: 20,
        iconSize: 25,
        selectedIconTheme: const IconThemeData(
            color: Color.fromARGB(255, 255, 165, 197), size: 32),
        showSelectedLabels: false,
        showUnselectedLabels: false,
        selectedItemColor: const Color.fromARGB(255, 255, 165, 197),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.favorite), label: "favorite"),
          BottomNavigationBarItem(icon: Icon(Icons.manage_search), label: "search"),
        ],
      ),
    );
  }
}
