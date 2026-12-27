import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

const Color green = Color(0xFF168653);
const Color paleGreen = Color(0xFFEAF6EF);

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // Add your Supabase URL and publishable/anon key before enabling authentication.
  // Never put the Supabase service_role key in this app.
  runApp(const FursadApp());
}

class FursadApp extends StatelessWidget {
  const FursadApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'FURSAD – Global Marketplace',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: green),
        scaffoldBackgroundColor: const Color(0xFFF8FBF9),
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.white,
          foregroundColor: Color(0xFF183629),
          elevation: 0,
        ),
      ),
      home: const WelcomePage(),
    );
  }
}

const categories = <MarketCategory>[
  MarketCategory('Guryaha iyo Kirada', '🏠', 'homes'),
  MarketCategory('Baabuurta iyo Kirada', '🚗', 'cars'),
  MarketCategory('Farsamayaqaanno', '🛠️', 'technicians'),
  MarketCategory('Dhakhtar Guri', '🩺', 'home_doctor'),
  MarketCategory('Suuqa Iibka iyo Iibsiga', '🛍️', 'marketplace'),
  MarketCategory('Shaqaale iyo Hawlwadeenno', '👷', 'workers'),
  MarketCategory('Shaqooyin iyo CV', '💼', 'jobs'),
  MarketCategory('Gaadiid iyo Xamuul', '🚚', 'transport'),
  MarketCategory('Hoteello iyo Hoy', '🏨', 'hotels'),
  MarketCategory('Cunto iyo Maqaayado', '🍽️', 'food'),
  MarketCategory('Beeraha iyo Xoolaha', '🌾', 'agriculture'),
  MarketCategory('Xirfado iyo Adeegyo', '🧰', 'skills'),
  MarketCategory('Dhul iyo Hanti Ganacsi', '🏗️', 'land_business'),
  MarketCategory('Waxbarasho iyo Tababar', '🎓', 'education'),
  MarketCategory('Xaflado iyo Munaasabado', '🎉', 'events'),
  MarketCategory('Fursado Ganacsi iyo Iskaashi', '🤝', 'business_opportunities'),
  MarketCategory('Hawlaha Hablaha – Salon & Qurxin', '🌸', 'salon_beauty'),
];

class MarketCategory {
  final String name;
  final String emoji;
  final String slug;
  const MarketCategory(this.name, this.emoji, this.slug);
}

class WelcomePage extends StatelessWidget {
  const WelcomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Spacer(),
              Container(
                width: 76, height: 76,
                decoration: BoxDecoration(color: paleGreen, borderRadius: BorderRadius.circular(24)),
                child: const Icon(Icons.public, color: green, size: 42),
              ),
              const SizedBox(height: 24),
              const Text('FURSAD', style: TextStyle(fontSize: 38, fontWeight: FontWeight.w900, color: green)),
              const Text('GLOBAL MARKETPLACE', style: TextStyle(letterSpacing: 2, fontWeight: FontWeight.w700)),
              const SizedBox(height: 18),
              const Text('Hal meel oo aad ka heli karto adeegyo, shaqooyin iyo fursado ganacsi.',
                  style: TextStyle(fontSize: 19, height: 1.5)),
              const SizedBox(height: 12),
              const Text('Ku xidhnow macaamiil, xirfadlayaal iyo ganacsiyo meel kasta oo aad joogto.',
                  style: TextStyle(color: Colors.black54, height: 1.5)),
              const Spacer(),
              SizedBox(width: double.infinity, child: FilledButton(
                style: FilledButton.styleFrom(backgroundColor: green, padding: const EdgeInsets.symmetric(vertical: 17)),
                onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const LanguagePage())),
                child: const Text('Bilow', style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
              )),
              const SizedBox(height: 12),
              const Center(child: Text('FURSAD • Fursadahaaga meel keliya', style: TextStyle(color: Colors.black45))),
            ],
          ),
        ),
      ),
    );
  }
}

class LanguagePage extends StatefulWidget {
  const LanguagePage({super.key});
  @override
  State<LanguagePage> createState() => _LanguagePageState();
}

class _LanguagePageState extends State<LanguagePage> {
  String language = 'Af-Soomaali';
  final languages = ['Af-Soomaali', 'English', 'Italiano', 'Français', 'አማርኛ', 'Afaan Oromoo', 'العربية'];
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Dooro luqadda')),
    body: Padding(
      padding: const EdgeInsets.all(20),
      child: Column(children: [
        const Text('Luqaddee ayaad rabtaa inaad isticmaasho?', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
        const SizedBox(height: 18),
        ...languages.map((l) => Card(
          child: RadioListTile<String>(value: l, groupValue: language, title: Text(l),
            onChanged: (v) => setState(() => language = v!)),
        )),
        const Spacer(),
        SizedBox(width: double.infinity, child: FilledButton(
          style: FilledButton.styleFrom(backgroundColor: green, padding: const EdgeInsets.all(16)),
          onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const AccessPage())),
          child: const Text('Sii wad'),
        )),
      ]),
    ),
  );
}

class AccessPage extends StatelessWidget {
  const AccessPage({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Furitaanka FURSAD')),
    body: Padding(
      padding: const EdgeInsets.all(22),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const SizedBox(height: 18),
        const Icon(Icons.lock_open_rounded, color: green, size: 54),
        const SizedBox(height: 18),
        const Text('Hal mar bixi, si joogto ah u isticmaal',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
        const SizedBox(height: 12),
        const Text('Qiimaha furitaanka FURSAD waa:', style: TextStyle(fontSize: 16)),
        const SizedBox(height: 6),
        const Text(r'$2 USD', style: TextStyle(fontSize: 36, color: green, fontWeight: FontWeight.w900)),
        const SizedBox(height: 10),
        const Text('Lacag hal mar ah. Ma jiro lacag bille ama sannadle ah. Diiwaangelintu waa bilaash.'),
        const SizedBox(height: 20),
        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(color: paleGreen, borderRadius: BorderRadius.circular(14)),
          child: const Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Icon(Icons.info_outline, color: green),
            SizedBox(width: 10),
            Expanded(child: Text('Lacag-bixintu hadda way dansan tahay (OFF). Boggan waa diyaar-garow; wax lacag ah lagama qaadayo ilaa milkiiluhu si rasmi ah u hawlgeliyo.')),
          ]),
        ),
        const Spacer(),
        SizedBox(width: double.infinity, child: FilledButton(
          style: FilledButton.styleFrom(backgroundColor: green, padding: const EdgeInsets.all(16)),
          onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const SignInChoicePage())),
          child: const Text('Sii wad diiwaangelinta bilaashka ah'),
        )),
      ]),
    ),
  );
}

class SignInChoicePage extends StatelessWidget {
  const SignInChoicePage({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Akoon samee ama gal')),
    body: Padding(
      padding: const EdgeInsets.all(22),
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        const SizedBox(height: 24),
        const Text('Dooro habka aad ku gelayso', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
        const SizedBox(height: 20),
        _SignInButton(icon: Icons.g_mobiledata, title: 'Google', onTap: () => _notConnected(context)),
        _SignInButton(icon: Icons.phone_android, title: 'Lambarka telefoonka', onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const PhonePage()))),
        _SignInButton(icon: Icons.apple, title: 'Apple ID', onTap: () => _notConnected(context)),
        const Spacer(),
        const Text('Xusuusin: adeegyada gelitaanka waxay u baahan yihiin in Supabase iyo aqoonsiyada Google/Apple si ammaan ah loo habeeyo.',
          textAlign: TextAlign.center, style: TextStyle(color: Colors.black54)),
      ]),
    ),
  );
  static void _notConnected(BuildContext context) => ScaffoldMessenger.of(context).showSnackBar(
    const SnackBar(content: Text('Habkan weli lama xidhin. Marka hore waa in la habeeyo aqoonsiga adeegga.')));
}

class _SignInButton extends StatelessWidget {
  final IconData icon; final String title; final VoidCallback onTap;
  const _SignInButton({required this.icon, required this.title, required this.onTap});
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 12),
    child: OutlinedButton.icon(
      onPressed: onTap, icon: Icon(icon), label: Text(title),
      style: OutlinedButton.styleFrom(padding: const EdgeInsets.all(17), alignment: Alignment.centerLeft),
    ),
  );
}

class PhonePage extends StatefulWidget {
  const PhonePage({super.key});
  @override
  State<PhonePage> createState() => _PhonePageState();
}
class _PhonePageState extends State<PhonePage> {
  final phone = TextEditingController();
  @override
  void dispose() { phone.dispose(); super.dispose(); }
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Lambarka telefoonka')),
    body: Padding(
      padding: const EdgeInsets.all(22),
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        const Text('Geli lambarkaaga telefoonka', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
        const SizedBox(height: 16),
        TextField(controller: phone, keyboardType: TextInputType.phone, decoration: const InputDecoration(labelText: 'Tusaale: +252...', border: OutlineInputBorder())),
        const SizedBox(height: 14),
        FilledButton(onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('OTP weli lama hawlgelin. Supabase Phone Auth ayaa loo baahan yahay.'))),
          style: FilledButton.styleFrom(backgroundColor: green, padding: const EdgeInsets.all(16)),
          child: const Text('Codso koodhka'),
        ),
      ]),
    ),
  );
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override
  State<HomePage> createState() => _HomePageState();
}
class _HomePageState extends State<HomePage> {
  String query = '';
  @override
  Widget build(BuildContext context) {
    final shown = categories.where((c) => c.name.toLowerCase().contains(query.toLowerCase())).toList();
    return Scaffold(
      appBar: AppBar(title: const Text('FURSAD', style: TextStyle(fontWeight: FontWeight.w900, color: green)),
        actions: [IconButton(onPressed: () {}, icon: const Icon(Icons.notifications_none))]),
      body: ListView(padding: const EdgeInsets.all(16), children: [
        Container(padding: const EdgeInsets.all(18), decoration: BoxDecoration(
          gradient: const LinearGradient(colors: [green, Color(0xFF36A875)]),
          borderRadius: BorderRadius.circular(20)),
          child: const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('Ku soo dhowow FURSAD', style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
            SizedBox(height: 6),
            Text('Raadi adeeg, shaqo ama fursad ganacsi.', style: TextStyle(color: Colors.white)),
          ]),
        ),
        const SizedBox(height: 16),
        TextField(decoration: InputDecoration(prefixIcon: const Icon(Icons.search), hintText: 'Raadi adeeg ama fursad...', filled: true, fillColor: Colors.white, border: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: BorderSide.none)),
          onChanged: (v) => setState(() => query = v)),
        const SizedBox(height: 20),
        const Text('Qaybaha FURSAD', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
        const SizedBox(height: 10),
        GridView.builder(shrinkWrap: true, physics: const NeverScrollableScrollPhysics(),
          itemCount: shown.length, gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2, childAspectRatio: 1.45, crossAxisSpacing: 10, mainAxisSpacing: 10),
          itemBuilder: (context, i) {
            final c = shown[i];
            return InkWell(onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => CategoryPage(category: c))),
              child: Container(padding: const EdgeInsets.all(13), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), border: Border.all(color: const Color(0xFFE5EEE8))),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisAlignment: MainAxisAlignment.center, children: [
                  Text(c.emoji, style: const TextStyle(fontSize: 27)),
                  const SizedBox(height: 8),
                  Text(c.name, style: const TextStyle(fontWeight: FontWeight.w700), maxLines: 2, overflow: TextOverflow.ellipsis),
                ])),
            );
          }),
      ]),
      bottomNavigationBar: NavigationBar(destinations: const [
        NavigationDestination(icon: Icon(Icons.home_outlined), label: 'Bogga'),
        NavigationDestination(icon: Icon(Icons.favorite_border), label: 'Kaydsan'),
        NavigationDestination(icon: Icon(Icons.add_circle_outline), label: 'Ku dar'),
        NavigationDestination(icon: Icon(Icons.chat_bubble_outline), label: 'Farriimo'),
        NavigationDestination(icon: Icon(Icons.person_outline), label: 'Akoon'),
      ], selectedIndex: 0),
    );
  }
}

class CategoryPage extends StatelessWidget {
  final MarketCategory category;
  const CategoryPage({super.key, required this.category});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text(category.name)),
    body: Center(child: Padding(padding: const EdgeInsets.all(24), child: Column(
      mainAxisAlignment: MainAxisAlignment.center, children: [
        Text(category.emoji, style: const TextStyle(fontSize: 58)),
        const SizedBox(height: 16),
        Text(category.name, style: const TextStyle(fontSize: 23, fontWeight: FontWeight.bold), textAlign: TextAlign.center),
        const SizedBox(height: 12),
        const Text('Liisaska iyo adeegyada qaybtan ayaa ka muuqan doona marka database-ka iyo maamulka xayeysiisyada la xidho.'),
        const SizedBox(height: 18),
        FilledButton(onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Ku darista xayeysiisyada weli lama hawlgelin.'))),
          style: FilledButton.styleFrom(backgroundColor: green),
          child: const Text('Ku dar xayeysiis'),
        ),
      ],
    ))),
  );
}
