import "package:flutter/material.dart";
import "package:flutter_svg/svg.dart";
import "package:nectar_online_ui/core/constants/app_images.dart";
import "package:nectar_online_ui/core/functions/navigation.dart";
import "package:nectar_online_ui/core/utils/colors.dart";
import "package:nectar_online_ui/core/widgets/custom_text_field.dart";
import "package:nectar_online_ui/core/widgets/main_button.dart";
import "package:nectar_online_ui/features/auth/pages/login_screen.dart";

class SelectLocationScreen extends StatelessWidget {
  const SelectLocationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final _formKey = GlobalKey<FormState>();

    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      appBar: AppBar(
        backgroundColor: AppColors.whiteColor,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios_new, color: AppColors.darkColor),
          onPressed: () {},
        ),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: SingleChildScrollView(
            child: Form(
              key: _formKey,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [SvgPicture.asset(AppImages.location)],
                  ),
                  SizedBox(height: 40),
                  Text(
                    'Select Your Location',
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 26,
                      fontWeight: FontWeight.w600,
                      color: AppColors.darkColor,
                    ),
                  ),
                  SizedBox(height: 9),
                  Padding(
                    padding: const EdgeInsets.all(1.0),
                    child: Text(
                      'Swithch on your location to stay in tune with',
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 16,
                        fontWeight: FontWeight.w400,
                        color: AppColors.greyColor,
                      ),
                    ),
                  ),
                  Text(
                    'what’s happening in your area',
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 16,
                      fontWeight: FontWeight.w400,
                      color: AppColors.greyColor,
                    ),
                  ),
                  SizedBox(height: 140),
                  CustomTextField(
                    label: 'Address',
                    hint: 'Ex: Cairo, Egypt',
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter your address';
                      }
                      if (value.length < 5) {
                        return 'Address must be at least 5 characters';
                      }
                      return null;
                    },
                    prefix: Icon(
                      Icons.location_city_sharp,
                      color: AppColors.primaryColor,
                    ),
                  ),
                  SizedBox(height: 100),
                  MainButton(
                    text: 'Submit',
                    onPressed: () {
                      if (_formKey.currentState!.validate()) {
                        pushTo(context, LoginScreen());
                      }
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
