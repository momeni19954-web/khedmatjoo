import 'package:flutter/material.dart';

void main() => runApp(const KhedmatjooApp());

const brand = Color(0xFF12344D);
const accent = Color(0xFF20A58A);

class KhedmatjooApp extends StatelessWidget {
  const KhedmatjooApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'خدمت‌جو',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: brand),
        fontFamily: 'Roboto',
      ),
      home: const Directionality(
        textDirection: TextDirection.rtl,
        child: HomePage(),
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
  final description = TextEditingController();
  String city = 'تهران';
  String category = 'تعمیرات منزل';
  final categories = const [
    ('🔧', 'تعمیرات منزل'), ('⚡', 'برق‌کاری'),
    ('🚿', 'لوله‌کشی'), ('🎨', 'نقاشی ساختمان'),
    ('🧹', 'نظافت'), ('🚚', 'حمل‌ونقل'),
    ('🚗', 'خدمات خودرو'), ('💻', 'کامپیوتر'),
  ];

  void showRequest() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) => Directionality(
        textDirection: TextDirection.rtl,
        child: Padding(
          padding: EdgeInsets.fromLTRB(20, 20, 20,
              MediaQuery.of(context).viewInsets.bottom + 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text('درخواست $category', style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: 12),
              DropdownButtonFormField<String>(
                value: city,
                decoration: const InputDecoration(labelText: 'شهر', border: OutlineInputBorder()),
                items: ['تهران','مشهد','اصفهان','شیراز','تبریز','کرج','اهواز','سایر شهرها']
                    .map((v) => DropdownMenuItem(value: v, child: Text(v))).toList(),
                onChanged: (v) => setState(() => city = v ?? city),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: description,
                maxLines: 4,
                decoration: const InputDecoration(
                  labelText: 'شرح خدمت مورد نیاز',
                  hintText: 'جزئیات درخواست را بنویسید...',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              FilledButton(
                onPressed: () {
                  if (description.text.trim().isEmpty) return;
                  Navigator.pop(context);
                  ScaffoldMessenger.of(this.context).showSnackBar(
                    const SnackBar(content: Text('نمونه رابط کاربری؛ هنوز به سرور متصل نیست.')),
                  );
                },
                child: const Text('ادامه ثبت درخواست'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: brand,
        foregroundColor: Colors.white,
        title: const Text('خدمت‌جو', style: TextStyle(fontWeight: FontWeight.bold)),
        actions: [IconButton(onPressed: () {}, icon: const Icon(Icons.notifications_none))],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(color: brand, borderRadius: BorderRadius.circular(20)),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('خدمات مورد نیازت، همین نزدیکی!', style: TextStyle(color: Colors.white, fontSize: 21, fontWeight: FontWeight.bold)),
                SizedBox(height: 8),
                Text('درخواست ثبت کن، پیشنهاد قیمت بگیر و متخصصت را انتخاب کن.', style: TextStyle(color: Colors.white70)),
              ],
            ),
          ),
          const SizedBox(height: 18),
          DropdownButtonFormField<String>(
            value: city,
            decoration: const InputDecoration(labelText: 'شهر دریافت خدمت', prefixIcon: Icon(Icons.location_on_outlined), border: OutlineInputBorder()),
            items: ['تهران','مشهد','اصفهان','شیراز','تبریز','کرج','اهواز','سایر شهرها']
                .map((v) => DropdownMenuItem(value: v, child: Text(v))).toList(),
            onChanged: (v) => setState(() => city = v ?? city),
          ),
          const SizedBox(height: 20),
          Text('دسته‌بندی خدمات', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 12),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: categories.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2, mainAxisSpacing: 10, crossAxisSpacing: 10, childAspectRatio: 2.2,
            ),
            itemBuilder: (context, index) {
              final item = categories[index];
              return Card(
                child: InkWell(
                  borderRadius: BorderRadius.circular(12),
                  onTap: () { setState(() => category = item.$2); showRequest(); },
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Row(children: [
                      Text(item.$1, style: const TextStyle(fontSize: 24)),
                      const SizedBox(width: 8),
                      Expanded(child: Text(item.$2, style: const TextStyle(fontWeight: FontWeight.w600))),
                    ]),
                  ),
                ),
              );
            },
          ),
          const SizedBox(height: 18),
          OutlinedButton.icon(
            onPressed: () => showDialog(context: context, builder: (context) => const AlertDialog(
              title: Text('ثبت‌نام متخصصان'),
              content: Text('ثبت کسب‌وکار رایگان است. فرم کامل ثبت‌نام در مرحله بعد اضافه می‌شود.'),
            )),
            icon: const Icon(Icons.storefront_outlined),
            label: const Text('ثبت رایگان کسب‌وکار'),
          ),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), label: 'خانه'),
          NavigationDestination(icon: Icon(Icons.receipt_long_outlined), label: 'سفارش‌ها'),
          NavigationDestination(icon: Icon(Icons.groups_outlined), label: 'متخصصان'),
          NavigationDestination(icon: Icon(Icons.person_outline), label: 'حساب من'),
        ],
        selectedIndex: 0,
        onDestinationSelected: (_) {},
      ),
    );
  }
}
