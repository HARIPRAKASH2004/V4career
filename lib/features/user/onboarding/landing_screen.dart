import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../auth/login_screen.dart';
import 'dart:math' as math;

class LandingScreen extends StatefulWidget {
  const LandingScreen({super.key});

  @override
  State<LandingScreen> createState() => _LandingScreenState();
}

class _LandingScreenState extends State<LandingScreen> with TickerProviderStateMixin {
  final PageController _pageController = PageController();
  int _currentPage = 0;
  late AnimationController _floatController;

  final List<Map<String, dynamic>> _onboardingData = [
    {
      "title": "Find your perfect\nCareer Path",
      "highlight": "Career Path",
      "subtitle": "Join millions of professionals learning new skills and finding their dream jobs with V4Career.",
      "image": "assets/images/graduate.png",
      "color": const Color(0xFFFF6F3D),
    },
    {
      "title": "Master In-Demand\nTrending Skills",
      "highlight": "Trending Skills",
      "subtitle": "From GenAI to Full Stack Development, get expert-led training on the hottest technologies.",
      "image": "assets/images/trending_skills.png",
      "color": const Color(0xFF1E5EFF),
    },
    {
      "title": "Join a Community of\nTop Achievers",
      "highlight": "Top Achievers",
      "subtitle": "Get placed in top MNCs with our dedicated placement assistance and mock interviews.",
      "image": "assets/images/success_community.png",
      "color": const Color(0xFF10B981),
    },
  ];

  @override
  void initState() {
    super.initState();
    _floatController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _pageController.dispose();
    _floatController.dispose();
    super.dispose();
  }

  void _nextPage() {
    if (_currentPage < _onboardingData.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOut,
      );
    } else {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const LoginScreen()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isSmallScreen = size.height < 700;

    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          // Background Decor (Dynamic Color)
          AnimatedPositioned(
            duration: const Duration(milliseconds: 500),
            top: -100,
            right: -100,
            child: Container(
              width: 300,
              height: 300,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: _onboardingData[_currentPage]['color'].withOpacity(0.1),
              ),
            ),
          ),
          
          SafeArea(
            child: Column(
              children: [
                SizedBox(height: isSmallScreen ? 10 : 20),
                
                // Logo
                Image.asset('assets/images/logo.png', height: isSmallScreen ? 32 : 40),

                Expanded(
                  child: PageView.builder(
                    controller: _pageController,
                    onPageChanged: (index) {
                      setState(() {
                        _currentPage = index;
                      });
                    },
                    itemCount: _onboardingData.length,
                    itemBuilder: (context, index) {
                      return _buildPageItems(
                        context, 
                        _onboardingData[index], 
                        isSmallScreen
                      );
                    },
                  ),
                ),

                // Bottom Section: Indicators & Button
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
                  child: Column(
                    children: [
                      // Indicators
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: List.generate(
                          _onboardingData.length,
                          (index) => AnimatedContainer(
                            duration: const Duration(milliseconds: 300),
                            margin: const EdgeInsets.symmetric(horizontal: 4),
                            height: 8,
                            width: _currentPage == index ? 24 : 8,
                            decoration: BoxDecoration(
                              color: _currentPage == index 
                                ? _onboardingData[index]['color'] 
                                : Colors.grey.shade300,
                              borderRadius: BorderRadius.circular(4),
                            ),
                          ),
                        ),
                      ),
                      
                      const SizedBox(height: 32),

                      // Main Button
                      Container(
                        width: double.infinity,
                        height: 56,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16),
                          gradient: LinearGradient(
                            colors: [
                              _onboardingData[_currentPage]['color'],
                              _onboardingData[_currentPage]['color'].withOpacity(0.8)
                            ],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: _onboardingData[_currentPage]['color'].withOpacity(0.3),
                              blurRadius: 20,
                              offset: const Offset(0, 10),
                            ),
                          ],
                        ),
                        child: ElevatedButton(
                          onPressed: _nextPage,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.transparent,
                            shadowColor: Colors.transparent,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                          ),
                          child: Text(
                            _currentPage == _onboardingData.length - 1 ? "Get Started" : "Next",
                            style: GoogleFonts.inter(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),

                      if (_currentPage != _onboardingData.length - 1)
                        Padding(
                          padding: const EdgeInsets.only(top: 16),
                          child: TextButton(
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(builder: (context) => const LoginScreen()),
                              );
                            },
                            child: Text(
                              "Skip",
                              style: GoogleFonts.inter(
                                color: Colors.grey.shade500,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        )
                      else 
                        const SizedBox(height: 48), // Spacer to keep layout substantial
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

  Widget _buildPageItems(BuildContext context, Map<String, dynamic> data, bool isSmallScreen) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Floating Image
          Expanded(
            flex: 3,
            child: AnimatedBuilder(
              animation: _floatController,
              builder: (context, child) {
                return Transform.translate(
                  offset: Offset(0, math.sin(_floatController.value * 2 * math.pi) * 10),
                  child: child,
                );
              },
              child: Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [
                      data['color'].withOpacity(0.1),
                      Colors.transparent
                    ],
                    radius: 0.7,
                  ),
                ),
                child: Image.asset(
                  data['image'],
                  fit: BoxFit.contain,
                ),
              ),
            ),
          ),

          const SizedBox(height: 20),

          // Text Content
          Expanded(
            flex: 2,
            child: Column(
              children: [
                RichText(
                  textAlign: TextAlign.center,
                  text: TextSpan(
                    style: GoogleFonts.poppins(
                      fontSize: isSmallScreen ? 24 : 28,
                      fontWeight: FontWeight.bold,
                      color: const Color(0xFF1E293B),
                      height: 1.2,
                    ),
                    children: _parseTitle(data['title'], data['highlight'], data['color']),
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  data['subtitle'],
                  textAlign: TextAlign.center,
                  style: GoogleFonts.inter(
                    fontSize: isSmallScreen ? 14 : 15,
                    color: Colors.grey.shade600,
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  List<TextSpan> _parseTitle(String title, String highlight, Color color) {
    List<TextSpan> spans = [];
    int startIndex = title.indexOf(highlight);
    
    if (startIndex == -1) {
      return [TextSpan(text: title)];
    }

    if (startIndex > 0) {
      spans.add(TextSpan(text: title.substring(0, startIndex)));
    }

    spans.add(TextSpan(
      text: highlight,
      style: TextStyle(color: color),
    ));

    if (startIndex + highlight.length < title.length) {
      spans.add(TextSpan(text: title.substring(startIndex + highlight.length)));
    }

    return spans;
  }
}
