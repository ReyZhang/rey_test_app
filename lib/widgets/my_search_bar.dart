import 'package:flutter/material.dart';
import 'package:rey_test_app/common/extension/context_extension.dart';
import 'package:rey_test_app/common/theme/theme_color.dart';

class MySearchBar extends StatelessWidget {
  final TextEditingController controller;
  final String? hint;
  final Widget? prefix;
  final Widget? suffix;
  final ValueChanged<String>? onChange;
  final double height;
  const MySearchBar({
    super.key,
    required this.controller,
    this.hint,
    this.prefix,
    this.suffix,
    this.onChange,
    this.height = 50,
  });

  @override
  Widget build(BuildContext context) {
    double textHeight = 22; 
    double remain = height - textHeight; 
    double verticalPadding = remain / 2; 
    return SizedBox(
      height: height,
      child: TextField(
        controller: controller,
        onChanged: onChange,
        
        decoration: InputDecoration(
          hintText: hint,
          filled: true,
          fillColor: context.customTheme?.searchFillColor,
          contentPadding: EdgeInsets.symmetric(vertical: verticalPadding),
          prefixIcon: Padding(
            padding: EdgeInsets.symmetric(horizontal: 20),
            child: prefix,
          ),
          prefixIconConstraints: BoxConstraints(minHeight: 22, minWidth: 22),
          suffixIcon: Padding(
            padding: EdgeInsets.symmetric(horizontal: 20),
            child: suffix,
          ),
          suffixIconConstraints: BoxConstraints(minHeight: 22, minWidth: 22),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(30),
            borderSide: BorderSide(width: 0.5, color: Color(0xFFE3E3E7)),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(30),
            borderSide: BorderSide(width: 0.5, color: Color(0xFFE3E3E7)),
          ),
        ),
      ),
    );
  }
}
