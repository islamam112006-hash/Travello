import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:practice_screen_app/checkbox.dart';
import 'package:practice_screen_app/home.dart';
import 'package:practice_screen_app/register.dart';

class LogIn extends StatefulWidget {
  const LogIn({super.key});

  @override
  State<LogIn> createState() => _LogInState();
}

class _LogInState extends State<LogIn> {
  bool isChecked = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffFFFFFF),
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset('assets/icons/undraw_floating_re_xtcj 1.png'),
                const SizedBox(height: 26),
                const Text(
                  'Welcome back',
                  style: TextStyle(
                    fontSize: 36,
                    fontWeight: .w800,
                    color: Color(0xff333333),
                  ),
                ),
                const Text(
                  'sign in to access your account',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: .w300,
                    color: Color(0xff252525),
                  ),
                ),
                const SizedBox(height: 80),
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
                          hintText: 'Enter your email',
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
                const SizedBox(height: 12),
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
                          hintText: 'Password',
                          suffixIcon: Image.asset('assets/icons/eye_icon.png'),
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
                    const Text(
                      'Remember Me',
                      style: TextStyle(
                        fontSize: 9,
                        fontWeight: .w400,
                        color: Color(0xff000000),
                      ),
                    ),
                    const Spacer(),
                    TextButton(
                      onPressed: () {
                        // Forgot Password Action
                      },
                      child: const Text(
                        'Forgot password?',
                        style: TextStyle(
                          fontSize: 9,
                          fontWeight: .w400,
                          color: Color(0xffFF3951),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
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
                      text: 'New member ? ',
                      style: TextStyle(
                        color: Color(0xff000000),
                        fontSize: 13,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    TextSpan(
                      text: 'Register now',
                      style: const TextStyle(
                        color: Color(0xffFF3951),
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                      ),
                      recognizer: TapGestureRecognizer()
                        ..onTap = () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const RegisterPage(),
                            ),
                          );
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
