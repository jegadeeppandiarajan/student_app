import 'package:flutter/material.dart';
import '../widgets/custom_text_field.dart';
import '../widgets/primary_button.dart';
import 'dashboard_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({Key? key}) : super(key: key);

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  int _step = 0; // 0: Email, 1: Password
  final TextEditingController _emailController = TextEditingController(text: "bhuvankumarv.24mca@kongu.edu");
  final TextEditingController _passwordController = TextEditingController(text: "123456");
  bool _obscurePassword = true;

  void _handleNext() {
    if (_emailController.text.isNotEmpty) {
      setState(() {
        _step = 1;
      });
    }
  }

  void _handleChangeEmail() {
    setState(() {
      _step = 0;
      _passwordController.clear();
    });
  }

  void _handleLogin() {
    // Implement login logic
    // For now, bypass validation and navigate directly
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const DashboardScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F9FA), // Light bluish grey background
      body: Stack(
        children: [
          // Background Pattern Placeholder (Optional: You can add CustomPainter or Image here)
          Positioned.fill(
             child: Container(
               decoration: const BoxDecoration(
                 gradient: LinearGradient(
                   begin: Alignment.topLeft,
                   end: Alignment.bottomRight,
                   colors: [
                     Color(0xFFE0F7FA), // Very light cyan
                     Color(0xFFF5F9FA),
                     Color(0xFFFFFFFF),
                   ],
                 ),
               ),
             ),
          ),
          
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 40.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                   const SizedBox(height: 40),
                   Center(
                     child: _step == 0 
                       ? _buildNeoPatLogo() 
                       : _buildCollegeLogo(),
                   ),
                   const SizedBox(height: 40),
                   
                   const Text(
                     "Welcome",
                     style: TextStyle(
                       fontSize: 32,
                       fontWeight: FontWeight.bold,
                       color: Colors.black,
                     ),
                   ),
                   const SizedBox(height: 12),
                   Text(
                     "Let's proceed with logging into your account.",
                     style: TextStyle(
                       fontSize: 16,
                       color: Colors.grey[600],
                       height: 1.5,
                     ),
                   ),
                   const SizedBox(height: 40),

                   if (_step == 0) _buildEmailStep() else _buildPasswordStep(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNeoPatLogo() {
    return Container(
      width: 100,
      height: 100,
      decoration: BoxDecoration(
        color: Colors.white,
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      alignment: Alignment.center,
      child: RichText(
        text: const TextSpan(
          children: [
            TextSpan(
              text: 'neo',
              style: TextStyle(
                color: Colors.black, 
                fontSize: 24, 
                fontWeight: FontWeight.bold,
                fontFamily: 'sans-serif',
              ),
            ),
            WidgetSpan(
              child: Padding(
                padding: EdgeInsets.only(left: 2.0),
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: Color(0xFFFF4081), // Pinkish red
                    borderRadius: BorderRadius.all(Radius.circular(4)),
                  ),
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 4.0, vertical: 2.0),
                    child: Text(
                      'PAT',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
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

  Widget _buildCollegeLogo() {
    return Container(
      width: 120,
      height: 120,
      decoration: const BoxDecoration(
        color: Colors.white,
        shape: BoxShape.circle,
      ),
      padding: const EdgeInsets.all(16.0),
      child: Image.network(
        'https://upload.wikimedia.org/wikipedia/en/e/e8/Kongu_Engineering_College_logo.png', // Fallback to a clear logo
        errorBuilder: (context, error, stackTrace) => const Icon(Icons.school, size: 60, color: Colors.indigo),
      ),
    );
  }

  Widget _buildEmailStep() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CustomTextField(
          label: "Email",
          hint: "Enter email",
          controller: _emailController,
        ),
        const SizedBox(height: 40),
        PrimaryButton(
          text: "Next",
          onPressed: _handleNext,
        ),
      ],
    );
  }

  Widget _buildPasswordStep() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Email",
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(30),
            border: Border.all(color: Colors.grey.shade300),
          ),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  _emailController.text.isEmpty ? "user@example.com" : _emailController.text,
                  style: const TextStyle(
                    color: Colors.grey,
                    fontSize: 16,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              GestureDetector(
                onTap: _handleChangeEmail,
                child: const Text(
                  "Change",
                  style: TextStyle(
                    color: Colors.indigo,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),
        
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              "Password",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            GestureDetector(
              onTap: () {
                // Forgot password logic
              },
              child: const Text(
                "Forgot Password ?",
                style: TextStyle(
                  color: Colors.indigo,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        CustomTextField(
          hint: "",
          controller: _passwordController,
          obscureText: _obscurePassword,
          suffixIcon: IconButton(
            icon: Icon(
              _obscurePassword ? Icons.visibility_off : Icons.visibility,
              color: Colors.grey,
            ),
            onPressed: () {
              setState(() {
                _obscurePassword = !_obscurePassword;
              });
            },
          ),
        ),
        const SizedBox(height: 40),
        PrimaryButton(
          text: "Login",
          onPressed: _handleLogin,
        ),
      ],
    );
  }
}
