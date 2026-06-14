import 'package:flutter/material.dart';
import '../services/api_service.dart';

class ResetPasswordScreen
    extends StatefulWidget {

  final String email;

  const ResetPasswordScreen({
    super.key,
    required this.email,
  });

  @override
  State<ResetPasswordScreen>
      createState() =>
          _ResetPasswordScreenState();
}

class _ResetPasswordScreenState
    extends State<ResetPasswordScreen> {

  final passwordController =
      TextEditingController();

  final confirmController =
      TextEditingController();

  bool loading = false;

  Future<void> resetPassword() async {

    if (passwordController.text !=
        confirmController.text) {

      ScaffoldMessenger.of(
              context)
          .showSnackBar(

        const SnackBar(

          content: Text(
            "Passwords do not match",
          ),
        ),
      );

      return;
    }

    setState(() {
      loading = true;
    });

    final res =
        await ApiService
            .resetPassword(

      widget.email,

      passwordController.text,
    );

    setState(() {
      loading = false;
    });

    if (res["status"] ==
        "success") {

      ScaffoldMessenger.of(
              context)
          .showSnackBar(

        const SnackBar(

          content: Text(
            "Password reset successful",
          ),
        ),
      );

      Navigator.popUntil(
        context,
        (route) => route.isFirst,
      );

    } else {

      ScaffoldMessenger.of(
              context)
          .showSnackBar(

        const SnackBar(

          content: Text(
            "Reset failed",
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor:
          const Color(0xFF0a0f1e),

      body: Center(

        child: Padding(

          padding:
              const EdgeInsets.all(
                  24),

          child: Column(

            mainAxisAlignment:
                MainAxisAlignment
                    .center,

            children: [

              const Icon(

                Icons.lock_open,

                color:
                    Colors.white,

                size: 90,
              ),

              const SizedBox(
                  height: 20),

              const Text(

                "Reset Password",

                style: TextStyle(

                  color:
                      Colors.white,

                  fontSize: 28,

                  fontWeight:
                      FontWeight.bold,
                ),
              ),

              const SizedBox(
                  height: 30),

              TextField(

                controller:
                    passwordController,

                obscureText: true,

                style:
                    const TextStyle(

                  color:
                      Colors.white,
                ),

                decoration:
                    InputDecoration(

                  hintText:
                      "New Password",

                  hintStyle:
                      const TextStyle(

                    color:
                        Colors.white54,
                  ),

                  filled: true,

                  fillColor:
                      Colors.white10,

                  border:
                      OutlineInputBorder(

                    borderRadius:
                        BorderRadius.circular(
                            16),
                  ),
                ),
              ),

              const SizedBox(
                  height: 18),

              TextField(

                controller:
                    confirmController,

                obscureText: true,

                style:
                    const TextStyle(

                  color:
                      Colors.white,
                ),

                decoration:
                    InputDecoration(

                  hintText:
                      "Confirm Password",

                  hintStyle:
                      const TextStyle(

                    color:
                        Colors.white54,
                  ),

                  filled: true,

                  fillColor:
                      Colors.white10,

                  border:
                      OutlineInputBorder(

                    borderRadius:
                        BorderRadius.circular(
                            16),
                  ),
                ),
              ),

              const SizedBox(
                  height: 30),

              SizedBox(

                width:
                    double.infinity,

                height: 55,

                child:
                    ElevatedButton(

                  style:
                      ElevatedButton
                          .styleFrom(

                    backgroundColor:
                        const Color(
                            0xFF6c8fff),
                  ),

                  onPressed:
                      loading
                          ? null
                          : resetPassword,

                  child: loading

                      ? const CircularProgressIndicator(
                          color:
                              Colors.white,
                        )

                      : const Text(
                          "Reset Password",
                        ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}