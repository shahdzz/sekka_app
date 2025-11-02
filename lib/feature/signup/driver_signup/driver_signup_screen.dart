import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:sekka_app/core/theme/colors.dart';
import 'package:sekka_app/core/widgets/custom_button.dart';
import 'package:sekka_app/core/widgets/text_form_field.dart';
import 'package:sekka_app/core/widgets/vehicle_dropdown.dart';
import 'package:sekka_app/feature/login/login_screen.dart';
import 'package:sekka_app/feature/signup/driver_signup/document_upload_screen.dart';

class DriverSignupScreen extends StatefulWidget {
  const DriverSignupScreen({super.key});

  @override
  State<DriverSignupScreen> createState() => _DriverSignupScreenState();
}

class _DriverSignupScreenState extends State<DriverSignupScreen> {
  bool obscurePassword = true;
  bool obscureConfirmPassword = true;

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: Color(0xFFFCFFFC),
        appBar: AppBar(
          backgroundColor: Color(0xFFFCFFFC),
          automaticallyImplyLeading: false,
          elevation: 0,
          scrolledUnderElevation: 0,
          title: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              SvgPicture.asset('assets/svgs/llogo.svg', height: 40),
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
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                //const SizedBox(height: 10),
                Column(
                  children: [
                    Text(
                      "اشتغل على سِكّة",
                      style: TextStyle(
                        fontFamily: "Cairo",
                        fontSize: 24,
                        fontWeight: FontWeight.w700,
                        color: ColorsManger.prime,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      "واكسب بذكاء",
                      style: TextStyle(
                        fontFamily: "Cairo",
                        fontSize: 20,
                        fontWeight: FontWeight.w500,
                        color: Color(0xFF6FC373),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 40),
                TextFormFieldd(
                  hintText: "احمد صالح",
                  label: "اسم السائق",
                  textAlign: TextAlign.right,
                ),
                const SizedBox(height: 20),
                TextFormFieldd(
                  hintText: "ahmed61@yahoo.com",
                  label: "البريد الإلكتروني",
                  textAlign: TextAlign.left,
                ),
                const SizedBox(height: 20),
                TextFormFieldd(
                  hintText: "01257897654",
                  label: "رقم الهاتف",
                  textAlign: TextAlign.left,
                ),
                const SizedBox(height: 20),
                VehicleDropdownField(),
                const SizedBox(height: 20),
                TextFormFieldd(
                  hintText: "**********",
                  label: "كلمة السر",
                  textAlign: TextAlign.left,
                  isObscureText: obscurePassword,
                  prefixIcon: Container(
                    margin: EdgeInsets.only(right: 17),
                    child: IconButton(
                      icon: Icon(
                        obscurePassword
                            ? Icons.visibility_off_sharp
                            : Icons.visibility_sharp,
                        color: Color(0xFFD1C7C7),
                        size: 22,
                      ),
                      onPressed: () {
                        setState(() => obscurePassword = !obscurePassword);
                      },
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                TextFormFieldd(
                  hintText: "**********",
                  label: "تأكيد كلمة السر",
                  textAlign: TextAlign.left,
                  isObscureText: obscureConfirmPassword,
                  prefixIcon: Container(
                    margin: EdgeInsets.only(right: 17),
                    child: IconButton(
                      icon: Icon(
                        obscurePassword
                            ? Icons.visibility_off_sharp
                            : Icons.visibility_sharp,
                        color: Color(0xFFD1C7C7),
                        size: 22,
                      ),
                      onPressed: () {
                        setState(() => obscurePassword = !obscurePassword);
                      },
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                CustomButton(
                  text: "التالي",
                  height: 68,
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const DocumentUploadScreen(),
                      ),
                    );
                  },
                ),
                const SizedBox(height: 20),
                Row(
                  children: const [
                    Expanded(child: Divider(thickness: 1)),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 8),
                      child: Text(
                        "أو",
                        style: TextStyle(
                          fontFamily: "Cairo",
                          fontWeight: FontWeight.w500,
                          fontSize: 15,
                          color: Color(0xFFBAABAB),
                        ),
                      ),
                    ),
                    Expanded(child: Divider(thickness: 1)),
                  ],
                ),
                SizedBox(height: 20),
                Container(
                  height: 64,
                  decoration: BoxDecoration(
                    border: Border.all(color: Color(0xFFD1C7C7)),
                    borderRadius: BorderRadius.circular(19),
                    color: Colors.white,
                  ),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(15),
                    onTap: () {},
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset("assets/png/google-logo.png", height: 24),
                        const SizedBox(width: 8),
                        const Text(
                          "إنشاء حساب باستخدام جوجل",
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.black87,
                            fontFamily: "Cairo",
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      "لديك حساب بالفعل؟ ",
                      style: TextStyle(
                        color: Color(0xFFBAABAB),
                        fontFamily: "Cairo",
                        fontWeight: FontWeight.w500,
                        fontSize: 14,
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const LoginScreen(),
                          ),
                        );
                      },
                      child: const Text(
                        "تسجيل الدخول",
                        style: TextStyle(
                          decoration: TextDecoration.underline,
                          decorationColor: ColorsManger.prime,
                          color: ColorsManger.prime,
                          fontWeight: FontWeight.w500,
                          fontFamily: "Cairo",
                          fontSize: 14,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
