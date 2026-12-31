import 'package:flutter/material.dart';

final navigatorKey = GlobalKey<NavigatorState>();

void main() {
  runApp(const CareHomeApp());
}

// COLORS
const Color navy = Color(0xFF123966);
const Color teal = Color(0xFF16AAA8);
const Color background = Color(0xFFEAF1FA);
const photo = 'assets/images/care-home_doctor.png';

// Shared user data
class UserData {
  static final name = ValueNotifier<String>('مستخدم جديد');
  static String email = '';
  static String phone = '';
  static String password = '';

  static void register({
    required String fullName,
    required String userEmail,
    required String userPhone,
    required String userPassword,
  }) {
    name.value = fullName.trim();
    email = userEmail.trim();
    phone = userPhone.trim();
    password = userPassword;
  }
}

class CareHomeApp extends StatelessWidget {
  const CareHomeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'CareHome',
      navigatorKey: navigatorKey,
      theme: ThemeData(
        scaffoldBackgroundColor: background,
        fontFamily: 'Roboto',
        colorScheme: ColorScheme.fromSeed(seedColor: navy),
      ),
      home: const SplashScreen(),
    );
  }
}

// ==================================================
// 1. SPLASH SCREEN
// ==================================================

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 3), () {
      if (!mounted) return;
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const OnboardingScreen()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              'assets/images/carehome_logo.png',
              width: 210,
              fit: BoxFit.contain,
            ),
            const SizedBox(height: 65),
            const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SplashDot(),
                SizedBox(width: 9),
                SplashDot(),
                SizedBox(width: 9),
                SplashDot(),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class SplashDot extends StatelessWidget {
  const SplashDot({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 9,
      height: 9,
      decoration: const BoxDecoration(
        color: teal,
        shape: BoxShape.circle,
      ),
    );
  }
}

// ==================================================
// 2. ONBOARDING
// ==================================================

class OnboardingData {
  final String image, title, description;

  const OnboardingData({
    required this.image,
    required this.title,
    required this.description,
  });
}

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final pageController = PageController();
  int currentPage = 0;

  final pages = const [
    OnboardingData(
      image: 'assets/images/carehome_onboarding_illustration.png',
      title: 'رعاية صحية شاملة في منزلك',
      description:
      'نقدم لك أفضل الخدمات الطبية والتمريضية وأنت في منزلك بكل أمان وراحة.',
    ),
    OnboardingData(
      image: 'assets/images/carehome_onboarding2.png',
      title: 'طاقم طبي محترف وموثوق',
      description:
      'فريقنا مؤهل ومدرب لتقديم العناية الفائقة لك وأحبائك على مدار الساعة.',
    ),
    OnboardingData(
      image: 'assets/images/carehome_onboarding3.png',
      title: 'استشارات طبية عن بعد',
      description:
      'تواصل مع طبيبك المفضل في أي وقت عبر مكالمات الفيديو للحصول على استشارة فورية.',
    ),
  ];

  void openLogin() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const LoginScreen()),
    );
  }

  void nextPage() {
    if (currentPage < pages.length - 1) {
      pageController.nextPage(
        duration: const Duration(milliseconds: 350),
        curve: Curves.easeInOut,
      );
    } else {
      openLogin();
    }
  }

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Align(
              alignment: Alignment.centerRight,
              child: TextButton(
                onPressed: openLogin,
                child: const Text(
                  'تخطي',
                  style: TextStyle(color: Colors.black87, fontSize: 16),
                ),
              ),
            ),
            Expanded(
              child: PageView.builder(
                controller: pageController,
                itemCount: pages.length,
                onPageChanged: (i) => setState(() => currentPage = i),
                itemBuilder: (context, index) {
                  final page = pages[index];
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Column(
                      children: [
                        SizedBox(
                          height: MediaQuery.of(context).size.height * 0.42,
                          width: double.infinity,
                          child: Image.asset(page.image, fit: BoxFit.contain),
                        ),
                        const SizedBox(height: 20),
                        Text(
                          page.title,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 23,
                            fontWeight: FontWeight.w600,
                            color: Color(0xFF173653),
                          ),
                        ),
                        const SizedBox(height: 15),
                        Text(
                          page.description,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 16,
                            height: 1.6,
                            color: Color(0xFF333333),
                          ),
                        ),
                        const SizedBox(height: 20),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: List.generate(
                            pages.length,
                                (i) => AnimatedContainer(
                              duration: const Duration(milliseconds: 250),
                              margin: const EdgeInsets.symmetric(horizontal: 4),
                              width: currentPage == i ? 21 : 7,
                              height: 7,
                              decoration: BoxDecoration(
                                color: currentPage == i
                                    ? teal
                                    : const Color(0xFFD6E0E8),
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(30, 8, 30, 25),
              child: SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton(
                  onPressed: nextPage,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: navy,
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(9),
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.arrow_back, size: 19),
                      const SizedBox(width: 12),
                      Text(
                        currentPage == 2 ? 'ابدأ الآن' : 'التالي',
                        style: const TextStyle(fontSize: 17),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ==================================================
// 3. LOGIN
// ==================================================

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  bool hidePassword = true;

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  void login() {
    final email = emailController.text.trim();
    final password = passwordController.text;

    if (email.isEmpty || password.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('من فضلك أدخل البريد الإلكتروني وكلمة المرور')),
      );
      return;
    }

    // If a registered account exists, check its credentials.
    if (UserData.email.isNotEmpty &&
        (email != UserData.email && email != UserData.phone ||
            password != UserData.password)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('بيانات تسجيل الدخول غير صحيحة')),
      );
      return;
    }

    if (UserData.email.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('من فضلك أنشئ حساباً أولاً')),
      );
      return;
    }

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const HomeScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 25),
          child: Column(
            children: [
              const SizedBox(height: 95),
              Image.asset(
                'assets/images/carehome_logo.png',
                width: 145,
                height: 110,
                fit: BoxFit.contain,
              ),
              const SizedBox(height: 15),
              const Text('تسجيل الدخول',
                  style: TextStyle(fontSize: 23, fontWeight: FontWeight.w600)),
              const SizedBox(height: 8),
              const Text('مرحباً بك مجدداً في Care Home',
                  style: TextStyle(fontSize: 14)),
              const SizedBox(height: 55),
              const Align(
                alignment: Alignment.centerRight,
                child: Text('البريد الإلكتروني أو رقم الهاتف'),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: emailController,
                textDirection: TextDirection.rtl,
                keyboardType: TextInputType.emailAddress,
                decoration: InputDecoration(
                  hintText: 'أدخل البريد الإلكتروني أو رقم الهاتف',
                  hintStyle: const TextStyle(fontSize: 12),
                  prefixIcon: const Icon(Icons.person_outline),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(9),
                  ),
                ),
              ),
              const SizedBox(height: 15),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  TextButton(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('استعادة كلمة المرور ستضاف لاحقاً')),
                      );
                    },
                    child: const Text('نسيت كلمة المرور؟',
                        style: TextStyle(color: teal, fontSize: 12)),
                  ),
                  const Text('كلمة المرور'),
                ],
              ),
              TextField(
                controller: passwordController,
                obscureText: hidePassword,
                textDirection: TextDirection.rtl,
                decoration: InputDecoration(
                  hintText: 'أدخل كلمة المرور',
                  hintStyle: const TextStyle(fontSize: 12),
                  prefixIcon: const Icon(Icons.lock_outline),
                  suffixIcon: IconButton(
                    onPressed: () => setState(() => hidePassword = !hidePassword),
                    icon: Icon(hidePassword
                        ? Icons.visibility_off_outlined
                        : Icons.visibility_outlined),
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(9),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton.icon(
                  onPressed: login,
                  icon: const Icon(Icons.login),
                  label: const Text('تسجيل دخول'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: navy,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 15),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text('ليس لديك حساب؟'),
                  TextButton(
                    onPressed: () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const SignUpScreen()),
                    ),
                    child: const Text('إنشاء حساب جديد',
                        style: TextStyle(color: teal, fontWeight: FontWeight.bold)),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ==================================================
// 4. SIGN UP
// ==================================================

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final nameController = TextEditingController();
  final phoneController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  @override
  void dispose() {
    nameController.dispose();
    phoneController.dispose();
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  void signUp() {
    if (nameController.text.trim().isEmpty ||
        phoneController.text.trim().isEmpty ||
        emailController.text.trim().isEmpty ||
        passwordController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('من فضلك أدخل جميع البيانات')),
      );
      return;
    }

    UserData.register(
      fullName: nameController.text,
      userEmail: emailController.text,
      userPhone: phoneController.text,
      userPassword: passwordController.text,
    );

    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) => const HomeScreen()),
          (route) => false,
    );
  }

  Widget inputField(
      String label,
      String hint,
      TextEditingController controller,
      IconData icon, {
        TextInputType keyboardType = TextInputType.text,
        bool obscure = false,
      }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Text(label, style: const TextStyle(fontSize: 13)),
        const SizedBox(height: 6),
        TextField(
          controller: controller,
          keyboardType: keyboardType,
          obscureText: obscure,
          textDirection: TextDirection.rtl,
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: const TextStyle(fontSize: 12),
            prefixIcon: Icon(icon, size: 20),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
        ),
        const SizedBox(height: 12),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 30),
          child: Column(
            children: [
              const SizedBox(height: 40),
              Image.asset('assets/images/carehome_logo.png', width: 85, height: 75),
              const Text('Care Home',
                  style: TextStyle(fontSize: 19, fontWeight: FontWeight.w600, color: navy)),
              const Text('الرعاية الصحية الذكية', style: TextStyle(fontSize: 12)),
              const SizedBox(height: 35),
              const Text('إنشاء حساب جديد',
                  style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold, color: navy)),
              const SizedBox(height: 25),
              inputField('الاسم الكامل', 'أدخل اسمك الكامل', nameController, Icons.person_outline),
              inputField('رقم الهاتف', '+966 5X XXX XXXX', phoneController, Icons.phone_outlined,
                  keyboardType: TextInputType.phone),
              inputField('البريد الإلكتروني', 'name@example.com', emailController, Icons.email_outlined,
                  keyboardType: TextInputType.emailAddress),
              inputField('كلمة المرور', 'أدخل كلمة المرور', passwordController, Icons.lock_outline,
                  obscure: true),
              SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton(
                  onPressed: signUp,
                  style: ElevatedButton.styleFrom(backgroundColor: navy, foregroundColor: Colors.white),
                  child: const Text('إنشاء حساب'),
                ),
              ),
              const SizedBox(height: 12),
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('لديك حساب بالفعل؟ تسجيل الدخول', style: TextStyle(color: teal)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ==================================================
// 5. HOME SCREEN
// ==================================================

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selectedTab = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: IndexedStack(
          index: selectedTab,
          children: const [
            HomeContent(),
            ServicesScreen(),
            BookingsScreen(),
            ProfileScreen(),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedTab,
        onTap: (i) => setState(() => selectedTab = i),
        type: BottomNavigationBarType.fixed,
        selectedItemColor: navy,
        unselectedItemColor: Colors.black54,
        selectedFontSize: 11,
        unselectedFontSize: 11,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home_outlined), label: 'الرئيسية'),
          BottomNavigationBarItem(icon: Icon(Icons.medical_services_outlined), label: 'الخدمات'),
          BottomNavigationBarItem(icon: Icon(Icons.calendar_month_outlined), label: 'الحجوزات'),
          BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: 'الملف'),
        ],
      ),
    );
  }
}

class HomeContent extends StatelessWidget {
  const HomeContent({super.key});

  Widget serviceCard(IconData icon, String title) {
    return InkWell(
      onTap: () => openPage(ServiceDetails(title: title)),
      child: Container(
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
        padding: const EdgeInsets.all(10),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(
              backgroundColor: const Color(0xFFE3F8F5),
              child: Icon(icon, color: teal),
            ),
            const SizedBox(height: 10),
            Text(title, style: const TextStyle(fontSize: 13, color: navy, fontWeight: FontWeight.w500)),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 15),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Row(
            children: [
              CircleAvatar(
                backgroundColor: const Color(0xFFDDF4F3),
                child: IconButton(
                  onPressed: () => openPage(const NotificationsScreen()),
                  icon: const Icon(Icons.notifications_none, color: navy),
                ),
              ),
              const Spacer(),
              const Text('Care Home', style: TextStyle(fontSize: 17, fontWeight: FontWeight.w500)),
              const Spacer(),
              const CircleAvatar(backgroundImage: AssetImage(photo)),
            ],
          ),
          const Divider(),
          const SizedBox(height: 10),
          ValueListenableBuilder<String>(
            valueListenable: UserData.name,
            builder: (context, name, child) => Text(
              'مرحباً، $name',
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: navy),
            ),
          ),
          const Text('كيف يمكننا مساعدتك اليوم؟', style: TextStyle(fontSize: 12)),
          const SizedBox(height: 15),
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
            childAspectRatio: 1.05,
            children: [
              serviceCard(Icons.medical_services, 'تمريض منزلي'),
              serviceCard(Icons.person_add_alt_1, 'زيارة طبيب'),
              serviceCard(Icons.healing, 'علاج طبيعي'),
              serviceCard(Icons.science_outlined, 'تحاليل طبية'),
            ],
          ),
          const SizedBox(height: 20),
          const Text('المواعيد القادمة',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: navy)),
          const SizedBox(height: 10),
          panel(Column(
            children: [
              Row(
                children: [
                  Image.asset(photo, width: 45, height: 45),
                  const SizedBox(width: 10),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text('د. خالد عبدالله', style: TextStyle(fontWeight: FontWeight.bold)),
                        Text('استشاري أمراض القلب', style: TextStyle(fontSize: 11)),
                      ],
                    ),
                  ),
                ],
              ),
              const Divider(),
              const Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('10:00 صباحاً', style: TextStyle(fontSize: 11)),
                  Text('الخميس 25 ديسمبر', style: TextStyle(fontSize: 11)),
                ],
              ),
              const SizedBox(height: 10),
              action('إدارة الموعد', () => openPage(const BookingsScreen())),
            ],
          )),
          const SizedBox(height: 18),
          const Text('نصائح صحية',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: navy)),
          const SizedBox(height: 10),
          Container(
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
            clipBehavior: Clip.antiAlias,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Image.asset('assets/images/carehome_health_article.png',
                    width: double.infinity, height: 120, fit: BoxFit.cover),
                const Padding(
                  padding: EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text('5 نصائح للحفاظ على صحة القلب',
                          style: TextStyle(fontWeight: FontWeight.bold, color: navy)),
                      SizedBox(height: 5),
                      Text('تعرف على أهم النصائح للحفاظ على صحتك.', style: TextStyle(fontSize: 11)),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}

// ==================================================
// 6. SERVICES SCREEN
// ==================================================

class ServicesScreen extends StatelessWidget {
  const ServicesScreen({super.key});

  Widget serviceItem(IconData icon, String title, String description) {
    return InkWell(
      onTap: () => openPage(ServiceDetails(title: title)),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Center(
              child: CircleAvatar(
                radius: 22,
                backgroundColor: const Color(0xFFE3F8F5),
                child: Icon(icon, color: teal),
              ),
            ),
            const SizedBox(height: 10),
            Center(
              child: Text(title,
                  style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: navy)),
            ),
            const SizedBox(height: 5),
            Text(description, textAlign: TextAlign.center, style: const TextStyle(fontSize: 10)),
            const Spacer(),
            const Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Text('عرض التفاصيل', style: TextStyle(color: teal, fontSize: 11)),
                SizedBox(width: 5),
                Icon(Icons.arrow_back, color: teal, size: 14),
              ],
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(15),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          const Text('الخدمات المتاحة',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: navy)),
          const SizedBox(height: 18),
          const Text('التصنيفات الرئيسية',
              style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold, color: navy)),
          const SizedBox(height: 12),
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
            childAspectRatio: 1.05,
            children: [
              serviceItem(Icons.medical_services_outlined, 'تمريض منزلي', 'رعاية طبية متخصصة متكاملة'),
              serviceItem(Icons.science_outlined, 'تحاليل طبية', 'سحب عينات وفحوصات مخبرية'),
              serviceItem(Icons.healing, 'علاج طبيعي', 'جلسات تأهيل وعلاج طبيعي'),
              serviceItem(Icons.health_and_safety_outlined, 'زيارة طبيب', 'استشارات طبية منزلية فورية'),
            ],
          ),
          const SizedBox(height: 25),
          const Text('الباقات والعروض الخاصة',
              style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold, color: navy)),
          const SizedBox(height: 12),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(color: navy, borderRadius: BorderRadius.circular(14)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                const Text('عرض حصري', style: TextStyle(color: Colors.white70)),
                const SizedBox(height: 15),
                const Text('باقة الرعاية الشاملة',
                    style: TextStyle(color: Colors.white, fontSize: 19, fontWeight: FontWeight.bold)),
                const SizedBox(height: 10),
                const Text(
                  'خصم 20% على خدمات التمريض المنزلي والزيارات الطبية عند الحجز لمدة شهر.',
                  textAlign: TextAlign.right,
                  style: TextStyle(color: Colors.white, fontSize: 12, height: 1.6),
                ),
                const SizedBox(height: 15),
                ElevatedButton(
                  onPressed: () => openPage(const SpecialistScreen(service: 'تمريض منزلي')),
                  child: const Text('احجز الآن'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 15),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: const Color(0xFFDDF8F5),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                const Text('جديد', style: TextStyle(color: teal)),
                const SizedBox(height: 15),
                const Text('الفحص الشامل المخبري',
                    style: TextStyle(color: Color(0xFF087F7B), fontSize: 18, fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                const Text('تحاليل شاملة في منزلك مع نتائج فورية واستشارة مجانية.',
                    textAlign: TextAlign.right, style: TextStyle(fontSize: 12)),
                const SizedBox(height: 12),
                ElevatedButton(
                  onPressed: () => openPage(const ServiceDetails(title: 'تحاليل طبية')),
                  style: ElevatedButton.styleFrom(backgroundColor: teal, foregroundColor: Colors.white),
                  child: const Text('عرض التفاصيل'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ==================================================
// SHARED WIDGETS AND BOOKING DATA
// ==================================================

void openPage(Widget page) {
  final nav = navigatorKey.currentState;
  if (nav != null) nav.push(MaterialPageRoute(builder: (_) => page));
}

final bookings = <CareBooking>[
  CareBooking('زيارة طبيب', 'د. خالد عبدالله', DateTime(2026, 12, 28), '10:00 ص'),
  CareBooking('تمريض منزلي', 'ممرضة سارة أحمد', DateTime(2026, 12, 29), '11:00 ص'),
];

class CareBooking {
  final String service, specialist;
  DateTime date;
  String time;
  bool cancelled = false;

  CareBooking(this.service, this.specialist, this.date, this.time);
}

String dateLabel(DateTime d) => '${d.day}/${d.month}/${d.year}';

Widget panel(Widget child) => Container(
  width: double.infinity,
  margin: const EdgeInsets.only(bottom: 12),
  padding: const EdgeInsets.all(16),
  decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14)),
  child: child,
);

Widget heading(String s) => Padding(
  padding: const EdgeInsets.symmetric(vertical: 10),
  child: Text(s, textAlign: TextAlign.right,
      style: const TextStyle(color: navy, fontSize: 19, fontWeight: FontWeight.bold)),
);

Widget action(String label, VoidCallback onTap) => SizedBox(
  width: double.infinity,
  child: ElevatedButton(
    onPressed: onTap,
    style: ElevatedButton.styleFrom(
      backgroundColor: navy,
      foregroundColor: Colors.white,
      padding: const EdgeInsets.symmetric(vertical: 15),
    ),
    child: Text(label),
  ),
);

Widget avatar() => const CircleAvatar(backgroundImage: AssetImage(photo));

class CarePage extends StatelessWidget {
  final String title;
  final Widget body;

  const CarePage({super.key, required this.title, required this.body});

  @override
  Widget build(BuildContext context) => Directionality(
    textDirection: TextDirection.rtl,
    child: Scaffold(
      appBar: AppBar(title: Text(title), centerTitle: true, backgroundColor: background),
      body: SafeArea(child: body),
    ),
  );
}

Widget scroll(List<Widget> children) => ListView(
  padding: const EdgeInsets.all(16),
  children: children,
);

// ==================================================
// 7. SERVICE DETAILS
// ==================================================

class ServiceDetails extends StatefulWidget {
  final String title;
  const ServiceDetails({super.key, required this.title});

  @override
  State<ServiceDetails> createState() => _ServiceDetailsState();
}

class _ServiceDetailsState extends State<ServiceDetails> {
  String? selected;

  final data = const {
    'تمريض منزلي': [
      'nursing', 'نظرة عامة',
      'نقدم خدمات تمريض منزلي متخصصة وشاملة لتوفير الرعاية الصحية اللازمة لك أو لأحبائك في راحة منزلك. فريقنا من الممرضين والممرضات المؤهلين ومدربون على أعلى مستوى لضمان رعاية آمنة وموثوقة ومريحة.',
      'الخدمات المشمولة'
    ],
    'علاج طبيعي': [
      'physio', 'استعادة العافية وإعادة التأهيل',
      'نقدم خدمات العلاج الطبيعي الشاملة في راحة منزلك. فريقنا من المعالجين المتخصصين يعمل معك خطوة بخطوة لتسريع عملية الشفاء، تخفيف الألم، واستعادة القدرة على الحركة بشكل طبيعي.',
      'المميزات الرئيسية'
    ],
    'زيارة طبيب': [
      'doctor_visit', 'عن الخدمة',
      'نقدم لك رعاية طبية شاملة ومتميزة في راحة منزلك. أطباؤنا المؤهلون جاهزون لتقديم الفحوصات اللازمة، تشخيص الحالات ووصف العلاج المناسب لك ولأحبائك دون الحاجة لزيارة العيادة.',
      'التخصصات المتاحة'
    ],
    'تحاليل طبية': [
      'lab_tests', '',
      'نوفر لك خدمة سحب عينات الدم وإجراء التحاليل الطبية في راحة منزلك، بأعلى معايير الدقة والأمان. فريقنا الطبي المؤهل يصلك أينما كنت لضمان راحتك وسلامتك.',
      'التحاليل الشائعة'
    ],
  };

  @override
  Widget build(BuildContext context) {
    final info = data[widget.title] ?? data['تمريض منزلي']!;
    final lab = widget.title == 'تحاليل طبية';
    final doctor = widget.title == 'زيارة طبيب';
    final physio = widget.title == 'علاج طبيعي';

    final items = lab ? const [
      ['صورة الدم الكاملة (CBC)', 'فحص شامل لخلايا الدم.', 'science'],
      ['تحليل السكر (Glucose)', 'قياس مستوى السكر في الدم.', 'drop'],
      ['فيتامين D (Vitamin D)', 'تقييم مستويات فيتامين د لصحة العظام والمناعة.', 'sun'],
    ] : doctor ? const [
      ['طب عام', '', 'medical'],
      ['طب الشيخوخة', '', 'person'],
      ['طب الأطفال', '', 'person'],
    ] : physio ? const [
      ['خطة علاجية مخصصة', 'يتم تصميم كل برنامج علاجي ليلبي احتياجاتك الخاصة وأهدافك الصحية.', 'check'],
      ['راحة وسهولة', 'تلقي العلاج في منزلك يوفر عليك الوقت والجهد ويضمن بيئة مريحة للتعافي.', 'check'],
      ['معالجون خبراء', 'فريقنا يتكون من أخصائيين مرخصين وذوي خبرة واسعة.', 'check'],
    ] : const [
      ['العناية بالجروح (Wound Care)', 'تغيير الضمادات، تنظيف الجروح، ومتابعة الالتئام.', 'heal'],
      ['العلاج الوريدي (IV Therapy)', 'إعطاء الأدوية والسوائل عبر الوريد بأمان.', 'medical'],
      ['المراقبة الصحية (Monitoring)', 'قياس العلامات الحيوية، ضغط الدم، ومستوى السكر بانتظام.', 'monitor'],
    ];

    IconData symbol(String s) => switch (s) {
      'science' => Icons.science_outlined,
      'drop' => Icons.water_drop_outlined,
      'sun' => Icons.wb_sunny_outlined,
      'medical' => Icons.medical_services_outlined,
      'person' => Icons.person_outline,
      'heal' => Icons.healing,
      'monitor' => Icons.monitor_heart_outlined,
      _ => Icons.check,
    };

    Widget item(List<String> row) => InkWell(
      onTap: lab ? () => setState(() => selected = selected == row[0] ? null : row[0]) : null,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Row(
          children: [
            CircleAvatar(backgroundColor: const Color(0xffe1f7f5), child: Icon(symbol(row[2]), color: teal)),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(row[0], textAlign: TextAlign.right,
                      style: const TextStyle(color: navy, fontWeight: FontWeight.w600)),
                  if (row[1].isNotEmpty)
                    Text(row[1], textAlign: TextAlign.right, style: const TextStyle(fontSize: 13, height: 1.5)),
                ],
              ),
            ),
            if (lab) Icon(selected == row[0] ? Icons.check : Icons.chevron_left, color: teal),
          ],
        ),
      ),
    );

    return CarePage(
      title: 'تفاصيل الخدمات',
      body: scroll([
        ClipRRect(
          borderRadius: BorderRadius.circular(14),
          child: SizedBox(
            height: 180,
            width: double.infinity,
            child: Stack(
              fit: StackFit.expand,
              children: [
                Image.asset('assets/images/${info[0]}.png', fit: BoxFit.cover),
                const DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [Colors.transparent, Color(0xaa123966)],
                    ),
                  ),
                ),
                Align(
                  alignment: Alignment.bottomRight,
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: Text(
                      lab ? 'تحاليل طبية منزلية' : doctor ? 'زيارة طبيب منزلية' : widget.title,
                      style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        panel(Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            if (!lab) heading(info[1]),
            Text(info[2], textAlign: TextAlign.right, style: const TextStyle(height: 1.65, fontSize: 14)),
          ],
        )),
        heading(info[3]),
        if (doctor)
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: items.map((row) => SizedBox(
              width: (MediaQuery.of(context).size.width - 44) / 2,
              child: InkWell(
                onTap: () => openPage(SpecialistScreen(service: row[0])),
                child: panel(Column(
                  children: [
                    Icon(symbol(row[2]), color: teal, size: 32),
                    const SizedBox(height: 10),
                    Text(row[0]),
                  ],
                )),
              ),
            )).toList(),
          )
        else if (lab)
          ...items.map((row) => panel(item(row)))
        else
          panel(Column(children: items.map(item).toList())),
        action('احجز الآن', () => openPage(SpecialistScreen(service: widget.title))),
      ]),
    );
  }
}

// ==================================================
// 8. SPECIALIST AND BOOKING
// ==================================================

class SpecialistScreen extends StatefulWidget {
  final String service;
  const SpecialistScreen({super.key, required this.service});

  @override
  State<SpecialistScreen> createState() => _SpecialistScreenState();
}

class _SpecialistScreenState extends State<SpecialistScreen> {
  String search = '';
  final names = ['ممرضة سارة أحمد', 'د. خالد عبدالله', 'د. سارة أحمد', 'د. محمد عمر', 'أخصائية أمل حسن'];

  @override
  Widget build(BuildContext context) => CarePage(
    title: 'اختيار المختص',
    body: scroll([
      TextField(
        decoration: const InputDecoration(
          hintText: 'البحث عن طبيب أو تخصص...',
          prefixIcon: Icon(Icons.search),
          filled: true,
          fillColor: Colors.white,
        ),
        onChanged: (v) => setState(() => search = v),
      ),
      heading(widget.service),
      ...names.where((n) => n.contains(search)).map((n) => panel(
        ListTile(
          leading: avatar(),
          title: Text(n),
          subtitle: Text(widget.service),
          trailing: TextButton(
            onPressed: () => openPage(SpecialistProfile(service: widget.service, name: n)),
            child: const Text('حجز'),
          ),
        ),
      )),
    ]),
  );
}

class SpecialistProfile extends StatelessWidget {
  final String service, name;
  const SpecialistProfile({super.key, required this.service, required this.name});

  @override
  Widget build(BuildContext context) => CarePage(
    title: 'ملف مقدم الرعاية',
    body: scroll([
      const Center(child: CircleAvatar(radius: 45, backgroundImage: AssetImage(photo))),
      Center(child: heading(name)),
      Center(child: Text(service)),
      const Center(child: Text('★ 4.8  |  8 سنوات خبرة')),
      heading('عن مقدم الرعاية'),
      panel(const Text('متخصص في تقديم الرعاية الصحية المنزلية ومتابعة الحالات باهتمام واحترافية.')),
      heading('الخدمات المقدمة'),
      panel(Text(service)),
      heading('التقييمات والآراء'),
      panel(const Text('★★★★★\nخدمة ممتازة ودقة في المواعيد.')),
      action('حجز موعد الآن', () => openPage(BookingTime(service: service, name: name))),
    ]),
  );
}

class BookingTime extends StatefulWidget {
  final String service, name;
  final CareBooking? existing;

  const BookingTime({super.key, required this.service, required this.name, this.existing});

  @override
  State<BookingTime> createState() => _BookingTimeState();
}

class _BookingTimeState extends State<BookingTime> {
  late DateTime day = widget.existing?.date ?? DateTime.now();
  String? time;

  Widget slot(String s) => ChoiceChip(
    label: Text(s),
    selected: time == s,
    onSelected: (_) => setState(() => time = s),
  );

  @override
  Widget build(BuildContext context) => CarePage(
    title: widget.existing == null ? 'اختيار الموعد' : 'تغيير الموعد',
    body: scroll([
      heading('اختر الوقت المناسب'),
      panel(Row(
        children: [
          Expanded(child: Text(dateLabel(day))),
          TextButton(
            onPressed: () async {
              final d = await showDatePicker(
                context: context,
                initialDate: day,
                firstDate: DateTime(2020),
                lastDate: DateTime(2100),
              );
              if (d != null && mounted) setState(() => day = d);
            },
            child: const Text('اختيار التاريخ'),
          ),
        ],
      )),
      heading('الفترة الصباحية'),
      Wrap(spacing: 8, children: ['09:00 ص', '09:30 ص', '10:00 ص', '11:00 ص', '11:30 ص'].map(slot).toList()),
      heading('الفترة المسائية'),
      Wrap(spacing: 8, children: ['04:00 م', '04:30 م', '05:00 م', '05:30 م'].map(slot).toList()),
      const SizedBox(height: 20),
      action('استمرار', () {
        if (time == null) {
          ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('اختاري الوقت أولاً')));
          return;
        }
        if (widget.existing != null) {
          widget.existing!.date = day;
          widget.existing!.time = time!;
          Navigator.of(context).pop();
          return;
        }
        openPage(BookingSummary(service: widget.service, name: widget.name, day: day, time: time!));
      }),
    ]),
  );
}

class BookingSummary extends StatefulWidget {
  final String service, name, time;
  final DateTime day;

  const BookingSummary({
    super.key,
    required this.service,
    required this.name,
    required this.day,
    required this.time,
  });

  @override
  State<BookingSummary> createState() => _BookingSummaryState();
}

class _BookingSummaryState extends State<BookingSummary> {
  String payment = 'بطاقة ائتمان';

  @override
  Widget build(BuildContext context) => CarePage(
    title: 'ملخص الحجز',
    body: scroll([
      panel(ListTile(leading: avatar(), title: Text(widget.name), subtitle: Text(widget.service))),
      panel(Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          heading('تفاصيل الموعد'),
          Text('التاريخ: ${dateLabel(widget.day)}'),
          Text('الوقت: ${widget.time}'),
          Text('الخدمة: ${widget.service}'),
        ],
      )),
      panel(const Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Text('ملخص الدفع'),
          Text('رسوم الخدمة: 200 ج.م'),
          Text('الضريبة: 30 ج.م'),
          Text('الإجمالي: 230 ج.م'),
        ],
      )),
      heading('طريقة الدفع'),
      Wrap(
        spacing: 8,
        children: ['بطاقة ائتمان', 'Apple Pay', 'نقداً'].map((p) => ChoiceChip(
          label: Text(p),
          selected: payment == p,
          onSelected: (_) => setState(() => payment = p),
        )).toList(),
      ),
      const SizedBox(height: 20),
      action('تأكيد والدفع', () {
        bookings.add(CareBooking(widget.service, widget.name, widget.day, widget.time));
        Navigator.of(context).pushAndRemoveUntil(
          MaterialPageRoute(builder: (_) => const SuccessScreen()),
              (r) => r.isFirst,
        );
      }),
    ]),
  );
}

class SuccessScreen extends StatelessWidget {
  const SuccessScreen({super.key});

  @override
  Widget build(BuildContext context) => CarePage(
    title: 'تأكيد الحجز',
    body: Center(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: panel(Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.check_circle, color: teal, size: 72),
            heading('تم تأكيد حجزك بنجاح!'),
            const Text('سيتواصل معك المختص قبل الموعد المحدد.'),
            const SizedBox(height: 16),
            action('العودة للرئيسية', () => Navigator.of(context).popUntil((r) => r.isFirst)),
          ],
        )),
      ),
    ),
  );
}

// ==================================================
// 9. BOOKINGS
// ==================================================

class BookingsScreen extends StatefulWidget {
  const BookingsScreen({super.key});

  @override
  State<BookingsScreen> createState() => _BookingsScreenState();
}

class _BookingsScreenState extends State<BookingsScreen> {
  bool past = false;

  @override
  Widget build(BuildContext context) {
    final list = bookings.where((b) => b.cancelled == past).toList();
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Column(
        children: [
          heading('حجوزاتي'),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ChoiceChip(label: const Text('القادمة'), selected: !past,
                  onSelected: (_) => setState(() => past = false)),
              const SizedBox(width: 12),
              ChoiceChip(label: const Text('السابقة'), selected: past,
                  onSelected: (_) => setState(() => past = true)),
            ],
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                if (list.isEmpty) const Center(child: Text('لا توجد حجوزات')),
                ...list.map((b) => panel(Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    ListTile(leading: avatar(), title: Text(b.specialist), subtitle: Text(b.service)),
                    Text(b.cancelled ? 'ملغي' : 'مؤكد'),
                    Text('${dateLabel(b.date)}  •  ${b.time}'),
                    if (!past)
                      Wrap(
                        spacing: 10,
                        children: [
                          TextButton(
                            onPressed: () async {
                              await Navigator.of(context).push(MaterialPageRoute(
                                builder: (_) => BookingTime(service: b.service, name: b.specialist, existing: b),
                              ));
                              if (mounted) setState(() {});
                            },
                            child: const Text('تغيير الموعد'),
                          ),
                          TextButton(
                            onPressed: () async {
                              final ok = await Navigator.of(context).push<bool>(
                                MaterialPageRoute(builder: (_) => CancelScreen(booking: b)),
                              );
                              if (ok == true && mounted) setState(() {});
                            },
                            child: const Text('إلغاء'),
                          ),
                        ],
                      ),
                  ],
                ))),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class CancelScreen extends StatefulWidget {
  final CareBooking booking;
  const CancelScreen({super.key, required this.booking});

  @override
  State<CancelScreen> createState() => _CancelScreenState();
}

class _CancelScreenState extends State<CancelScreen> {
  String? reason;

  @override
  Widget build(BuildContext context) => CarePage(
    title: 'إلغاء الحجز',
    body: scroll([
      panel(Text('${widget.booking.specialist}\n${widget.booking.service}\n${dateLabel(widget.booking.date)}')),
      heading('ما هو سبب الإلغاء؟'),
      ...['تغيرت خططي', 'وجدت مختصاً آخر', 'ظرف طارئ', 'أسباب أخرى'].map((s) => RadioListTile<String>(
        value: s,
        groupValue: reason,
        title: Text(s),
        onChanged: (v) => setState(() => reason = v),
      )),
      const TextField(
        maxLines: 3,
        decoration: InputDecoration(hintText: 'تفاصيل إضافية (اختياري)', filled: true, fillColor: Colors.white),
      ),
      const SizedBox(height: 16),
      ElevatedButton(
        onPressed: reason == null ? null : () {
          widget.booking.cancelled = true;
          Navigator.of(context).pop(true);
        },
        style: ElevatedButton.styleFrom(backgroundColor: Colors.red, foregroundColor: Colors.white),
        child: const Text('تأكيد الإلغاء'),
      ),
      TextButton(onPressed: () => Navigator.pop(context), child: const Text('تراجع')),
    ]),
  );
}

// ==================================================
// 10. PROFILE SCREEN
// ==================================================

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) => Directionality(
    textDirection: TextDirection.rtl,
    child: scroll([
      heading('الملف الشخصي'),
      panel(Column(
        children: [
          const CircleAvatar(radius: 36, backgroundImage: AssetImage(photo)),
          ValueListenableBuilder<String>(
            valueListenable: UserData.name,
            builder: (context, name, child) => heading(name),
          ),
          const Text('Patient ID: #4421'),
          TextButton(
            onPressed: () => openPage(const ProfileDetail(title: 'تعديل الملف')),
            child: const Text('تعديل الملف'),
          ),
        ],
      )),
      panel(Column(
        children: [
          ...['المعلومات الشخصية', 'السجلات الطبية', 'طرق الدفع', 'الإعدادات', 'الإشعارات'].map(
                (s) => ListTile(
              title: Text(s),
              leading: const Icon(Icons.person_outline, color: teal),
              onTap: () => openPage(s == 'الإشعارات'
                  ? const NotificationsScreen()
                  : ProfileDetail(title: s)),
            ),
          ),
          TextButton(
            onPressed: () => Navigator.of(navigatorKey.currentContext!).pushAndRemoveUntil(
              MaterialPageRoute(builder: (_) => const LoginScreen()),
                  (_) => false,
            ),
            child: const Text('تسجيل الخروج'),
          ),
        ],
      )),
    ]),
  );
}

// ==================================================
// 11. PROFILE DETAILS AND EDIT
// ==================================================

class ProfileDetail extends StatefulWidget {
  final String title;
  const ProfileDetail({super.key, required this.title});

  @override
  State<ProfileDetail> createState() => _ProfileDetailState();
}

class _ProfileDetailState extends State<ProfileDetail> {
  late final TextEditingController nameController;
  late final TextEditingController emailController;
  late final TextEditingController phoneController;

  @override
  void initState() {
    super.initState();
    nameController = TextEditingController(text: UserData.name.value);
    emailController = TextEditingController(text: UserData.email);
    phoneController = TextEditingController(text: UserData.phone);
  }

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    super.dispose();
  }

  void saveProfile() {
    if (nameController.text.trim().isEmpty ||
        emailController.text.trim().isEmpty ||
        phoneController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('من فضلك أدخل جميع البيانات')),
      );
      return;
    }

    UserData.name.value = nameController.text.trim();
    UserData.email = emailController.text.trim();
    UserData.phone = phoneController.text.trim();

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('تم تحديث البيانات بنجاح')),
    );
    Navigator.of(context).pop();
  }

  Widget field(String label, TextEditingController controller, IconData icon) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: TextField(
        controller: controller,
        textDirection: TextDirection.rtl,
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: Icon(icon),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (widget.title == 'تعديل الملف') {
      return CarePage(
        title: widget.title,
        body: scroll([
          const Center(child: CircleAvatar(radius: 40, backgroundImage: AssetImage(photo))),
          const SizedBox(height: 20),
          panel(Column(
            children: [
              field('الاسم الكامل', nameController, Icons.person_outline),
              field('البريد الإلكتروني', emailController, Icons.email_outlined),
              field('رقم الهاتف', phoneController, Icons.phone_outlined),
              action('حفظ التعديلات', saveProfile),
            ],
          )),
        ]),
      );
    }

    if (widget.title == 'المعلومات الشخصية') {
      return CarePage(
        title: widget.title,
        body: scroll([
          panel(Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              ValueListenableBuilder<String>(
                valueListenable: UserData.name,
                builder: (context, name, child) => Text('الاسم: $name'),
              ),
              const SizedBox(height: 12),
              Text('البريد الإلكتروني: ${UserData.email}'),
              const SizedBox(height: 12),
              Text('رقم الهاتف: ${UserData.phone}'),
              const SizedBox(height: 12),
              const Text('Patient ID: #4421'),
            ],
          )),
          action('تعديل الملف', () => openPage(const ProfileDetail(title: 'تعديل الملف'))),
        ]),
      );
    }

    return CarePage(
      title: widget.title,
      body: scroll([panel(const Text('لا توجد بيانات إضافية حالياً'))]),
    );
  }
}

// ==================================================
// 12. NOTIFICATIONS
// ==================================================

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  bool whatsapp = true;

  @override
  Widget build(BuildContext context) => CarePage(
    title: 'الإشعارات',
    body: scroll([
      panel(SwitchListTile(
        title: const Text('تلقي الإشعارات عبر واتساب'),
        value: whatsapp,
        onChanged: (v) => setState(() => whatsapp = v),
      )),
      heading('اليوم'),
      panel(const ListTile(
        leading: Icon(Icons.check_circle, color: teal),
        title: Text('تم تأكيد موعدك بنجاح'),
        subtitle: Text('منذ ساعتين'),
      )),
      panel(const ListTile(
        leading: Icon(Icons.schedule, color: navy),
        title: Text('تذكير بموعد جلسة العلاج الطبيعي'),
      )),
      heading('أمس'),
      panel(const ListTile(
        leading: Icon(Icons.description_outlined),
        title: Text('تم استلام نتائج تحاليلك الطبية'),
      )),
    ]),
  );
}