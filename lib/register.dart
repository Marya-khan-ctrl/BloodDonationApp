import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'login.dart';
import 'FeatureCardsScreen.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _usernameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  final _phoneController = TextEditingController();
  final _areaController = TextEditingController();
  final _bloodGroupController = TextEditingController();
  final _lastDonationController = TextEditingController();
  
  final _auth = FirebaseAuth.instance;
  
  bool _isLoading = false;
  
  String _selectedRole = '';

  Future<void> _register() async {
    // Trim input values
    final username = _usernameController.text.trim();
    final email = _emailController.text.trim();
    final password = _passwordController.text.trim();
    final confirmPassword = _confirmPasswordController.text.trim();

    // Validation checks
    if (username.isEmpty ||
        email.isEmpty ||
        password.isEmpty ||
        confirmPassword.isEmpty ||
        _selectedRole.isEmpty ||
        (_selectedRole == 'Donor' &&
            (_phoneController.text.isEmpty ||
                _areaController.text.isEmpty ||
                _bloodGroupController.text.isEmpty))) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please fill all required fields.')),
      );
      return;
    }

    if (password != confirmPassword) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Passwords do not match.')));
      return;
    }

    setState(() => _isLoading = true);

    try {
      final cred = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      await cred.user?.updateDisplayName(username);

      // Store user data in Firestore
      await FirebaseFirestore.instance
          .collection('users')
          .doc(cred.user!.uid)
          .set({
            'username': username,
            'email': email,
            'role': _selectedRole,
            if (_selectedRole == 'Donor') ...{
              'phone': _phoneController.text.trim(),
              'area': _areaController.text.trim(),
              'bloodGroup': _bloodGroupController.text.trim(),
              'lastDonation': _lastDonationController.text.trim(),
            },
          });

      if (_selectedRole == 'Donor') {
        await FirebaseFirestore.instance.collection('donors').add({
          'name': username,
          'phone': _phoneController.text.trim(),
          'location': _areaController.text.trim(),
          'bloodGroup': _bloodGroupController.text.trim(),
          'lastDonation': _lastDonationController.text.trim(),
        });
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => FeatureCardsScreen()),
        );
      } else {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const LoginPage()),
        );
      }

      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Registration successful!')));
    } on FirebaseAuthException catch (e) {
      String msg = switch (e.code) {
        'weak-password' => 'Password too weak.',
        'email-already-in-use' => 'Email already in use.',
        'invalid-email' => 'Invalid email address.',
        _ => e.message ?? 'Registration failed.',
      };
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error: $e')));
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }
  @override
  void dispose() {
    _usernameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    _phoneController.dispose();
    _areaController.dispose();
    _bloodGroupController.dispose();
    _lastDonationController.dispose();
    super.dispose();
  }

  InputDecoration _inputDecoration(String hint) {
    return InputDecoration(
      hintText: hint,  // Placeholder text
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),  // Rounded corners
      suffixText: '*',  // Red asterisk for required fields
      suffixStyle: const TextStyle(color: Colors.red),  // Red color for asterisk
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // App bar with red background and white text
      appBar: AppBar(
        title: const Text('Create an Account'),  
        centerTitle: true,  // Center align title
        elevation: 0,  // Remove shadow
        backgroundColor: const Color.fromARGB(255, 221, 18, 18),  // Red background
        foregroundColor: Colors.white,  // White text icons
      ),
      // Body with padding and scrolling
      body: Padding(
        padding: const EdgeInsets.all(20),  // padding 
        child: SingleChildScrollView(  // Make content scrollable
          child: Center(  // Center content horizontally
            child: ConstrainedBox(  
              constraints: const BoxConstraints(maxWidth: 400),  
              child: Column(  
                crossAxisAlignment: CrossAxisAlignment.start,  // Left-align children
                children: [
                  
                  const Text(
                    'Join LifeStream to donate blood or find donors',
                    style: TextStyle(fontSize: 16, color: Colors.grey),  // Grey text, 16px size
                  ),
                  const SizedBox(height: 13),  //vertical spacing
                
                  const Text(
                    'Full Name*',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,  // Bold text
                      fontSize: 14,  // 14px size
                      color: Colors.red,  // Red text color
                    ),
                  ),
                  const SizedBox(height: 4),  //  spacing
                  TextField(
                    controller: _usernameController,
                    decoration: _inputDecoration('John Doe'),  // hint
                  ),
                  
                  const SizedBox(height: 7),
                  const Text(
                    'Email*',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                      color: Colors.red,
                    ),
                  ),
                  const SizedBox(height: 4),
                  TextField(
                    controller: _emailController,
                    decoration: _inputDecoration('you@example.com'),
                  ),
                  
                  const SizedBox(height: 7),
                  const Text(
                    'Password*',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                      color: Colors.red,
                    ),
                  ),
                  const SizedBox(height: 4),
                  TextField(
                    controller: _passwordController,
                    obscureText: true,  // Hide password text
                    decoration: _inputDecoration('Enter password'),
                  ),
                  
                  const SizedBox(height: 7),
                  const Text(
                    'Confirm Password*',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                      color: Colors.red,
                    ),
                  ),
                  const SizedBox(height: 4),
                  TextField(
                    controller: _confirmPasswordController,
                    obscureText: true,
                    decoration: _inputDecoration('Re-enter password'),
                  ),
                  
                  const SizedBox(height: 8),
                  const Text(
                    'I want to register as*',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                      color: Colors.red,
                    ),
                  ),
                  const SizedBox(height: 7),
                  Row(  // Horizontal layout for radio buttons
                    children: [
                      Expanded(  // Take equal width
                        child: RadioListTile<String>(
                          title: const Text('Blood Donor'),
                          value: 'Donor',
                          groupValue: _selectedRole,
                          onChanged: (value) => setState(() => _selectedRole = value!),
                          contentPadding: EdgeInsets.zero,  
                        ),
                      ),
                      Expanded(
                        child: RadioListTile<String>(
                          title: const Text('Blood Recipient'),
                          value: 'Recipient',
                          groupValue: _selectedRole,
                          onChanged: (value) => setState(() => _selectedRole = value!),
                          contentPadding: EdgeInsets.zero,
                        ),
                      ),
                    ],
                  ),
                  
                  if (_selectedRole == 'Donor') ...[
                    const SizedBox(height: 7),
                    const Text(
                      'Phone Number*',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                        color: Colors.red,
                      ),
                    ),
                    const SizedBox(height: 4),
                    TextField(
                      controller: _phoneController,
                      decoration: _inputDecoration('+9233XXXXXXX'),
                    ),
                    
                    // Area field
                    const SizedBox(height: 7),
                    const Text(
                      'Area*',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                        color: Colors.red,
                      ),
                    ),
                    const SizedBox(height: 4),
                    TextField(
                      controller: _areaController,
                      decoration: _inputDecoration('e.g. F-10 Islamabad'),
                    ),
                    
                    const SizedBox(height: 7),
                    const Text(
                      'Blood Group*',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                        color: Colors.red,
                      ),
                    ),
                    const SizedBox(height: 4),
                    TextField(
                      controller: _bloodGroupController,
                      decoration: _inputDecoration('e.g. B+'),
                    ),
                    
                    const SizedBox(height: 8),
                    const Text(
                      'Last Donation',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(height: 4),
                    TextField(
                      controller: _lastDonationController,
                      decoration: _inputDecoration('e.g. 6 months ago'),
                    ),
                  ],
                  
                  // Register button
                  const SizedBox(height: 7),
                  SizedBox(
                    width: double.infinity,  // Full width button
                    child: ElevatedButton(
                      onPressed: _isLoading ? null : _register,  // Disable when loading
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color.fromARGB(255, 218, 58, 58),  // Red button
                        foregroundColor: Colors.white,  // White text
                        padding: const EdgeInsets.symmetric(vertical: 16),  //  vertical padding
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),  // Rounded corners
                        ),
                        textStyle: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,  // Bold button text
                        ),
                      ),
                      child: _isLoading
                          ? const SizedBox(  // Loading indicator
                              height: 30,
                              width: 30,
                              child: CircularProgressIndicator(
                                strokeWidth: 2.5,  
                                color: Colors.white,  // White spinner
                              ),
                            )
                          : const Text('Register'),  
                    ),
                  ),
                  
                  // Login link
                  const SizedBox(height: 10),
                  Center(
                    child: Wrap( // prevent overflow
                      alignment: WrapAlignment.center,  // Center alignment
                      children: [
                        const Text(
                          'Already have an account? ',
                          style: TextStyle(fontSize: 14),  
                        ),
                        GestureDetector(
                          onTap: () {  
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const LoginPage(),
                              ),
                            );
                          },
                          child: const Text(
                            'Login',
                            style: TextStyle(
                              fontSize: 14,
                              color: Color.fromARGB(255, 218, 58, 58),  // Red text
                              fontWeight: FontWeight.bold,  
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
        ),
      ),
    );
  }
}