import 'package:flutter/material.dart';
import 'package:medibot/login.dart';

class Register extends StatelessWidget {
  Register({super.key});

  final TextEditingController idController = TextEditingController();
  final TextEditingController nameController = TextEditingController();
  final TextEditingController genderController = TextEditingController();
  final TextEditingController mobileController = TextEditingController();
  final TextEditingController dobController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xff56ab2f), Color(0xffa8e063)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Center(
          child: SingleChildScrollView(
            child: Card(
              elevation: 12,
              margin: const EdgeInsets.symmetric(horizontal: 20),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(25),
              ),
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Form(
                  key: formKey,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Text(
                        "NURSE REGISTRATION",
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1,
                        ),
                      ),
                      const SizedBox(height: 25),

                      _buildField(
                        controller: idController,
                        label: "ID Number",
                        icon: Icons.badge,
                        validator: (v) => v!.isEmpty ? "Enter ID Number" : null,
                      ),

                      _buildField(
                        controller: nameController,
                        label: "Name",
                        icon: Icons.person,
                        validator: (v) => v!.isEmpty ? "Enter name" : null,
                      ),

                      _buildField(
                        controller: genderController,
                        label: "Gender",
                        icon: Icons.wc,
                        validator: (v) => v!.isEmpty ? "Enter gender" : null,
                      ),

                      _buildField(
                        controller: mobileController,
                        label: "Mobile Number",
                        icon: Icons.phone,
                        keyboard: TextInputType.phone,
                        validator: (v) =>
                            v!.isEmpty ? "Enter mobile number" : null,
                      ),

                      _buildField(
                        controller: dobController,
                        label: "Date of Birth",
                        icon: Icons.calendar_today,
                        validator: (v) =>
                            v!.isEmpty ? "Enter date of birth" : null,
                      ),

                      _buildField(
                        controller: emailController,
                        label: "Email",
                        icon: Icons.email,
                        keyboard: TextInputType.emailAddress,
                        validator: (v) {
                          if (v!.isEmpty) return "Enter email";
                          if (!v.contains('@')) return "Enter valid email";
                          return null;
                        },
                      ),

                      _buildField(
                        controller: passwordController,
                        label: "Password",
                        icon: Icons.lock,
                        obscure: true,
                        validator: (v) {
                          if (v!.isEmpty) return "Enter password";
                          if (v.length < 8) {
                            return "Minimum 8 characters required";
                          }
                          return null;
                        },
                      ),

                      _buildField(
                        controller: confirmPasswordController,
                        label: "Confirm Password",
                        icon: Icons.lock_outline,
                        obscure: true,
                        validator: (v) {
                          if (v!.isEmpty) return "Confirm password";
                          if (v != passwordController.text) {
                            return "Passwords do not match";
                          }
                          return null;
                        },
                      ),

                      const SizedBox(height: 25),

                      SizedBox(
                        width: double.infinity,
                        height: 50,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.green,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(15),
                            ),
                          ),
                          onPressed: () {
                            if (formKey.currentState!.validate()) {
                              Navigator.pushReplacement(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => Login(),
                                ),
                              );
                            }
                          },
                          child: const Text(
                            "SIGN UP",
                            style: TextStyle(fontSize: 18),
                          ),
                        ),
                      ),

                      const SizedBox(height: 10),

                      TextButton(
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        child: const Text("Already have an account? Login"),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  /// Reusable TextField Widget
  Widget _buildField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    bool obscure = false,
    TextInputType keyboard = TextInputType.text,
    String? Function(String?)? validator,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: TextFormField(
        controller: controller,
        obscureText: obscure,
        keyboardType: keyboard,
        validator: validator,
        decoration: InputDecoration(
          prefixIcon: Icon(icon),
          labelText: label,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
        ),
      ),
    );
  }
}
