import 'dart:math' as math;
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter_svg/svg.dart';
import 'package:sekka_app/core/theme/colors.dart';

class DocumentUploadScreen extends StatefulWidget {
  const DocumentUploadScreen({super.key});

  @override
  State<DocumentUploadScreen> createState() => _DocumentUploadScreenState();
}

class _DocumentUploadScreenState extends State<DocumentUploadScreen> {
  PlatformFile? drivingLicense;
  PlatformFile? carLicense;

  Future<void> pickFile(bool isDrivingLicense) async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['pdf'],
    );

    if (result != null && result.files.isNotEmpty) {
      setState(() {
        if (isDrivingLicense) {
          drivingLicense = result.files.first;
        } else {
          carLicense = result.files.first;
        }
      });
    }
  }

  Widget buildUploadBox({
    required String title,
    required VoidCallback onPick,
    PlatformFile? file,
  }) {
    return DottedBorder(
      color: const Color(0xFF93D296),
      strokeWidth: 1.5,
      dashPattern: const [10, 5],
      borderType: BorderType.RRect,
      radius: const Radius.circular(19),
      child: Container(
        height: 150,
        width: double.infinity,
        margin: const EdgeInsets.only(top: 10),
        padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 16),
        child: Column(
          children: [
            Container(
              height: 36,
              width: 36,
              child: Image.asset("assets/png/upload.png"),
            ),
            SizedBox(height: 15),
            Text(
              title,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w500,
                color: Color(0xFF43A048),
                fontFamily: 'Cairo',
              ),
            ),
            const SizedBox(height: 10),
            SizedBox(
              height: 32,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF43A048),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(19),
                  ),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 5,
                  ),
                ),
                onPressed: onPick,
                child: Text(
                  file == null ? "اختر ملف الـ PDF" : "تم اختيار: ${file.name}",
                  style: const TextStyle(
                    color: Colors.white,
                    fontFamily: 'Cairo',
                    fontSize: 16,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: const Color(0xFFFCFFFC),
        appBar: AppBar(
          backgroundColor: Color(0xFFFCFFFC),
          automaticallyImplyLeading: false,
          elevation: 0,
          scrolledUnderElevation: 0,
          title: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              SvgPicture.asset('assets/svgs/logo.svg', height: 40),
              Transform(
                alignment: Alignment.center,
                transform: Matrix4.rotationY(math.pi),
                child: IconButton(
                  icon: const Icon(Icons.arrow_back),
                  color: Colors.green,
                  iconSize: 30,
                  onPressed: () => Navigator.pop(context),
                ),
              ),
            ],
          ),
        ),
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 17, vertical: 10),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  //const SizedBox(height: 10),
                  const Text(
                    "خطوة أخيرة لتفعيل حسابك",
                    style: TextStyle(
                      fontFamily: 'Cairo',
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: ColorsManger.prime,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    "برجاء رفع المستندات المطلوبة لتفعيل الحساب.",
                    style: TextStyle(
                      fontFamily: 'Cairo',
                      fontSize: 18,
                      color: Color(0xFF6FC373),
                      fontWeight: FontWeight.w500,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 25),

                  buildUploadBox(
                    title: "رخصة القيادة",
                    onPick: () => pickFile(true),
                    file: drivingLicense,
                  ),
                  const SizedBox(height: 30),
                  buildUploadBox(
                    title: "رخصة العربية",
                    onPick: () => pickFile(false),
                    file: carLicense,
                  ),

                  const SizedBox(height: 30),

                  SizedBox(
                    width: double.infinity,
                    height: 60,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF43A048),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(19),
                        ),
                      ),
                      onPressed: () {
                        if (drivingLicense != null && carLicense != null) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text("تم إرسال المستندات للمراجعة ✅"),
                              backgroundColor: Colors.green,
                            ),
                          );
                        } else {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text(
                                "من فضلك اختر جميع الملفات المطلوبة ❗️",
                                style: TextStyle(
                                  fontFamily: 'Cairo',
                                  fontSize: 20,
                                  fontWeight: FontWeight.w500,
                                  color: Colors.white,
                                ),
                              ),
                              backgroundColor: Colors.redAccent,
                            ),
                          );
                        }
                      },
                      child: const Text(
                        "إرسال المستندات للمراجعة",
                        style: TextStyle(
                          fontFamily: 'Cairo',
                          fontSize: 20,
                          fontWeight: FontWeight.w500,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 24),

                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: const Text(
                      "العودة إلى صفحة إنشاء الحساب",
                      style: TextStyle(
                        fontFamily: 'Cairo',
                        color: Color(0xFF43A048),
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        decoration: TextDecoration.none,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
