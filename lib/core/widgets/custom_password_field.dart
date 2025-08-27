import 'package:flutter/material.dart';
import 'package:nectar_online_ui/core/utils/colors.dart';

class CustomPasswordField extends StatefulWidget {
  const CustomPasswordField({
    super.key, this.label, this.hint, this.prefix, this.suffix, this.obscureText = false,
  });

  final String? label; 
  final String? hint;
  final Widget? prefix;
  final Widget? suffix;
  final bool obscureText;

  @override
  State<CustomPasswordField> createState() => _CustomPasswordField();
}

class _CustomPasswordField extends State<CustomPasswordField> {
    bool obscureText = true;
  @override
  Widget build(BuildContext context) {
    return TextFormField(

      validator: (value){
        if(value == null || value.isEmpty){
          return 'Please enter your password';
        }else if(value.length < 6){
          return 'Password must be at least 6 characters';
        }
        return null;
        
      },

      obscureText: obscureText,
      decoration: InputDecoration(
        // prefixIcon: Icon(Icons.email),
        labelText: widget.label,
        hintText: widget.hint,
        prefixIcon: widget.prefix,
        suffixIcon: IconButton(onPressed: () {
          setState(() {
            obscureText = !obscureText;
          });
        }, 
        icon: Icon(obscureText ? Icons.visibility_off : Icons.visibility, color: AppColors.greyColor,)),
        labelStyle: TextStyle(color: AppColors.greyColor , fontSize: 16, fontWeight: FontWeight.w500),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(
            color: AppColors.primaryColor,
            width: 2.0,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(
            color: AppColors.primaryColor,
            width: 2.0,
          ),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(
            color: Colors.red,
            width: 2.0,
          ),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(
            color: Colors.red,
            width: 2.0,
          ),
        ),
        // hintText: 'Enter your email',
      ),
    );
  }
}