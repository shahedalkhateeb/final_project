import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class CategoriesScreen extends StatefulWidget {
  const CategoriesScreen({super.key});

  @override
  State<CategoriesScreen> createState() => _CategoriesScreenState();
}

class _CategoriesScreenState extends State<CategoriesScreen> {

  int selectedIndex = 0;

  final List<Map<String, String>> categories = [
    {"title": "Fruits", "items": "87 Items", "icon": "icons/Fruits.svg"},
    {"title": "Vegetables", "items": "87 Items", "icon": "icons/Vegetables.svg"},
    {"title": "Mushroom", "items": "87 Items", "icon": "icons/Mushroom.svg"},
    {"title": "Dairy", "items": "87 Items", "icon": "icons/Dairy.svg"},
    {"title": "Oats", "items": "87 Items", "icon": "icons/Oats.svg"},
    {"title": "Bread", "items": "87 Items", "icon": "icons/Bread.svg"},
    {"title": "Rice", "items": "27 Items", "icon": "icons/Rice.svg"},
    {"title": "Egg", "items": "120 Items", "icon": "icons/Egg.svg"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.white,
        currentIndex: 1,
        selectedItemColor: const Color(0xFFF4B942),
        unselectedItemColor: Colors.grey,
        showSelectedLabels: false,
        showUnselectedLabels: false,
        type: BottomNavigationBarType.fixed,
        items: [

          BottomNavigationBarItem(
            icon: SvgPicture.asset(
              "icons/home.svg",
              width: 22,
              height: 22,
              color: Colors.grey,
            ),
            activeIcon: SvgPicture.asset(
              "icons/home.svg",
              width: 22,
              height: 22,

              color: const Color(0xFFE67F1E),
            ),
            label: "",
          ),

          BottomNavigationBarItem(
            icon: SvgPicture.asset(
              "icons/swap.svg",
              width: 22,
              height: 22,
              color: Colors.grey,
            ),
            activeIcon: SvgPicture.asset(
              "icons/swap.svg",
              width: 22,
              height: 22,
              color: const Color(0xFFE67F1E),
            ),
            label: "",
          ),

          BottomNavigationBarItem(
            icon: Stack(
              clipBehavior: Clip.none,
              children: [

                SvgPicture.asset(
                  "icons/cart.svg",
                  width: 22,
                  height: 22,
                  color: Colors.grey,
                ),

                Positioned(
                  right: -2,
                  top: -2,
                  child: Container(
                    width: 10,
                    height: 10,
                    decoration: const BoxDecoration(
                      color: Color(0xFFF4B942),
                      shape: BoxShape.circle,
                    ),
                  ),
                ),

              ],
            ),

            activeIcon: Stack(
              clipBehavior: Clip.none,
              children: [

                SvgPicture.asset(
                  "icons/cart.svg",
                  width: 22,
                  height: 22,
                  color: const Color(0xFFE67F1E),
                ),

                Positioned(
                  right: -2,
                  top: -2,
                  child: Container(
                    width: 10,
                    height: 10,
                    decoration: const BoxDecoration(
                      color: Color(0xFFF4B942),
                      shape: BoxShape.circle,
                    ),
                  ),
                ),

              ],
            ),

            label: "",
          ),

          BottomNavigationBarItem(
            icon: SvgPicture.asset(
              "icons/heart.svg", width: 22,
              height: 22,
              color: Colors.grey,
            ),
            activeIcon: SvgPicture.asset(
              "icons/heart.svg",
              width: 22,
              height: 22,
              color: const Color(0xFFE67F1E),
            ),
            label: "",
          ),

          BottomNavigationBarItem(
            icon: CircleAvatar(
              radius: 14,
              backgroundImage:
              AssetImage("images/profile.png"),
            ),
            label: "",
          ),
        ],
      ),
      backgroundColor: Color(0xFFF2F2F2),

      body: Column(
        children: [

          Container(
            height: 113,
            width: double.infinity,
            padding: const EdgeInsets.only(top: 50),
            decoration: const BoxDecoration(
              color: Color(0xFFFFFFFF),
            ),
            child: Stack(
              alignment: Alignment.center,
              children: [

                Positioned(
                  left: 20,
                  child: IconButton(
                    icon: const Icon(Icons.arrow_back),
                    onPressed: () {
                      Navigator.pop(context);
                    },
                  ),
                ),

                const Text(
                  "Categories",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),

          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 36, vertical: 20),
              itemCount: categories.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 20,
                mainAxisSpacing: 20,
                childAspectRatio: 1,
              ),
              itemBuilder: (context, index) {

                bool isSelected = selectedIndex == index;

                return GestureDetector(
                  onTap: () {
                    setState(() {
                      selectedIndex = index;
                    });
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      color: isSelected
                          ? const Color(0xFFF4B942)
                          : const Color(0xFFFFFFFF),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [

                        SvgPicture.asset(
                          categories[index]['icon']!,
                          width: 70,
                          height: 70,
                          color: isSelected
                              ? Colors.black
                              : const Color(0xFFE67F1E),
                        ),

                        const SizedBox(height: 12),

                        Text(
                          categories[index]['title']!,
                          style: TextStyle(
                            fontWeight: FontWeight.w700,
                            fontSize: 16,
                            color: isSelected
                                ? Colors.black
                                : const Color(0xFFE67F1E),
                          ),
                        ),

                        const SizedBox(height: 4),

                        Text(
                          categories[index]['items']!,
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: isSelected
                                ? Colors.black54
                                : const Color(0xFFE67F1E),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}