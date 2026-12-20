import 'package:flutter/material.dart';

class HoroscopeMatchScreen extends StatefulWidget {
  const HoroscopeMatchScreen({Key? key}) : super(key: key);

  @override
  State<HoroscopeMatchScreen> createState() => _HoroscopeMatchScreenState();
}

class _HoroscopeMatchScreenState extends State<HoroscopeMatchScreen> {
  String _groomZodiac = "Virgo (Kanya)";
  String _brideZodiac = "Taurus (Vrishabha)";
  bool _isChecking = false;

  final List<String> _zodiacs = [
    "Aries (Mesh)",
    "Taurus (Vrishabha)",
    "Gemini (Mithun)",
    "Cancer (Kark)",
    "Leo (Simha)",
    "Virgo (Kanya)",
    "Libra (Tula)",
    "Scorpio (Vrishchik)",
    "Sagittarius (Dhanu)",
    "Capricorn (Makar)",
    "Aquarius (Kumbh)",
    "Pisces (Meen)"
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F0C20), // Dark Obsidian Night
      appBar: AppBar(
        title: const Text("Kundali & AI Matcher", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
        backgroundColor: const Color(0xFF1E102A),
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Top Header Glow Banner
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(24),
                gradient: const LinearGradient(
                  colors: [Color(0xFF2A0826), Color(0xFF4A0E4E)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                border: Border.all(color: const Color(0xFFFF2A6D).withValues(alpha: 0.4), width: 1.5),
                boxShadow: const [
                  BoxShadow(color: Color(0x66FF2A6D), blurRadius: 15, offset: Offset(0, 5)),
                ],
              ),
              child: const Row(
                children: [
                  Icon(Icons.auto_awesome, color: Color(0xFFFFD700), size: 42),
                  SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("36 Gunas & AI Astro Compatibility", style: TextStyle(color: Colors.white, fontSize: 17, fontWeight: FontWeight.bold)),
                        SizedBox(height: 4),
                        Text("Calculate horoscope, religion & lifestyle compatibility for marriage proposals.", style: TextStyle(color: Colors.white70, fontSize: 12)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Select Zodiac Selectors
            const Text("Select Zodiac / Rashi Signs:", style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
            const SizedBox(height: 14),

            Row(
              children: [
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: const Color(0xFF1E102A),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: const Color(0xFFFF2A6D).withValues(alpha: 0.3)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Row(
                          children: [
                            Icon(Icons.male, color: Colors.blueAccent, size: 20),
                            SizedBox(width: 6),
                            Text("Groom Rashi", style: TextStyle(color: Colors.white70, fontSize: 12, fontWeight: FontWeight.bold)),
                          ],
                        ),
                        const SizedBox(height: 8),
                        DropdownButtonFormField<String>(
                          initialValue: _groomZodiac,
                          dropdownColor: const Color(0xFF1E102A),
                          style: const TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.bold),
                          decoration: const InputDecoration(border: InputBorder.none),
                          items: _zodiacs.map((z) => DropdownMenuItem(value: z, child: Text(z))).toList(),
                          onChanged: (val) => setState(() => _groomZodiac = val!),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: const Color(0xFF1E102A),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: const Color(0xFFFF2A6D).withValues(alpha: 0.3)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Row(
                          children: [
                            Icon(Icons.female, color: Color(0xFFFF2A6D), size: 20),
                            SizedBox(width: 6),
                            Text("Bride Rashi", style: TextStyle(color: Colors.white70, fontSize: 12, fontWeight: FontWeight.bold)),
                          ],
                        ),
                        const SizedBox(height: 8),
                        DropdownButtonFormField<String>(
                          initialValue: _brideZodiac,
                          dropdownColor: const Color(0xFF1E102A),
                          style: const TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.bold),
                          decoration: const InputDecoration(border: InputBorder.none),
                          items: _zodiacs.map((z) => DropdownMenuItem(value: z, child: Text(z))).toList(),
                          onChanged: (val) => setState(() => _brideZodiac = val!),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),

            // Calculate Button
            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFFF2A6D),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                  elevation: 5,
                ),
                icon: const Icon(Icons.calculate_outlined, color: Colors.white),
                label: Text(
                  _isChecking ? "Calculating Gunas..." : "Calculate Kundali Compatibility →",
                  style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),
                ),
                onPressed: () {
                  setState(() => _isChecking = true);
                  Future.delayed(const Duration(milliseconds: 800), () {
                    if (!mounted) return;
                    setState(() {
                      _isChecking = false;
                    });
                    _showResultDialog(context);
                  });
                },
              ),
            ),
            const SizedBox(height: 28),

            // Score Breakdown Cards
            const Text("Live Compatibility Analysis:", style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
            const SizedBox(height: 14),

            _buildMetricTile("Kundali Gunas Match", "32 / 36 Gunas (90% Excellent)", Icons.stars, Colors.amber),
            _buildMetricTile("Family Values Alignment", "100% High Match", Icons.family_restroom, const Color(0xFFFF2A6D)),
            _buildMetricTile("Education & Lifestyle Match", "95% Compatible", Icons.school, Colors.blueAccent),
            _buildMetricTile("Manglik Status", "Non-Manglik Compatible", Icons.verified, Colors.green),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  Widget _buildMetricTile(String title, String score, IconData icon, Color color) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF1E102A),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: color.withValues(alpha: 0.3)),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(color: color.withValues(alpha: 0.15), shape: BoxShape.circle),
            child: Icon(icon, color: color, size: 24),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 15)),
                const SizedBox(height: 2),
                Text(score, style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 13)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _showResultDialog(BuildContext parentContext) {
    showDialog(
      context: parentContext,
      builder: (ctx) => AlertDialog(
        backgroundColor: const Color(0xFF1E102A),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        title: const Row(
          children: [
            Icon(Icons.workspace_premium, color: Colors.amber, size: 28),
            SizedBox(width: 8),
            Text("Match Result", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(color: Colors.green.withValues(alpha: 0.2), shape: BoxShape.circle),
              child: const Text("32/36", style: TextStyle(color: Colors.green, fontSize: 28, fontWeight: FontWeight.bold)),
            ),
            const SizedBox(height: 16),
            const Text("Excellent Match Score!", style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 6),
            Text("$_groomZodiac + $_brideZodiac are highly compatible for marriage according to Bio-Data & Astro principles.", textAlign: TextAlign.center, style: const TextStyle(color: Colors.white70, fontSize: 13)),
          ],
        ),
        actions: [
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFFF2A6D)),
            onPressed: () => Navigator.pop(ctx),
            child: const Text("Close", style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }
}
