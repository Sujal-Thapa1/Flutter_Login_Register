import 'package:flutter/material.dart';
import 'package:practice/widgets/custom_scafold.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  @override
  Widget build(BuildContext context) {
    return CustomScafold(child: const Text("Register"));
  }
}
