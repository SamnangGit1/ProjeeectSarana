import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:webdashbord/HomeScreens.dart';
import 'package:webdashbord/providers/language_provider.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => LanguageProvider(),
      child: Consumer<LanguageProvider>(
        builder: (context, languageProvider, child) {
          return MaterialApp(
            title: 'Web Dashboard',
            theme: ThemeData(primarySwatch: Colors.blue),
            home: Homescreens(
              currentLaguage: languageProvider
                  .currentLanguage, // Fixed typo: currentLaguage
              ontoggle: () {
                languageProvider.switchLanguage();
              },
            ),
          );
        },
      ),
    );
  }
}
