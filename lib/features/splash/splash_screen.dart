import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:nectar_online_ui/core/constants/app_images.dart';
import 'package:nectar_online_ui/core/functions/navigation.dart';
import 'package:nectar_online_ui/core/utils/colors.dart';
import 'package:nectar_online_ui/features/auth/pages/select_location_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {

  @override
  void initState(){
  super.initState();
  Future.delayed(Duration(seconds: 3) , (){
    pushWithReplacment(context, const SelectLocationScreen());
  });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      
      backgroundColor: AppColors.primaryColor,
      body: Center(
        child: SvgPicture.asset(AppImages.logo),
      )
    );
  }
}