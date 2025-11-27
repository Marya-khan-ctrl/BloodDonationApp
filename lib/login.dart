import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'features_screen.dart'; // Import your feature screen

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  
  bool _isLoading = false;
  Future<void> _login() async {
    final email = _emailController.text.trim();
    final password = _passwordController.text.trim();

    if (email.isEmpty || password.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please fill in all fields')),  // Basic snackbar styling
      );
      return;
    }

    setState(() => _isLoading = true);  
    try {
      await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Login successful!'),
          backgroundColor: Colors.green,  // Green background for success
        ),
      );
      
      Future.delayed(const Duration(seconds: 1), () {
        if (!mounted) return;
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const FeaturesScreen()),
        );
      });
    } on FirebaseAuthException catch (e) {
      String msg;
      switch (e.code) {
        case 'user-not-found':
          msg = 'No user found for that email.';
          break;
        case 'wrong-password':
          msg = 'Wrong password provided.';
          break;
        default:
          msg = e.message ?? 'Login failed.';
      }
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error: $e')));
    } finally {
      if (mounted) setState(() => _isLoading = false);  // Hide loading state
    }
  }
  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // App bar with light red background and white text
      appBar: AppBar(
        title: const Text('Login'),  // Title text
        centerTitle: true,  // Center align title
        elevation: 0,  // Remove shadow
        backgroundColor: const Color.fromARGB(255, 230, 129, 129),  // Light red background
        foregroundColor: Colors.white,  
      ),
      
      body: SafeArea(
        child: SingleChildScrollView(  // Make content scrollable
          child: Column(  
            children: [
              // Header section with blood donation message
              Container(
                width: double.infinity, 
                padding: const EdgeInsets.all(20),  //padding
                color: Colors.red[100],  // Light red background
                child: const Column(
                  children: [
                    Icon(Icons.bloodtype, size: 80, color: Colors.red),  // Large blood icon
                    SizedBox(height: 10),  //  spacing
                    Text(
                      'Donate Blood, Save Lives!\n'
                      'Every drop counts and can make a huge difference.\n'
                      'Be a hero by giving someone a second chance at life.\n'
                      'Your small act can create a lifetime of smiles.\n'
                      'Step forward, donate blood today!',
                      textAlign: TextAlign.justify,  // text alignment
                      style: TextStyle(
                        color: Colors.red,  // Red text
                        fontSize: 16,  // 16px size
                        fontWeight: FontWeight.w600,  
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),  //spacing

              // Login form section
              Padding(
                padding: const EdgeInsets.all(16),  // padding
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,  // Center align children
                  children: [
                    // Email input field
                    Center(
                      child: SizedBox(
                        width: 350,  
                        child: TextField(
                          controller: _emailController,
                          decoration: const InputDecoration(
                            filled: true,  // Filled background
                            fillColor: Colors.white,  // White background
                            labelText: 'Email',  // Label text
                            prefixIcon: Icon(Icons.email),  
                            border: OutlineInputBorder(),  // Outlined border
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),  // spacing
                    
                    // Password input field
                    Center(
                      child: SizedBox(
                        width: 350, 
                        child: TextField(
                          controller: _passwordController,
                          decoration: const InputDecoration(
                            filled: true,  // Filled background
                            fillColor: Colors.white,  // White background
                            labelText: 'Password',  // Label text
                            prefixIcon: Icon(Icons.lock),  // Lock icon
                            border: OutlineInputBorder(),  // Outlined border
                          ),
                          obscureText: true,  // Hide password text
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),  
                    
                    // Login button or loading indicator
                    _isLoading
                        ? const CircularProgressIndicator(color: Colors.red)  // Red loading spinner
                        : Center(
                          child: ConstrainedBox(
                            constraints: const BoxConstraints(maxWidth: 400),  // Max width 
                            child: SizedBox(
                              width: double.infinity,  // button width
                              height: 50,  //login button height
                              child: ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.red,  // Red button
                                  foregroundColor: Colors.white,  // White text
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8),  
                                  ),
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 16,  //  horizontal padding
                                    vertical: 12,  // vertical padding
                                  ),
                                ),
                                onPressed: _login,
                                child: const Text(
                                  'Login',
                                  style: TextStyle(
                                    fontSize: 16,  // 16px text
                                    fontWeight: FontWeight.bold,  // Bold text
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}