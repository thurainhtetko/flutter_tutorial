import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:tutorial/views/pages/login_page.dart';
import 'package:tutorial/views/pages/onbording_page.dart';

class WelcomePage extends StatelessWidget {
  const WelcomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: SizedBox(
          height: double.infinity,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // HeroWidget(),
              SizedBox(
                child: Lottie.asset('assets/lotties/1.json'),
                height: 300,
              ),
              FittedBox(
                child: Text(
                  'Flutter Map',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 50,
                    letterSpacing: 2,
                  ),
                ),
              ),
              SizedBox(height: 20),
              FilledButton(
                style: FilledButton.styleFrom(
                  minimumSize: Size(double.infinity, 40),
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) {
                        return OnbordingPage(title: 'Register');
                      },
                    ),
                  );
                },
                child: Text("Get Started"),
              ),
              TextButton(
                style: FilledButton.styleFrom(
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
                child: Text("Login"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
