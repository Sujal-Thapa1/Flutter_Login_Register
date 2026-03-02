import 'package:flutter/material.dart';
import 'package:icons_plus/icons_plus.dart';
import 'package:practice/widgets/custom_scafold.dart';
import 'package:practice/themes/theme.dart';
import 'login_screen.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formRegisterKey = GlobalKey<FormState>();
  bool agreePersonalData = false;

  @override
  Widget build(BuildContext context) {
    return CustomScafold(
      child: SafeArea(
        child: Column(
          children: [
            const Expanded(flex: 1, child: SizedBox()),
            Expanded(
              flex: 7,
              child: Container(
                padding: const EdgeInsets.fromLTRB(25, 40, 25, 20),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(40),
                    topRight: Radius.circular(40),
                  ),
                ),
                child: SingleChildScrollView(
                  child: Form(
                    key: _formRegisterKey,
                    child: Column(
                      children: [
                        const Text(
                          "Create Account",
                          style: TextStyle(
                            fontSize: 30,
                            fontWeight: FontWeight.bold,
                            color: Colors.blue,
                          ),
                        ),

                        const SizedBox(height: 40),

                        /// EMAIL
                        TextFormField(
                          validator: (value) =>
                          value == null || value.isEmpty
                              ? "Please enter email"
                              : null,
                          decoration: InputDecoration(
                            labelText: "Email",
                            hintText: "Enter Email",
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                        ),

                        const SizedBox(height: 30),

                        /// PASSWORD
                        TextFormField(
                          obscureText: true,
                          obscuringCharacter: "*",
                          validator: (value) =>
                          value == null || value.isEmpty
                              ? "Please enter password"
                              : null,
                          decoration: InputDecoration(
                            labelText: "Password",
                            hintText: "Enter Password",
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                        ),

                        const SizedBox(height: 30),

                        /// CONFIRM PASSWORD
                        TextFormField(
                          obscureText: true,
                          obscuringCharacter: "*",
                          validator: (value) =>
                          value == null || value.isEmpty
                              ? "Please confirm password"
                              : null,
                          decoration: InputDecoration(
                            labelText: "Confirm Password",
                            hintText: "Re-enter Password",
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                        ),

                        const SizedBox(height: 15),

                        /// AGREE TO TERMS
                        CheckboxListTile(
                          contentPadding: EdgeInsets.zero,
                          controlAffinity:
                          ListTileControlAffinity.leading,
                          title: const Text(
                            "I agree to the processing of personal data",
                            style: TextStyle(color: Colors.black45),
                          ),
                          value: agreePersonalData,
                          activeColor: lightColorScheme.primary,
                          onChanged: (value) {
                            setState(() {
                              agreePersonalData = value!;
                            });
                          },
                        ),

                        const SizedBox(height: 20),

                        /// REGISTER BUTTON
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: () {
                              if (_formRegisterKey.currentState!
                                  .validate() &&
                                  agreePersonalData) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text("Registering user..."),
                                  ),
                                );
                              } else if (!agreePersonalData) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text(
                                      "Please agree to personal data processing",
                                    ),
                                  ),
                                );
                              }
                            },
                            child: const Text("Register"),
                          ),
                        ),

                        const SizedBox(height: 25),

                        /// DIVIDER
                        Row(
                          children: [
                            Expanded(
                              child: Divider(
                                color: Colors.grey.withOpacity(0.5),
                                thickness: 0.7,
                              ),
                            ),
                            const Padding(
                              padding: EdgeInsets.symmetric(horizontal: 10),
                              child: Text(
                                "Sign up with",
                                style:
                                TextStyle(color: Colors.black45),
                              ),
                            ),
                            Expanded(
                              child: Divider(
                                color: Colors.grey.withOpacity(0.5),
                                thickness: 0.7,
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 25),

                        /// SOCIAL ICONS
                        Wrap(
                          spacing: 20,
                          runSpacing: 20,
                          alignment: WrapAlignment.center,
                          children: [
                            Logo(Logos.facebook_f),
                            Logo(Logos.twitter),
                            Logo(Logos.google),
                            Logo(Logos.apple),
                          ],
                        ),

                        const SizedBox(height: 25),

                        /// LOGIN REDIRECT
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Text(
                              "Already have an account? ",
                              style:
                              TextStyle(color: Colors.black45),
                            ),
                            GestureDetector(
                              onTap: () {
                                Navigator.pushReplacement(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) =>
                                    const LoginScreen(),
                                  ),
                                );
                              },
                              child: Text(
                                "Login",
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color:
                                  lightColorScheme.primary,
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
            ),
          ],
        ),
      ),
    );
  }
}