import 'package:flutter/material.dart';
import '../widgets/custom_button.dart';
import '../widgets/otp_text_field.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool _showOTP = false;
  final TextEditingController _phoneController = TextEditingController();

  void _handleLogin() {
    if (!_showOTP) {
      if (_phoneController.text.isNotEmpty) {
        setState(() => _showOTP = true);
      }
    } else {
      Navigator.pushReplacementNamed(context, '/home');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 80),
              Text(
                'Welcome to\nArena Booking',
                style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: Theme.of(context).primaryColor,
                    ),
              ),
              const SizedBox(height: 8),
              Text(
                _showOTP
                    ? 'Enter the code sent to your phone'
                    : 'Log in to book your favorite sports arena',
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      color: Colors.grey[600],
                    ),
              ),
              const SizedBox(height: 48),
              if (!_showOTP)
                TextField(
                  controller: _phoneController,
                  keyboardType: TextInputType.phone,
                  decoration: const InputDecoration(
                    labelText: 'Phone Number',
                    hintText: '+1 234 567 8900',
                    prefixIcon: Icon(Icons.phone),
                  ),
                )
              else
                const OTPTextField(),
              const SizedBox(height: 24),
              CustomButton(
                label: _showOTP ? 'Verify OTP' : 'Send OTP',
                onPressed: _handleLogin,
              ),
              if (_showOTP)
                Center(
                  child: TextButton(
                    onPressed: () => setState(() => _showOTP = false),
                    child: const Text('Change Phone Number'),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
