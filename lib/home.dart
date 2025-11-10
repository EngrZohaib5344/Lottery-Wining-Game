import 'dart:math';
import 'package:flutter/material.dart';

var randomNumber = 0;

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.deepPurple,
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'Lotter Winnig Number is 7!',
              style: TextStyle(color: Colors.white, fontSize: 20.5),
            ),
            const SizedBox(height: 15.5),
            Container(
              color: Colors.blueGrey,
              width: 250,
              height: 200,
              child: randomNumber == 7
                  ? Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.done_outlined,
                          color: Colors.greenAccent,
                          size: 35,
                        ),
                        const SizedBox(height: 10.5),
                        Text(
                          'Wow! You have won lottery!',
                          textAlign: TextAlign.center,
                          style: TextStyle(color: Colors.white),
                        ),
                      ],
                    )
                  : Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.warning_amber_sharp,
                          color: Colors.redAccent,
                        ),
                        const SizedBox(height: 10.5),
                        Text(
                          'Better Luck! Try next Time Your Number is $randomNumber',
                          textAlign: TextAlign.center,
                          style: TextStyle(color: Colors.white),
                        ),
                      ],
                    ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.white,
        onPressed: () {
          setState(() {
            randomNumber = Random().nextInt(10);
          });
        },
        child: Icon(Icons.refresh, color: Colors.black),
      ),
    );
  }
}
