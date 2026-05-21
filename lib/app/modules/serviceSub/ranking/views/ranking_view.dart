import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:life_boost_bd/app/core/config/app_config.dart';
import '../../../../../gen/assets.gen.dart';
import '../controllers/ranking_controller.dart';

class RankingView extends GetView<RankingController> {
  const RankingView({super.key});


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(
          'সেরা রেফার তালিকা',
        ),
      ),
      body: Obx(() {
        // লোডিং স্টেট
        if (controller.isLoading.value) {
          return const Center(
            child: CircularProgressIndicator(color: Color(0xFF1B4332)),
          );
        }

        // ডাটা না থাকলে
        if (controller.rankings.isEmpty) {
          return const Center(
            child: Text(
              "কোনো তথ্য পাওয়া যায়নি", // No Data Found -> কোনো তথ্য পাওয়া যায়নি
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
            ),
          );
        }

        var topThree = controller.rankings.take(3).toList();
        var restOfList = controller.rankings.skip(3).toList();

        return RefreshIndicator(
          onRefresh: () async => controller.getLeaderboard(),
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            child: Column(
              children: [
                const SizedBox(height: 20),
                const Text(
                  'সেরা তালিকা',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w900,
                    letterSpacing: 1.5,
                    color: Color(0xFF1B4332),
                  ),
                ),
                const SizedBox(height: 30),

                if (topThree.isNotEmpty)
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      // ২য় স্থান
                      if (topThree.length > 1)
                        _buildTopRankItem(
                          topThree[1]['name'] ?? 'নামহীন',
                          topThree[1]['total_referrals']?.toString() ?? '০',
                          topThree[1]['profile_image'],
                          2,
                        ),
                      // ১ম স্থান
                      if (topThree.isNotEmpty)
                        _buildTopRankItem(
                          topThree[0]['name'] ?? 'নামহীন',
                          topThree[0]['total_referrals']?.toString() ?? '০',
                          topThree[0]['profile_image'],
                          1,
                        ),
                      // ৩য় স্থান
                      if (topThree.length > 2)
                        _buildTopRankItem(
                          topThree[2]['name'] ?? 'নামহীন',
                          topThree[2]['total_referrals']?.toString() ?? '০',
                          topThree[2]['profile_image'],
                          3,
                        ),
                    ],
                  ),

                const SizedBox(height: 30),

                // বাকিদের তালিকা
                ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: restOfList.length,
                  itemBuilder: (context, index) {
                    var user = restOfList[index];
                    return _buildRankingListTile(
                      index + 4,
                      user['name'] ?? 'নামহীন',
                      user['total_referrals']?.toString() ?? '০',
                      user['profile_image'],
                    );
                  },
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        );
      }),
    );
  }

  // সেরা ৩ জনের আইটেম ডিজাইন
  Widget _buildTopRankItem(String name, String points, String? image, int rank) {
    double avatarSize = rank == 1 ? 45 : 35;

    // ইমেজ ইউআরএলটি এখানে জেনারেট এবং প্রিন্ট করা হচ্ছে
    String fullImageUrl = "${AppConfig.apiBaseUrl}/$image";
    print("Rank $rank - $name এর ইমেজ ইউআরএল: $fullImageUrl");

    return Column(
      children: [
        if (rank == 1) const Icon(Icons.stars, color: Colors.amber, size: 30),
        Text(
          '০$rank', // ইংরেজি সংখ্যাকে বাংলা করতে পারেন চাইলে
          style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.grey),
        ),
        const SizedBox(height: 8),
        CircleAvatar(
          radius: avatarSize + 4,
          backgroundColor: rank == 1 ? Colors.amber : const Color(0xFF1B4332),
          child: CircleAvatar(
            radius: avatarSize,
            backgroundColor: Colors.grey[200],
            backgroundImage: (image != null && image.isNotEmpty)
                ? NetworkImage("${AppConfig.apiBaseUrl}/$image") as ImageProvider
                : AssetImage(Assets.images.avatar.path), // আপনার প্রোফাইল ইমেজ পাথ চেক করুন
          ),
        ),
        const SizedBox(height: 10),
        SizedBox(
          width: 80,
          child: Text(
            name,
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
          ),
        ),
        Text(
          points,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.amber,
            fontSize: 18,
          ),
        ),
      ],
    );
  }

  // ৪ নম্বর থেকে বাকিদের লিস্ট ডিজাইন
  Widget _buildRankingListTile(int rank, String name, String points, String? image) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      decoration: BoxDecoration(
        color: const Color(0xFFF8F9FA),
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: ListTile(
        leading: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              rank < 10 ? '০$rank' : '$rank',
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const SizedBox(width: 15),
            CircleAvatar(
              radius: 20,
              backgroundColor: Colors.amber,
              child: CircleAvatar(
                radius: 18,
                backgroundColor: Colors.white,
                backgroundImage: (image != null && image.isNotEmpty)
                    ? NetworkImage("${AppConfig.apiBaseUrl}/$image")
                    :  AssetImage(Assets.images.avatar.path),
              ),
            ),
          ],
        ),
        title: Text(
          name,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              points,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 18,
                color: Color(0xFF1B4332),
              ),
            ),
            const SizedBox(width: 5),
            const Icon(Icons.people_alt_outlined, size: 16, color: Colors.grey),
          ],
        ),
      ),
    );
  }
}