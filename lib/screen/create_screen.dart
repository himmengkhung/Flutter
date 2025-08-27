import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:app/enum/pos_textformfield.dart';
import 'package:app/helper/pos_textformfield.dart';
import 'package:app/helper/style.dart';
import 'package:app/screen/home_screen.dart';
import 'package:app/screen/login_screen.dart';
import 'package:app/data/user_store.dart';

class CreateScreen extends StatefulWidget {
  const CreateScreen({super.key});

  @override
  State<CreateScreen> createState() => _CreateScreenState();
}

class _CreateScreenState extends State<CreateScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();
  final TextEditingController phoneController = TextEditingController();

  bool isPassword = true;
  bool isConfirmPassword = true;

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      if (passwordController.text != confirmPasswordController.text) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Passwords do not match!')),
        );
        return;
      }

      // Register user in memory
      UserStore.registerUser(
        emailController.text.trim(),
        passwordController.text,
      );

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const HomeScreen()),
      );
    }
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Form(
        key: _formKey,
        child: ListView(
          children: [
            const SizedBox(height: 100),
            Center(
              child: Text(
                "Create Account",
                style: GoogleFonts.poppins(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                  color: StyleColor.primary,
                ),
              ),
            ),
            const SizedBox(height: 24),
            Center(
              child: SizedBox(
                width: 224,
                child: Text(
                  "Create an account so you can explore all the existing jobs",
                  maxLines: 2,
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 26),

            // Email
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: PosTextformfield(
                controller: emailController,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Email is required!';
                  }
                  final emailRegex = RegExp(
                    r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]+$',
                  );
                  if (!emailRegex.hasMatch(value)) {
                    return 'Enter a valid email!';
                  }
                  return null;
                },
                rule: PosTextformFieldValidationRule.email,
                placeholder: "Enter your email",
                isObsecure: false,
              ),
            ),

            const SizedBox(height: 20),

            // Phone
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: PosTextformfield(
                controller: phoneController,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Phone number is required!';
                  }
                  if (!RegExp(r'^[0-9]{9,15}$').hasMatch(value)) {
                    return 'Enter a valid phone number!';
                  }
                  return null;
                },
                rule: PosTextformFieldValidationRule.phone,
                placeholder: "Enter your phone number",
                isObsecure: false,
              ),
            ),

            const SizedBox(height: 20),

            // Password
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: PosTextformfield(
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
                    setState(() => isPassword = !isPassword);
                  },
                  icon: Icon(
                    isPassword ? CupertinoIcons.eye_slash : CupertinoIcons.eye,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),

            // Confirm Password
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: PosTextformfield(
                controller: confirmPasswordController,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Confirm password is required!';
                  }
                  return null;
                },
                rule: PosTextformFieldValidationRule.text,
                isObsecure: isConfirmPassword,
                placeholder: "Confirm your password",
                surffixIcon: IconButton(
                  onPressed: () {
                    setState(() => isConfirmPassword = !isConfirmPassword);
                  },
                  icon: Icon(
                    isConfirmPassword
                        ? CupertinoIcons.eye_slash
                        : CupertinoIcons.eye,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 32),

            // Sign up button
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: TextButton(
                style: TextButton.styleFrom(
                  backgroundColor: StyleColor.primary,
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                onPressed: _submitForm,
                child: Text(
                  'Sign up',
                  style: GoogleFonts.poppins(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 30),

            // Go to login
            TextButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const LoginScreen()),
                );
              },
              child: Text(
                'Already have account',
                style: GoogleFonts.poppins(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: StyleColor.hintColor,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
