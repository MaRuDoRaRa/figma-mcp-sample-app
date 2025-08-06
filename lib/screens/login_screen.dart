import 'package:flutter/material.dart';
import '../components/custom_button.dart';
import '../components/custom_input_field.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _onLoginPressed() {
    // ログイン処理
    // TODO: 実装予定
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          // メインコンテンツ
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const SizedBox(height: 100), // ロゴのスペース
                const SizedBox(height: 80),
                
                // 入力フィールド
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Column(
                    children: [
                      CustomInputField(
                        controller: _emailController,
                        hintText: 'email',
                      ),
                      const SizedBox(height: 16),
                      CustomInputField(
                        controller: _passwordController,
                        hintText: 'password',
                        isPassword: true,
                      ),
                    ],
                  ),
                ),
                
                const SizedBox(height: 30),
                
                // ボタンとライセンス情報
                Column(
                  children: [
                    CustomButton(
                      text: 'ログイン',
                      onPressed: _onLoginPressed,
                      backgroundColor: const Color(0xFFD6D3FF),
                      textColor: const Color(0xFF262626),
                      borderColor: const Color(0xFF262626),
                      borderRadius: 2222,
                    ),
                    const SizedBox(height: 50),
                    _buildLicenseText(),
                  ],
                ),
              ],
            ),
          ),
          
          // ロゴ
          Positioned(
            top: 43,
            left: 367,
            child: _buildLogo(),
          ),
          
          // バージョン情報
          Positioned(
            top: 357,
            right: 825,
            child: _buildVersionText(),
          ),
        ],
      ),
    );
  }

  Widget _buildLicenseText() {
    return const Text(
      'ライセンス情報',
      style: TextStyle(
        color: Color(0xFFF7F7F7),
        fontSize: 14,
        fontFamily: 'Inter',
        letterSpacing: 1.25,
      ),
    );
  }

  Widget _buildLogo() {
    return SizedBox(
      width: 117,
      height: 42.4,
      child: Row(
        children: [
          // ロゴのSVG部分を簡易的に表現
          Container(
            width: 60,
            height: 42.4,
            decoration: BoxDecoration(
              color: const Color(0xFFF2FF53),
              borderRadius: BorderRadius.circular(4),
            ),
            child: const Center(
              child: Text(
                'LOGO',
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          const SizedBox(width: 8),
          // テキスト部分
          const Text(
            'Figma MCP\nSample App',
            style: TextStyle(
              color: Color(0xFFF7F7F7),
              fontSize: 10,
              fontFamily: 'Inter',
              letterSpacing: 1.25,
              height: 1.2,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildVersionText() {
    return const Text(
      'Version 1.0.0',
      style: TextStyle(
        color: Color(0xFFF7F7F7),
        fontSize: 12,
        fontFamily: 'Inter',
        letterSpacing: 1.25,
      ),
    );
  }
} 