import 'package:flutter/material.dart';
import '../database/database_helper.dart';
import '../models/user_model.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  bool obscurePassword = true;

  final _firstNameController  = TextEditingController();
  final _lastNameController   = TextEditingController();
  final _emailController      = TextEditingController();
  final _passwordController   = TextEditingController();

  @override
  void dispose() {
    _firstNameController.dispose();
    _lastNameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _signUp() async {
    final firstName = _firstNameController.text.trim();
    final lastName  = _lastNameController.text.trim();
    final email     = _emailController.text.trim();
    final password  = _passwordController.text.trim();

    if (firstName.isEmpty || email.isEmpty || password.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please fill all fields")),
      );
      return;
    }

    final user = UserModel(
      firstName: firstName,
      lastName:  lastName,
      email:     email,
      password:  password,
    );

    await DatabaseHelper.instance.insertUser(user);

    if (!mounted) return;
    Navigator.pushReplacementNamed(context, '/home');
  }

  OutlineInputBorder borderStyle() {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(30),
      borderSide: const BorderSide(color: Color(0xFFF4B942), width: 1.4),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          SizedBox(
            width: double.infinity,
            height: MediaQuery.of(context).size.height * 0.60,
            child: Image.asset("images/signup.png", fit: BoxFit.cover),
          ),
          Positioned(
            top: 45, left: 15,
            child: IconButton(
              icon: const Icon(Icons.arrow_back, color: Colors.white, size: 28),
              onPressed: () => Navigator.pop(context),
            ),
          ),
          DraggableScrollableSheet(
            initialChildSize: 0.60,
            minChildSize: 0.60,
            maxChildSize: 0.8,
            builder: (context, scrollController) {
              return Container(
                decoration: const BoxDecoration(
                  color: Color(0xFFFAFEFC),
                  borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
                ),
                child: SingleChildScrollView(
                  controller: scrollController,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 22),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 22),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Padding(
                              padding: EdgeInsets.only(top: 10),
                              child: Text("Create your account",
                                  style: TextStyle(fontSize: 19, fontWeight: FontWeight.w600)),
                            ),
                            Container(
                              decoration: const BoxDecoration(color: Colors.black, shape: BoxShape.circle),
                              child: const Padding(
                                padding: EdgeInsets.all(5),
                                child: Icon(Icons.close, color: Colors.white, size: 18),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 30),

                        Row(
                          children: [
                            Expanded(
                              child: TextField(
                                controller: _firstNameController,
                                decoration: InputDecoration(
                                  hintText: "First name",
                                  contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                                  enabledBorder: borderStyle(),
                                  focusedBorder: borderStyle(),
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: TextField(
                                controller: _lastNameController,
                                decoration: InputDecoration(
                                  hintText: "Last name",
                                  contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                                  enabledBorder: borderStyle(),
                                  focusedBorder: borderStyle(),
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 14),

                        TextField(
                          controller: _emailController,
                          decoration: InputDecoration(
                            hintText: "Email",
                            contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
                            enabledBorder: borderStyle(),
                            focusedBorder: borderStyle(),
                          ),
                        ),
                        const SizedBox(height: 14),


                        TextField(
                          controller: _passwordController,
                          obscureText: obscurePassword,
                          decoration: InputDecoration(
                            hintText: "Password",
                            contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
                            enabledBorder: borderStyle(),
                            focusedBorder: borderStyle(),
                            suffixIcon: IconButton(
                              icon: Icon(obscurePassword ? Icons.visibility_off : Icons.visibility, color: Colors.grey),
                              onPressed: () => setState(() => obscurePassword = !obscurePassword),
                            ),
                          ),
                        ),
                        const SizedBox(height: 20),

                        Center(
                          child: RichText(
                            textAlign: TextAlign.center,
                            text: const TextSpan(
                              style: TextStyle(letterSpacing: 1, color: Color(0xFF303030), fontSize: 16),
                              children: [
                                TextSpan(text: "By tapping Sign up you accept all\n"),
                                TextSpan(text: "terms ", style: TextStyle(color: Color(0xFFF4B942), fontWeight: FontWeight.w500)),
                                TextSpan(text: "and "),
                                TextSpan(text: "condition", style: TextStyle(color: Color(0xFFF4B942), fontWeight: FontWeight.w500)),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: 30),

                        SizedBox(
                          width: double.infinity,
                          height: 60,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              elevation: 0,
                              backgroundColor: const Color(0xFFF4B942),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(35)),
                            ),
                            onPressed: _signUp,
                            child: const Text("CREATE AN ACCOUNT",
                                style: TextStyle(color: Colors.black, fontSize: 16, fontWeight: FontWeight.w700)),
                          ),
                        ),
                        const SizedBox(height: 12),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}