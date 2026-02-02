import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';

import '../../utils/app_assets.dart';
import '../../utils/app_colors.dart';
import '../../utils/app_routes.dart';
import '../../utils/app_styles.dart';
import '../../utils/custom_text_form_field.dart';

class RegisterScreen extends StatelessWidget {
  RegisterScreen({super.key});
  TextEditingController firstNameController =
  TextEditingController();
  TextEditingController lastNameController =
  TextEditingController();
  TextEditingController emailController =
  TextEditingController();
  TextEditingController phoneController =
  TextEditingController();
  TextEditingController passwordController =
  TextEditingController();
  TextEditingController passwordConfirmationController =
  TextEditingController();
  var formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    var width= MediaQuery.of(context).size.width;
    var height= MediaQuery.of(context).size.height;
    return Scaffold(
      backgroundColor: AppColors.primary2,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Image.asset(
                AppAssets.logo,
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: width*0.03),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Padding(
                      padding: EdgeInsets.only(top: 40),
                      child: Form(
                        key: formKey,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [


                            Text(
                              "First Name",
                              style: AppStyles.bold20white,
                            ),

                            SizedBox(height: height*0.01,),
                            CustomTextField(
                              keyboardType: TextInputType.visiblePassword,
                              hintStyle: AppStyles.regular16black,
                              controller: passwordController,

                            ),
                            SizedBox(height: height*0.01,),
                            Text(
                              "Last Name",
                              style: AppStyles.bold20white,
                            ),

                            SizedBox(height: height*0.01,),
                            CustomTextField(
                              keyboardType: TextInputType.visiblePassword,
                              hintStyle: AppStyles.regular16black,
                              controller: passwordController,

                            ),
                            SizedBox(height: height*0.01,),

                            Text(
                              "Email",
                              style: AppStyles.bold20white,
                            ),
                            SizedBox(height: height*0.01,),
                            CustomTextField(
                              keyboardType: TextInputType.text,

                              hintStyle: AppStyles.regular16black,
                              controller: emailController,
                            ),
                            Text(
                              "Phone",
                              style: AppStyles.bold20white,
                            ),

                            SizedBox(height: height*0.01,),
                            CustomTextField(
                              keyboardType: TextInputType.visiblePassword,
                              hintStyle: AppStyles.regular16black,
                              controller: passwordController,

                            ),
                            SizedBox(height: height*0.01,),

                            SizedBox(height: height*0.02,),

                            Text(
                              "Password",
                              style: AppStyles.bold20white,
                            ),

                            SizedBox(height: height*0.01,),
                            CustomTextField(
                              keyboardType: TextInputType.visiblePassword,
                              hintStyle: AppStyles.regular16black,
                              controller: passwordController,
                              suffixIcon: IconButton(
                                  onPressed: () {},
                                  icon: Icon(Icons.visibility_off)),
                            ),
                            SizedBox(height: height*0.02,),

                            Text(
                              "Confirmation Password",
                              style: AppStyles.bold20white,
                            ),

                            SizedBox(height: height*0.01,),
                            CustomTextField(
                              keyboardType: TextInputType.visiblePassword,
                              hintStyle: AppStyles.regular16black,
                              controller: passwordController,
                              suffixIcon: IconButton(
                                  onPressed: () {},
                                  icon: Icon(Icons.visibility_off)),
                            ),

                            SizedBox(height: height*0.03,),
                            SizedBox(
                              width: double.infinity,
                              child: FloatingActionButton(
                                backgroundColor: AppColors.primary,
                                onPressed: (){

                                }
                                ,child: Text("register",style: AppStyles.regular16white),
                              ),
                            ),

                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    ) ;

  }
}
