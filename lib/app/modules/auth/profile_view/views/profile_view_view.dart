import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:life_boost_bd/app/widgets/common/custom_toast.dart';
import 'package:life_boost_bd/gen/assets.gen.dart';
import '../controllers/profile_view_controller.dart';

class ProfileViewView extends GetView<ProfileViewController> {
  const ProfileViewView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('আমার প্রোফাইল'),
        elevation: 0,
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        var user = controller.userData;

        return RefreshIndicator(
          onRefresh: () => controller.fetchUserProfile(),
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [

                Center(
                  child: CircleAvatar(
                    radius: 50,
                    backgroundColor: Colors.grey[200],
                    backgroundImage: user['profile_image'] != null
                        ? NetworkImage(user['profile_image'])
                        : null,
                    child: user['profile_image'] == null
                        ?  Image.asset(Assets.images.avatar.path,)
                        : null,
                  ),
                ),




                const SizedBox(height: 15),
                Text(
                  user['name'] ?? "User Name",
                  style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),
                Text(user['phone'] ?? "", style: const TextStyle(color: Colors.grey)),
                const SizedBox(height: 25),

                // ব্যালেন্স সেকশন (Card Design)
                Row(
                  children: [
                    _buildBalanceCard("মেইন ব্যালেন্স", "${user['main_balance']} ৳", Colors.green),
                    const SizedBox(width: 15),
                    _buildBalanceCard("ডিপোজিট", "${user['deposit_balance']} ৳", Colors.blue),
                  ],
                ),

                const SizedBox(height: 30),

                // অন্যান্য তথ্য
                _buildInfoTile(Icons.email, "ইমেইল", user['email']),
                _buildInfoTile(Icons.location_on, "ঠিকানা", user['address']),
                _buildInfoTile(Icons.flag, "দেশ", user['country']),
                _buildInfoTile(Icons.person_outline, "লিঙ্গ", user['gender']),
                _buildInfoTile(Icons.qr_code, "রেফার কোড", user['refer_code'], isCopyable: true),

                const SizedBox(height: 20),

                Container(
                  margin: const EdgeInsets.symmetric(vertical: 10),
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                  decoration: BoxDecoration(
                    // হালকা শ্যাডো এবং বর্ডার দিয়ে প্রিমিয়াম লুক
                    color: user['is_verified'] == true
                        ? Colors.green.withOpacity(0.1)
                        : Colors.orange.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(30),
                    border: Border.all(
                      color: user['is_verified'] == true
                          ? Colors.green.withOpacity(0.5)
                          : Colors.orange.withOpacity(0.5),
                      width: 1.5,
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        user['is_verified'] == true
                            ? Icons.verified_rounded
                            : Icons.pending_actions_rounded,
                        size: 18,
                        color: user['is_verified'] == true ? Colors.green : Colors.orange,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        user['is_verified'] == true ? "Verified Account" : "Verification Pending",
                        style: TextStyle(
                          color: user['is_verified'] == true ? Colors.green[700] : Colors.orange[800],
                          fontWeight: FontWeight.w700,
                          fontSize: 14,
                          letterSpacing: 0.5,
                        ),
                      ),
                    ],
                  ),
                ),




              ],
            ),
          ),
        );
      }),
    );
  }

  // ব্যালেন্স কার্ড উইজেট
  Widget _buildBalanceCard(String title, String amount, Color color) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(15),
          border: Border.all(color: color.withOpacity(0.3)),
        ),
        child: Column(
          children: [
            Text(title, style: TextStyle(fontSize: 12, color: color)),
            const SizedBox(height: 5),
            Text(amount, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: color)),
          ],
        ),
      ),
    );
  }


  Widget _buildInfoTile(IconData icon, String title, String? value, {bool isCopyable = false}) {
    return ListTile(
      leading: Icon(icon, color: Colors.blueGrey),
      title: Text(title, style: const TextStyle(fontSize: 13, color: Colors.grey)),
      subtitle: Text(value ?? "N/A", style: const TextStyle(fontSize: 16, color: Colors.black87)),
      trailing: isCopyable ? const Icon(Icons.copy, size: 18, color: Colors.blue) : null,
      onTap: isCopyable && value != null
          ? () {
        // ১. ক্লিপবোর্ডে ডাটা কপি করা
        Clipboard.setData(ClipboardData(text: value));

        // ২. ইউজারকে জানানো (Feedback)
        AppToast.show("রেফার কোড কপি করা হয়েছে!");

        // অথবা GetX এর ডিফল্ট স্নাকবার ব্যবহার করতে পারেন
        // Get.snackbar("সফল", "কোড কপি হয়েছে", snackPosition: SnackPosition.BOTTOM);
      }
          : null,
    );
  }



}