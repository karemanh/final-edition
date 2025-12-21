// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:file_picker/file_picker.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:audioplayers/audioplayers.dart'; // استيراد حزمة الصوت

class ParamedicSettingsPage extends StatefulWidget {
  const ParamedicSettingsPage({super.key});

  @override
  State<ParamedicSettingsPage> createState() => _ParamedicSettingsPageState();
}

class _ParamedicSettingsPageState extends State<ParamedicSettingsPage> {
  late TextEditingController _nameController;
  late TextEditingController _licenseController;
  late TextEditingController _phoneController;

  bool _shareLocation = false;
  double _searchRange = 5.0;
  String? _pickedFileName;
  bool _isLoading = true;

  // إنشاء كائن لتشغيل الصوت
  final AudioPlayer _audioPlayer = AudioPlayer();

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController();
    _licenseController = TextEditingController();
    _phoneController = TextEditingController();
    _loadSettings();
  }

  @override
  void dispose() {
    _nameController.dispose();
    _licenseController.dispose();
    _phoneController.dispose();
    _audioPlayer.dispose(); // التخلص من مشغل الصوت
    super.dispose();
  }

  // دالة لجلب البيانات المحفوظة من الجهاز
  Future<void> _loadSettings() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _nameController.text = prefs.getString('paramedic_name') ?? 'أحمد مسعف';
      _licenseController.text =
          prefs.getString('paramedic_license') ?? '123456';
      _phoneController.text =
          prefs.getString('paramedic_phone') ?? '0790000000';
      _shareLocation = prefs.getBool('share_location') ?? false;
      _searchRange = prefs.getDouble('search_range') ?? 5.0;
      _pickedFileName = prefs.getString('picked_file_name');
      _isLoading = false;
    });
  }

  // دالة لحفظ كل التغييرات على الجهاز
  Future<void> _saveSettings() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('paramedic_name', _nameController.text);
    await prefs.setString('paramedic_license', _licenseController.text);
    await prefs.setString('paramedic_phone', _phoneController.text);
    await prefs.setBool('share_location', _shareLocation);
    await prefs.setDouble('search_range', _searchRange);
    if (_pickedFileName != null) {
      await prefs.setString('picked_file_name', _pickedFileName!);
    }
    // ignore: use_build_context_synchronously
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('تم حفظ التغييرات بنجاح!'),
        backgroundColor: Colors.green,
      ),
    );
  }

  // دالة لفتح مدير الملفات واختيار ملف
  Future<void> _pickFile() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.image,
    );
    if (result != null) {
      setState(() {
        _pickedFileName = result.files.single.name;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    const red = Color(0xFFFF2B2B);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 1,
        centerTitle: true,
        title: Text(
          'إعدادات المسعف',
          style: GoogleFonts.cairo(
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: red),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(left: 8.0),
            child: TextButton.icon(
              onPressed: _saveSettings,
              icon: const Icon(Icons.save, color: red, size: 20),
              label: Text(
                'حفظ',
                style: GoogleFonts.cairo(
                  color: red,
                  fontWeight: FontWeight.bold,
                ),
              ),
              style: TextButton.styleFrom(
                backgroundColor: red.withOpacity(0.1),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
          ),
        ],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator(color: red))
          : SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  // --- الكرت الأول (الملف المهني) ---
                  buildProfileCard(red),
                  const SizedBox(height: 24),

                  // --- الكرت الثاني (الإعدادات العامة) ---
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: Colors.grey.shade200),
                    ),
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          "الإعدادات العامة",
                          style: GoogleFonts.cairo(
                            color: red,
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                          ),
                        ),
                        const Divider(height: 24),
                        SwitchListTile(
                          title: Text(
                            "مشاركة موقعي الحالي", // <-- تم التعديل هنا
                            style: GoogleFonts.cairo(
                              color: Colors.black,
                              fontWeight: FontWeight.bold,
                              fontSize: 15,
                            ),
                            textAlign: TextAlign.right,
                          ),
                          subtitle: Text(
                            "مشاركة موقعك عند طلب المساعدة",
                            style: GoogleFonts.cairo(
                              color: Colors.grey.shade600,
                              fontSize: 13,
                            ),
                            textAlign: TextAlign.right,
                          ),
                          value: _shareLocation,
                          onChanged: (val) =>
                              setState(() => _shareLocation = val),
                          activeThumbColor: red,
                          contentPadding: EdgeInsets.zero,
                        ),
                        const SizedBox(height: 16),
                        Text(
                          "نطاق البحث عن الحالات: ${_searchRange.round()} كم",
                          style: GoogleFonts.cairo(
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                            fontSize: 15,
                          ),
                        ),
                        Slider(
                          value: _searchRange,
                          min: 1,
                          max: 25,
                          divisions: 24,
                          label: "${_searchRange.round()} km",
                          activeColor: red,
                          onChanged: (val) =>
                              setState(() => _searchRange = val),
                        ),
                        // <-- تم حذف الفاصل وزر اختبار الصوت من هنا
                      ],
                    ),
                  ),
                ],
              ),
            ),
    );
  }

  // --- الدوال المساعدة ---

  Widget buildProfileCard(Color red) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade200),
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Text(
            "الملف المهني",
            style: GoogleFonts.cairo(
              color: red,
              fontWeight: FontWeight.bold,
              fontSize: 18,
            ),
          ),
          const Divider(height: 24),
          buildEditableRow("الاسم الكامل", _nameController),
          buildEditableRow("رقم الترخيص", _licenseController),
          buildEditableRow("رقم الهاتف", _phoneController, isPhone: true),
          const SizedBox(height: 16),
          Text(
            "صورة الهوية أو الشهادة",
            style: GoogleFonts.cairo(color: Colors.grey.shade600, fontSize: 14),
          ),
          const SizedBox(height: 8),
          if (_pickedFileName != null)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: Colors.green.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Expanded(
                    child: Text(
                      _pickedFileName!,
                      style: GoogleFonts.cairo(
                        color: Colors.green.shade800,
                        fontSize: 13,
                      ),
                      overflow: TextOverflow.ellipsis,
                      textAlign: TextAlign.right,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Icon(
                    Icons.check_circle,
                    color: Colors.green.shade600,
                    size: 20,
                  ),
                ],
              ),
            ),
          const SizedBox(height: 8),
          SizedBox(
            width: double.infinity,
            child: TextButton.icon(
              onPressed: _pickFile,
              icon: Icon(Icons.upload_file, color: red),
              label: Text(
                "اختر ملف...",
                style: GoogleFonts.cairo(
                  color: red,
                  fontWeight: FontWeight.bold,
                ),
              ),
              style: TextButton.styleFrom(side: BorderSide(color: red)),
            ),
          ),
        ],
      ),
    );
  }

  Widget buildEditableRow(
    String title,
    TextEditingController controller, {
    bool isPhone = false,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Text(
            title,
            style: GoogleFonts.cairo(color: Colors.grey.shade600, fontSize: 14),
          ),
          const SizedBox(height: 4),
          TextField(
            controller: controller,
            textAlign: TextAlign.right,
            keyboardType: isPhone ? TextInputType.phone : TextInputType.text,
            decoration: InputDecoration(
              filled: true,
              fillColor: Colors.grey.shade100,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide.none,
              ),
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 8,
              ),
            ),
          ),
        ],
      ),
    );
  }
}