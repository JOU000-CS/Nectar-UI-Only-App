import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:nectar_online_ui/core/constants/app_images.dart';
import 'package:nectar_online_ui/core/functions/email_validation.dart';
import 'package:nectar_online_ui/core/functions/navigation.dart';
import 'package:nectar_online_ui/core/utils/colors.dart';
import 'package:nectar_online_ui/core/widgets/custom_password_field.dart';
import 'package:nectar_online_ui/core/widgets/custom_text_field.dart';
import 'package:nectar_online_ui/core/widgets/main_button.dart';
import 'package:nectar_online_ui/features/auth/pages/signup_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  var formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: SingleChildScrollView(
            child: Form(
              key: formKey,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [SvgPicture.asset(AppImages.carrot)],
                  ),
                  SizedBox(height: 70),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Login',
                        style: TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.w600,
                          color: AppColors.darkColor,
                        ),
                      ),
                      Text(
                        'Enter your emails and password',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w400,
                          color: AppColors.greyColor,
                        ),
                      ),
                    ],
                  ),
                  Row(),
                  SizedBox(height: 40),
                  CustomTextField(
                    label: 'Email',
                    validator: validateEmail,
                    prefix: Icon(Icons.email, color: AppColors.primaryColor),
                  ),
                  SizedBox(height: 20),
                  CustomPasswordField(
                    label: 'Password',
                    obscureText: true,
                    prefix: Icon(Icons.lock, color: AppColors.primaryColor),
                    suffix: IconButton(
                      onPressed: () {},
                      icon: Icon(
                        Icons.visibility_off,
                        color: AppColors.primaryColor,
                      ),
                    ),
                  ),
                  SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      TextButton(onPressed: (){}, child: Text(
                        'Forgot your password?',
                        style: TextStyle(
                          color: AppColors.darkColor,
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                        ),
                      )),
                    ],
                  ),
                  
                  SizedBox(height:20),
                  MainButton(text: 'Login', onPressed: (){
                    if(formKey.currentState!.validate()){}  
                  } ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "Don't have an account?",
                        style: TextStyle(
                          color: AppColors.darkColor,
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      TextButton(onPressed: (){
                        pushWithReplacment(context, const SignUpScreen());
                      }, child: Text(
                        'Sign Up',
                        style: TextStyle(
                          color: AppColors.primaryColor,
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      )),
                    ],
                  )
               ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
