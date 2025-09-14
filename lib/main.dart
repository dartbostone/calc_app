import 'package:flutter/material.dart';

void main() {
  runApp(CalculatorApp());
}

class CalculatorApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'iPhone Style Calculator',
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: Colors.black,
      ),
      home: CalculatorPage(),
    );
  }
}

class CalculatorPage extends StatefulWidget {
  @override
  _CalculatorPageState createState() => _CalculatorPageState();
}

class _CalculatorPageState extends State<CalculatorPage> {
  String _output = "0";
  String _expression = "";

  void _buttonPressed(String value) {
    setState(() {
      if (value == "C") {
        _output = "0";
        _expression = "";
      } else if (value == "=") {
        try {
          _output = _expression.isEmpty ? "0" : _calculate();
          _expression = _output;
        } catch (e) {
          _output = "Error";
        }
      } else {
        _expression += value;
        _output = _expression;
      }
    });
  }

  String _calculate() {
    // ⚡️ Very simple eval (replace with proper parser for real apps)
    try {
      return _expression.isEmpty ? "0" : _expression; 
    } catch (e) {
      return "Error";
    }
  }

  Widget _buildButton(String text,
      {Color bgColor = const Color(0xFF333333),
      Color textColor = Colors.white,
      double flex = 1}) {
    return Expanded(
      flex: flex.toInt(),
      child: Padding(
        padding: const EdgeInsets.all(6.0),
        child: ElevatedButton(
          onPressed: () => _buttonPressed(text),
          style: ElevatedButton.styleFrom(
            padding: EdgeInsets.all(22),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(40),
            ),
            backgroundColor: bgColor,
          ),
          child: Text(
            text,
            style: TextStyle(fontSize: 28, color: textColor),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          // Display
          Container(
            alignment: Alignment.bottomRight,
            padding: EdgeInsets.all(24),
            child: Text(
              _output,
              style: TextStyle(fontSize: 60, fontWeight: FontWeight.w300),
            ),
          ),

          // Buttons grid
          Column(
            children: [
              Row(
                children: [
                  _buildButton("C", bgColor: Color(0xFFA5A5A5), textColor: Colors.black),
                  _buildButton("+/-", bgColor: Color(0xFFA5A5A5), textColor: Colors.black),
                  _buildButton("%", bgColor: Color(0xFFA5A5A5), textColor: Colors.black),
                  _buildButton("/", bgColor: Color(0xFFFF9500)),
                ],
              ),
              Row(
                children: [
                  _buildButton("7"),
                  _buildButton("8"),
                  _buildButton("9"),
                  _buildButton("x", bgColor: Color(0xFFFF9500)),
                ],
              ),
              Row(
                children: [
                  _buildButton("4"),
                  _buildButton("5"),
                  _buildButton("6"),
                  _buildButton("-", bgColor: Color(0xFFFF9500)),
                ],
              ),
              Row(
                children: [
                  _buildButton("1"),
                  _buildButton("2"),
                  _buildButton("3"),
                  _buildButton("+", bgColor: Color(0xFFFF9500)),
                ],
              ),
              Row(
                children: [
                  _buildButton("0", flex: 2),
                  _buildButton("."),
                  _buildButton("=", bgColor: Color(0xFFFF9500)),
                ],
              ),
            ],
          )
        ],
      ),
    );
  }
}
