import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:sekka_app/core/theme/colors.dart';
import 'package:sekka_app/core/widgets/custom_button.dart';
import 'package:sekka_app/core/widgets/text_form_field.dart';
import 'package:sekka_app/feature/beginning/beginning_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool obscurePassword = true;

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
                      "أهلاً بيك في سِكّة",
                      style: TextStyle(
                        fontFamily: "Cairo",
                        fontSize: 24,
                        fontWeight: FontWeight.w700,
                        color: ColorsManger.prime,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      "ادخل وكمل مشاويرك بسهولة.",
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
                  hintText: "01257897654",
                  label: "رقم الهاتف",
                  textAlign: TextAlign.left,
                ),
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
                const SizedBox(height: 10),
                GestureDetector(
                  onTap: () {},
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      const Text(
                        "نسيت كلمة السر؟",
                        style: TextStyle(
                          decoration: TextDecoration.none,
                          decorationColor: ColorsManger.prime,
                          color: ColorsManger.prime,
                          fontWeight: FontWeight.w500,
                          fontFamily: "Cairo",
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 10),
                CustomButton(
                  text: "تسجيل الدخول",
                  height: 68,
                  onPressed: () {},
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
                          "تسجيل الدخول باستخدام جوجل",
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
                      "ليس لديك حساب ؟",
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
                            builder: (context) => const BeginningScreen(),
                          ),
                        );
                      },
                      child: const Text(
                        "إنشاء حساب",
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
