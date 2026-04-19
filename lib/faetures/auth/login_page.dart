import 'package:flutter/material.dart';
import 'package:facein_app/core/theme/colors.dart';
import 'package:facein_app/shared/widgets/custom_button.dart';
import 'package:facein_app/faetures/home/home_page.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool isObscure = true;
  bool _isKeyboardOpen = false;

  final DraggableScrollableController sheetController =
      DraggableScrollableController();

  final ValueNotifier<double> sheetSizeNotifier = ValueNotifier(0.54);

  final FocusNode idFocus = FocusNode();
  final FocusNode passFocus = FocusNode();

  final double baseSize = 0.54;

  @override
  void initState() {
    super.initState();

    sheetController.addListener(() {
      sheetSizeNotifier.value = sheetController.size;
    });
  }

  void _dismissKeyboardAndCollapse() {
    FocusManager.instance.primaryFocus?.unfocus();

    sheetController.animateTo(
      baseSize,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeOutCubic,
    );
  }

  @override
  void dispose() {
    idFocus.dispose();
    passFocus.dispose();
    sheetController.dispose();
    sheetSizeNotifier.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final keyboardHeight = MediaQuery.of(context).viewInsets.bottom;
      final screenHeight = MediaQuery.of(context).size.height;

      bool isOpen = keyboardHeight > 0;

      if (isOpen != _isKeyboardOpen) {
        _isKeyboardOpen = isOpen;

        if (isOpen) {
          double targetSize = baseSize + (keyboardHeight / screenHeight);

          if (targetSize > 0.9) targetSize = 0.95;

          sheetController.animateTo(
            targetSize,
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeOutCubic,
          );
        } else {
          sheetController.animateTo(
            baseSize,
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeOutCubic,
          );
        }
      }
    });

    return Scaffold(
      backgroundColor: CustomColors.primaryBackground,
      resizeToAvoidBottomInset: true,

      body: Stack(
        children: [
          GestureDetector(
            onTap: _dismissKeyboardAndCollapse,
            child: ValueListenableBuilder<double>(
              valueListenable: sheetSizeNotifier,
              builder: (context, size, child) {
                double offset = (size - baseSize) * 80;
                double opacity = (1 - (size - baseSize) * 2).clamp(0, 1);

                return Transform.translate(
                  offset: Offset(0, -offset),
                  child: Opacity(opacity: opacity, child: child),
                );
              },
              child: SafeArea(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(24, 100, 24, 0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Image.asset(
                            'assets/logo-FaceIn.PNG',
                            width: 50,
                            height: 50,
                          ),
                          const SizedBox(width: 10),
                          Text.rich(
                            TextSpan(
                              text: "Face",
                              style: TextStyle(
                                color: CustomColors.whiteText,
                                fontSize: 30,
                                fontWeight: FontWeight.bold,
                              ),
                              children: [
                                TextSpan(
                                  text: "In",
                                  style: TextStyle(color: CustomColors.blue),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 25),
                      Text(
                        "Selamat datang\nkembali!",
                        style: TextStyle(
                          color: CustomColors.whiteText,
                          fontSize: 30,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        "Masuk untuk mencatat kehadiranmu hari ini",
                        style: TextStyle(color: CustomColors.grayText),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),

          ValueListenableBuilder<double>(
            valueListenable: sheetSizeNotifier,
            builder: (context, size, _) {
              double opacity = ((size - baseSize) * 1.5).clamp(0, 0.4);

              return IgnorePointer(
                child: Container(color: Colors.black.withOpacity(opacity)),
              );
            },
          ),

          DraggableScrollableSheet(
            controller: sheetController,
            initialChildSize: baseSize,
            minChildSize: baseSize,
            maxChildSize: 1.0,

            builder: (context, scrollController) {
              return ValueListenableBuilder<double>(
                valueListenable: sheetSizeNotifier,
                builder: (context, size, child) {
                  return Container(
                    decoration: BoxDecoration(
                      color: CustomColors.secondaryBackground,
                      borderRadius: BorderRadius.vertical(
                        top: Radius.circular(size == 1.0 ? 0 : 30),
                      ),
                    ),

                    child: SingleChildScrollView(
                      controller: scrollController,
                      keyboardDismissBehavior:
                          ScrollViewKeyboardDismissBehavior.onDrag,
                      padding: EdgeInsets.fromLTRB(
                        24,
                        24,
                        24,
                        MediaQuery.of(context).viewInsets.bottom + 24,
                      ),

                      child: GestureDetector(
                        behavior: HitTestBehavior.translucent,
                        onTap: _dismissKeyboardAndCollapse,

                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Center(
                              child: Container(
                                width: 40,
                                height: 4,
                                margin: const EdgeInsets.only(bottom: 16),
                                decoration: BoxDecoration(
                                  color: Colors.grey[400],
                                  borderRadius: BorderRadius.circular(20),
                                ),
                              ),
                            ),

                            // FIELD EMPLOYEE ID
                            const Text("ID Karyawan"),
                            const SizedBox(height: 6),
                            TextField(
                              focusNode: idFocus,
                              cursorColor: CustomColors.blue,
                              textInputAction: TextInputAction.next,
                              decoration: _inputDecoration(
                                "Masukkan ID Karyawan",
                              ),
                            ),

                            const SizedBox(height: 18),

                            // FIELD PASSWORD
                            const Text("Password"),
                            const SizedBox(height: 6),
                            TextField(
                              focusNode: passFocus,
                              cursorColor: CustomColors.blue,
                              obscureText: isObscure,
                              decoration: _inputDecoration(
                                "************",
                                suffix: IconButton(
                                  icon: Icon(
                                    size: 18,
                                    color: Colors.grey[500],
                                    isObscure
                                        ? Icons.visibility_off
                                        : Icons.visibility,
                                  ),
                                  onPressed: () {
                                    setState(() {
                                      isObscure = !isObscure;
                                    });
                                  },
                                ),
                              ),
                            ),

                            const SizedBox(height: 10),

                            // FORGOT PASSWORD
                            Align(
                              alignment: Alignment.centerRight,
                              child: Text(
                                "Lupa Password?",
                                style: TextStyle(color: CustomColors.blue),
                              ),
                            ),

                            const SizedBox(height: 24),

                            // BUTTON LOGIN
                            CustomButton(
                              text: "LOGIN",
                              onPressed: () {
                                Navigator.pushAndRemoveUntil(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => const HomeScreen(),
                                  ),
                                  (route) => false,
                                );
                              },
                            ),

                            const SizedBox(height: 60),

                            // CONTACT ADMIN
                            Center(
                              child: Text.rich(
                                TextSpan(
                                  text: "Belum punya akun? ",
                                  children: [
                                    TextSpan(
                                      text: "Hubungi Admin",
                                      style: TextStyle(
                                        color: CustomColors.blue,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              );
            },
          ),
        ],
      ),
    );
  }

  InputDecoration _inputDecoration(String hint, {Widget? suffix}) {
    return InputDecoration(
      hintText: hint,
      filled: true,
      fillColor: Colors.white,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: CustomColors.blue, width: 1),
      ),
      suffixIcon: suffix,
    );
  }
}
