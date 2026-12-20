import 'package:flutter/material.dart';

class SecurityCenterScreen extends StatefulWidget {
  const SecurityCenterScreen({Key? key}) : super(key: key);

  @override
  State<SecurityCenterScreen> createState() => _SecurityCenterScreenState();
}

class _SecurityCenterScreenState extends State<SecurityCenterScreen> {
  bool _screenshotShield = true;
  bool _hidePhoneFromUnverified = true;
  bool _watermarkPhotos = true;
  bool _allowDirectCalls = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F0C20), // Dark Obsidian
      appBar: AppBar(
        title: const Text("CNIC Security & Privacy Center", style: TextStyle(fontWeight: FontWeight.bold, fontStyle: FontStyle.italic, color: Colors.white)),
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
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Security Badge Header
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(24),
                  gradient: const LinearGradient(
                    colors: [Color(0xFF1E102A), Color(0xFF2A0826)],
                  ),
                  border: Border.all(color: Colors.greenAccent.withValues(alpha: 0.4), width: 1.5),
                  boxShadow: const [
                    BoxShadow(color: Color(0x3300FF00), blurRadius: 15, offset: Offset(0, 5)),
                  ],
                ),
                child: const Row(
                  children: [
                    Icon(Icons.shield_outlined, color: Colors.greenAccent, size: 44),
                    SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("100% CNIC Protected Profile", style: TextStyle(color: Colors.white, fontSize: 17, fontWeight: FontWeight.bold, fontStyle: FontStyle.italic)),
                          SizedBox(height: 4),
                          Text("Your phone number, photos and family details are encrypted with strict privacy rules.", style: TextStyle(color: Colors.white70, fontSize: 12, fontStyle: FontStyle.italic)),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              const Text("Privacy & Safety Settings:", style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold, fontStyle: FontStyle.italic)),
              const SizedBox(height: 14),

              // Toggles
              _buildSwitchTile(
                title: "Screenshot & Screen Recording Shield",
                subtitle: "Blocks users from taking screenshots of your profile photos",
                value: _screenshotShield,
                onChanged: (val) => setState(() => _screenshotShield = val),
              ),
              _buildSwitchTile(
                title: "Watermark Bio-Data Photos",
                subtitle: "Applies 'Match Point Matrimony' watermark on all uploaded photos",
                value: _watermarkPhotos,
                onChanged: (val) => setState(() => _watermarkPhotos = val),
              ),
              _buildSwitchTile(
                title: "Hide +92 Mobile Number from Unverified Accounts",
                subtitle: "Only VIP accounts with verified CNIC badges can view numbers",
                value: _hidePhoneFromUnverified,
                onChanged: (val) => setState(() => _hidePhoneFromUnverified = val),
              ),
              _buildSwitchTile(
                title: "Allow Direct Phone Calls",
                subtitle: "Allow direct phone calls without sending proposal request first",
                value: _allowDirectCalls,
                onChanged: (val) => setState(() => _allowDirectCalls = val),
              ),
              const SizedBox(height: 24),

              // Emergency Report Button
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xFF1E102A),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: const Color(0xFFFF2A6D).withValues(alpha: 0.3)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Row(
                      children: [
                        Icon(Icons.report_problem_outlined, color: Color(0xFFFF2A6D), size: 24),
                        SizedBox(width: 8),
                        Text("Report Suspicious Profile / Fraud", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontStyle: FontStyle.italic, fontSize: 15)),
                      ],
                    ),
                    const SizedBox(height: 6),
                    const Text("Encountered fake bio-data or unprofessional behavior? Report directly to our KPK safety team.", style: TextStyle(color: Colors.white70, fontSize: 12, fontStyle: FontStyle.italic)),
                    const SizedBox(height: 12),
                    ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFFF2A6D)),
                      icon: const Icon(Icons.security, size: 16, color: Colors.white),
                      label: const Text("Report Safety Incident", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontStyle: FontStyle.italic)),
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Safety Desk notified. Our KPK team will review within 1 hour.")));
                      },
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSwitchTile({required String title, required String subtitle, required bool value, required ValueChanged<bool> onChanged}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: const Color(0xFF1E102A),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white12),
      ),
      child: SwitchListTile(
        activeThumbColor: const Color(0xFFFF2A6D),
        title: Text(title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontStyle: FontStyle.italic, fontSize: 14)),
        subtitle: Text(subtitle, style: const TextStyle(color: Colors.white54, fontSize: 12, fontStyle: FontStyle.italic)),
        value: value,
        onChanged: onChanged,
      ),
    );
  }
}
