import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:life_boost_bd/app/core/theme/app_colors.dart';
import '../controllers/digital_services_controller.dart';

class DigitalServicesView extends GetView<DigitalServicesController> {
  const DigitalServicesView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFDF8F5),
      appBar: AppBar(
        title: const Text(
          'ডিজিটাল সার্ভিস সমূহ',
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
        child: Column(
          children: [


            RulesExpandableCard(),

            SizedBox(height: 15,),


            _buildServiceCard(
              title: "বুস্ট সার্ভিস",
              subtitle: "সোশ্যাল মিডিয়া গ্রোথ",
              emoji: "📱",
              cardColor: AppColors.primary.withValues(alpha: 0.1),
              textColor: Colors.black,
              subTextColor: Colors.black87,
              borderColor: AppColors.primary.withValues(alpha: 0.3),
              onTap: () => _showContactSheet(context, "বুস্ট সার্ভিস"),
            ),
            const SizedBox(height: 18),
            _buildServiceCard(
              title: "ডিজিটাল মার্কেটিং",
              subtitle: "এসইও, অ্যাডস, ক্যাম্পেইন",
              emoji: "📢",
              cardColor: const Color(0xFFE3F2FD),
              textColor: Colors.black87,
              subTextColor: Colors.black54,
              borderColor: Colors.blue.shade200,
              showTap: true,
              onTap: () => _showContactSheet(context, "ডিজিটাল মার্কেটিং"),
            ),
            const SizedBox(height: 18),
            _buildServiceCard(
              title: "ওয়েব ডেভেলপমেন্ট",
              subtitle: "সাইট, ল্যান্ডিং পেজ",
              emoji: "💻",
              cardColor: const Color(0xFFF1F8E9),
              textColor: Colors.black87,
              borderColor: Colors.green.shade200,
              subTextColor: Colors.black54,
              onTap: () => _showContactSheet(context, "ওয়েব ডেভেলপমেন্ট"),
            ),
            const SizedBox(height: 18),
            _buildServiceCard(
              title: "ফটো এডিটিং",
              subtitle: "লোগো ডিজাইন, ছবি রিটাচ",
              emoji: "📸",
              cardColor: const Color(0xFFFFF3E0),
              textColor: Colors.black87,
              borderColor: Colors.orange.shade200,
              subTextColor: Colors.black54,
              onTap: () => _showContactSheet(context, "ফটো এডিটিং"),
            ),
            const SizedBox(height: 18),
            _buildServiceCard(
              title: "ভিডিও এডিটিং",
              subtitle: "সিনেমাটিক, রিলস, শর্টস",
              emoji: "🎬",
              cardColor: const Color(0xFFFCE4EC),
              textColor: Colors.black87,
              borderColor: Colors.red.shade200,
              subTextColor: Colors.black54,
              onTap: () => _showContactSheet(context, "ভিডিও এডিটিং"),
            ),
          ],
        ),
      ),
    );
  }

  // বটম শীট দেখানোর ফাংশন
  void _showContactSheet(BuildContext context, String serviceName) {
    Get.bottomSheet(
      Container(
        padding: const EdgeInsets.all(20),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(30),
            topRight: Radius.circular(30),
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(color: Colors.grey[300], borderRadius: BorderRadius.circular(10)),
            ),
            const SizedBox(height: 20),
            Text(
              "$serviceName এর জন্য যোগাযোগ করুন",
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 25),
            _buildContactOption(
              icon: Icons.facebook,
              color: const Color(0xFF1877F2),
              title: "ফেসবুক",
              onTap: () {
               controller.openFacebook();
              },
            ),
            _buildContactOption(
              icon: Iconsax.call_calling,
              color: const Color(0xFF0088CC),
              title: "ইমো",
              onTap: () {
                controller.openImo();
              },
            ),
            _buildContactOption(
              icon: Iconsax.whatsapp,
              color: const Color(0xFF25D366),
              title: "হোয়াটসঅ্যাপ",
              onTap: () {
                controller.openWhatsApp();
              },
            ),
            const SizedBox(height: 10),
          ],
        ),
      ),
      isScrollControlled: true,
      isDismissible: true,
    );
  }

  Widget _buildContactOption({required IconData icon, required Color color, required String title, required VoidCallback onTap}) {
    return ListTile(
      leading: CircleAvatar(
        backgroundColor: color.withValues(alpha: 0.1),
        child: Icon(icon, color: color),
      ),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      onTap: onTap,
    );
  }

  Widget _buildServiceCard({
    required String title,
    required String subtitle,
    required String emoji,
    required Color cardColor,
    required Color textColor,
    required Color subTextColor,
    Color? borderColor,
    bool showTap = false,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(28),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(25),
        decoration: BoxDecoration(
          color: cardColor,
          borderRadius: BorderRadius.circular(20),
          border: borderColor != null ? Border.all(color: borderColor, width: 1.5) : null,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.04),
              blurRadius: 15,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Column(
          children: [
            Text(emoji, style: const TextStyle(fontSize: 45)),
            const SizedBox(height: 15),
            Text(title, style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800, color: textColor)),
            const SizedBox(height: 6),
            Text(subtitle, style: TextStyle(fontSize: 15, color: subTextColor, fontWeight: FontWeight.w500)),
          ],
        ),
      ),
    );
  }
}


class RulesExpandableCard extends StatefulWidget {
  const RulesExpandableCard({super.key});

  @override
  State<RulesExpandableCard> createState() =>
      _RulesExpandableCardState();
}

class _RulesExpandableCardState
    extends State<RulesExpandableCard> {
  bool isExpanded = false;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 350),
      curve: Curves.easeInOut,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        gradient: const LinearGradient(
          colors: [
            AppColors.primary,
            Color(0xff4B44D4),
          ],
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.deepPurple.withValues(alpha: 0.18),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// Header
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10),

                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.15),
                  shape: BoxShape.circle,
                ),

                child: const Icon(
                  Icons.campaign_rounded,
                  color: Colors.white,
                  size: 24,
                ),
              ),

              const SizedBox(width: 12),

              const Expanded(
                child: Text(
                  "ডিজিটাল সার্ভিস প্রজেক্ট – নিয়ম ও শর্তাবলী",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    height: 1.4,
                  ),
                ),
              ),
            ],
          ),



          const SizedBox(height: 14),

          /// Expand Button
          GestureDetector(
            onTap: () {
              setState(() {
                isExpanded = !isExpanded;
              });
            },

            child: Row(
              children: [
                Text(
                  isExpanded
                      ? "🔼 কম দেখুন"
                      : "👉 আরো বিস্তারিত জানুন",
                  style: const TextStyle(
                    color: Colors.amber,
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),

                const SizedBox(width: 6),

                AnimatedRotation(
                  turns: isExpanded ? 0.5 : 0,
                  duration: const Duration(milliseconds: 300),

                  child: const Icon(
                    Icons.keyboard_arrow_down_rounded,
                    color: Colors.amber,
                  ),
                ),
              ],
            ),
          ),

          /// Expanded Content
          AnimatedCrossFade(
            duration: const Duration(milliseconds: 350),

            crossFadeState: isExpanded
                ? CrossFadeState.showSecond
                : CrossFadeState.showFirst,

            firstChild: const SizedBox(),

            secondChild: Column(
              children: [
                const SizedBox(height: 18),

                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),

                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.10),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: Colors.white.withValues(alpha: 0.08),
                    ),
                  ),

                  child: Column(
                    crossAxisAlignment:
                    CrossAxisAlignment.start,

                    children: [


                      Container(
                        padding: const EdgeInsets.all(14),

                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.12),
                          borderRadius: BorderRadius.circular(18),
                        ),

                        child: const Text(
                          "✅ আমাদের যেকোনো ডিজিটাল সার্ভিস নিতে হলে প্রথমে সরাসরি ইনবক্সে যোগাযোগ করতে হবে।",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            height: 1.6,
                          ),
                        ),
                      ),

                      const SizedBox(height: 12),

                      const Text(
                        "📌 আপনার কাজ অনুযায়ী নির্ধারিত পেমেন্ট “সুরক্ষিত অর্ডার” প্রজেক্টের মাধ্যমে কাস্টমাইজ অর্ডার করে সম্পন্ন করতে হবে।",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          height: 1.7,
                        ),
                      ),

                      const SizedBox(height: 14),

                      const Text(
                        "📌 পেমেন্ট সম্পন্ন হওয়ার পর আপনার কাজ নির্ধারিত সময়ের মধ্যে সম্পূর্ণ করে দেওয়া হবে।",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          height: 1.7,
                        ),
                      ),

                      const SizedBox(height: 14),

                      const Text(
                        "⚠️ নিয়মনীতি ভঙ্গ, প্রতারণা বা অবৈধ কার্যক্রম করলে আপনার অ্যাকাউন্ট স্থায়ীভাবে বন্ধ করা হতে পারে।",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          height: 1.7,
                        ),
                      ),
                    ],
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