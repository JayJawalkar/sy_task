import 'package:flutter/material.dart';
import 'package:intl_phone_field/intl_phone_field.dart';
import 'package:sy_task/constants/image_constants.dart';
import 'package:sy_task/constants/widgets/custom_container.dart';
import 'package:sy_task/feature/home/views/home_screen_navigation.dart';
import 'package:sy_task/feature/terms/views/terms_conditions.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Stack(
            children: [
              Opacity(
                opacity: 0.6,
                child: Image.asset(
                  ImageConstants.home,
                  height: height,
                  fit: BoxFit.fitHeight,
                ),
              ),
              Center(
                child: Padding(
                  padding: EdgeInsets.only(
                    top: height * 0.2,
                    left: 16,
                    right: 16,
                  ),
                  child: Column(
                    children: [
                      Image.asset(ImageConstants.logo, height: height * 0.1),
                      SizedBox(height: height * 0.02),
                      const Text(
                        "Welcome to SyGroup",
                        style: TextStyle(
                          fontSize: 30,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: height * 0.02),
                      const Text(
                        "Your gateway to seamless solutions, \n We are solution for your every problem ",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      SizedBox(height: height * 0.1),
                      customContainer(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => HomeScreenNavigation(),
                            ),
                          );
                        },
                        bRadius: 12,
                        width: double.infinity,
                        height: height * 0.07,
                        gradient: LinearGradient(
                          colors: [
                            const Color.fromARGB(255, 0, 81, 147),
                            Colors.blue.shade500,
                            const Color.fromARGB(255, 140, 181, 201),
                            Colors.blue.shade500,
                            Color.fromARGB(255, 0, 81, 147),
                          ],
                        ),
                        child: Center(
                          child: Text(
                            'Start Exploring',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: height * 0.03),
                      customContainer(
                        onTap: () {
                          showModalBottomSheet(
                            isScrollControlled: true,
                            context: context,
                            builder: (context) => SizedBox(
                              height: height * 0.9,
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.all(10),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Text(
                                          'Log in or sign up',
                                          style: TextStyle(
                                            fontSize: 18,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  Divider(),
                                  Padding(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 12.0,
                                    ),
                                    child: SizedBox(
                                      height: height * 0.7,
                                      child: Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          IntlPhoneField(
                                            decoration: InputDecoration(
                                              labelText: 'Phone Number',
                                              border: OutlineInputBorder(
                                                borderSide: BorderSide(),
                                              ),
                                            ),
                                            initialCountryCode:
                                                'GB', // default to United Kingdom
                                            onChanged: (phone) {},
                                          ),
                                          SizedBox(height: height * 0.02),
                                          Text(
                                            'We\'ll call or text you to confirm your number. Standard message and data rates apply.',
                                            style: TextStyle(fontSize: 12),
                                          ),
                                          SizedBox(height: height * 0.02),
                                          Row(
                                            children: [
                                              Expanded(
                                                child: Divider(
                                                  thickness: 1,
                                                  color: Colors.grey,
                                                ),
                                              ),
                                              Padding(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                      horizontal: 8.0,
                                                    ),
                                                child: Text(
                                                  'or',
                                                  style: TextStyle(
                                                    fontSize: 14,
                                                    color: Colors.black54,
                                                  ),
                                                ),
                                              ),
                                              Expanded(
                                                child: Divider(
                                                  thickness: 1,
                                                  color: Colors.grey,
                                                ),
                                              ),
                                            ],
                                          ),
                                          SizedBox(height: height * 0.02),

                                          customContainer(
                                            containerColor: Colors.red,
                                            bRadius: 8,
                                            width: double.infinity,
                                            height: height * 0.06,
                                            child: Center(
                                              child: Text(
                                                'Continue',
                                                style: TextStyle(
                                                  fontSize: 18,
                                                  color: Colors.white,
                                                  fontWeight: FontWeight.w500,
                                                  wordSpacing: 1.2,
                                                ),
                                              ),
                                            ),
                                            onTap: () {
                                              Navigator.push(
                                                context,
                                                MaterialPageRoute(
                                                  builder: (context) =>
                                                      HomeScreenNavigation(),
                                                ),
                                              );
                                            },
                                          ),
                                          SizedBox(height: height * 0.02),

                                          _providerButton(
                                            text: 'Continue with Email',
                                            logo: ImageConstants.mail,
                                            context: context,
                                          ),
                                          SizedBox(height: height * 0.02),
                                          _providerButton(
                                            text: 'Continue with Apple',
                                            logo: ImageConstants.apple,
                                            context: context,
                                          ),
                                          SizedBox(height: height * 0.02),

                                          _providerButton(
                                            text: 'Continue with Google',
                                            context: context,
                                            logo: ImageConstants.google,
                                          ),
                                          SizedBox(height: height * 0.02),

                                          _providerButton(
                                            text: 'Continue with Facebook',
                                            logo: ImageConstants.facebook,
                                            context: context,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                        bRadius: 12,
                        width: double.infinity,
                        height: height * 0.07,
                        gradient: LinearGradient(
                          colors: [
                            const Color.fromARGB(255, 140, 181, 201),
                            Colors.blue.shade500,
                            Color.fromARGB(255, 0, 107, 194),
                            Colors.blue.shade500,
                            const Color.fromARGB(255, 140, 181, 201),
                          ],
                        ),
                        child: Center(
                          child: Text(
                            'Register or Sign Up',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: height * 0.05),
                      TextButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => TermsConditions(),
                            ),
                          );
                        },
                        child: Text(
                          'Terms and Conditions',
                          style: TextStyle(fontSize: 12, color: Colors.black),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

Widget _providerButton({
  required String text,
  required String logo,
  required BuildContext context,
}) {
  return OutlinedButton(
    onPressed: () {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => HomeScreenNavigation()),
      );
    },
    style: OutlinedButton.styleFrom(
      minimumSize: const Size(double.infinity, 50),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
    ),
    child: Stack(
      alignment: Alignment.center,
      children: [
        Align(
          alignment: Alignment.centerLeft,
          child: Padding(
            padding: const EdgeInsets.only(left: 12), // spacing from edge
            child: Image.asset(logo, height: 24, width: 24),
          ),
        ),
        Text(
          text,
          style: const TextStyle(fontSize: 16, color: Colors.black),
          textAlign: TextAlign.center,
        ),
      ],
    ),
  );
}
