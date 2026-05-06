import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';

class LanguageScreen extends StatefulWidget {
  const LanguageScreen({super.key});

  @override
  State<LanguageScreen> createState() => _LanguageScreenState();
}

class _LanguageScreenState extends State<LanguageScreen> {
  String _selectedLanguage = 'English';

  final List<Map<String, String>> _languages = const [
    {'name': 'English', 'native': 'English'},
    {'name': 'Hindi', 'native': 'हिन्दी'},
    {'name': 'Bengali', 'native': 'বাংলা'},
    {'name': 'Telugu', 'native': 'తెలుగు'},
    {'name': 'Marathi', 'native': 'मराठी'},
    {'name': 'Tamil', 'native': 'தமிழ்'},
    {'name': 'Urdu', 'native': 'اردو'},
    {'name': 'Gujarati', 'native': 'ગુજરાતી'},
    {'name': 'Kannada', 'native': 'ಕನ್ನಡ'},
    {'name': 'Odia', 'native': 'ଓଡ଼ିଆ'},
    {'name': 'Malayalam', 'native': 'മലയാളം'},
    {'name': 'Punjabi', 'native': 'ਪੰਜਾਬੀ'},
    {'name': 'Assamese', 'native': 'অসমীয়া'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Language')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Language set to $_selectedLanguage')),
          );
          Navigator.pop(context);
        },
        icon: const Icon(Icons.check),
        label: const Text('Save'),
      ),
      body: ListView.separated(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 96),
        itemCount: _languages.length,
        separatorBuilder: (_, __) => const SizedBox(height: 10),
        itemBuilder: (context, index) {
          final language = _languages[index];
          final isSelected = language['name'] == _selectedLanguage;

          return Material(
            color: AppColors.surface,
            elevation: isSelected ? 6 : 2,
            shadowColor: AppColors.primary.withValues(alpha: isSelected ? 0.16 : 0.05),
            borderRadius: BorderRadius.circular(18),
            child: ListTile(
              onTap: () => setState(() => _selectedLanguage = language['name']!),
              contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
              title: Text(language['name']!, style: Theme.of(context).textTheme.titleMedium),
              subtitle: Text(language['native']!, style: Theme.of(context).textTheme.bodyMedium),
              trailing: AnimatedContainer(
                duration: const Duration(milliseconds: 180),
                width: 26,
                height: 26,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: isSelected ? AppColors.primary : Colors.transparent,
                  border: Border.all(color: isSelected ? AppColors.primary : AppColors.border, width: 2),
                ),
                child: isSelected ? const Icon(Icons.check, color: Colors.white, size: 16) : null,
              ),
            ),
          );
        },
      ),
    );
  }
}
