import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'categories_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0,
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

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                const SizedBox(height: 20),


                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text("Good Morning",
                            style: TextStyle(color: Colors.grey)),
                        SizedBox(height: 5),
                        Text("Shahed alkhateeb",
                            style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold)),
                      ],
                    ),
                    Stack(
                      children: [
                        const Icon(Icons.notifications_none, size: 28),
                        Positioned(
                          right: 0,
                          top: 0,
                          child: Container(
                            width: 8,
                            height: 8,
                            decoration: const BoxDecoration(
                              color: Color(0xFFF4B942),
                              shape: BoxShape.circle,
                            ),
                          ),
                        )
                      ],
                    )
                  ],
                ),

                const SizedBox(height: 25),

                /// Top Horizontal Cards
                SizedBox(
                  height: 162,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    children: [
                      const SizedBox(width: 5),

                      _topCard("images/card1.jpg",
                          "Recommended\nRecipe Today"),

                      const SizedBox(width: 15),

                      _topCard("images/card2.jpg",
                          "Fresh Fruits\nDelivery"),

                      const SizedBox(width: 5),
                    ],
                  ),
                ),

                const SizedBox(height: 25),


                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const CategoriesScreen(),
                          ),
                        );
                      },
                      child: const Text(
                        "Categories",
                        style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold),
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.arrow_forward),
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const CategoriesScreen(),
                          ),
                        );
                      },
                    )
                  ],
                ),

                const SizedBox(height: 15),


                SizedBox(
                  height: 90,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    children: [

                      Container(
                        margin: const EdgeInsets.only(right: 15),
                        width: 93,
                        height: 73,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: Center(
                          child: SvgPicture.asset(
                            "icons/Group 379.svg",
                            color: Color(0xFF7A1E76),
                            width: 40,
                            height: 40,
                          ),
                        ),
                      ),

                      Container(
                        margin: const EdgeInsets.only(right: 15),
                        width: 93,
                        height: 73,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: Center(
                          child: SvgPicture.asset(
                            "icons/Group 381.svg",
                            width: 40,
                            height: 40,
                          ),
                        ),
                      ),

                      Container(
                        margin: const EdgeInsets.only(right: 15),
                        width: 93,
                        height: 73,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: Center(
                          child: SvgPicture.asset(
                            "icons/Group 383.svg",
                            width: 40,
                            height: 40,
                          ),
                        ),
                      ),

                      Container(
                        margin: const EdgeInsets.only(right: 15),
                        width: 93,
                        height: 73,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: Center(
                          child: SvgPicture.asset(
                            "icons/Vector .svg",
                            width: 40,
                            height: 40,
                          ),
                        ),
                      ),

                    ],
                  ),
                ),

                const SizedBox(height: 25),


                Row(
                  mainAxisAlignment:
                  MainAxisAlignment.spaceBetween,
                  children: const [
                    Text("Trending Deals",
                        style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold)),
                    Icon(Icons.arrow_forward)
                  ],
                ),

                const SizedBox(height: 15),


                GridView.count(
                  crossAxisCount: 2,
                  shrinkWrap: true,
                  physics:
                  const NeverScrollableScrollPhysics(),
                  crossAxisSpacing: 15,
                  mainAxisSpacing: 15,
                  childAspectRatio: 0.75,
                  children: [
                    _productCard(
                        "images/Avocado.jpg",
                        "Avocado",
                        "\$6.7",
                        isFav: true),
                    _productCard(
                        "images/Brocoli.png",
                        "Broccoli",
                        "\$8.7"),
                    _productCard(
                        "images/Tomatoes.png",
                        "Tomato",
                        "\$4.3"),
                    _productCard(
                        "images/Grapes.png",
                        "Grapes",
                        "\$7.2"),
                  ],
                ),

                const SizedBox(height: 25),


                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.black,
                      shape: RoundedRectangleBorder(
                        borderRadius:
                        BorderRadius.circular(30),
                      ),
                    ),
                    onPressed: () {},
                    child: const Text("More",style: TextStyle(color: Colors.white),),
                  ),
                ),

                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }


  Widget _topCard(String image, String text) {
    return Container(
      width: 263,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        image: DecorationImage(
          image: AssetImage(image),
          fit: BoxFit.cover,
        ),
      ),
      child: Container(
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(18),
          color: Colors.black.withOpacity(0.3),
        ),
        child: Align(
          alignment: Alignment.bottomLeft,
          child: Text(text,
              style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold)),
        ),
      ),
    );
  }


  Widget _categoryItem(IconData icon) {
    return Container(
      margin: const EdgeInsets.only(right: 15),
      width: 70,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Center(
        child: Icon(icon,
            color: const Color(0xFFF4B942), size: 28),
      ),
    );
  }

  Widget _productCard(
      String image, String title, String price,
      {bool isFav = false}) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        image: DecorationImage(
          image: AssetImage(image),
          fit: BoxFit.cover,
        ),
      ),
      child: Container(
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          color: Colors.black.withOpacity(0.3),
        ),
        child: Stack(
          children: [

            Align(
              alignment: Alignment.topLeft,
              child: Icon(
                Icons.favorite,
                color:
                isFav ? Colors.red : Colors.white,
              ),
            ),


            Align(
              alignment: Alignment.bottomLeft,
              child: Text(
                "$title\n$price",
                style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
      ),
    );
  }
}