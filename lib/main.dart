import 'package:flutter/material.dart';
import 'welcome_screen.dart';
void main() => runApp(const AndiApp());

class AndiApp extends StatelessWidget {
  const AndiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'ANDI',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF176B5B)),
        useMaterial3: true,
        fontFamily: 'Roboto',
      ),
      home: WelcomeScreen(nextScreen: const HomePage()),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _index = 0;
  bool _english = false;

  @override
  Widget build(BuildContext context) {
    final isRtl = !_english;
    return Directionality(
      textDirection: isRtl ? TextDirection.rtl : TextDirection.ltr,
      child: Scaffold(
        appBar: AppBar(
          title: Text(_english ? 'ANDI' : 'عندي'),
          actions: [
            TextButton(
              onPressed: () => setState(() => _english = !_english),
              child: Text(_english ? 'AR' : 'EN'),
            ),
          ],
        ),
        body: SafeArea(
          child: ListView(
            padding: const EdgeInsets.all(20),
            children: [
              Text(
                _english ? 'Looking for something?' : 'تدور على شيء؟',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
              ),
              const SizedBox(height: 8),
              Text(
                _english
                    ? 'Find what you need from local businesses.'
                    : 'اطلب اللي تحتاجه وخلي التجار يقدموا لك عروضهم.',
              ),
              const SizedBox(height: 20),
              TextField(
                decoration: InputDecoration(
                  hintText: _english ? 'Search products or services' : 'ابحث عن منتج أو خدمة',
                  prefixIcon: const Icon(Icons.search),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              FilledButton.icon(
                onPressed: () => _showMessage(context, _english
                    ? 'Request publishing will be added in the next stage.'
                    : 'سنضيف نشر الطلبات في المرحلة القادمة.'),
                icon: const Icon(Icons.add),
                label: Text(_english ? 'Post a request' : 'انشر طلبك'),
              ),
              const SizedBox(height: 28),
              Text(
                _english ? 'Categories' : 'التصنيفات',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 10,
                runSpacing: 10,
                children: [
                  _category(context, Icons.phone_android, _english ? 'Phones' : 'هواتف'),
                  _category(context, Icons.home_repair_service, _english ? 'Services' : 'خدمات'),
                  _category(context, Icons.chair, _english ? 'Home' : 'منزل'),
                  _category(context, Icons.directions_car, _english ? 'Cars' : 'سيارات'),
                  _category(context, Icons.checkroom, _english ? 'Clothing' : 'ملابس'),
                  _category(context, Icons.more_horiz, _english ? 'Other' : 'أخرى'),
                ],
              ),
              const SizedBox(height: 28),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    children: [
                      const Icon(Icons.location_on_outlined),
                      const SizedBox(width: 8),
                      Text(_english ? 'Launching in Al Bayda, Libya' : 'الإطلاق الأول في البيضاء - ليبيا'),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
        bottomNavigationBar: NavigationBar(
          selectedIndex: _index,
          onDestinationSelected: (value) => setState(() => _index = value),
          destinations: [
            NavigationDestination(icon: const Icon(Icons.home_outlined), label: _english ? 'Home' : 'الرئيسية'),
            NavigationDestination(icon: const Icon(Icons.receipt_long), label: _english ? 'My requests' : 'طلباتي'),
            NavigationDestination(icon: const Icon(Icons.person_outline), label: _english ? 'Account' : 'حسابي'),
          ],
        ),
      ),
    );
  }

  Widget _category(BuildContext context, IconData icon, String label) {
    return ActionChip(
      avatar: Icon(icon, size: 18),
      label: Text(label),
      onPressed: () => _showMessage(context, _english
          ? '$label category will be connected later.'
          : 'تصنيف $label بنربطوه في المرحلة القادمة.'),
    );
  }

  void _showMessage(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
  }
}
