import 'package:flutter/material.dart';

class LanguageChangeModalSheetWidget extends StatelessWidget {
  final List<String> languages;
  final String selectedLanguage;
  final ValueChanged<String> onLanguageSelected;

  const LanguageChangeModalSheetWidget({
    Key? key,
    required this.languages,
    required this.selectedLanguage,
    required this.onLanguageSelected,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(16.0),
          topRight: Radius.circular(16.0),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            'Select Language',
          ),
          const SizedBox(height: 16.0),
          ListView.builder(
            shrinkWrap: true,
            itemCount: languages.length,
            itemBuilder: (context, index) {
              final language = languages[index];
              return ListTile(
                // leading: Icon(
                //   Icons.flag,
                // ),
                title: Text(language),
                trailing: selectedLanguage == language
                    ? const Icon(Icons.check, color: Colors.blue)
                    : null,
                onTap: () {
                  onLanguageSelected(language);
                  Navigator.of(context).pop();
                },
              );
            },
          ),
        ],
      ),
    );
  }
}

// Usage example:
// showModalBottomSheet(
//   context: context,
//   builder: (context) => LanguageChangeModalSheetWidget(
//     languages: ['English', 'Spanish', 'French'],
//     selectedLanguage: 'English',
//     onLanguageSelected: (language) {
//       print('Selected language: $language');
//     },
//   ),
// );
