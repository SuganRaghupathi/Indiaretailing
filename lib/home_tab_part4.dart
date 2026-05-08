import 'package:flutter/material.dart';


class HomeTabPart4 extends StatelessWidget {
  const HomeTabPart4({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xfff5f5f5),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 18),

          /// Privilege Members Corner
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 14),
            child: Text(
              "Privilege Members Corner",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),

          const SizedBox(height: 12),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Stack(
                alignment: Alignment.bottomLeft,
                children: [
                  Image.asset(
                    "assets/member.png",
                    height: 190,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),

                  Positioned(
                    bottom: 10,
                    left: 10,
                    child: Container(
                      padding: const EdgeInsets.all(6),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: const Icon(
                        Icons.play_arrow,
                        size: 18,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 10),

          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 14),
            child: Text(
              "India D2C Summit & Awards 2023 Trailblazing Brands and Professionals",
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w500,
                height: 1.4,
              ),
            ),
          ),

          const SizedBox(height: 20),

          /// Advertisement
          const Center(
            child: Text(
              "- Advertisement -",
              style: TextStyle(
                fontSize: 12,
                color: Colors.black54,
              ),
            ),
          ),

          const SizedBox(height: 10),

          Center(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Image.asset(
                "assets/carad.png",
                width: 320,
                height: 90,
                fit: BoxFit.cover,
              ),
            ),
          ),

          const SizedBox(height: 22),

          /// Podcast
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 14),
            child: Text(
              "Podcast",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),

          const SizedBox(height: 12),

          _buildPodcastItem(
            image: "assets/p1.png",
            title:
            "Simplifying Retail Industry Compliance Management",
          ),

          _buildPodcastItem(
            image: "assets/p2.png",
            title:
            "ABFRL's ethnic wear brand Jaypore enters Hyderabad",
          ),

          _buildPodcastItem(
            image: "assets/p3.png",
            title:
            "Mensa Brands brings home decor brand Folkulture to India",
          ),

          const SizedBox(height: 20),

          /// Category Tabs
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14),
            child: Row(
              children: [
                _buildTab(
                  title: "Supply Chain",
                  active: true,
                ),
                const SizedBox(width: 18),
                _buildTab(title: "Marketing"),
                const SizedBox(width: 18),
                _buildTab(title: "Technology"),
                const Spacer(),
                const Text(
                  "See more",
                  style: TextStyle(
                    fontSize: 11,
                    color: Colors.black54,
                  ),
                )
              ],
            ),
          ),

          const SizedBox(height: 18),

          _buildSupplyCard(
            image: "assets/supply1.png",
            title:
            "Ecom Express appoints Ajay Chitkara",
            subtitle:
            "Chitkara, who is at present serving as...",
          ),

          _buildSupplyCard(
            image: "assets/supply2.png",
            title:
            "DTDC sets up super hub",
            subtitle:
            "Spread over 1,75,000 square feet of space...",
          ),

          _buildSupplyCard(
            image: "assets/supply3.png",
            title:
            "KSH Distriparks bolsters its fleet",
            subtitle:
            "With the addition of new vehicles the...",
          ),

          const SizedBox(height: 30),
        ],
      ),
    );
  }

  Widget _buildPodcastItem({
    required String image,
    required String title,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.symmetric(horizontal: 14),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Image.asset(
              image,
              width: 70,
              height: 70,
              fit: BoxFit.cover,
            ),
          ),

          const SizedBox(width: 12),

          Expanded(
            child: Text(
              title,
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w500,
                height: 1.4,
              ),
            ),
          )
        ],
      ),
    );
  }

  Widget _buildTab({
    required String title,
    bool active = false,
  }) {
    return Column(
      children: [
        Text(
          title,
          style: TextStyle(
            color: active ? Colors.red : Colors.black54,
            fontWeight:
            active ? FontWeight.w700 : FontWeight.w500,
            fontSize: 12,
          ),
        ),
        const SizedBox(height: 6),
        if (active)
          Container(
            height: 2,
            width: 40,
            color: Colors.red,
          )
      ],
    );
  }

  Widget _buildSupplyCard({
    required String image,
    required String title,
    required String subtitle,
  }) {
    return Container(
      margin: const EdgeInsets.only(
        left: 14,
        right: 14,
        bottom: 16,
      ),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: Image.asset(
              image,
              width: 100,
              height: 90,
              fit: BoxFit.cover,
            ),
          ),

          const SizedBox(width: 12),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "LIFESTYLE | FASHION",
                  style: TextStyle(
                    color: Colors.red,
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                  ),
                ),

                const SizedBox(height: 8),

                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    height: 1.4,
                  ),
                ),

                const SizedBox(height: 6),

                Text(
                  subtitle,
                  style: const TextStyle(
                    color: Colors.black54,
                    fontSize: 11,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}