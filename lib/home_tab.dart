import 'package:flutter/material.dart';
import 'package:first_app/home_data.dart';
import 'newdetails.dart';
import 'widgets/horizontal_card.dart';
import 'widgets/featured_card.dart';
import 'widgets/small_news_item.dart';

class HomeTab extends StatelessWidget {
  const HomeTab({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 12),

          // Horizontal Cards
          SizedBox(
            height: 120,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              itemCount: HomeData.horizontalNews.length,
              itemBuilder: (context, index) {
                return HorizontalCard(item: HomeData.horizontalNews[index]);
              },
            ),
          ),

          const SizedBox(height: 18),

          Column(
            children: [
              // Big Featured Card
              GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const NewsDetailsScreen()),
                  );
                },
                child: FeaturedCard(item: HomeData.featuredNews),
              ),

              const SizedBox(height: 20),

              // Small News List
              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: HomeData.smallNewsList.length,
                padding: const EdgeInsets.symmetric(horizontal: 14),
                itemBuilder: (context, index) {
                  return SmallNewsItem(item: HomeData.smallNewsList[index]);
                },
              ),

              const SizedBox(height: 24),

              // Latest News Section
              _buildLatestNewsSection(context),

              const SizedBox(height: 20),

              // Bottom News List
              _buildBottomNewsList(),

              const SizedBox(height: 24),

              // Advertisement
              _buildAdvertisement(),

              const SizedBox(height: 24),

              // IR Prime Section
              _buildIRPrimeSection(),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildLatestNewsSection(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                "Latest News",
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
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
        const SizedBox(height: 16),
        SizedBox(
          height: 320,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 14),
            itemCount: HomeData.latestNews.length,
            itemBuilder: (context, index) {
              final item = HomeData.latestNews[index];
              return Container(
                width: 260,
                margin: const EdgeInsets.only(right: 14),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: Colors.grey.shade300),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ClipRRect(
                      borderRadius: const BorderRadius.vertical(top: Radius.circular(14)),
                      child: Image.asset(item["image"], height: 220, width: double.infinity, fit: BoxFit.cover),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(14),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(item["title"], style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500, height: 1.4)),
                          const SizedBox(height: 10),
                          Text(item["tag"], style: const TextStyle(color: Colors.grey, fontSize: 13)),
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

  Widget _buildBottomNewsList() {
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: HomeData.bottomNewsList.length,
      padding: const EdgeInsets.symmetric(horizontal: 14),
      itemBuilder: (context, index) {
        final item = HomeData.bottomNewsList[index];
        return Container(
          padding: const EdgeInsets.symmetric(vertical: 18),
          decoration: const BoxDecoration(border: Border(bottom: BorderSide(color: Color(0xFFE5E5E5)))),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(item["title"], style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w500, height: 1.4)),
              const SizedBox(height: 10),
              Text(item["subtitle"], style: const TextStyle(color: Colors.black54, fontSize: 15, height: 1.5)),
            ],
          ),
        );
      },
    );
  }

  Widget _buildAdvertisement() {
    return Center(
      child: Column(
        children: [
          const Text("- Advertisement -", style: TextStyle(color: Colors.black54, fontSize: 13)),
          const SizedBox(height: 12),
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: Image.asset('assets/ad.png', width: 320, fit: BoxFit.cover),
          ),
        ],
      ),
    );
  }

  Widget _buildIRPrimeSection() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 14),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: const Color(0xFFFFF1F3), borderRadius: BorderRadius.circular(14)),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Container(
                    width: 42,
                    height: 42,
                    decoration: BoxDecoration(color: Colors.red, borderRadius: BorderRadius.circular(10)),
                    child: const Center(child: Text("IR", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18))),
                  ),
                  const SizedBox(width: 12),
                  const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("IR Prime", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                      SizedBox(height: 2),
                      Text("Top 3 stories of the day", style: TextStyle(color: Colors.black54, fontSize: 14)),
                    ],
                  ),
                ],
              ),
              Row(
                children: const [
                  Text("See more", style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500)),
                  SizedBox(width: 4),
                  Icon(Icons.arrow_forward_ios, size: 12),
                ],
              ),
            ],
          ),
          const SizedBox(height: 18),
          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: HomeData.irPrimeList.length,
            itemBuilder: (context, index) {
              final item = HomeData.irPrimeList[index];
              return Padding(
                padding: const EdgeInsets.only(bottom: 18),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Image.asset(item["image"], width: 82, height: 82, fit: BoxFit.cover),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.only(top: 8),
                        child: Text(item["title"], style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500, height: 1.4)),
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
}