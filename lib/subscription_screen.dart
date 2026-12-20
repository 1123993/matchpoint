import 'package:flutter/material.dart';
import 'firebase_firestore_service.dart';

class SubscriptionScreen extends StatefulWidget {
  const SubscriptionScreen({Key? key}) : super(key: key);

  @override
  State<SubscriptionScreen> createState() => _SubscriptionScreenState();
}

class _SubscriptionScreenState extends State<SubscriptionScreen> {
  String _selectedPlan = "Gold (3 Months)";

  final List<Map<String, dynamic>> _plans = [
    {
      "name": "Gold (3 Months)",
      "price": "PKR 4,999",
      "popular": false,
      "features": [
        "View 50 Verified Phone Numbers (+92)",
        "Direct Express Interest & Chat",
        "CNIC Verified Badge",
        "3 Months VIP Validity",
      ],
    },
    {
      "name": "Diamond (6 Months)",
      "price": "PKR 8,999",
      "popular": true,
      "features": [
        "Unlimited Verified Family Contacts",
        "Direct Phone Call Access",
        "Top Proposal Placement",
        "Astro Kundali Matcher Included",
        "6 Months VIP Validity",
      ],
    },
    {
      "name": "Platinum Lifetime",
      "price": "PKR 14,999",
      "popular": false,
      "features": [
        "Lifetime Unlimited Access",
        "Personalized KPK Marriage Counselor",
        "100% Privacy Protection & Screenshot Shield",
        "Priority Family Introductions",
      ],
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F0C20),
      appBar: AppBar(
        title: const Text("VIP Marriage Membership (Collection 5)", style: TextStyle(fontWeight: FontWeight.bold, fontStyle: FontStyle.italic, color: Colors.white)),
        backgroundColor: const Color(0xFF1E102A),
        elevation: 0.5,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Upgrade to VIP Matrimony Plan",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, fontStyle: FontStyle.italic, color: Colors.white),
            ),
            const SizedBox(height: 6),
            const Text(
              "Connect directly with verified families in Peshawar, KPK & Pakistan. Synced with Firestore Collection 5 ✓",
              style: TextStyle(fontSize: 13, color: Colors.white70, fontStyle: FontStyle.italic),
            ),
            const SizedBox(height: 24),

            Column(
              children: _plans.map((plan) {
                final isSelected = _selectedPlan == plan["name"];
                return Container(
                  margin: const EdgeInsets.only(bottom: 16),
                  decoration: BoxDecoration(
                    color: const Color(0xFF1E102A),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: isSelected ? const Color(0xFFFF2A6D) : Colors.white12, width: isSelected ? 2 : 1),
                    boxShadow: [
                      if (isSelected) const BoxShadow(color: Color(0x44FF2A6D), blurRadius: 10, offset: Offset(0, 4)),
                    ],
                  ),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(20),
                    onTap: () => setState(() => _selectedPlan = plan["name"]),
                    child: Padding(
                      padding: const EdgeInsets.all(18.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(plan["name"], style: const TextStyle(color: Colors.white, fontSize: 17, fontWeight: FontWeight.bold, fontStyle: FontStyle.italic)),
                              Text(plan["price"], style: const TextStyle(color: Color(0xFFFFD700), fontSize: 18, fontWeight: FontWeight.bold, fontStyle: FontStyle.italic)),
                            ],
                          ),
                          const Divider(color: Colors.white12, height: 20),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: (plan["features"] as List<String>).map((feat) {
                              return Padding(
                                padding: const EdgeInsets.only(bottom: 6.0),
                                child: Row(
                                  children: [
                                    const Icon(Icons.check_circle, color: Color(0xFFFF2A6D), size: 16),
                                    const SizedBox(width: 8),
                                    Text(feat, style: const TextStyle(color: Colors.white70, fontSize: 13, fontStyle: FontStyle.italic)),
                                  ],
                                ),
                              );
                            }).toList(),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 20),

            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFFF2A6D), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30))),
                onPressed: _subscribe,
                child: const Text("Subscribe Now & Save to Collection 5 →", style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold, fontStyle: FontStyle.italic)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _subscribe() async {
    final expiry = DateTime.now().add(const Duration(days: 90)).toIso8601String().split('T')[0];

    // Save directly to Collection 5
    await FirebaseFirestoreService.saveVipSubscription(
      planName: _selectedPlan,
      expiryDate: expiry,
      status: "active",
    );

    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Subscribed to $_selectedPlan! Saved to Cloud Firestore Collection '5'.")),
    );
  }
}
