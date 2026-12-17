
import 'package:flutter/material.dart';
import 'services/auth_service.dart';
import 'home_page.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {

  final email = TextEditingController();
  final password = TextEditingController();

  final AuthService auth = AuthService();

  bool loading = false;

  void message(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(msg)),
    );
  }

  Future<void> login() async {
    try {
      setState(() => loading = true);

      await auth.login(email.text.trim(), password.text.trim());

      openHome();

    } catch (e) {
      message("Login failed: $e");
    }

    if (mounted) setState(() => loading = false);
  }

  Future<void> signup() async {
    try {
      setState(() => loading = true);

      await auth.signup(email.text.trim(), password.text.trim());

      message("Account created successfully!");

      openHome();

    } catch (e) {
      message("Signup failed: $e");
    }

    if (mounted) setState(() => loading = false);
  }

  Future<void> googleLogin() async {
    try {
      setState(() => loading = true);

      await auth.googleLogin();

      openHome();

    } catch (e) {
      message("Google login failed: $e");
    }

    if (mounted) setState(() => loading = false);
  }

  Future<void> facebookLogin() async {
    try {
      setState(() => loading = true);

      await auth.facebookLogin();

      openHome();

    } catch (e) {
      message("Facebook login failed: $e");
    }

    if (mounted) setState(() => loading = false);
  }

  void openHome() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => const HomePage(),
      ),
    );
  }

  @override
  void dispose() {
    email.dispose();
    password.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(180),
        child: ClipPath(
          clipper: TopWaveClipper(),
          child: Container(
            height: 180,
            color: const Color(0xFF1964DF),
            alignment: Alignment.center,
            child: const SafeArea(
              child: Text(
                "Login!",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ),
      ),

      body: Column(
        children: [
          Expanded(
            child: Center(
              child: Padding(
                padding: const EdgeInsets.all(20),

                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [

                    const Text(
                      "Welcome to login page!",
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 25),

                    TextField(
                      controller: email,
                      decoration: const InputDecoration(
                        labelText: "Enter Email",
                        border: OutlineInputBorder(),
                      ),
                    ),

                    const SizedBox(height: 15),

                    TextField(
                      controller: password,
                      obscureText: true,
                      decoration: const InputDecoration(
                        labelText: "Enter Password",
                        border: OutlineInputBorder(),
                      ),
                    ),

                    const SizedBox(height: 20),

                    ElevatedButton(
                      onPressed: loading ? null : login,
                      child: const Text("Login"),
                    ),

                    ElevatedButton(
                      onPressed: loading ? null : signup,
                      child: const Text("Sign Up"),
                    ),

                    const Divider(),

                    ElevatedButton.icon(
                      onPressed: loading ? null : googleLogin,
                      icon: const Icon(Icons.g_mobiledata),
                      label: const Text("Login with Google"),
                    ),

                    const SizedBox(height: 10),

                    ElevatedButton.icon(
                      onPressed: loading ? null : facebookLogin,
                      icon: const Icon(
                        Icons.facebook,
                        color: Colors.white,
                      ),
                      label: const Text("Login with Facebook"),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue.shade800,
                        foregroundColor: Colors.white,
                      ),
                    ),

                    if (loading)
                      const CircularProgressIndicator(),

                  ],
                ),
              ),
            ),
          ),

          // BOTTOM BLUE CURVED DESIGN
          ClipPath(
            clipper: BottomWaveClipper(),
            child: Container(
              height: 85,
              width: double.infinity,
              color: const Color(0xFF1964DF),
            ),
          ),
        ],
      ),
    );
  }
}

// TOP BLUE CURVE
class TopWaveClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path();

    path.lineTo(0, size.height * 0.75);

    path.cubicTo(
      size.width * 0.25,
      size.height * 0.35,
      size.width * 0.35,
      size.height * 0.40,
      size.width * 0.58,
      size.height * 0.72,
    );

    path.cubicTo(
      size.width * 0.78,
      size.height * 1.0,
      size.width * 0.90,
      size.height * 0.95,
      size.width,
      size.height * 0.72,
    );

    path.lineTo(size.width, 0);
    path.close();

    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}

// BOTTOM BLUE CURVE
class BottomWaveClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path();

    path.moveTo(0, size.height * 0.35);

    path.cubicTo(
      size.width * 0.25, size.height * 0.75,
      size.width * 0.40, size.height * 0.70,
      size.width * 0.60, size.height * 0.35,
    );

    path.cubicTo(
      size.width * 0.78, size.height * 0.05,
      size.width * 0.90, size.height * 0.10,
      size.width, size.height * 0.35,
    );

    path.lineTo(size.width, size.height);
    path.lineTo(0, size.height);
    path.close();

    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}
