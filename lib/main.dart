
import 'package:flutter/material.dart';
import 'welcome_screen.dart';

void main() {
  runApp(const AndiApp());
}

class AndiApp extends StatelessWidget {
  const AndiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'ANDI',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF176B5B),
        ),
        useMaterial3: true,
        fontFamily: 'Roboto',
      ),
      home: const WelcomeScreen(
        nextScreen: HomePage(),
      ),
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

  String _search = '';
  String _category = 'الكل';
  String _city = 'البيضاء';

  static const Color _primaryColor = Color(0xFF176B5B);

  final List<String> _categories = [
    'الكل',
    'هواتف',
    'خدمات',
    'منزل',
    'سيارات',
    'ملابس',
    'أخرى',
  ];

  final List<String> _libyanCities = [
    'البيضاء', 'شحات', 'سوسة', 'مسة', 'الفايدية',
    'عمر المختار', 'سلنطة', 'مراوة', 'قندولة', 'وردامة',
    'القبة', 'الأبرق', 'القيقب', 'لالا', 'درنة',
    'أم الرزم', 'التميمي', 'مرتوبة', 'رأس الهلال', 'المرج',
    'تاكنس', 'جردس العبيد', 'البياضة', 'توكرة', 'الأبيار',
    'بنغازي', 'قمينس', 'سلوق', 'المقرون', 'تيكا',
    'طبرق', 'كمبوت', 'امساعد', 'بئر الأشهب', 'البردي',
    'الجغبوب', 'أجدابيا', 'البريقة', 'بشر', 'العقيلة',
    'سلطان', 'الزويتينة', 'جالو', 'أوجلة', 'إجخرة',
    'مرادة', 'سرت', 'رأس لانوف', 'بن جواد', 'هراوة',
    'أبو هادي', 'الجفرة', 'هون', 'ودان', 'سوكنة',
    'زلة', 'الفقهاء', 'مصراتة', 'تاورغاء', 'زليتن',
    'الخمس', 'مسلاتة', 'ترهونة', 'بني وليد', 'القره بوللي',
    'تاجوراء', 'طرابلس', 'جنزور', 'السواني', 'قصر بن غشير',
    'العزيزية', 'الزهراء', 'الماية', 'الزاوية', 'صرمان',
    'صبراتة', 'العجيلات', 'الجميل', 'رقدالين', 'زلطن',
    'زوارة', 'أبو كماش', 'رأس اجدير', 'غريان', 'الأصابعة',
    'ككلة', 'يفرن', 'القلعة', 'الرياينة', 'الزنتان',
    'الرجبان', 'جادو', 'الرحيبات', 'الحرابة', 'كاباو',
    'نالوت', 'وازين', 'تيجي', 'بدر', 'الجوش',
    'شكشوك', 'غدامس', 'درج', 'سيناون', 'الشويرف',
    'نسمة', 'مزدة', 'سبها', 'براك الشاطئ', 'أدري',
    'برقن', 'الغريفة', 'أوباري', 'بنت بية', 'جرمة',
    'مرزق', 'تراغن', 'أم الأرانب', 'زويلة', 'القطرون',
    'غات', 'العوينات', 'تهالة', 'البركت', 'الكفرة',
    'تازربو', 'ربيانة',
  ];

  final List<Map<String, String>> _requests = [
    {
      'title': 'مطلوب شاشة آيفون 13 برو أصلية',
      'cat': 'هواتف',
      'city': 'البيضاء',
      'price': '850 د.ل',
      'mine': '0',
    },
    {
      'title': 'مطلوب فني صيانة مكيفات سبليت',
      'cat': 'خدمات',
      'city': 'شحات',
      'price': 'حسب الاتفاق',
      'mine': '0',
    },
    {
      'title': 'أبحث عن طقم صالون مودرن نظيف',
      'cat': 'منزل',
      'city': 'بنغازي',
      'price': '2,200 د.ل',
      'mine': '0',
    },
  ];

  String _categoryLabel(String category) {
    if (!_english) return category;

    const translations = <String, String>{
      'الكل': 'All',
      'هواتف': 'Phones',
      'خدمات': 'Services',
      'منزل': 'Home',
      'سيارات': 'Cars',
      'ملابس': 'Clothes',
      'أخرى': 'Other',
    };

    return translations[category] ?? category;
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: _english ? TextDirection.ltr : TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: _primaryColor,
          foregroundColor: Colors.white,
          title: Text(
            _english ? 'ANDI' : 'عندي',
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          actions: [
            TextButton(
              onPressed: () {
                setState(() {
                  _english = !_english;
                });
              },
              child: Text(
                _english ? 'AR' : 'EN',
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
        body: SafeArea(
          child: IndexedStack(
            index: _index,
            children: [
              _homeTab(),
              _myTab(),
              _accountTab(),
            ],
          ),
        ),
        bottomNavigationBar: NavigationBar(
          selectedIndex: _index,
          onDestinationSelected: (value) {
            setState(() {
              _index = value;
            });
          },
          destinations: [
            NavigationDestination(
              icon: const Icon(Icons.home_outlined),
              label: _english ? 'Home' : 'الرئيسية',
            ),
            NavigationDestination(
              icon: const Icon(Icons.receipt_long_outlined),
              label: _english ? 'My requests' : 'طلباتي',
            ),
            NavigationDestination(
              icon: const Icon(Icons.person_outline),
              label: _english ? 'Account' : 'حسابي',
            ),
          ],
        ),
      ),
    );
  }

  Widget _homeTab() {
    final list = _requests.where((request) {
      final title = request['title']!.toLowerCase();
      final city = request['city']!;

      final search = _search.toLowerCase();

      final matchesSearch =
          title.contains(search) || city.contains(_search);

      final matchesCategory =
          _category == 'الكل' || request['cat'] == _category;

      return matchesSearch && matchesCategory;
    }).toList();

    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Text(
          _english ? 'Looking for something?' : 'تدور على شيء؟',
          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
              ),
        ),
        const SizedBox(height: 6),
        Text(
          _english
              ? 'Post what you need and get offers.'
              : 'اطلب اللي تحتاجه وخلي التجار يقدموا لك عروضهم.',
        ),
        const SizedBox(height: 16),

        TextField(
          onChanged: (value) {
            setState(() {
              _search = value;
            });
          },
          decoration: InputDecoration(
            hintText: _english
                ? 'Search product or city...'
                : 'ابحث عن منتج، خدمة، أو مدينة...',
            prefixIcon: const Icon(Icons.search),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
            ),
          ),
        ),

        const SizedBox(height: 14),

        FilledButton.icon(
          style: FilledButton.styleFrom(
            backgroundColor: _primaryColor,
            padding: const EdgeInsets.symmetric(vertical: 14),
          ),
          onPressed: _openPostSheet,
          icon: const Icon(Icons.add),
          label: Text(
            _english ? 'Post a request' : 'انشر طلبك الآن',
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
        ),

        const SizedBox(height: 20),

        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: _categories.map((category) {
            final selected = _category == category;

            return ChoiceChip(
              label: Text(_categoryLabel(category)),
              selected: selected,
              selectedColor: _primaryColor,
              labelStyle: TextStyle(
                color: selected ? Colors.white : Colors.black87,
              ),
              onSelected: (value) {
                if (!value) return;

                setState(() {
                  _category = category;
                });
              },
            );
          }).toList(),
        ),

        const SizedBox(height: 20),

        if (list.isEmpty)
          Padding(
            padding: const EdgeInsets.all(20),
            child: Center(
              child: Text(
                _english ? 'No results found.' : 'لا توجد نتائج.',
              ),
            ),
          )
        else
          ...list.map((request) => _card(request, false)),

        const SizedBox(height: 12),

        Card(
          color: _primaryColor.withOpacity(0.08),
          elevation: 0,
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Row(
              children: [
                const Icon(
                  Icons.location_on_outlined,
                  color: _primaryColor,
                ),
                const SizedBox(width: 8),
                Text(
                  _english
                      ? 'Launching in Libya'
                      : 'الإطلاق الأول في ليبيا',
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    color: _primaryColor,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _myTab() {
    final mine = _requests
        .where((request) => request['mine'] == '1')
        .toList();

    if (mine.isEmpty) {
      return Center(
        child: Text(
          _english
              ? 'No requests yet.'
              : 'لم تقم بنشر أي طلبات بعد.',
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(20),
      itemCount: mine.length,
      itemBuilder: (context, index) {
        return _card(mine[index], true);
      },
    );
  }

  Widget _accountTab() {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        ListTile(
          leading: const Icon(
            Icons.location_city,
            color: _primaryColor,
          ),
          title: Text(
            _english ? 'City' : 'المدينة الافتراضية',
          ),
          trailing: DropdownButton<String>(
            value: _city,
            underline: const SizedBox(),
            items: _libyanCities.map((city) {
              return DropdownMenuItem<String>(
                value: city,
                child: Text(city),
              );
            }).toList(),
            onChanged: (value) {
              if (value == null) return;

              setState(() {
                _city = value;
              });
            },
          ),
        ),

        SwitchListTile(
          secondary: const Icon(
            Icons.storefront,
            color: _primaryColor,
          ),
          title: Text(
            _english ? 'Merchant Mode' : 'وضع التاجر / مقدم الخدمة',
          ),
          value: _isMerchant,
          onChanged: (value) {
            setState(() {
              _isMerchant = value;
            });
          },
        ),
      ],
    );
  }

  Widget _card(Map<String, String> request, bool canDelete) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: ListTile(
        title: Text(
          request['title']!,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(
          '${_categoryLabel(request['cat']!)} • '
          '${request['city']} • '
          '${request['price']}',
        ),
        trailing: canDelete
            ? IconButton(
                icon: const Icon(
                  Icons.delete,
                  color: Colors.red,
                ),
                onPressed: () {
                  setState(() {
                    _requests.remove(request);
                  });
                },
              )
            : (_isMerchant
                ? TextButton(
                    onPressed: () {
                      _msg(
                        _english
                            ? 'Offer sent!'
                            : 'تم إرسال عرضك!',
                      );
                    },
                    child: Text(
                      _english ? 'Offer' : 'قدّم عرض',
                    ),
                  )
                : null),
      ),
    );
  }

  void _openPostSheet() {
    final titleController = TextEditingController();
    final priceController = TextEditingController();

    String category = 'هواتف';
    String city = _city;

    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (sheetContext) {
        return StatefulBuilder(
          builder: (sheetContext, setModalState) {
            return Padding(
              padding: EdgeInsets.fromLTRB(
                20,
                20,
                20,
                MediaQuery.of(sheetContext).viewInsets.bottom + 20,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  TextField(
                    controller: titleController,
                    decoration: InputDecoration(
                      labelText: _english
                          ? 'What do you need?'
                          : 'شنو حاجتك؟',
                    ),
                  ),

                  const SizedBox(height: 10),

                  DropdownButtonFormField<String>(
                    value: category,
                    decoration: InputDecoration(
                      labelText: _english ? 'Category' : 'التصنيف',
                    ),
                    items: _categories
                        .where((item) => item != 'الكل')
                        .map((item) {
                      return DropdownMenuItem<String>(
                        value: item,
                        child: Text(_categoryLabel(item)),
                      );
                    }).toList(),
                    onChanged: (value) {
                      if (value == null) return;

                      setModalState(() {
                        category = value;
                      });
                    },
                  ),

                  const SizedBox(height: 10),

                  DropdownButtonFormField<String>(
                    value: city,
                    decoration: InputDecoration(
                      labelText: _english ? 'City' : 'المدينة',
                    ),
                    items: _libyanCities.map((item) {
                      return DropdownMenuItem<String>(
                        value: item,
                        child: Text(item),
                      );
                    }).toList(),
                    onChanged: (value) {
                      if (value == null) return;

                      setModalState(() {
                        city = value;
                      });
                    },
                  ),

                  const SizedBox(height: 10),

                  TextField(
                    controller: priceController,
                    keyboardType: TextInputType.text,
                    decoration: InputDecoration(
                      labelText: _english
                          ? 'Budget (optional)'
                          : 'الميزانية (اختياري)',
                    ),
                  ),

                  const SizedBox(height: 14),

                  FilledButton(
                    style: FilledButton.styleFrom(
                      backgroundColor: _primaryColor,
                    ),
                    onPressed: () {
                      final title = titleController.text.trim();
                      final price = priceController.text.trim();

                      if (title.isEmpty) {
                        _msg(
                          _english
                              ? 'Please enter your request.'
                              : 'اكتب طلبك أولاً.',
                        );
                        return;
                      }

                      setState(() {
                        _requests.insert(0, {
                          'title': title,
                          'cat': category,
                          'city': city,
                          'price': price.isEmpty
                              ? 'حسب الاتفاق'
                              : '$price د.ل',
                          'mine': '1',
                        });

                        _index = 1;
                      });

                      Navigator.pop(sheetContext);

                      if (mounted) {
                        _msg(
                          _english
                              ? 'Published!'
                              : 'تم نشر طلبك بنجاح!',
                        );
                      }
                    },
                    child: Text(
                      _english ? 'Publish' : 'نشر الطلب',
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    ).whenComplete(() {
      titleController.dispose();
      priceController.dispose();
    });
  }

  void _msg(String message) {
    if (!mounted) return;

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(content: Text(message)),
      );
  }
}
