import 'package:flutter/material.dart';
import 'package:first_app/home_data.dart';
import 'widgets/trending_chip.dart';

class HomeTabPart2 extends StatelessWidget {
  const HomeTabPart2({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _buildWebSpecialsSection(),
        const SizedBox(height: 24),
        _buildTrendListSection(),
        const SizedBox(height: 24),
        _buildTrendingSection(),
        const SizedBox(height: 28),
        _buildLeadersInkSection(),
      ],
    );
  }

  Widget _buildWebSpecialsSection() {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text("Web Specials", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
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
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 14),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: const Color(0xFFEAEAEA)),
          ),
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(14),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Stack(
                    children: [
                      Image.asset(HomeData.webSpecial["image"], height: 230, width: double.infinity, fit: BoxFit.cover),
                      Container(
                        height: 230,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [Colors.transparent, Colors.black.withOpacity(0.65)],
                          ),
                        ),
                      ),
                      Positioned(
                        left: 14,
                        right: 14,
                        bottom: 14,
                        child: Text(HomeData.webSpecial["title"], style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w500, height: 1.4)),
                      ),
                    ],
                  ),
                ),
              ),
              ListView.separated(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: HomeData.webSpecialList.length,
                separatorBuilder: (context, index) => const Divider(height: 1, color: Color(0xFFEAEAEA)),
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
                    child: Row(
                      children: [
                        Container(width: 7, height: 7, decoration: const BoxDecoration(color: Colors.red, shape: BoxShape.circle)),
                        const SizedBox(width: 12),
                        Expanded(child: Text(HomeData.webSpecialList[index], style: const TextStyle(fontSize: 17, height: 1.4))),
                      ],
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildTrendListSection() {
    return SizedBox(
      height: 240,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 14),
        itemCount: HomeData.trendList.length,
        itemBuilder: (context, index) {
          final item = HomeData.trendList[index];
          return Container(
            width: 240,
            margin: const EdgeInsets.only(right: 14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.asset(item["image"], height: 160, width: double.infinity, fit: BoxFit.cover),
                ),
                const SizedBox(height: 12),
                Text(item["title"], style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w500, height: 1.4), maxLines: 2, overflow: TextOverflow.ellipsis),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildTrendingSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text("Trending", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
              const SizedBox(height: 6),
              Container(width: 28, height: 3, decoration: BoxDecoration(color: Colors.red, borderRadius: BorderRadius.circular(10))),
            ],
          ),
        ),
        const SizedBox(height: 18),
        SizedBox(
          height: 42,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 14),
            itemCount: HomeData.trendingList.length,
            itemBuilder: (context, index) {
              return Padding(
                padding: const EdgeInsets.only(right: 10),
                child: TrendingChip(text: HomeData.trendingList[index]),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildLeadersInkSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text("Leaders Ink", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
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
          height: 360,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 14),
            itemCount: HomeData.leadersInkList.length,
            itemBuilder: (context, index) {
              final item = HomeData.leadersInkList[index];
              return Container(
                width: 260,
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
                      child: Image.asset(item["image"], height: 180, width: double.infinity, fit: BoxFit.cover),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(14),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              CircleAvatar(radius: 18, backgroundImage: AssetImage(item["profile"])),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Text(item["title"], style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w500, height: 1.4), maxLines: 2, overflow: TextOverflow.ellipsis),
                              ),
                            ],
                          ),
                          const SizedBox(height: 16),
                          Text(item["description"], style: const TextStyle(color: Colors.black54, fontSize: 15, height: 1.5)),
                          const SizedBox(height: 16),
                          Text(item["author"], style: const TextStyle(color: Colors.grey, fontSize: 14)),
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
}