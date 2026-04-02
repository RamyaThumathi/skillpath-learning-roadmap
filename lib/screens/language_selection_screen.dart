import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/language_service.dart';

class LanguageSelectionScreen extends StatelessWidget {
  const LanguageSelectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final langService = Provider.of<LanguageService>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Select Language'),
        centerTitle: true,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: LanguageService.supportedLanguages.length,
        itemBuilder: (context, index) {
          final language = LanguageService.supportedLanguages[index];
          final isSelected = langService.currentLanguageCode == language.code;

          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            elevation: isSelected ? 4 : 1,
            color: isSelected
                ? const Color(0xFF6C4EFF).withOpacity(0.1)
                : Colors.white,
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor:
                    isSelected ? const Color(0xFF6C4EFF) : Colors.grey.shade300,
                child: Icon(
                  Icons.language,
                  color: isSelected ? Colors.white : Colors.grey.shade600,
                ),
              ),
              title: Text(
                language.name,
                style: TextStyle(
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                  color: isSelected ? const Color(0xFF6C4EFF) : Colors.black87,
                ),
              ),
              subtitle: Text(
                language.nativeName,
                style: TextStyle(
                  color: isSelected
                      ? const Color(0xFF6C4EFF).withOpacity(0.8)
                      : Colors.grey.shade600,
                ),
              ),
              trailing: isSelected
                  ? const Icon(Icons.check_circle, color: Color(0xFF6C4EFF))
                  : const Icon(Icons.radio_button_unchecked,
                      color: Colors.grey),
              onTap: () async {
                await langService.changeLanguage(language.code);

                if (!context.mounted) return;

                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      'Language changed to ${language.name}',
                    ),
                    duration: const Duration(seconds: 2),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
