import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:tutorial/views/pages/login_page.dart';
import 'package:tutorial/views/widgets/hero_widget.dart';
import 'package:tutorial/views/wigete_tree.dart';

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
              Lottie.asset('assets/lotties/1.json'),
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
                        return LoginPage();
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
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (context) {
                        return WigeteTree();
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
