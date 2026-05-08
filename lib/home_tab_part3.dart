import 'package:flutter/material.dart';
import 'package:first_app/home_data.dart';

class HomeTabPart3 extends StatelessWidget {
  const HomeTabPart3({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _buildResearchSection(),
        const SizedBox(height: 28),
        _buildVideoWallSection(),
        const SizedBox(height: 24),
        _buildSecondAdvertisement(),
        const SizedBox(height: 28),
        _buildFashionLifestyleSection(),
        const SizedBox(height: 28),
        _buildBeautyWellnessSection(),
        const SizedBox(height: 24),
        _buildFoodBeverageSection(),
        const SizedBox(height: 28),
        _buildEcommerceSection(),
        const SizedBox(height: 28),
        _buildShoppingCentresSection(),
        const SizedBox(height: 24),
      ],
    );
  }

  Widget _buildResearchSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text("Research", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
              const SizedBox(height: 6),
              Container(width: 28, height: 3, decoration: BoxDecoration(color: Colors.red, borderRadius: BorderRadius.circular(10))),
            ],
          ),
        ),
        const SizedBox(height: 18),
        SizedBox(
          height: 130,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 14),
            itemCount: HomeData.researchList.length,
            itemBuilder: (context, index) {
              final item = HomeData.researchList[index];
              return Container(
                width: 320,
                margin: const EdgeInsets.only(right: 14),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: const Color(0xFFEAEAEA)),
                ),
                child: Row(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Image.asset(item["image"], width: 90, height: 90, fit: BoxFit.cover),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(item["title"], style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w500, height: 1.4), maxLines: 3, overflow: TextOverflow.ellipsis),
                          const SizedBox(height: 10),
                          Text(item["category"], style: const TextStyle(color: Colors.red, fontSize: 13, fontWeight: FontWeight.w500)),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildVideoWallSection() {
    return Container(
      color: Colors.black,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text("IR Video Wall", style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 6),
                  Container(width: 28, height: 3, decoration: BoxDecoration(color: Colors.red, borderRadius: BorderRadius.circular(10))),
                ],
              ),
              Row(
                children: const [
                  Text("See more", style: TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.w500)),
                  SizedBox(width: 4),
                  Icon(Icons.arrow_forward_ios, size: 12, color: Colors.white),
                ],
              ),
            ],
          ),
          const SizedBox(height: 20),
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Stack(
              children: [
                Image.asset(HomeData.videoWall["image"], height: 220, width: double.infinity, fit: BoxFit.cover),
                Positioned(
                  left: 12,
                  bottom: 12,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(6)),
                    child: Row(
                      children: [
                        const Icon(Icons.play_arrow, size: 18, color: Colors.red),
                        const SizedBox(width: 4),
                        Text(HomeData.videoWall["duration"], style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500)),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSecondAdvertisement() {
    return Center(
      child: Column(
        children: [
          const Text("- Advertisement -", style: TextStyle(color: Colors.black54, fontSize: 13)),
          const SizedBox(height: 12),
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: Image.asset(HomeData.advertisementData["image"], width: 320, fit: BoxFit.cover),
          ),
        ],
      ),
    );
  }

  Widget _buildFashionLifestyleSection() {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text("Fashion & Lifestyle", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
              Row(
                children: const [
                  Text("See more", style: TextStyle(fontSize: 13, fontWeight: FontWeight.w500)),
                  SizedBox(width: 4),
                  Icon(Icons.arrow_forward_ios, size: 12),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 18),
        ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: HomeData.fashionLifestyleList.length,
          padding: const EdgeInsets.symmetric(horizontal: 14),
          itemBuilder: (context, index) {
            final item = HomeData.fashionLifestyleList[index];
            return Container(
              margin: const EdgeInsets.only(bottom: 18),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.asset(item["image"], width: 110, height: 110, fit: BoxFit.cover),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        RichText(
                          text: TextSpan(
                            children: [
                              TextSpan(text: item["category"], style: const TextStyle(color: Colors.red, fontSize: 12, fontWeight: FontWeight.bold)),
                              const TextSpan(text: " | FASHION", style: TextStyle(color: Colors.grey, fontSize: 12)),
                            ],
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(item["title"], style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w500, height: 1.4), maxLines: 2, overflow: TextOverflow.ellipsis),
                        const SizedBox(height: 8),
                        Text(item["description"], style: const TextStyle(color: Colors.black54, fontSize: 14, height: 1.5), maxLines: 2, overflow: TextOverflow.ellipsis),
                        const SizedBox(height: 10),
                        Text(item["tag"], style: const TextStyle(color: Colors.black54, fontSize: 13)),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ],
    );
  }

  Widget _buildBeautyWellnessSection() {
    return Container(
      color: const Color(0xFFF7F7F7),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 20),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text("Beauty & Wellness", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
              Row(
                children: const [
                  Text("See more", style: TextStyle(fontSize: 13, fontWeight: FontWeight.w500)),
                  SizedBox(width: 4),
                  Icon(Icons.arrow_forward_ios, size: 12),
                ],
              ),
            ],
          ),
          const SizedBox(height: 20),
          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: HomeData.beautyList.length,
            itemBuilder: (context, index) {
              final item = HomeData.beautyList[index];
              return Container(
                margin: const EdgeInsets.only(bottom: 18),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                           RichText(
                            text: TextSpan(
                              children: [
                                TextSpan(text: "Beauty", style: TextStyle(color: Colors.red, fontSize: 13, fontWeight: FontWeight.bold)),
                                TextSpan(text: " • NEWS", style: TextStyle(color: Colors.grey, fontSize: 13)),
                              ],
                            ),
                          ),
                          const SizedBox(height: 10),
                          Text(item["title"], style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w500, height: 1.4)),
                        ],
                      ),
                    ),
                    const SizedBox(width: 16),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Image.asset(item["image"], width: 90, height: 90, fit: BoxFit.cover),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildFoodBeverageSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text("Food & Beverage", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 6),
                  Container(width: 28, height: 3, decoration: BoxDecoration(color: Colors.red, borderRadius: BorderRadius.circular(10))),
                ],
              ),
              Row(
                children: const [
                  Text("See more", style: TextStyle(fontSize: 13, fontWeight: FontWeight.w500)),
                  SizedBox(width: 4),
                  Icon(Icons.arrow_forward_ios, size: 12),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 18),
        SizedBox(
          height: 280,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 14),
            itemCount: HomeData.foodList.length,
            itemBuilder: (context, index) {
              final item = HomeData.foodList[index];
              return Container(
                width: 250,
                margin: const EdgeInsets.only(right: 14),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: const Color(0xFFEAEAEA)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ClipRRect(
                      borderRadius: const BorderRadius.vertical(top: Radius.circular(14)),
                      child: Image.asset(item["image"], height: 170, width: double.infinity, fit: BoxFit.cover),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(14),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(item["title"], style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w500, height: 1.4)),
                          const SizedBox(height: 10),
                          Text(item["tag"], style: const TextStyle(color: Colors.black54, fontSize: 13)),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildEcommerceSection() {
    return Container(
      color: const Color(0xFFF7F7F7),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
           RichText(
            text: TextSpan(
              children: [
                TextSpan(text: "Ecommerce", style: TextStyle(color: Colors.red, fontSize: 20, fontWeight: FontWeight.bold)),
                TextSpan(text: "   People   D2C Revenue Buzz", style: TextStyle(color: Colors.grey, fontSize: 16)),
              ],
            ),
          ),
          const SizedBox(height: 18),
          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: HomeData.ecommerceList.length,
            itemBuilder: (context, index) {
              final item = HomeData.ecommerceList[index];
              return Container(
                margin: const EdgeInsets.only(bottom: 18),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Image.asset(item["image"], width: 90, height: 90, fit: BoxFit.cover),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          RichText(
                            text: TextSpan(
                              children: [
                                TextSpan(text: item["category"], style: const TextStyle(color: Colors.red, fontSize: 12, fontWeight: FontWeight.bold)),
                                const TextSpan(text: " | D2C", style: TextStyle(color: Colors.grey, fontSize: 12)),
                              ],
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(item["title"], style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500, height: 1.4), maxLines: 2, overflow: TextOverflow.ellipsis),
                          const SizedBox(height: 8),
                          Text(item["description"], style: const TextStyle(color: Colors.black54, fontSize: 13, height: 1.5), maxLines: 2, overflow: TextOverflow.ellipsis),
                          const SizedBox(height: 8),
                          Text(item["tag"], style: const TextStyle(color: Colors.black54, fontSize: 12)),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildShoppingCentresSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 14),
          child: Text("Shopping Centres", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
        ),
        const SizedBox(height: 6),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14),
          child: Container(width: 28, height: 3, decoration: BoxDecoration(color: Colors.red, borderRadius: BorderRadius.circular(10))),
        ),
        const SizedBox(height: 18),
        ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: 14),
          itemCount: HomeData.shoppingCentreList.length,
          itemBuilder: (context, index) {
            final item = HomeData.shoppingCentreList[index];
            return Container(
              margin: const EdgeInsets.only(bottom: 18),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.asset(item["image"], width: 110, height: 110, fit: BoxFit.cover),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                         RichText(
                          text: TextSpan(
                            children: [
                              TextSpan(text: "SELECT CITYWALK", style: TextStyle(color: Colors.red, fontSize: 12, fontWeight: FontWeight.bold)),
                              TextSpan(text: " | LIFESTYLE", style: TextStyle(color: Colors.grey, fontSize: 12)),
                            ],
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(item["title"], style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w500, height: 1.4)),
                        const SizedBox(height: 8),
                        const Text("The new stores spread across premium locations...", style: TextStyle(color: Colors.black54, fontSize: 13, height: 1.5)),
                        const SizedBox(height: 10),
                        const Text("#fashion", style: TextStyle(color: Colors.black54, fontSize: 12)),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ],
    );
  }
}