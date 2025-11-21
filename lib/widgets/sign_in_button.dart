import 'package:flutter/material.dart';

class SignInButton extends StatelessWidget {
  final Widget? leading;
  final Color? backgroudColor;
  final String title;
  final Color? titleColor;
  final Color? borderColor;
  final VoidCallback? onTap;

  const SignInButton({
    super.key,
    required this.title,
    this.leading,
    this.backgroudColor,
    this.titleColor,
    this.borderColor,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      child: InkWell(
        onTap: onTap,
        child: LayoutBuilder(
          builder: (context, constraints) {
            return Container(
              width: constraints.maxWidth - 40,
              height: 50,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(30),
                color: backgroudColor ?? Colors.white,
                border:
                    borderColor != null
                        ? Border.all(
                          width: 1,
                          color: borderColor ?? Colors.transparent,
                        )
                        : null,
              ),
              child: Stack(
                children: [
                  Center(
                    child: Text(title, style: TextStyle(color: titleColor)),
                  ),
                  if (leading != null) ...[
                    Align(
                      alignment: Alignment.centerLeft,
                      
                      child: Padding(
                        padding: EdgeInsets.only(left: 20),
                        child: leading),
                    ),
                  ],
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
