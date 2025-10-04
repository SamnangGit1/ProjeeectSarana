import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:webdashbord/providers/language_provider.dart';

class Dashbord extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Consumer<LanguageProvider>(
      builder: (context, languageProvider, child) {
        return Container(
          padding: EdgeInsets.zero,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Expanded(
                child: GridView.count(
                  padding: EdgeInsets.all(10),
                  crossAxisCount: MediaQuery.of(context).size.width > 600
                      ? 4
                      : 2,
                  mainAxisSpacing: 20,
                  crossAxisSpacing: 20,
                  childAspectRatio: 1.5,
                  children: [
                    _buildDashbord(
                      languageProvider.getTranslations(
                        'Total Customers',
                      )[languageProvider.currentLanguage]!,
                      '1,234',
                      Icons.people_outline,
                      Colors.green,
                    ),
                    _buildCardItem(
                      languageProvider.getTranslations(
                        'Total Items',
                      )[languageProvider.currentLanguage]!,
                      '567',
                      languageProvider.getTranslations(
                        'Total Categories',
                      )[languageProvider.currentLanguage]!,
                      '34',
                      Icons.view_in_ar_outlined,
                      Colors.blue,
                    ),
                    _buildDashbord(
                      languageProvider.getTranslations(
                        'Total Orders',
                      )[languageProvider.currentLanguage]!,
                      '89',
                      Icons.shopping_bag_outlined,
                      const Color.fromARGB(255, 8, 221, 240),
                    ),
                    _buildDashbord(
                      languageProvider.getTranslations(
                        'Total Sales',
                      )[languageProvider.currentLanguage]!,
                      '\$12,345',
                      Icons.attach_money_outlined,
                      Colors.purple,
                    ),
                    _buildDashbord(
                      languageProvider.getTranslations(
                        'Pending Delivery',
                      )[languageProvider.currentLanguage]!,
                      '5',
                      Icons.local_shipping_rounded,
                      Colors.orange,
                    ),
                    _buildDashbord(
                      languageProvider.getTranslations(
                        'Total Sale Per month',
                      )[languageProvider.currentLanguage]!,
                      '\$10,345',
                      Icons.attach_money_outlined,
                      const Color.fromARGB(255, 255, 0, 106),
                    ),
                    _buildDashbord(
                      languageProvider.getTranslations(
                        'Staffs',
                      )[languageProvider.currentLanguage]!,
                      '10',
                      Icons.people_alt_outlined,
                      const Color.fromARGB(255, 77, 34, 188),
                    ),
                    _buildDashbord(
                      languageProvider.getTranslations(
                        'Low Stock',
                      )[languageProvider.currentLanguage]!,
                      '9',
                      Icons.trending_down,
                      Colors.red,
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

Widget _buildDashbord(String title, String value, IconData icon, Color color) {
  return Card(
    elevation: 4,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    child: Container(
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(12)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  title,
                  style: GoogleFonts.roboto(
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                    color: Colors.grey[700],
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              Container(
                padding: EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(icon, size: 24, color: color),
              ),
            ],
          ),
          Spacer(),
          Text(
            value,
            style: GoogleFonts.roboto(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          SizedBox(height: 4),
          Row(
            children: [
              Icon(Icons.trending_up, size: 16, color: Colors.green),
              SizedBox(width: 4),
              Text(
                '+12.5%',
                style: GoogleFonts.roboto(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  color: Colors.green,
                ),
              ),
            ],
          ),
        ],
      ),
    ),
  );
}

Widget _buildCardItem(
  String title,
  String value,
  String secondTitle,
  String secondValue,
  IconData icon,
  Color color,
) {
  return Card(
    elevation: 4,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    child: Container(
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(12)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  title,
                  style: GoogleFonts.roboto(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Colors.grey[700],
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              Container(
                padding: EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(icon, size: 20, color: color),
              ),
            ],
          ),

          SizedBox(height: 3),
          Text(
            value,
            style: GoogleFonts.roboto(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),

          SizedBox(height: 10),

          Text(
            secondTitle,
            style: GoogleFonts.roboto(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: Colors.grey[700],
            ),
          ),

          SizedBox(height: 4),

          Text(
            secondValue,
            style: GoogleFonts.roboto(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),

          Spacer(),

          Text(
            'Items have Stock: $secondValue',
            style: GoogleFonts.roboto(
              fontSize: 12,
              fontWeight: FontWeight.w400,
              color: Colors.grey[500],
            ),
          ),
        ],
      ),
    ),
  );
}
