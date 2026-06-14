import 'package:flutter/material.dart';
import '../services/api_service.dart';
import 'reset_password_screen.dart';

class OtpScreen extends StatefulWidget {

  final String email;

  const OtpScreen({
    super.key,
    required this.email,
  });

  @override
  State<OtpScreen> createState() =>
      _OtpScreenState();
}

class _OtpScreenState
    extends State<OtpScreen> {

  final otpController =
      TextEditingController();

  bool loading = false;

  Future<void> verifyOtp() async {

    setState(() {
      loading = true;
    });

    final res =
        await ApiService.verifyOtp(

      widget.email,

      otpController.text,
    );

    setState(() {
      loading = false;
    });

    if (res["status"] ==
        "success") {

      Navigator.push(

        context,

        MaterialPageRoute(

          builder: (_) =>
              ResetPasswordScreen(

            email:
                widget.email,
          ),
        ),
      );

    } else {

      ScaffoldMessenger.of(
              context)
          .showSnackBar(

        const SnackBar(

          content: Text(
            "Invalid OTP",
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

                Icons.security,

                color:
                    Colors.white,

                size: 90,
              ),

              const SizedBox(
                  height: 20),

              const Text(

                "Verify OTP",

                style: TextStyle(

                  color:
                      Colors.white,

                  fontSize: 28,

                  fontWeight:
                      FontWeight.bold,
                ),
              ),

              const SizedBox(
                  height: 14),

              Text(

                "OTP sent to\n${widget.email}",

                textAlign:
                    TextAlign.center,

                style: const TextStyle(

                  color:
                      Colors.white70,
                ),
              ),

              const SizedBox(
                  height: 30),

              TextField(

                controller:
                    otpController,

                keyboardType:
                    TextInputType
                        .number,

                style:
                    const TextStyle(

                  color:
                      Colors.white,
                ),

                decoration:
                    InputDecoration(

                  hintText:
                      "Enter OTP",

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
                          : verifyOtp,

                  child: loading

                      ? const CircularProgressIndicator(
                          color:
                              Colors.white,
                        )

                      : const Text(
                          "Verify OTP",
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