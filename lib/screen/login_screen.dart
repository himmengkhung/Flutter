import 'package:app/data/user_store.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:app/enum/pos_textformfield.dart';
import 'package:app/helper/pos_textformfield.dart';
import 'package:app/helper/style.dart';
import 'package:app/screen/create_screen.dart';
import 'package:app/screen/home_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool isPassword = true;
  bool _isFormValid = false;

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  void _checkFormValidity() {
    final isValid = formKey.currentState?.validate() ?? false;
    setState(() {
      _isFormValid = isValid;
    });
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        backgroundColor: Colors.white,
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: Form(
            key: formKey,
            onChanged: _checkFormValidity,
            child: ListView(
              children: [
                const SizedBox(height: 100),
                Center(
                  child: Text(
                    "Login Here",
                    style: GoogleFonts.poppins(
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                      color: StyleColor.primary,
                    ),
                  ),
                ),
                const SizedBox(height: 26),
                Center(
                  child: SizedBox(
                    width: 224,
                    child: Text(
                      "Welcome back you've been missed",
                      textAlign: TextAlign.center,
                      style: GoogleFonts.poppins(
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                        color: Colors.black,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 76),

                // Email Field
                PosTextformfield(
                  controller: emailController,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Email is required!';
                    }
                    final emailRegex = RegExp(
                      r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.com+$',
                    );
                    if (!emailRegex.hasMatch(value)) {
                      return 'Enter a valid email!';
                    }
                    return null;
                  },
                  isObsecure: false,
                  rule: PosTextformFieldValidationRule.email,
                  placeholder: "Enter your email",
                ),

                const SizedBox(height: 26),

                // Password Field
                PosTextformfield(
                  controller: passwordController,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Password is required!';
                    }
                    final passRegex = RegExp(
                      r'^(?=.*\d)(?=.*[a-z])(?=.*[A-Z]).{8,}$',
                    );
                    if (!passRegex.hasMatch(value)) {
                      return 'Password too weak!';
                    }
                    return null;
                  },
                  rule: PosTextformFieldValidationRule.text,
                  isObsecure: isPassword,
                  placeholder: "Enter your password",
                  surffixIcon: IconButton(
                    onPressed: () {
                      setState(() {
                        isPassword = !isPassword;
                      });
                    },
                    icon: Icon(
                      isPassword
                          ? CupertinoIcons.eye_slash
                          : CupertinoIcons.eye,
                    ),
                  ),
                ),

                const SizedBox(height: 26),

                Text(
                  "Forgot your password?",
                  textAlign: TextAlign.end,
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: StyleColor.primary,
                  ),
                ),

                const SizedBox(height: 24),

                // Sign In Button
                TextButton(
                  style: TextButton.styleFrom(
                    backgroundColor: _isFormValid
                        ? StyleColor.primary
                        : Colors.grey,
                    padding: const EdgeInsets.symmetric(vertical: 15),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  onPressed: _isFormValid
                      ? () {
                          if (formKey.currentState!.validate()) {
                            UserStore.registerUser(
                              emailController.text.trim(),
                              passwordController.text,
                            );

                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const HomeScreen(),
                              ),
                            );
                          }
                        }
                      : null,
                  child: Text(
                    'Sign in',
                    style: GoogleFonts.poppins(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),

                const SizedBox(height: 22),

                TextButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const CreateScreen(),
                      ),
                    );
                  },
                  child: Text(
                    'Create new account',
                    style: GoogleFonts.poppins(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: Colors.blueGrey,
                    ),
                  ),
                ),

                const SizedBox(height: 23),

                Text(
                  'Or continue with',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: StyleColor.primary,
                  ),
                ),

                const SizedBox(height: 23),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _buildSocialButton(Icons.apple),
                    const SizedBox(width: 11),
                    _buildSocialButton(Icons.facebook),
                    const SizedBox(width: 11),
                    _buildSocialButton(Icons.wechat),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSocialButton(IconData icon) {
    return Container(
      decoration: BoxDecoration(
        color: StyleColor.backgroundColorIcon,
        borderRadius: BorderRadius.circular(10),
      ),
      child: IconButton(onPressed: () {}, icon: Icon(icon)),
    );
  }
}
