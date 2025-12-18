// TODO Implement this library.
import 'package:flutter/material.dart';

class MedicalFileTab extends StatefulWidget {
  const MedicalFileTab({super.key});

  @override
  State<MedicalFileTab> createState() => _MedicalFileTabState();
}

class _MedicalFileTabState extends State<MedicalFileTab> with TickerProviderStateMixin {
  late TabController _innerTabController;

  @override
  void initState() {
    super.initState();
    // 3 تبويبات داخلية للملف الطبي
    _innerTabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _innerTabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // شريط تبويبات علوي خاص بالملف الطبي
        Container(
          color: Colors.grey[100],
          child: TabBar(
            controller: _innerTabController,
            labelColor: Colors.red[700],
            unselectedLabelColor: Colors.grey,
            indicatorColor: Colors.red[700],
            tabs: const [
              Tab(text: 'الأساسية'),
              Tab(text: 'الأمراض'),
              Tab(text: 'الأدوية'),
            ],
          ),
        ),
        // محتوى التبويبات الطبية
        Expanded(
          child: TabBarView(
            controller: _innerTabController,
            children: [
              _buildBasicInfo(),
              _buildDiseasesInfo(),
              _buildMedicationsInfo(),
            ],
          ),
        ),
      ],
    );
  }

  // التبويب الأول: المعلومات الأساسية
  Widget _buildBasicInfo() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        _buildInfoCard(Icons.person, "الاسم الكامل", "كريم حسن"),
        _buildInfoCard(Icons.bloodtype, "فصيلة الدم", "O+"),
        _buildInfoCard(Icons.calendar_today, "تاريخ الميلاد", "1990-01-01"),
        _buildInfoCard(Icons.height, "الطول والوزن", "175 سم / 80 كجم"),
      ],
    );
  }

  // التبويب الثاني: الأمراض والحساسية
  Widget _buildDiseasesInfo() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        _buildInfoCard(Icons.warning_amber_rounded, "الحساسية", "حساسية من البنسلين"),
        _buildInfoCard(Icons.medical_information, "الأمراض المزمنة", "ضغط الدم"),
        _buildInfoCard(Icons.history, "العمليات الجراحية", "عملية الزائدة الدودية (2015)"),
      ],
    );
  }

  // التبويب الثالث: الأدوية الحالية
  Widget _buildMedicationsInfo() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        _buildInfoCard(Icons.medication, "الأدوية الحالية", "دواء تنظيم الضغط (يومياً)"),
        _buildInfoCard(Icons.notes, "ملاحظات إضافية", "لا توجد ملاحظات حالية"),
        const SizedBox(height: 20),
        ElevatedButton.icon(
          onPressed: () {}, // هنا تضع وظيفة التعديل لاحقاً
          icon: const Icon(Icons.edit, color: Colors.white),
          label: const Text("تعديل البيانات الطبية", style: TextStyle(color: Colors.white)),
          style: ElevatedButton.styleFrom(backgroundColor: Colors.red[700]),
        ),
      ],
    );
  }

  // ويدجت مساعدة لبناء كروت المعلومات
  Widget _buildInfoCard(IconData icon, String title, String value) {
    return Card(
      elevation: 2,
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: Icon(icon, color: Colors.red[700]),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
        subtitle: Text(value, style: const TextStyle(fontSize: 16, color: Colors.black87)),
      ),
    );
  }
}