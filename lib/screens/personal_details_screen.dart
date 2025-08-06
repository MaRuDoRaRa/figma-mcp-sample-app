import 'package:flutter/material.dart';
import '../components/custom_button.dart';
import '../components/back_button.dart';
import '../components/logo.dart';
import '../components/section_title.dart';
import '../components/custom_input_field.dart';

class PersonalDetailsScreen extends StatefulWidget {
  const PersonalDetailsScreen({super.key});

  @override
  State<PersonalDetailsScreen> createState() => _PersonalDetailsScreenState();
}

class _PersonalDetailsScreenState extends State<PersonalDetailsScreen> {
  final TextEditingController _firstNameController = TextEditingController();
  final TextEditingController _lastNameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _dayController = TextEditingController();
  final TextEditingController _monthController = TextEditingController();
  final TextEditingController _yearController = TextEditingController();

  @override
  void dispose() {
    _firstNameController.dispose();
    _lastNameController.dispose();
    _emailController.dispose();
    _dayController.dispose();
    _monthController.dispose();
    _yearController.dispose();
    super.dispose();
  }

  void _onBackPressed() {
    Navigator.of(context).pop();
  }

  void _onContinuePressed() {
    // 続行処理
    // TODO: 実装予定
  }

  void _onFieldChanged() {
    setState(() {
      // フォームの有効性をチェック
    });
  }

  bool _isFormValid() {
    return _firstNameController.text.isNotEmpty &&
           _lastNameController.text.isNotEmpty &&
           _emailController.text.isNotEmpty &&
           _dayController.text.isNotEmpty &&
           _monthController.text.isNotEmpty &&
           _yearController.text.isNotEmpty;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Column(
          children: [
            // ヘッダー
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Row(
                children: [
                  // 戻るボタン
                  CustomBackButton(onPressed: _onBackPressed),
                  const SizedBox(width: 16),
                  // ロゴ
                  const Logo(),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // フォーム
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // タイトル
                    const SectionTitle(
                      text: 'Personal Details',
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                    ),

                    const SizedBox(height: 16),

                    // 入力フィールド
                    _buildPersonalInfoFields(),
                    const SizedBox(height: 16),

                    // Birthday セクション
                    const SectionTitle(
                      text: 'Birthday',
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                    const SizedBox(height: 16),

                    // Birthday 入力フィールド
                    _buildBirthdayFields(),
                  ],
                ),
              ),
            ),

            // Continue ボタン
            Padding(
              padding: const EdgeInsets.all(24),
              child: CustomButton(
                text: 'Continue',
                onPressed: _isFormValid() ? _onContinuePressed : null,
                backgroundColor: _isFormValid() 
                    ? const Color(0xFFD6D3FF) 
                    : const Color(0xFFD6D3FF).withOpacity(0.2),
                textColor: const Color(0xFF262626),
                borderColor: const Color(0xFF262626),
                borderRadius: 2222,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPersonalInfoFields() {
    return Column(
      children: [
        CustomInputField(
          controller: _firstNameController,
          hintText: 'First Name',
          onChanged: _onFieldChanged,
        ),
        const SizedBox(height: 16),
        CustomInputField(
          controller: _lastNameController,
          hintText: 'Last Name',
          onChanged: _onFieldChanged,
        ),
        const SizedBox(height: 16),
        CustomInputField(
          controller: _emailController,
          hintText: 'Email Address',
          onChanged: _onFieldChanged,
        ),
      ],
    );
  }

  Widget _buildBirthdayFields() {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: CustomInputField(
                controller: _dayController,
                hintText: 'Day',
                onChanged: _onFieldChanged,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: CustomInputField(
                controller: _monthController,
                hintText: 'Month',
                onChanged: _onFieldChanged,
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        CustomInputField(
          controller: _yearController,
          hintText: 'Year',
          onChanged: _onFieldChanged,
        ),
      ],
    );
  }
} 