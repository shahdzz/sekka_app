import 'package:flutter/material.dart';
import 'package:sekka_app/core/theme/colors.dart';

class CounterWidget extends StatefulWidget {
  final String label;
  final int initialValue;
  final Function(int)? onChanged;

  const CounterWidget({
    super.key,
    required this.label,
    this.initialValue = 1,
    this.onChanged,
  });

  @override
  State<CounterWidget> createState() => _CounterWidgetState();
}

class _CounterWidgetState extends State<CounterWidget> {
  late int count;

  @override
  void initState() {
    super.initState();
    count = widget.initialValue;
  }

  void _increment() {
    setState(() {
      count++;
      widget.onChanged?.call(count);
    });
  }

  void _decrement() {
    if (count > 0) {
      setState(() {
        count--;
        widget.onChanged?.call(count);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      readOnly: true,
      decoration: InputDecoration(
        labelText: widget.label,
        labelStyle: TextStyle(
          fontFamily: "Cairo",
          fontWeight: FontWeight.w500,
          fontSize: 20,
          color: Color(0xFFBAABAB),
        ),
        floatingLabelBehavior: FloatingLabelBehavior.always,
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(color: ColorsManger.lightGrey, width: 1),
          borderRadius: BorderRadius.circular(20),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: ColorsManger.lightGrey, width: 1),
          borderRadius: BorderRadius.circular(20),
        ),
        contentPadding: EdgeInsets.symmetric(horizontal: 24, vertical: 18),
        suffixIcon: Container(
          width: 90,
          margin: const EdgeInsets.only(left: 15),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              _buildIconButton(Icons.add, _increment),
              const SizedBox(width: 6),
              Text(
                '$count',
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w500,
                  fontFamily: "Cairo",
                ),
              ),
              const SizedBox(width: 6),
              _buildIconButton(Icons.remove, _decrement),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildIconButton(IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 26,
        height: 26,
        child: Icon(icon, size: 17, color: ColorsManger.prime),
      ),
    );
  }
}
