import 'package:flutter/material.dart';
import 'package:life_boost_bd/gen/assets.gen.dart';

import '../../../../../core/helper/community_helper.dart';

class Community extends StatelessWidget {
  const Community({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "সকল কমিউনিটিতে যুক্ত থাকুন",
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 15),
          GridView.count(
            shrinkWrap: true,
            padding: EdgeInsets.zero,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisCount: 2,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
            childAspectRatio: 2.8, // বক্সের হাইট কন্ট্রোল করার জন্য
            children: [
              _buildCommunityItem(
                icon: Assets.icons.whatsapp.path,
                title: "হোয়াটসঅ্যাপ",
                subtitle: "যুক্ত থাকুন",
                onTap: () => CommunityHelper.openWhatsApp(),
              ),
              _buildCommunityItem(
                icon: Assets.icons.telegram.path,
                title: "টেলিগ্রাম গ্রুপ",
                subtitle: "আপডেট পেতে যুক্ত হন",
                onTap: () => CommunityHelper.openTelegram(),
              ),
              _buildCommunityItem(
                icon: Assets.icons.facebook.path,
                title: "ফেসবুক গ্রুপ",
                subtitle: "গ্রুপে যোগ দিন",
                onTap: () => CommunityHelper.openFacebook(),
              ),
              _buildCommunityItem(
                icon: Assets.icons.youtube.path,
                title: "ইউটিউব চ্যানেল",
                subtitle: "ভিডিও দেখুন",
                onTap: () => CommunityHelper.openYouTube(),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCommunityItem({
    required String icon,
    required String title,
    required String subtitle,
     Color? color,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey.shade200, width: 1.5),
        ),
        child: Row(
          children: [
            // আইকন পার্ট
            Container(
              height: 35,
              width: 35,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: color?.withValues(alpha: 0.1),
              ),
              child: Image.asset(icon,), // এখানে নির্দিষ্ট লোগো ব্যবহার করতে পারেন
            ),
            const SizedBox(width: 8),
            // টেক্সট পার্ট
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  Text(
                    subtitle,
                    style: TextStyle(
                      fontSize: 10,
                      color: Colors.grey.shade600,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            // ডান পাশের অ্যারো
            Icon(
              Icons.arrow_forward_ios,
              size: 12,
              color: color,
            ),
          ],
        ),
      ),
    );
  }
}