import 'package:flutter/material.dart';
import 'home_screen.dart';

class VerificationScreen extends StatefulWidget {
  const VerificationScreen({Key? key}) : super(key: key);

  @override
  State<VerificationScreen> createState() => _VerificationScreenState();
}

class _VerificationScreenState extends State<VerificationScreen> {
  final List<TextEditingController> _otpControllers = List.generate(4, (_) => TextEditingController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F0C20),
      appBar: AppBar(
        title: const Text("Mobile & CNIC Verification", style: TextStyle(fontWeight: FontWeight.bold, fontStyle: FontStyle.italic, color: Colors.white)),
        backgroundColor: const Color(0xFF1E102A),
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF0F0C20), Color(0xFF1E102A), Color(0xFF2A0826)],
          ),
        ),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Progress Bar
              Row(
                children: [
                  Expanded(child: Container(height: 6, decoration: BoxDecoration(color: const Color(0xFFFF2A6D), borderRadius: BorderRadius.circular(3)))),
                  const SizedBox(width: 6),
                  Expanded(child: Container(height: 6, decoration: BoxDecoration(color: const Color(0xFFFF2A6D), borderRadius: BorderRadius.circular(3)))),
                  const SizedBox(width: 6),
                  Expanded(child: Container(height: 6, decoration: BoxDecoration(color: const Color(0xFFFF2A6D), borderRadius: BorderRadius.circular(3)))),
                  const SizedBox(width: 6),
                  Expanded(child: Container(height: 6, decoration: BoxDecoration(color: const Color(0xFFFF2A6D), borderRadius: BorderRadius.circular(3)))),
                ],
              ),
              const SizedBox(height: 8),
              const Align(alignment: Alignment.centerLeft, child: Text("Step 4 of 4: Profile Safety & Verification", style: TextStyle(color: Colors.white70, fontSize: 13, fontStyle: FontStyle.italic, fontWeight: FontWeight.w500))),
              const SizedBox(height: 32),

              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.green.withValues(alpha: 0.2),
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.green, width: 2),
                ),
                child: const Icon(Icons.verified, size: 72, color: Colors.greenAccent),
              ),
              const SizedBox(height: 20),

              const Text(
                "Verify Mobile Number",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, fontStyle: FontStyle.italic, color: Colors.white),
              ),
              const SizedBox(height: 8),
              const Text(
                "We sent a 4-digit code to +92 300 1234567 to ensure genuine family proposals.",
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.white70, fontSize: 14, fontStyle: FontStyle.italic),
              ),
              const SizedBox(height: 32),

              // OTP Box Inputs
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: List.generate(4, (index) {
                  return SizedBox(
                    width: 55,
                    height: 60,
                    child: TextField(
                      controller: _otpControllers[index],
                      keyboardType: TextInputType.number,
                      textAlign: TextAlign.center,
                      maxLength: 1,
                      style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.white),
                      decoration: InputDecoration(
                        counterText: "",
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                        focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: Color(0xFFFF2A6D), width: 2)),
                        filled: true,
                        fillColor: const Color(0xFF1E102A),
                      ),
                      onChanged: (val) {
                        if (val.isNotEmpty && index < 3) {
                          FocusScope.of(context).nextFocus();
                        }
                      },
                    ),
                  );
                }),
              ),
              const SizedBox(height: 24),

              TextButton(
                onPressed: () {},
                child: const Text("Didn't receive code? Resend SMS OTP", style: TextStyle(color: Color(0xFFFF2A6D), fontWeight: FontWeight.bold, fontStyle: FontStyle.italic)),
              ),
              const SizedBox(height: 20),

              // ID / CNIC Verification Card
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xFF1E102A),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: const Color(0xFFFF2A6D).withValues(alpha: 0.3)),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.badge_outlined, color: Color(0xFFFF2A6D), size: 36),
                    const SizedBox(width: 12),
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("Government CNIC / Passport", style: TextStyle(fontWeight: FontWeight.bold, fontStyle: FontStyle.italic, fontSize: 15, color: Colors.white)),
                          SizedBox(height: 2),
                          Text("Upload CNIC for 100% Verified Profile Badge", style: TextStyle(color: Colors.white70, fontSize: 12, fontStyle: FontStyle.italic)),
                        ],
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.upload_file, color: Color(0xFFFF2A6D)),
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("CNIC Document Uploaded Successfully!")));
                      },
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 40),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(builder: (context) => const HomeScreen()),
                      (route) => false,
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFFF2A6D),
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                    elevation: 4,
                  ),
                  child: const Text("Complete & Start Exploring Proposals →", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, fontStyle: FontStyle.italic, color: Colors.white)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
