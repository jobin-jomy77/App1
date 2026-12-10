
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:flutter/foundation.dart';

import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  runApp(const MaterialApp(
    debugShowCheckedModeBanner: false,
    home: LoginPage(),
  ));
}

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {

  final email = TextEditingController();
  final password = TextEditingController();

  bool loading = false;

  // SHOW MESSAGE
  void message(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(msg)),
    );
  }

  // EMAIL LOGIN
  Future<void> login() async {
    try {
      setState(() => loading = true);

      await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: email.text.trim(),
        password: password.text.trim(),
      );

      openHome();

    } catch (e) {
      message("Login failed: $e");
    }

    if (mounted) setState(() => loading = false);
  }

  // GOOGLE LOGIN
  Future<void> googleLogin() async {
    try {
      setState(() => loading = true);

      if (kIsWeb) {
        await FirebaseAuth.instance.signInWithPopup(
          GoogleAuthProvider(),
        );
      } else {
        await GoogleSignIn.instance.initialize();

        final googleUser =
            await GoogleSignIn.instance.authenticate();

        final googleAuth = googleUser.authentication;

        final credential = GoogleAuthProvider.credential(
          idToken: googleAuth.idToken,
        );

        await FirebaseAuth.instance.signInWithCredential(
          credential,
        );
      }

      openHome();

    } catch (e) {
      message("Google login failed: $e");
    }

    if (mounted) setState(() => loading = false);
  }

  // SIGN UP
  Future<void> signup() async {
    try {
      setState(() => loading = true);

      await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: email.text.trim(),
        password: password.text.trim(),
      );

      message("Account created successfully!");

      openHome();

    } catch (e) {
      message("Signup failed: $e");
    }

    if (mounted) setState(() => loading = false);
  }

  // OPEN HOME PAGE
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

  // LOGIN UI
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Login Page"),
      ),

      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20),

          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [

              const Text(
                "Welcome Back!",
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

              if (loading)
                const CircularProgressIndicator(),

            ],
          ),
        ),
      ),
    );
  }
}

// HOME PAGE

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {

    final user = FirebaseAuth.instance.currentUser;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Home Page"),
      ),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            const Icon(
              Icons.account_circle,
              size: 90,
              color: Colors.blue,
            ),

            const SizedBox(height: 15),

            Text(
              "Welcome ${user?.displayName ?? 'User'}",
              style: const TextStyle(fontSize: 25),
            ),

            const SizedBox(height: 10),

            Text(user?.email ?? ""),

            const SizedBox(height: 25),

            ElevatedButton(
              onPressed: () async {

                if (!kIsWeb) {
                  await GoogleSignIn.instance.signOut();
                }

                await FirebaseAuth.instance.signOut();

                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const LoginPage(),
                  ),
                );
              },

              child: const Text("Logout"),
            ),

          ],
        ),
      ),
    );
  }
}
