import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:tutorial/views/pages/login_page.dart';

class OnbordingPage extends StatelessWidget {
  const OnbordingPage({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Center(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              children: [
                // SizedBox(height: 20),
                // HeroWidget(title: widget.title),
                Lottie.asset('assets/lotties/2.json'),
                SizedBox(height: 20),

                SizedBox(height: 20),
                FilledButton(
                  style: ElevatedButton.styleFrom(
                    minimumSize: Size(double.infinity, 40),
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) {
                          return LoginPage(title: 'Login');
                        },
                      ),
                    );
                  },
                  child: Text('Next'),
                ),
                SizedBox(height: 50),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
