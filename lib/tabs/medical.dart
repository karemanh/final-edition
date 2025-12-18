import 'package:flutter/material.dart';

class MedicalHomePage extends StatefulWidget {
  const MedicalHomePage({super.key});

  @override
  State<MedicalHomePage> createState() => _MedicalHomePageState();
}

class _MedicalHomePageState extends State<MedicalHomePage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  // ScrollControllers لكل تبويبة
  final ScrollController _scrollControllerTab1 = ScrollController();
  final ScrollController _scrollControllerTab2 = ScrollController();
  final ScrollController _scrollControllerTab3 = ScrollController();
  final ScrollController _scrollControllerTab4 = ScrollController();

  bool showBackToTopTab1 = false;
  bool showBackToTopTab2 = false;
  bool showBackToTopTab3 = false;
  bool showBackToTopTab4 = false;

  // Controllers للبيانات (Tab 1, 2, 3)
  final TextEditingController fullNameCtrl = TextEditingController();
  final TextEditingController dobCtrl = TextEditingController();
  final TextEditingController bloodTypeCtrl = TextEditingController();
  final TextEditingController chronicDiseasesCtrl = TextEditingController();
  final TextEditingController allergiesCtrl = TextEditingController();
  final TextEditingController importantMedsCtrl = TextEditingController();

  // Tab 4 states (اختيار الجهات)
  bool showHospitals = true;
  bool showMedLab = true;
  bool showFamilyDoctor = true;

  @override
  void initState() {
    super.initState();
    // جعلنا الطول 4 ليشمل كل التبويبات
    _tabController = TabController(length: 4, vsync: this);

    // ربط الـ ScrollControllers
    _setupScrollListener(_scrollControllerTab1, (val) => setState(() => showBackToTopTab1 = val));
    _setupScrollListener(_scrollControllerTab2, (val) => setState(() => showBackToTopTab2 = val));
    _setupScrollListener(_scrollControllerTab3, (val) => setState(() => showBackToTopTab3 = val));
    _setupScrollListener(_scrollControllerTab4, (val) => setState(() => showBackToTopTab4 = val));
  }

  void _setupScrollListener(ScrollController controller, Function(bool) update) {
    controller.addListener(() {
      if (controller.offset > 200) {
        update(true);
      } else {
        update(false);
      }
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    fullNameCtrl.dispose();
    dobCtrl.dispose();
    bloodTypeCtrl.dispose();
    chronicDiseasesCtrl.dispose();
    allergiesCtrl.dispose();
    importantMedsCtrl.dispose();
    super.dispose();
  }

  // تصميم الحقول
  InputDecoration inputDecoration(String hint, IconData icon) {
    return InputDecoration(
      hintText: hint,
      filled: true,
      fillColor: const Color(0xFFF7F7F9),
      prefixIcon: Icon(icon, color: Colors.red[300]),
      contentPadding: const EdgeInsets.symmetric(vertical: 18.0, horizontal: 16.0),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14.0),
        borderSide: BorderSide.none,
      ),
    );
  }

  // زر الحفظ
  Widget saveButton(VoidCallback onTap, {String text = 'حفظ المعلومات'}) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: onTap,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.red[400],
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        ),
        child: Text(text, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white)),
      ),
    );
  }

  // بناء التبويبة مع زر العودة للأعلى
  Widget buildTab(ScrollController controller, bool showBackToTop, Widget content) {
    return Stack(
      children: [
        SingleChildScrollView(
          controller: controller,
          padding: const EdgeInsets.all(20),
          child: content,
        ),
        if (showBackToTop)
          Positioned(
            bottom: 20,
            left: 20, // ليتناسب مع الاتجاه العربي
            child: FloatingActionButton(
              mini: true,
              onPressed: () => controller.animateTo(0, duration: const Duration(milliseconds: 400), curve: Curves.easeInOut),
              backgroundColor: Colors.red[400],
              child: const Icon(Icons.arrow_upward, color: Colors.white),
            ),
          ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
          title: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.medical_information, color: Colors.red[400]),
              const SizedBox(width: 10),
              Text('الملف الطبي الخاص بي', style: TextStyle(color: Colors.red[600], fontWeight: FontWeight.bold)),
            ],
          ),
          bottom: TabBar(
            controller: _tabController,
            isScrollable: true, // مهم جداً لأن النصوص طويلة
            indicatorColor: Colors.red[400],
            labelColor: Colors.red[600],
            unselectedLabelColor: Colors.grey,
            tabs: const [
              Tab(text: 'الأساسية'),
              Tab(text: 'معلومات مساعدة'),
              Tab(text: 'السجل الطبي'),
              Tab(text: 'مشاركة البيانات'),
            ],
          ),
        ),
        body: TabBarView(
          controller: _tabController,
          children: [
            // Tab 1
            buildTab(_scrollControllerTab1, showBackToTopTab1, Column(
              children: [
                TextField(controller: fullNameCtrl, decoration: inputDecoration('الاسم الكامل', Icons.person)),
                const SizedBox(height: 12),
                TextField(controller: dobCtrl, decoration: inputDecoration('تاريخ الميلاد', Icons.calendar_today)),
                const SizedBox(height: 12),
                TextField(controller: bloodTypeCtrl, decoration: inputDecoration('فصيلة الدم', Icons.bloodtype)),
                const SizedBox(height: 12),
                TextField(controller: chronicDiseasesCtrl, decoration: inputDecoration('الأمراض المزمنة', Icons.sick)),
                const SizedBox(height: 20),
                saveButton(() {}),
              ],
            )),
            // Tab 2
            buildTab(_scrollControllerTab2, showBackToTopTab2, Column(
              children: [
                TextField(decoration: inputDecoration('الوزن الحالي', Icons.monitor_weight)),
                const SizedBox(height: 12),
                TextField(decoration: inputDecoration('العمليات الجراحية', Icons.healing), maxLines: 2),
                const SizedBox(height: 20),
                saveButton(() {}),
              ],
            )),
            // Tab 3
            buildTab(_scrollControllerTab3, showBackToTopTab3, Column(
              children: [
                TextField(decoration: inputDecoration('تفاصيل السجل المرضي', Icons.history), maxLines: 4),
                const SizedBox(height: 20),
                saveButton(() {}),
              ],
            )),
            // Tab 4 (الجهات الطبية)
            buildTab(_scrollControllerTab4, showBackToTopTab4, Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('اختيار الجهات الطبية لعرض بياناتك:', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                const SizedBox(height: 15),
                CheckboxListTile(
                  title: const Text('جميع مستشفيات المملكة'),
                  value: showHospitals,
                  activeColor: Colors.red,
                  onChanged: (v) => setState(() => showHospitals = v!),
                ),
                CheckboxListTile(
                  title: const Text('مختبرات ميد لابس'),
                  value: showMedLab,
                  activeColor: Colors.red,
                  onChanged: (v) => setState(() => showMedLab = v!),
                ),
                CheckboxListTile(
                  title: const Text('طبيب العائلة الخاص'),
                  value: showFamilyDoctor,
                  activeColor: Colors.red,
                  onChanged: (v) => setState(() => showFamilyDoctor = v!),
                ),
                const SizedBox(height: 30),
                saveButton(() {}, text: 'تحديث صلاحيات العرض'),
              ],
            )),
          ],
        ),
      ),
    );
  }
}