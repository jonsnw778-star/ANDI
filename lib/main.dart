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
  bool _isMerchant = false;
  String _searchQuery = '';
  String _selectedCategory = 'الكل';
  String _userCity = 'البيضاء';

  // قائمة شاملة بمدن وبلديات ومناطق ليبيا
  final List<String> _libyanCities = [
    // الجبل الأخضر والمنطقة الشرقية
    'البيضاء',
    'شحات',
    'سوسة',
    'مسة',
    'الفايدية',
    'عمر المختار',
    'سلنطة',
    'مراوة',
    'قندولة',
    'وردامة',
    'القبة',
    'الأبرق',
    'القيقب',
    'لالا',
    'درنة',
    'أم الرزم',
    'التميمي',
    'مرتوبة',
    'رأس الهلال',
    'المرج',
    'تاكنس',
    'جردس العبيد',
    'البياضة',
    'توكرة',
    'الأبيار',
    'بنغازي',
    'قمينس',
    'سلوق',
    'المقرون',
    'تيكا',
    'طبرق',
    'كمبوت',
    'امساعد',
    'بئر الأشهب',
    'البردي',
    'الجغبوب',
    'أجدابيا',
    'البريقة',
    'بشر',
    'العقيلة',
    'سلطان',
    'الزويتينة',
    'جالو',
    'أوجلة',
    'إجخرة',
    'مرادة',

    // المنطقة الوسطى وخليج سرت
    'سرت',
    'رأس لانوف',
    'بن جواد',
    'هراوة',
    'أبو هادي',
    'الجفرة',
    'هون',
    'ودان',
    'سوكنة',
    'زلة',
    'الفقهاء',

    // المنطقة الغربية والساحل
    'مصراتة',
    'تاورغاء',
    'زليتن',
    'الخمس',
    'مسلاتة',
    'ترهونة',
    'بني وليد',
    'القره بوللي',
    'تاجوراء',
    'طرابلس',
    'جنزور',
    'السواني',
    'قصر بن غشير',
    'العزيزية',
    'الزهراء',
    'الماية',
    'الزاوية',
    'صرمان',
    'صبراتة',
    'العجيلات',
    'الجميل',
    'رقدالين',
    'زلطن',
    'زوارة',
    'أبو كماش',
    'رأس اجدير',

    // الجبل الغربي (نفوسة) والباطن
    'غريان',
    'الأصابعة',
    'ككلة',
    'يفرن',
    'القلعة',
    'الرياينة',
    'الزنتان',
    'الرجبان',
    'جادو',
    'الرحيبات',
    'الحرابة',
    'كاباو',
    'نالوت',
    'وازين',
    'تيجي',
    'بدر',
    'الجوش',
    'شكشوك',
    'غدامس',
    'درج',
    'سيناون',
    'الشويرف',
    'نسمة',
    'مزدة',

    // المنطقة الجنوبية (فزان)
    'سبها',
    'براك الشاطئ',
    'أدري',
    'برقن',
    'الغريفة',
    'أوباري',
    'بنت بية',
    'جرمة',
    'مرزق',
    'تراغن',
    'أم الأرانب',
    'زويلة',
    'القطرون',
    'غات',
    'العوينات',
    'تهالة',
    'البركت',
    'الكفرة',
    'تازربو',
    'ربيانة',
  ];

  // قائمة الطلبات
  final List<Map<String, String>> _requests = [
    {
      'title': 'مطلوب شاشة آيفون 13 برو أصلية مع التركيب',
      'category': 'هواتف',
      'city': 'البيضاء',
      'budget': '850 د.ل',
      'status': 'بانتظار العروض (3 تجار شاهدوا الطلب)',
      'isMine': 'false',
    },
    {
      'title': 'مطلوب فني صيانة مكيفات سبليت بشكل عاجل',
      'category': 'خدمات',
      'city': 'شحات',
      'budget': 'حسب الاتفاق',
      'status': 'بانتظار العروض',
      'isMine': 'false',
    },
    {
      'title': 'أبحث عن طقم صالون مودرن نظيف بسعر مناسب',
      'category': 'منزل',
      'city': 'بنغازي',
      'budget': '2,200 د.ل',
      'status': 'تم استلام عرضين',
      'isMine': 'false',
    },
  ];

  @override
  Widget build(BuildContext context) {
    final isRtl = !_english;
    return Directionality(
      textDirection: isRtl ? TextDirection.rtl : TextDirection.ltr,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: const Color(0xFF176B5B),
          foregroundColor: Colors.white,
          title: Text(
            _english ? 'ANDI' : 'عندي',
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          actions: [
            TextButton(
              onPressed: () => setState(() => _english = !_english),
              child: Text(
                _english ? 'AR' : 'EN',
                style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
        body: SafeArea(
          child: IndexedStack(
            index: _index,
            children: [
              _buildHomeTab(),
              _buildMyRequestsTab(),
              _buildAccountTab(),
            ],
          ),
        ),
        bottomNavigationBar: NavigationBar(
          selectedIndex: _index,
          onDestinationSelected: (value) => setState(() => _index = value),
          destinations: [
            NavigationDestination(
              icon: const Icon(Icons.home_outlined),
              selectedIcon: const Icon(Icons.home),
              label: _english ? 'Home' : 'الرئيسية',
            ),
            NavigationDestination(
              icon: const Icon(Icons.receipt_long_outlined),
              selectedIcon: const Icon(Icons.receipt_long),
              label: _english ? 'My requests' : 'طلباتي',
            ),
            NavigationDestination(
              icon: const Icon(Icons.person_outline),
              selectedIcon: const Icon(Icons.person),
              label: _english ? 'Account' : 'حسابي',
            ),
          ],
        ),
      ),
    );
  }

  // 1. تبويب الصفحة الرئيسية
  Widget _buildHomeTab() {
    final filteredRequests = _requests.where((req) {
      final matchesSearch = req['title']!.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          req['city']!.contains(_searchQuery);
      final matchesCat = _selectedCategory == 'الكل' || req['category'] == _selectedCategory;
      return matchesSearch && matchesCat;
    }).toList();

    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Text(
          _english ? 'Looking for something?' : 'تدور على شيء؟',
          style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 6),
        Text(
          _english
              ? 'Post what you need and let local merchants send you offers.'
              : 'اطلب اللي تحتاجه وخلي التجار يقدموا لك عروضهم.',
          style: TextStyle(color: Colors.grey[700]),
        ),
        const SizedBox(height: 16),

        // مربع البحث الفوري
        TextField(
          onChanged: (val) => setState(() => _searchQuery = val),
          decoration: InputDecoration(
            hintText: _english ? 'Search products, services, or city...' : 'ابحث عن منتج، خدمة، أو مدينة...',
            prefixIcon: const Icon(Icons.search),
            suffixIcon: _searchQuery.isNotEmpty
                ? IconButton(
                    icon: const Icon(Icons.clear),
                    onPressed: () => setState(() => _searchQuery = ''),
                  )
                : null,
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
          ),
        ),
        const SizedBox(height: 14),

        // زر نشر طلب جديد
        FilledButton.icon(
          style: FilledButton.styleFrom(
            backgroundColor: const Color(0xFF176B5B),
            padding: const EdgeInsets.symmetric(vertical: 14),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          ),
          onPressed: _openPostRequestSheet,
          icon: const Icon(Icons.add_circle_outline),
          label: Text(
            _english ? 'Post a request' : 'انشر طلبك الآن',
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
        ),
        const SizedBox(height: 24),

        // التصنيفات
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              _english ? 'Categories' : 'التصنيفات',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
            ),
            if (_selectedCategory != 'الكل')
              TextButton(
                onPressed: () => setState(() => _selectedCategory = 'الكل'),
                child: Text(_english ? 'Show All' : 'عرض الكل'),
              ),
          ],
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            _categoryChip(Icons.apps, 'الكل', _english ? 'All' : 'الكل'),
            _categoryChip(Icons.phone_android, 'هواتف', _english ? 'Phones' : 'هواتف'),
            _categoryChip(Icons.home_repair_service, 'خدمات', _english ? 'Services' : 'خدمات'),
            _categoryChip(Icons.chair, 'منزل', _english ? 'Home' : 'منزل'),
            _categoryChip(Icons.directions_car, 'سيارات', _english ? 'Cars' : 'سيارات'),
            _categoryChip(Icons.checkroom, 'ملابس', _english ? 'Clothing' : 'ملابس'),
            _categoryChip(Icons.more_horiz, 'أخرى', _english ? 'Other' : 'أخرى'),
          ],
        ),
        const SizedBox(height: 24),

        // قائمة أحدث الطلبات في السوق
        Text(
          _english ? 'Recent Requests in Libya' : 'أحدث الطلبات في السوق',
          style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        if (filteredRequests.isEmpty)
          Center(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Text(_english ? 'No matching requests found.' : 'لا توجد طلبات مطابقة لبحثك حالياً.'),
            ),
          )
        else
          ...filteredRequests.map((req) => _buildRequestCard(req, canDelete: false)),

        const SizedBox(height: 16),
        Card(
