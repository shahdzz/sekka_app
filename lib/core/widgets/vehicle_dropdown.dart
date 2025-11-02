import 'package:flutter/material.dart';
import 'package:sekka_app/core/theme/colors.dart';

class VehicleDropdownField extends StatefulWidget {
  const VehicleDropdownField({super.key});

  @override
  State<VehicleDropdownField> createState() => _VehicleDropdownFieldState();
}

class _VehicleDropdownFieldState extends State<VehicleDropdownField> {
  final List<VehicleType> vehicles = [
    VehicleType("ميكروباص", "assets/png/microbus.png"),
    VehicleType("سوبر جيت", "assets/png/superjet.png"),
    VehicleType("أوتوبيس", "assets/png/bus1.png"),
  ];

  VehicleType? selectedVehicle;
  bool isOpen = false;

  @override
  Widget build(BuildContext context) {
    return FormField<VehicleType>(
      validator: (value) => value == null ? "من فضلك اختر نوع العربية" : null,
      builder: (field) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            InputDecorator(
              decoration: InputDecoration(
                labelText: "نوع العربية",
                labelStyle: const TextStyle(
                  fontFamily: "Cairo",
                  fontWeight: FontWeight.w500,
                  fontSize: 20,
                  color: Color(0xFFBAABAB),
                ),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 18,
                ),
                filled: false,
                fillColor: const Color(0xFFFCFFFC),
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(
                    color: ColorsManger.lightGrey,
                    width: 1,
                  ),
                  borderRadius: BorderRadius.circular(20),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: ColorsManger.prime, width: 1),
                  borderRadius: BorderRadius.circular(20),
                ),
                errorBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: Colors.red),
                ),
                errorText: field.errorText,
              ),
              child: GestureDetector(
                onTap: () => setState(() => isOpen = !isOpen),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      selectedVehicle?.name ?? "ميكروباص",
                      style: TextStyle(
                        fontSize: 16,
                        fontFamily: "Cairo",
                        color: selectedVehicle == null
                            ? ColorsManger.lightGrey
                            : const Color(0xFF43A048),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    Icon(
                      isOpen
                          ? Icons.keyboard_arrow_up
                          : Icons.keyboard_arrow_down,
                      color: const Color(0xFF43A048),
                    ),
                  ],
                ),
              ),
            ),

            AnimatedSwitcher(
              duration: const Duration(milliseconds: 200),
              child: isOpen
                  ? Container(
                      key: const ValueKey('dropdown'),
                      margin: const EdgeInsets.only(top: 5),
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: const Color(0xFFDBF0DC),
                        border: Border.all(
                          color: ColorsManger.lightGrey,
                          width: 1,
                        ),
                        borderRadius: BorderRadius.circular(11),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 6,
                            offset: const Offset(0, 3),
                          ),
                        ],
                      ),
                      child: Column(
                        key: const ValueKey('dropdown'),
                        children: vehicles.map((vehicle) {
                          final isSelected = selectedVehicle == vehicle;
                          return GestureDetector(
                            onTap: () {
                              setState(() {
                                selectedVehicle = vehicle;
                                isOpen = false;
                                field.didChange(vehicle);
                              });
                            },
                            child: Container(
                              height: 80,
                              margin: const EdgeInsets.only(top: 3, bottom: 3),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 12,
                              ),
                              decoration: BoxDecoration(
                                color: isSelected ? Color(0xFFFCFFFC) : null,
                                borderRadius: BorderRadius.circular(11),
                                border: Border.all(
                                  color: isSelected
                                      ? ColorsManger.prime
                                      : Color(0xFFD1C7C7),
                                  width: 1,
                                ),
                              ),
                              child: Row(
                                children: [
                                  Container(
                                    width: 40,
                                    height: 40,
                                    clipBehavior: Clip.antiAlias,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(50),
                                    ),
                                    child: Image.asset(vehicle.image),
                                  ),
                                  const SizedBox(width: 10),
                                  Expanded(
                                    child: Text(
                                      vehicle.name,
                                      style: const TextStyle(
                                        fontFamily: "Cairo",
                                        fontSize: 16,
                                        color: Color(0xFF43A048),
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ),
                                  Icon(
                                    size: 15,
                                    isSelected
                                        ? Icons.check_circle
                                        : Icons.radio_button_off,
                                    color: const Color(0xFF43A048),
                                  ),
                                ],
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                    )
                  : const SizedBox.shrink(),
            ),
          ],
        );
      },
    );
  }
}

class VehicleType {
  final String name;
  final String image;
  VehicleType(this.name, this.image);
}
