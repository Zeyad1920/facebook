import 'package:assignment_facebook/core/styles/app_color.dart';
import 'package:flutter/material.dart';

class OutlineButtonWidget extends StatelessWidget {
  final VoidCallback? onPressed;
  final String? text;
  final Color? color;
  final Color? textColor;
  final double? width;
  final double? height;
  final double? borderRadius;
  final double? fontSize;

  const OutlineButtonWidget({
    super.key,
    this.onPressed,
    this.text,
    this.color,
    this.textColor,
    this.width,
    this.height,
    this.borderRadius,
    this.fontSize,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width ?? double.infinity, 
      height: height ?? 50,
      child: OutlinedButton(
        onPressed: onPressed,
        child: Text(
          text ?? "",
          style: TextStyle(
            color: textColor ?? AppColors.blueColor,
            fontSize: fontSize ?? 15,
          ),
        ),
        style: OutlinedButton.styleFrom(
          backgroundColor: color ?? Colors.white,
          foregroundColor: textColor ?? Colors.white,
          fixedSize: Size(width ?? 36, height ?? 18),
          side: BorderSide(color: textColor ?? AppColors.blueColor, width: 1.0),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(borderRadius ?? 8),
          ),
        ),
      ),
    );
    
    
  }
}
