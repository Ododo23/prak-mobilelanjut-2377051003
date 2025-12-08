import 'package:flutter/material.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final TextEditingController fullNameC = TextEditingController();
  final TextEditingController emailC = TextEditingController();
  final TextEditingController passC = TextEditingController();
  final TextEditingController confirmC = TextEditingController();

  void _createAccount() {
    String name = fullNameC.text.trim();
    String email = emailC.text.trim();
    String pass = passC.text.trim();
    String confirm = confirmC.text.trim();

    // VALIDASI INPUT
    if (name.isEmpty || email.isEmpty || pass.isEmpty || confirm.isEmpty) {
      _showMessage("Please fill all the fields.");
      return;
    }

    if (pass != confirm) {
      _showMessage("Passwords do not match.");
      return;
    }

    // Sukses (nanti bisa diarahkan ke Firebase)
    _showMessage("Account Created Successfully!");
  }

  void _showMessage(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(msg),
        backgroundColor: Colors.blue,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffeef3f9),
      appBar: AppBar(
        backgroundColor: const Color(0xffeef3f9),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 25),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Center(
                child: Text(
                  "Create Your Account",
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.w900,
                    color: Colors.black,
                  ),
                ),
              ),

              const SizedBox(height: 30),

              // FULL NAME
              const Text("Full Name *",
                  style: TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 6),
              TextField(
                controller: fullNameC,
                decoration: _inputStyle("Enter your full name"),
              ),
              const SizedBox(height: 18),

              // EMAIL
              const Text("Email Address *",
                  style: TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 6),
              TextField(
                controller: emailC,
                decoration: _inputStyle("Enter your email"),
              ),
              const SizedBox(height: 18),

              // PASSWORD
              const Text("Password *",
                  style: TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 6),
              TextField(
                controller: passC,
                obscureText: true,
                decoration: _inputStyle("Create a password"),
              ),
              const SizedBox(height: 18),

              // CONFIRM PASSWORD
              const Text("Confirm Password *",
                  style: TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 6),
              TextField(
                controller: confirmC,
                obscureText: true,
                decoration: _inputStyle("Re-enter your password"),
              ),

              const SizedBox(height: 30),

              // CREATE ACCOUNT BUTTON
              Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(colors: [
                    Color(0xff519cf8),
                    Color(0xff267cf3),
                  ]),
                  borderRadius: BorderRadius.circular(30),
                ),
                child: TextButton(
                  onPressed: _createAccount,
                  child: const Padding(
                    padding: EdgeInsets.symmetric(vertical: 12),
                    child: Text(
                      "Create Account",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 25),

              // GO BACK TO LOGIN
              Center(
                child: GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: const Text(
                    "Already have an account? Login",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Color(0xff1d65c8),
                      fontSize: 15,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  // CUSTOM INPUT STYLE
  InputDecoration _inputStyle(String hint) {
    return InputDecoration(
      hintText: hint,
      filled: true,
      fillColor: Colors.white,
      contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 15),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide.none,
      ),
    );
  }
}
