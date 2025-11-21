import 'package:flutter/material.dart';

class InputTextfield extends StatefulWidget {
  final TextEditingController controller;
  final ImageProvider? icon;
  final bool obscureText;
  const InputTextfield({
    super.key,
    required this.controller,
    this.icon,
    this.obscureText = false,
  });

  @override
  State<InputTextfield> createState() => _InputTextfieldState();
}

class _InputTextfieldState extends State<InputTextfield> {
  FocusNode? _focusNode;
  bool _isFocused = false;

  @override
  void initState() {
    _focusNode = FocusNode();
    _focusNode!.addListener(_onFocusChange);
    super.initState();
  }

  void _onFocusChange() {
    setState(() => _isFocused = _focusNode!.hasFocus);
  }

  @override
  void dispose() {
    _focusNode!
      ..removeListener(_onFocusChange)
      ..dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: widget.controller,
      focusNode:_focusNode,
      obscureText: widget.obscureText,
      decoration: InputDecoration(
        filled: true,
        fillColor: _isFocused ?  Color(0xFFF1F1FE) : Color(0xFFF2F2F3),
        // focusColor: Color(0xFF917AFD),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(30),
          borderSide: BorderSide(color: Color(0xFF6246EA), width: 1),
        ),
        prefixIcon: Padding(
          padding: EdgeInsets.only(left: 20,right: 10),
          child: ImageIcon(
            widget.icon,
            color: _isFocused ? Color(0xFF6246EA) : Color(0xFF7D7F88),
          ),
        ),
        // prefixIconColor: _isFocused ? Color(0xFF6246EA) : Color(0xFF7D7F88),
        prefixIconConstraints: BoxConstraints(minHeight: 30, minWidth: 30),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(30),
          borderSide: BorderSide(color: Color(0xFFF2F2F3).withAlpha(10), width: 0.8),
        ),
      ),
    );
  }
}
