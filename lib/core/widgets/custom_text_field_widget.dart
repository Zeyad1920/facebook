import 'package:assignment_facebook/core/styles/app_color.dart';
import 'package:assignment_facebook/core/styles/app_textStyle.dart';
import 'package:flutter/material.dart';

class CustomTextField extends StatelessWidget {
  final String? label;
  final String? hintText;
  final TextInputType? keyboardType;
  final bool? obscureText;
  final Widget? suffixIcon;
  final double? width;
  final double? height;
  final double? radius;
  final bool? isPasswordField;
  final Color? backgroundColor;
 
  final ValueChanged<String>? onSubmitted;

  const CustomTextField({


    super.key,
     this.label,
    this.onSubmitted,
    this.hintText,
    this.keyboardType,
    this.obscureText,
    this.suffixIcon,
    this.width,
    this.isPasswordField,
    this.height,
    this.radius,
    this.backgroundColor,
    
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      
      child: TextFormField(
        
        onFieldSubmitted: onSubmitted,
        autofocus: false,
                  cursorColor: AppColors.greyColors,
      
        
        decoration: InputDecoration(
          
          //labelText: label,
          hintStyle: TextStyle(fontSize: 16, color: Colors.grey),
          hintText: hintText,
          suffixIcon: suffixIcon,
          
          contentPadding: EdgeInsets.symmetric(
            vertical: 10,
            horizontal: 18,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(radius ?? 8),
            borderSide: BorderSide(
              color: Color(0xffE6E6E6),
              width: 1,
              
            ),
            
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(radius ?? 8),
            borderSide: BorderSide(
              color: Color(0xffE6E6E6),
              width: 1,
            ),
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(radius ?? 8),
            borderSide: BorderSide(
              color: Colors.red,
              width: 1,
            ),
            
          ),
          focusedErrorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(radius ?? 8),
            borderSide: BorderSide(
              color: Colors.red,
              width: 1,
      
          ), ),
          filled: true,
            fillColor: Colors.transparent,
            
         
        ),
        keyboardType: keyboardType,
      
        obscureText:  obscureText ?? false,
        
            
      ),
    );
  }
}
