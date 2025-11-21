import 'package:flutter/material.dart';

class GradientButton extends StatelessWidget {
  //颜色
  final List<Color> colors;

  //title
  final String title;

  //title style
  final TextStyle? titleStyle;

  //call back
  final VoidCallback? onTap;

  //
  final double? borderWidth;

  final Color? borderColor;

  const GradientButton({
    super.key,
    required this.colors,
    required this.title,
    this.titleStyle,
    this.borderWidth = 0.8,
    this.borderColor,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        height: 50,
        width: double.infinity,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(30),
          border: borderColor != null ? Border.all(
            color: borderColor!,
            width: borderWidth!
          ) : null ,
          gradient:
              colors.length > 1
                  ? LinearGradient(
                    colors: colors,
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  )
                  : null,
          color: colors.length == 1 ? colors.first : null,
        ),
        child: Center(
          child: Text(
            title,
            style:
                titleStyle ??
                TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
          ),
        ),
      ),
    );
  }
}
