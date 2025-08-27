import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:nectar_online_ui/core/constants/app_images.dart';
import 'package:nectar_online_ui/core/functions/navigation.dart';
import 'package:nectar_online_ui/core/utils/colors.dart';
import 'package:nectar_online_ui/core/widgets/custom_password_field.dart';
import 'package:nectar_online_ui/core/widgets/custom_text_field.dart';
import 'package:nectar_online_ui/core/widgets/main_button.dart';
import 'package:nectar_online_ui/features/auth/pages/login_screen.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreen();
}

class _SignUpScreen extends State<SignUpScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: SingleChildScrollView(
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
                      'Sign Up',
                      style: TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.w600,
                        color: AppColors.darkColor,
                      ),
                    ),
                    Text(
                      'Enter your credentials to continue',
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
                  label: 'Username',
                  prefix: Icon(Icons.person_2, color: AppColors.primaryColor),
                ),
                SizedBox(height: 20),
                CustomTextField(
                  label: 'Email',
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
                SizedBox(height:20),
                MainButton(text: 'SignUp', onPressed: (){} ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Already have an account",
                      style: TextStyle(
                        color: AppColors.darkColor,
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    TextButton(onPressed: (){
                      pushWithReplacment(context, const LoginScreen());
                    }, child: Text(
                      'Login',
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
    );
  }
}
