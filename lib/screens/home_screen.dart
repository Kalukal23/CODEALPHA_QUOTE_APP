import 'dart:math';
import 'package:flutter/material.dart';
import '../data/quotes.dart';
import '../models/quote.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final Random random = Random();
  late Quote currentQuote;

  @override
  void initState() {
    super.initState();
    currentQuote = quotes[random.nextInt(quotes.length)];
  }

  void getNewQuote() {
    setState(() {
      currentQuote = quotes[random.nextInt(quotes.length)];
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Quote Generator"), centerTitle: true),
      body: Center(
        child: Padding(
          padding: EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.format_quote, size: 50, color: Colors.blue),
              SizedBox(height: 20),
              Text(
                '"${currentQuote.text}"',
                style: TextStyle(fontSize: 22, fontStyle: FontStyle.italic),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 15),
              Text(
                "- ${currentQuote.author}",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 40),
              ElevatedButton(onPressed: getNewQuote, child: Text("New Quote")),
            ],
          ),
        ),
      ),
    );
  }
}
