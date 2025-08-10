import 'package:flutter/material.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 20, 179, 203),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(
                context); // Navigate back to the previous screen (HomePage)
          },
        ),
      ),
      body: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Color.fromARGB(255, 20, 179, 203),
                Color.fromARGB(255, 12, 99, 112),
              ],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
          child: Column(
            children: <Widget>[
              Container(
                color: Colors.blue,
                margin: const EdgeInsets.only(top: 150, bottom: 20),
                child: const Center(),
              ),
              Expanded(
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: Colors.white.withOpacity(0.2),
                  ),
                  //color: Colors.green,
                  width: 300,
                  height: 300,
                  margin: const EdgeInsets.only(bottom: 270),
                  child: const Center(
                    child: Text(
                      'This weather application was created during the course 1DV535, Flutter App Development, at Linnaeus University, utilizing Flutter framework and the Dart programming language. It incorporates data from the OpenWeatherMap API to provide weather information.\n\n Developer: Alicia Lundberg',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 17,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
              ),
            ],
          )),
    );
  }
}
