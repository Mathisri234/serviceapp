import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:project/activity_config.dart'; // Replace with actual path
// Add if needed

class DualLoginPage extends StatefulWidget {
  const DualLoginPage({super.key});

  @override
  State<DualLoginPage> createState() => _DualLoginPageState();
}

class _DualLoginPageState extends State<DualLoginPage> {
  final phoneController = TextEditingController();
  final otpController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  String? verificationId;
  bool otpVisible = false;

  void sendOtp() async {
    final phone = phoneController.text.trim();
    if (phone.length < 10) {
      showSnackbar("Enter valid phone number");
      return;
    }

    await FirebaseAuth.instance.verifyPhoneNumber(
      phoneNumber: '+91$phone',
      verificationCompleted: (PhoneAuthCredential credential) async {
        await FirebaseAuth.instance.signInWithCredential(credential);
        showSnackbar("Auto-login success ✅");
        Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const ActivityConfig()));
      },
      verificationFailed: (FirebaseAuthException e) {
        showSnackbar("OTP failed ❌ ${e.message}");
      },
      codeSent: (String verId, int? token) {
        setState(() {
          verificationId = verId;
          otpVisible = true;
        });
        showSnackbar("OTP sent to +91$phone");
      },
      codeAutoRetrievalTimeout: (String verId) {
        verificationId = verId;
      },
    );
  }

  void verifyOtp() async {
    final otp = otpController.text.trim();
    if (otp.length != 6 || verificationId == null) {
      showSnackbar("Enter valid 6-digit OTP");
      return;
    }

    try {
      final credential = PhoneAuthProvider.credential(
        verificationId: verificationId!,
        smsCode: otp,
      );

      await FirebaseAuth.instance.signInWithCredential(credential);
      showSnackbar("Phone login success ✅");

      Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const ActivityConfig()));
    } catch (e) {
      showSnackbar("OTP verification failed ❌");
    }
  }

  void loginWithEmail() async {
    final email = emailController.text.trim();
    final password = passwordController.text.trim();

    if (email.isEmpty || password.length < 6) {
      showSnackbar("Enter valid email & password");
      return;
    }

    try {
      await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      showSnackbar("Email login success ✅");

      Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const ActivityConfig()));
    } catch (e) {
      showSnackbar("Email login failed ❌");
    }
  }

  void showSnackbar(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Electric App Login")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(children: [
          TextField(
            controller: phoneController,
            decoration: const InputDecoration(
              labelText: "Phone Number",
              prefixText: "+91 ",
              border: OutlineInputBorder(),
            ),
            keyboardType: TextInputType.phone,
          ),
          const SizedBox(height: 10),
          if (otpVisible)
            TextField(
              controller: otpController,
              decoration: const InputDecoration(
                labelText: "Enter OTP",
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.number,
            ),
          const SizedBox(height: 10),
          ElevatedButton(
            onPressed: otpVisible ? verifyOtp : sendOtp,
            child: Text(otpVisible ? "Verify OTP" : "Send OTP"),
          ),
          const Divider(height: 40, thickness: 1),
          TextField(
            controller: emailController,
            decoration: const InputDecoration(
              labelText: "Email",
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 10),
          TextField(
            controller: passwordController,
            obscureText: true,
            decoration: const InputDecoration(
              labelText: "Password",
              border: OutlineInputBorder(),
            ),
          ),
          ElevatedButton(
            onPressed: loginWithEmail,
            child: const Text("Login with Email"),
          ),
        ]),
      ),
    );
  }
}
