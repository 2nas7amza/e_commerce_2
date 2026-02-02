import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';

import '../../utils/app_assets.dart';
import '../../utils/app_colors.dart';
import '../../utils/app_routes.dart';
import '../../utils/app_styles.dart';
import '../../utils/custom_text_form_field.dart';

class LoginScreen extends StatelessWidget {
   LoginScreen({super.key});
  TextEditingController emailController =
  TextEditingController();
  TextEditingController passwordController =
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
                    AutoSizeText(
                      'Welcome Back To Meister',
                      style: AppStyles.bold24white,
                      maxLines: 1,
                    ),
                    AutoSizeText(
                      'Please sign in with your mail',
                      style: AppStyles.bold24white,
                      maxLines: 1,
                    ),
                    Padding(
                      padding: EdgeInsets.only(top: 40),
                      child: Form(
                        key: formKey,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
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

                      SizedBox(height: height*0.03,),
                            SizedBox(
                              width: double.infinity,
                              child: FloatingActionButton(
                                backgroundColor: AppColors.primary,
                                onPressed: (){

                              }
                                ,child: Text("login",style: AppStyles.regular16white),
                              ),
                            ),

                      SizedBox(height: height*0.06,),
                            InkWell(
                              onTap: () {},
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  Text(

                                    'Forgot Password',
                                    style: AppStyles.bold20white,
                                    textAlign: TextAlign.end,
                                  ),

                                ],
                              ),
                            ),
                            SizedBox(height: height*0.03,),
                                 Row(
                                   children: [
                                     Expanded(
                                       child: Text(
                                         'Don’t have an account? ',
                                         style: AppStyles.bold20white,
                                         textAlign: TextAlign.center,
                                       ),
                                     ),
                                     InkWell(
                                       onTap: (){
                                         Navigator.of(context).pushNamed(AppRoutes.register);
                                       },
                                       child: Column(
                                         children: [ Text('create account',
                                           style: AppStyles.bold20white,
                                         ),

  ]),
                                     )
                                   ],
                                 )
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
