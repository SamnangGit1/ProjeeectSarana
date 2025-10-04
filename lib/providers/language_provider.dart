import 'package:flutter/material.dart';

class LanguageProvider extends ChangeNotifier {
  String _currentLanguage = 'English';

  String get currentLanguage => _currentLanguage;

  void switchLanguage() {
    _currentLanguage = _currentLanguage == 'English' ? 'ខ្មែរ' : 'English';
    notifyListeners();
  }

  Map<String, String> getTranslations(String key) {
    Map<String, Map<String, String>> translations = {
      // Dashboard translations
      'Dashboard': {'English': 'Dashboard', 'ខ្មែរ': 'ផ្ទាំងគ្រប់គ្រង'},
      'Total Customers': {'English': 'Total Customers', 'ខ្មែរ': 'អតិថិជនសរុប'},
      'Total Items': {'English': 'Total Items', 'ខ្មែរ': 'ទំនិញសរុប'},
      'Total Categories': {
        'English': 'Total Categories',
        'ខ្មែរ': 'ប្រភេទសរុប',
      },
      'Total Orders': {'English': 'Total Orders', 'ខ្មែរ': 'កម្មង់សរុប'},
      'Total Sales': {'English': 'Total Sales', 'ខ្មែរ': 'ការលក់សរុប'},
      'Pending Delivery': {
        'English': 'Pending Delivery',
        'ខ្មែរ': 'កំពុងដឹកជញ្ជូន',
      },
      'Total Sale Per month': {
        'English': 'Total Sale Per month',
        'ខ្មែរ': 'ការលក់ក្នុងមួយខែ',
      },
      'Staffs': {'English': 'Staffs', 'ខ្មែរ': 'បុគ្គលិក'},
      'Low Stock': {'English': 'Low Stock', 'ខ្មែរ': 'ស្តុកតិច'},

      // Customer translations (existing)
      'Customer': {'English': 'Customer', 'ខ្មែរ': 'អតិថិជន'},
      'Customers Management': {
        'English': 'Customers Management',
        'ខ្មែរ': 'ការគ្រប់គ្រងអតិថិជន',
      },
      'Add Customer': {'English': 'Add Customer', 'ខ្មែរ': 'បន្ថែមអតិថិជន'},
      'Search customers': {
        'English': 'Search customers...',
        'ខ្មែរ': 'ស្វែងរកអតិថិជន...',
      },
      'Customer List': {'English': 'Customer List', 'ខ្មែរ': 'បញ្ជីអតិថិជន'},
      'ID': {'English': 'ID', 'ខ្មែរ': 'ល.រ'},
      'Username': {'English': 'Username', 'ខ្មែរ': 'ឈ្មោះអ្នកប្រើ'},
      'Email': {'English': 'Email', 'ខ្មែរ': 'អ៊ីមែល'},
      'Phone': {'English': 'Phone', 'ខ្មែរ': 'ទូរស័ព្ទ'},
      'Address': {'English': 'Address', 'ខ្មែរ': 'អាសយដ្ឋាន'},
      'Address Type': {'English': 'Address Type', 'ខ្មែរ': 'ប្រភេទអាសយដ្ឋាន'},
      'House No': {'English': 'House No', 'ខ្មែរ': 'លេខផ្ទះ'},
      'Actions': {'English': 'Actions', 'ខ្មែរ': 'សកម្មភាព'},
      'Edit': {'English': 'Edit', 'ខ្មែរ': 'កែប្រែ'},
      'Delete': {'English': 'Delete', 'ខ្មែរ': 'លុប'},
    };

    return translations[key] ?? {'English': key, 'ខ្មែរ': key};
  }
}
