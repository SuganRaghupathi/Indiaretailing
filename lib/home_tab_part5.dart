import 'package:flutter/material.dart';

class HomeTabPart5 extends StatelessWidget {
  const HomeTabPart5({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xfff5f5f5),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          const SizedBox(height: 20),

          // ================= CASE STUDIES =================

          buildSectionHeader("Case Studies"),

          const SizedBox(height: 16),

          SizedBox(
            height: 280,

            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 14),
              itemCount: 2,

              separatorBuilder: (context, index) {
                return const SizedBox(width: 14);
              },

              itemBuilder: (context, index) {

                final List<Map<String, dynamic>> caseStudies = [
                  {
                    "image": "assets/case1.png",
                    "title":
                    "Wow! Momo Foods enters Bhopal with Wow! Momo, Wow China",
                  },
                  {
                    "image": "assets/case2.png",
                    "title":
                    "Simplifying Compliance Management",
                  },
                ];

                final item = caseStudies[index];

                return buildLargeCard(
                  context: context,
                  image: item["image"],
                  title: item["title"],
                );
              },
            ),
          ),

          const SizedBox(height: 22),

          // ================= ADVERTISEMENT =================

          const Center(
            child: Text(
              "- Advertisement -",
              style: TextStyle(
                color: Colors.black54,
                fontSize: 12,
              ),
            ),
          ),

          const SizedBox(height: 12),

          Center(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(10),

              child: Image.asset(
                "assets/dussehra.png",
                width: 320,
                height: 90,
                fit: BoxFit.cover,
              ),
            ),
          ),

          const SizedBox(height: 24),

          // ================= PHOTO ESSAYS =================

          buildSectionHeader("Photo Essays"),

          const SizedBox(height: 16),

          SizedBox(
            height: 280,

            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 14),
              itemCount: 2,

              separatorBuilder: (context, index) {
                return const SizedBox(width: 14);
              },

              itemBuilder: (context, index) {

                final List<Map<String, dynamic>> photoEssays = [
                  {
                    "image": "assets/photo1.png",
                    "title":
                    "JACK&JONES x Ranveer Singh for #DontHoldBack 3.0",
                  },
                  {
                    "image": "assets/photo2.png",
                    "title":
                    "From Yogathon here's a quick glimpse",
                  },
                ];

                final item = photoEssays[index];

                return buildLargeCard(
                  context: context,
                  image: item["image"],
                  title: item["title"],
                );
              },
            ),
          ),

          const SizedBox(height: 30),
        ],
      ),
    );
  }

  // ================= SECTION HEADER =================

  Widget buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14),

      child: Row(
        children: [

          Expanded(
            child: Row(
              children: [

                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                  ),
                ),

                const SizedBox(width: 8),

                Container(
                  width: 24,
                  height: 2,
                  color: Colors.red,
                ),
              ],
            ),
          ),

          const Text(
            "See more",
            style: TextStyle(
              fontSize: 11,
              color: Colors.black54,
            ),
          ),

          const SizedBox(width: 4),

          const Icon(
            Icons.arrow_forward_ios,
            size: 11,
            color: Colors.black54,
          ),
        ],
      ),
    );
  }

  // ================= LARGE CARD =================

  Widget buildLargeCard({
    required BuildContext context,
    required String image,
    required String title,
  }) {
    return Container(
      width: MediaQuery.of(context).size.width * 0.75,

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          ClipRRect(
            borderRadius: const BorderRadius.vertical(
              top: Radius.circular(14),
            ),

            child: Stack(
              alignment: Alignment.bottomLeft,
              children: [

                Image.asset(
                  image,
                  height: 180,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),

                Positioned(
                  left: 10,
                  bottom: 10,

                  child: Container(
                    padding: const EdgeInsets.all(6),

                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(6),
                    ),

                    child: const Icon(
                      Icons.pause,
                      size: 16,
                    ),
                  ),
                ),
              ],
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(12),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    height: 1.4,
                  ),
                ),

                const SizedBox(height: 8),

                const Text(
                  "#Lifestyle",
                  style: TextStyle(
                    color: Colors.black54,
                    fontSize: 11,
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