import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:webdashbord/services/CustomerService.dart';
import 'package:webdashbord/providers/language_provider.dart';

class Customer extends StatefulWidget {
  @override
  _CustomerState createState() => _CustomerState();
}

class _CustomerState extends State<Customer> {
  final Customerservice customerService = Customerservice();
  late Future<List<dynamic>> futureCustomers;

  @override
  void initState() {
    super.initState();
    futureCustomers = customerService.fetchCustomers();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<LanguageProvider>(
      builder: (context, languageProvider, child) {
        return Scaffold(
          body: Container(
            padding: EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Language Switch Button and Title Row
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      languageProvider.getTranslations('Customers Management')[languageProvider.currentLanguage]!,
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                   
                   
                  ],
                ),

                SizedBox(height: 20),
                Row(
                  children: [
                    Container(
                      width: 170,
                      height: 50,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        gradient: LinearGradient(
                          colors: [Color(0xFF667EEA), Color(0xFF764BA2)],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                      ),
                      child: Material(
                        color: Colors.transparent,
                        child: InkWell(
                          onTap: () {},
                          borderRadius: BorderRadius.circular(10),
                          child: Center(
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.add, color: Colors.white, size: 20),
                                SizedBox(width: 8),
                                Text(
                                  languageProvider.getTranslations('Add Customer')[languageProvider.currentLanguage]!,
                                  style: TextStyle(
                                    fontSize: 16,
                                    color: Colors.white,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),

                    SizedBox(width: 20),

                    Container(
                      padding: EdgeInsets.only(left: 20, right: 20, top: 5),
                      width: 300,
                      height: 50,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        color: const Color.fromARGB(255, 255, 254, 254),
                        border: Border.all(color: Colors.black),
                      ),
                      child: TextField(
                        decoration: InputDecoration(
                          border: InputBorder.none,
                          hintText: languageProvider.getTranslations('Search customers')[languageProvider.currentLanguage]!,
                          prefixIcon: Icon(Icons.search, color: Colors.grey[600]),
                          hintStyle: TextStyle(
                            fontSize: 14,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),

                SizedBox(height: 20),

             
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.grey[300]!),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.1),
                          blurRadius: 5,
                          offset: Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        Container(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [Color(0xFF667EEA), Color(0xFF764BA2)],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                            borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(12),
                              topRight: Radius.circular(12),
                            ),
                          ),
                          child: Padding(
                            padding: EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  languageProvider.getTranslations('Customer List')[languageProvider.currentLanguage]!,
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Container(
                                  padding: EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                                  decoration: BoxDecoration(
                                    color: Colors.white.withOpacity(0.2),
                                    borderRadius: BorderRadius.circular(15),
                                  ),
                                  child: FutureBuilder<List<dynamic>>(
                                    future: futureCustomers,
                                    builder: (context, snapshot) {
                                      if (snapshot.hasData) {
                                        String customerText = languageProvider.currentLanguage == 'English' 
                                          ? 'Customer${snapshot.data!.length > 1 ? 's' : ''}' 
                                          : 'អតិថិជន';
                                        return Text(
                                          '${snapshot.data!.length} $customerText',
                                          style: TextStyle(
                                            fontSize: 14,
                                            color: Colors.white,
                                            fontWeight: FontWeight.w500,
                                          ),
                                        );
                                      }
                                      return Text(
                                        languageProvider.currentLanguage == 'English' ? '0 Customer' : '០ អតិថិជន',
                                        style: TextStyle(
                                          fontSize: 14,
                                          color: Colors.white,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      );
                                    },
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        Container(
                          padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            border: Border(
                              bottom: BorderSide(color: Colors.grey[200]!, width: 1),
                            ),
                          ),
                          child: Row(
                            children: [
                              Expanded(flex: 1, child: buildTableHeader(languageProvider.getTranslations('ID')[languageProvider.currentLanguage]!)),
                              Expanded(flex: 2, child: buildTableHeader(languageProvider.getTranslations('Username')[languageProvider.currentLanguage]!)),
                              Expanded(flex: 4, child: buildTableHeader(languageProvider.getTranslations('Email')[languageProvider.currentLanguage]!)),
                              Expanded(flex: 2, child: buildTableHeader(languageProvider.getTranslations('Phone')[languageProvider.currentLanguage]!)),
                              Expanded(flex: 4, child: buildTableHeader(languageProvider.getTranslations('Address')[languageProvider.currentLanguage]!)),
                              Expanded(flex: 2, child: buildTableHeader(languageProvider.getTranslations('Address Type')[languageProvider.currentLanguage]!)),
                              Expanded(flex: 2, child: buildTableHeader(languageProvider.getTranslations('House No')[languageProvider.currentLanguage]!)),
                              Expanded(flex: 2, child: buildTableHeader(languageProvider.getTranslations('Actions')[languageProvider.currentLanguage]!)),
                            ],
                          ),
                        ),
                        Expanded(
                          child: FutureBuilder<List<dynamic>>(
                            future: futureCustomers,
                            builder: (context, snapshot) {
                              if (snapshot.connectionState == ConnectionState.waiting) {
                                return Center(child: CircularProgressIndicator());
                              } else if (snapshot.hasError) {
                                return Center(child: Text('Error: ${snapshot.error}'));
                              } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
                                String noDataText = languageProvider.currentLanguage == 'English' 
                                  ? 'No customers found.' 
                                  : 'រកមិនឃើញអតិថិជន។';
                                return Center(child: Text(noDataText));
                              } else {
                                final customers = snapshot.data!;
                                return ListView.builder(
                                  itemCount: customers.length,
                                  itemBuilder: (context, index) {
                                    final customer = customers[index];
                                    return _buildCustomerRow(customer, index, languageProvider);
                                  },
                                );
                              }
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget buildTableHeader(String text) {
    return Text(
      text,
      style: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.bold,
        color: Colors.black87,
      ),
      textAlign: TextAlign.left,
    );
  }

  Widget _buildCustomerRow(dynamic customer, int index, LanguageProvider languageProvider) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(color: Colors.grey[200]!, width: 0.5),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            flex: 1,
            child: Text(
              customer['appUserID']?.toString() ?? 'N/A',
              style: TextStyle(fontSize: 14, color: Colors.black87),
              textAlign: TextAlign.center,
            ),
          ),
          Expanded(
            flex: 2,
            child: Text(
              customer['userName'] ?? 'N/A',
              style: TextStyle(fontSize: 14, color: Colors.black87),
              textAlign: TextAlign.left,
            ),
          ),
          Expanded(
            flex: 4,
            child: Text(
              customer['email'] ?? 'N/A',
              style: TextStyle(fontSize: 14, color: Colors.black87),
              textAlign: TextAlign.left,
              overflow: TextOverflow.ellipsis,
              maxLines: 1,
            ),
          ),
          Expanded(
            flex: 2,
            child: Text(
              customer['phone'] ?? 'N/A',
              style: TextStyle(fontSize: 14, color: Colors.black87),
              textAlign: TextAlign.left,
            ),
          ),
          Expanded(
            flex: 4,
            child: Text(
              customer['address'] ?? 'N/A',
              style: TextStyle(fontSize: 14, color: Colors.black87),
              textAlign: TextAlign.left,
              overflow: TextOverflow.ellipsis,
              maxLines: 1,
            ),
          ),
          Expanded(
            flex: 2,
            child: Center(
              child: Container(
                width: 60,
                height: 24,
                padding: EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(
                  color: Colors.green.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(4),
                  border: Border.all(color: Colors.green, width: 1),
                ),
                child: Center(
                  child: Text(
                    customer['addressType'] ?? (languageProvider.currentLanguage == 'English' ? 'Home' : 'ផ្ទះ'),
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w600,
                      color: Colors.green,
                    ),
                    textAlign: TextAlign.center,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ),
            ),
          ),
          Expanded(
            flex: 2,
            child: Text(
              customer['houseNo'] ?? 'N/A',
              style: TextStyle(fontSize: 14, color: Colors.black87),
              textAlign: TextAlign.left,
            ),
          ),
          Expanded(
            flex: 2,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: Color(0xFFE3F2FD),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: InkWell(
                    onTap: () {
                      // Edit action
                    },
                    child: Text(
                      languageProvider.getTranslations('Edit')[languageProvider.currentLanguage]!,
                      style: TextStyle(
                        color: Colors.blue,
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 8),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: Color(0xFFF0F0F0),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: InkWell(
                    onTap: () {
                      // Delete action
                    },
                    child: Text(
                      languageProvider.getTranslations('Delete')[languageProvider.currentLanguage]!,
                      style: TextStyle(
                        color: Colors.red,
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
