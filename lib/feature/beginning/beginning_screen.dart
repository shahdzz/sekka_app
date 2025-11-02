import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sekka_app/core/theme/colors.dart';
import 'package:sekka_app/core/widgets/custom_button.dart';
import 'package:sekka_app/feature/signup/busCompany_signup_screen.dart';
import 'package:sekka_app/feature/signup/driver_signup/driver_signup_screen.dart';
import 'package:sekka_app/feature/signup/passenger_signup_screen.dart';

class BeginningScreen extends StatefulWidget {
  const BeginningScreen({super.key});

  @override
  State<BeginningScreen> createState() => _BaginningScreenState();
}

class _BaginningScreenState extends State<BeginningScreen> {
  int selectedIndex = 0;
  final List<Map<String, dynamic>> options = [
    {
      "title": "راكب / مسافر",
      "subtitle": "شوف أقرب ميكروباص أو باص واطلع على طول!",
      "image": "assets/png/passenger.png",
    },
    {
      "title": "سائق",
      "subtitle": "سجل رحلاتك واملأ عربيتك بسهولة!",
      "image": "assets/png/driver.png",
    },
    {
      "title": "شركة أتوبيسات",
      "subtitle": "نظّم خطوطك وسفرياتك واجعل ركابك دايمًا قريبين!",
      "image": "assets/png/bus.png",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        body: Stack(
          children: [
            Container(
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: AssetImage('assets/png/background.png'),
                  fit: BoxFit.cover,
                ),
                color: Color(0xFFFCFFFC).withOpacity(0.7),
              ),
            ),
            SafeArea(
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: 20),
                    Column(
                      children: [
                        SvgPicture.asset(
                          'assets/svgs/sekka.svg',
                          width: 40,
                          height: 40,
                        ),
                        SizedBox(height: 20),
                        Text(
                          "ابدأ رحلتك مع سِكّة كـ...",
                          style: TextStyle(
                            fontSize: 24,
                            fontFamily: "Cairo",
                            fontWeight: FontWeight.bold,
                            color: ColorsManger.prime,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    Expanded(
                      child: ListView.builder(
                        itemCount: options.length,
                        itemBuilder: (context, index) {
                          final item = options[index];
                          final isSelected = selectedIndex == index;

                          return GestureDetector(
                            onTap: () {
                              setState(() {
                                selectedIndex = index;
                              });
                            },
                            child: AnimatedContainer(
                              duration: const Duration(milliseconds: 250),
                              margin: EdgeInsets.symmetric(vertical: 10),
                              padding: EdgeInsets.symmetric(
                                vertical: 16,
                                horizontal: 14,
                              ),
                              decoration: BoxDecoration(
                                color: isSelected
                                    ? Color(0xFFFCFFFC).withOpacity(0.7)
                                    : Color(0xFFF7F7F7).withOpacity(0.4),
                                borderRadius: BorderRadius.circular(20),
                                border: Border.all(
                                  color: isSelected
                                      ? ColorsManger.prime
                                      : Color(0xFFD1C7C7),
                                  width: 2,
                                ),
                              ),
                              child: Row(
                                children: [
                                  ClipRRect(
                                    borderRadius: BorderRadius.circular(50),
                                    child: Image.asset(
                                      item["image"],
                                      width: 80,
                                      height: 80,
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                  const SizedBox(width: 10),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          item["title"],
                                          style: TextStyle(
                                            fontSize: 20,
                                            fontWeight: FontWeight.bold,
                                            fontFamily: "Cairo",
                                            color: ColorsManger.prime,
                                          ),
                                        ),
                                        SizedBox(height: 4),
                                        Text(
                                          item["subtitle"],
                                          style: TextStyle(
                                            fontSize: 15,
                                            fontWeight: FontWeight.w400,
                                            color: Colors.grey.shade700,
                                            fontFamily: "Cairo",
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  SizedBox(width: 10),

                                  Container(
                                    width: 16,
                                    height: 16,
                                    margin: EdgeInsets.only(left: 8),
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      border: Border.all(
                                        color: ColorsManger.prime,
                                        width: 1,
                                      ),
                                      color: isSelected
                                          ? ColorsManger.prime
                                          : Colors.transparent,
                                    ),
                                    child: isSelected
                                        ? const Icon(
                                            Icons.check,
                                            color: Colors.white,
                                            size: 12,
                                          )
                                        : null,
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                    const SizedBox(height: 10),
                    CustomButton(
                      text: "التالي",
                      height: 68,
                      onPressed: () {
                        if (selectedIndex == 0) {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  const PassengerSignupScreen(),
                            ),
                          );
                        } else if (selectedIndex == 1) {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const DriverSignupScreen(),
                            ),
                          );
                        } else if (selectedIndex == 2) {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  const BuscompanySignupScreen(),
                            ),
                          );
                        }
                      },
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
