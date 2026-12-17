import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:practice_screen_app/checkbox.dart';
import 'package:practice_screen_app/home.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  bool isChecked = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffFFFFFF),
      body: SingleChildScrollView(
        child: SafeArea(
          child: Center(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset('assets/icons/undraw_floating_re_xtcj 1.png'),
                  const SizedBox(height: 26),
                  const Text(
                    'Get Started',
                    style: TextStyle(
                      fontSize: 36,
                      fontWeight: .w800,
                      color: Color(0xff333333),
                    ),
                  ),
                  const Text(
                    'by creating a free account.',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: .w300,
                      color: Color(0xff252525),
                    ),
                  ),
                  const SizedBox(height: 46),
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          style: const TextStyle(
                            color: Color(0xff7A7A7A),
                            fontSize: 14,
                            fontWeight: FontWeight.w400,
                          ),
                          decoration: InputDecoration(
                            filled: true,
                            fillColor: const Color(0xffF3F3F3),
                            hintText: 'Full name',
                            suffixIcon: Image.asset(
                              'assets/icons/person_icon.png',
                            ),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                              borderSide: BorderSide.none,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          style: const TextStyle(
                            color: Color(0xff7A7A7A),
                            fontSize: 14,
                            fontWeight: FontWeight.w400,
                          ),
                          decoration: InputDecoration(
                            filled: true,
                            fillColor: const Color(0xffF3F3F3),
                            hintText: 'Valid email',
                            suffixIcon: Image.asset(
                              'assets/icons/email_icon.png',
                            ),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                              borderSide: BorderSide.none,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          style: const TextStyle(
                            color: Color(0xff7A7A7A),
                            fontSize: 14,
                            fontWeight: FontWeight.w400,
                          ),
                          decoration: InputDecoration(
                            filled: true,
                            fillColor: const Color(0xffF3F3F3),
                            hintText: 'Phone number',
                            suffixIcon: Image.asset(
                              'assets/icons/phone_icon.png',
                            ),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                              borderSide: BorderSide.none,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          style: const TextStyle(
                            color: Color(0xff7A7A7A),
                            fontSize: 14,
                            fontWeight: FontWeight.w400,
                          ),
                          decoration: InputDecoration(
                            filled: true,
                            fillColor: const Color(0xffF3F3F3),
                            hintText: 'Strong password',
                            suffixIcon: Image.asset(
                              'assets/icons/eye_icon.png',
                            ),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                              borderSide: BorderSide.none,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  Row(
                    children: [
                      CustomCheckbox(
                        value: isChecked,
                        onChanged: (value) {
                          setState(() {
                            isChecked = value;
                          });
                        },
                      ),
                      Text.rich(
                        TextSpan(
                          children: [
                            const TextSpan(
                              text: ' By checking the box you agree to our ',
                              style: TextStyle(
                                color: Color(0xff000000),
                                fontSize: 9,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                            TextSpan(
                              text: 'Terms ',
                              style: const TextStyle(
                                color: Color(0xffFF3951),
                                fontSize: 9,
                                fontWeight: FontWeight.w600,
                              ),
                              recognizer: TapGestureRecognizer()..onTap = () {},
                            ),
                            const TextSpan(
                              text: ' and ',
                              style: TextStyle(
                                color: Color(0xff000000),
                                fontSize: 9,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                            TextSpan(
                              text: 'conditions',
                              style: const TextStyle(
                                color: Color(0xffFF3951),
                                fontSize: 9,
                                fontWeight: FontWeight.w600,
                              ),
                              recognizer: TapGestureRecognizer()..onTap = () {},
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: const Color(0xffFF3951),
                ),
                child: TextButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const Home()),
                    );
                  },
                  child: const Padding(
                    padding: EdgeInsets.symmetric(vertical: 12),
                    child: Text(
                      'Next',
                      style: TextStyle(
                        fontWeight: .w600,
                        fontSize: 20,
                        color: Color(0xffFFFFFF),
                        fontFamily: ('Mulish'),
                      ),
                    ),
                  ),
                ),
              ),
              Text.rich(
                TextSpan(
                  children: [
                    const TextSpan(
                      text: 'Already a member? ',
                      style: TextStyle(
                        color: Color(0xff000000),
                        fontSize: 13,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    TextSpan(
                      text: 'Login in',
                      style: const TextStyle(
                        color: Color(0xffFF3951),
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                      ),
                      recognizer: TapGestureRecognizer()
                        ..onTap = () {
                          Navigator.pop(context);
                        },
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
