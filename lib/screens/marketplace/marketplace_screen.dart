
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class MarketplaceScreen extends StatelessWidget {
  const MarketplaceScreen({Key? key}) : super(key: key);

  final List<Map<String,String>> banks = const [
    {'title': 'PNB Student Loan', 'desc': 'Low interest student loan with credit insurance.', 'url': 'https://www.pnb.com.ph'},
    {'title': 'Municipal Bank Edu Loan', 'desc': 'Flexible repayment for students.', 'url': 'https://example.com'},
    {'title': 'CampusCredit', 'desc': 'Quick small loans with guardianship option.', 'url': 'https://example.com'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Marketplace')),
      body: ListView.builder(padding: const EdgeInsets.all(12), itemCount: banks.length, itemBuilder: (context, idx) {
        final b = banks[idx];
        return Card(child: ListTile(title: Text(b['title']!), subtitle: Text(b['desc']!), trailing: ElevatedButton(onPressed: () async { final uri = Uri.parse(b['url']!); if (await canLaunchUrl(uri)) await launchUrl(uri); }, child: const Text('View'))));
      }),
    );
  }
}
