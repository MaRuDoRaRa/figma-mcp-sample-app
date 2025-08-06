import 'package:flutter/material.dart';
import '../components/custom_button.dart';
import '../components/progress_bar.dart';
import '../models/onboarding_page.dart';
import 'login_screen.dart';
import 'personal_details_screen.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<OnboardingPage> _pages = [
    const OnboardingPage(
      title: 'SPEED',
      heading: 'Do it once,\ndo it fast',
      description: 'Maecenas donec eget sagittis adipiscing adipiscing. Semper sapien amet, aliquet porttitor parturient nisl, nisi tempor. Sed ut donec nulla turpis nunc sem praesent elementum. Felis.',
      highlightedText: 'fast',
    ),
    const OnboardingPage(
      title: 'EASY TRACKING',
      heading: 'Control your future',
      description: 'Non, pellentesque eu eu malesuada aliquam dictumst dolor tortor et. Volutpat morbi faucibus nunc, gravida viverra suspendisse sed sem enim.',
      highlightedText: 'future',
    ),
    const OnboardingPage(
      title: 'ANYTIME',
      heading: 'Ready for anything',
      description: 'Erat sed aliquam vulputate commodo, aenean vitae lacus. Id sed aenean et nunc ut.',
      highlightedText: 'anything',
    ),
  ];

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _onRegisterPressed() {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(
        builder: (context) => const PersonalDetailsScreen(),
      ),
    );
  }

  void _onAlreadyHaveAccountPressed() {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(
        builder: (context) => const LoginScreen(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Column(
          children: [
            // プログレスバー
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: ProgressBar(
                totalSteps: 3,
                currentStep: _currentPage + 1,
              ),
            ),

            const SizedBox(height: 40),

            // ページビュー
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                onPageChanged: (index) {
                  setState(() {
                    _currentPage = index;
                  });
                },
                itemCount: _pages.length,
                itemBuilder: (context, index) {
                  return _buildOnboardingPage(_pages[index]);
                },
              ),
            ),

            // ボタン
            Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                children: [
                  CustomButton(
                    text: 'Register Now',
                    onPressed: _onRegisterPressed,
                    backgroundColor: const Color(0xFFD6D3FF),
                    textColor: const Color(0xFF262626),
                    borderColor: const Color(0xFF262626),
                    borderRadius: 2222,
                  ),
                  const SizedBox(height: 8),
                  CustomButton(
                    text: 'Already have an account',
                    onPressed: _onAlreadyHaveAccountPressed,
                    backgroundColor: Colors.transparent,
                    textColor: Colors.white,
                    borderColor: const Color(0xFF4D4D4D),
                    borderRadius: 2222,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOnboardingPage(OnboardingPage page) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 40),
          
          // タイトル
          Text(
            page.title,
            style: const TextStyle(
              color: Color(0xFFF7F7F7),
              fontSize: 13,
              fontFamily: 'Inter',
              fontWeight: FontWeight.w600,
              letterSpacing: 0.5,
            ),
          ),
          
          const SizedBox(height: 28),
          
          // 見出し
          RichText(
            text: TextSpan(
              style: const TextStyle(
                color: Color(0xFFF7F7F7),
                fontSize: 29,
                fontFamily: 'Inter',
                fontWeight: FontWeight.w600,
                height: 1.2,
              ),
              children: _buildHighlightedText(page.heading, page.highlightedText),
            ),
          ),
          
          const SizedBox(height: 24),
          
          // 説明
          Text(
            page.description,
            style: const TextStyle(
              color: Color(0xFFF7F7F7),
              fontSize: 16,
              fontFamily: 'Inter',
              fontWeight: FontWeight.w400,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }

  List<TextSpan> _buildHighlightedText(String text, String highlightedText) {
    final parts = text.split(highlightedText);
    final spans = <TextSpan>[];
    
    for (int i = 0; i < parts.length; i++) {
      if (parts[i].isNotEmpty) {
        spans.add(TextSpan(text: parts[i]));
      }
      if (i < parts.length - 1) {
        spans.add(
          TextSpan(
            text: highlightedText,
            style: const TextStyle(
              color: Color(0xFFF2FF53),
              shadows: [
                Shadow(
                  color: Color(0x1A000000),
                  offset: Offset(0, 0),
                  blurRadius: 1,
                ),
                Shadow(
                  color: Color(0x1FF2FF53),
                  offset: Offset(0, 2),
                  blurRadius: 6,
                ),
                Shadow(
                  color: Color(0x2EF2FF53),
                  offset: Offset(0, 10),
                  blurRadius: 20,
                ),
              ],
            ),
          ),
        );
      }
    }
    
    return spans;
  }
} 