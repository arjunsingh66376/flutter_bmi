import 'package:flutter/material.dart';
import 'package:flutterapp/screens/splashscreen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'BMI Calculator',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.black,
          foregroundColor: Colors.white,
        ),
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const Splashscreen(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String result = '';
  Color _resultColor = Colors.grey.shade200;
  IconData _resultIcon = Icons.fitness_center_outlined;
  String _resultMood = 'Enter your details';
  final TextEditingController heightftcontroller = TextEditingController();
  final TextEditingController heightinchcontroller = TextEditingController();
  final TextEditingController weightcontroller = TextEditingController();

  @override
  void dispose() {
    heightftcontroller.dispose();
    heightinchcontroller.dispose();
    weightcontroller.dispose();
    super.dispose();
  }

  handlecalculate() {
    String ftText = heightftcontroller.text;
    String inchText = heightinchcontroller.text;
    String weightText = weightcontroller.text;

    if (ftText.isEmpty || inchText.isEmpty || weightText.isEmpty) {
      setState(() {
        result = '';
        _resultColor = Colors.red.shade100;
        _resultIcon = Icons.error_outline;
        _resultMood = 'Please fill all fields';
      });
      return;
    }

    double? feet = double.tryParse(ftText);
    double? inch = double.tryParse(inchText);
    double? weight = double.tryParse(weightText);

    if (feet == null || inch == null || weight == null) {
      setState(() {
        result = '';
        _resultColor = Colors.red.shade100;
        _resultIcon = Icons.warning_amber_rounded;
        _resultMood = 'Invalid numbers. Use digits only.';
      });
      return;
    }

    if (feet < 0 || inch < 0 || weight <= 0) {
      setState(() {
        result = '';
        _resultColor = Colors.red.shade100;
        _resultIcon = Icons.cancel_outlined;
        _resultMood = 'Height cannot be negative. Weight must be positive.';
      });
      return;
    }

    double totalInches = (feet * 12) + inch;

    double heightMeters = totalInches * 0.0254;

    if (heightMeters == 0) {
      setState(() {
        result = '';
        _resultColor = Colors.red.shade100;
        _resultIcon = Icons.zoom_out_map;
        _resultMood = 'Height cannot be zero.';
      });
      return;
    }

    double bmi = weight / (heightMeters * heightMeters);

    late String bmiCategory;
    if (bmi < 18.5) {
      bmiCategory = 'Underweight';
      _resultColor = Colors.lightBlue.shade100;
      _resultIcon = Icons.sentiment_dissatisfied;
      _resultMood = 'You are Underweight!';
    } else if (bmi >= 18.5 && bmi < 25) {
      setState(() {
        bmiCategory = 'Normal Weight';
        _resultColor = Colors.green.shade100;
        _resultIcon = Icons.sentiment_satisfied_alt;
        _resultMood = 'You are a Healthy Weight!';
      });
    } else if (bmi >= 25 && bmi < 30) {
      setState(() {
        bmiCategory = 'Overweight';
        _resultColor = Colors.orange.shade100;
        _resultIcon = Icons.sentiment_neutral;
        _resultMood = 'You are Overweight!';
      });
    } else {
      setState(() {
        bmiCategory = 'Obese';
        _resultColor = Colors.red.shade100;
        _resultIcon = Icons.sentiment_very_dissatisfied;
        _resultMood = 'You are Obese!';
      });
    }

    setState(() {
      result = 'BMI: ${bmi.toStringAsFixed(2)}\nCategory: $bmiCategory';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Advanced BMI Calculator'),
        centerTitle: true,
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Theme.of(
                context,
              ).colorScheme.primary.withAlpha((255 * 0.1).round()),
              Colors.white,
            ],
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextField(
                controller: heightftcontroller,
                keyboardType: TextInputType.numberWithOptions(decimal: true),
                decoration: InputDecoration(
                  labelText: 'Height (Feet)',
                  hintText: 'eg 5',
                  prefixIcon: Icon(Icons.height_outlined),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10.0),
                  ),
                  filled: true,
                  fillColor: Colors.white,
                ),
              ),

              TextField(
                controller: heightinchcontroller,
                keyboardType: TextInputType.numberWithOptions(decimal: true),

                decoration: InputDecoration(
                  labelText: 'Height (Inches)',
                  hintText: 'eg 8',
                  prefixIcon: Icon(Icons.height_outlined),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10.0),
                  ),
                  filled: true,
                  fillColor: Colors.white,
                ),
              ),

              TextField(
                controller: weightcontroller,
                keyboardType: TextInputType.numberWithOptions(decimal: true),
                decoration: InputDecoration(
                  labelText: 'Weight (Kgs)',
                  hintText: 'eg 70.5',
                  prefixIcon: const Icon(Icons.monitor_weight_outlined),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10.0),
                  ),
                  filled: true,
                  fillColor: Colors.white,
                ),
              ),

              ElevatedButton(
                onPressed: () {
                  handlecalculate();
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Theme.of(context).colorScheme.primary,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 18),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10.0),
                  ),
                  elevation: 5,
                ),
                child: Text(
                  'Calculate My BMI',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
              ),
              AnimatedContainer(
                duration: Duration(milliseconds: 500),
                curve: Curves.easeInOut,
                padding: EdgeInsets.all(20.0),
                decoration: BoxDecoration(
                  color: _resultColor,
                  borderRadius: BorderRadius.circular(15.0),
                  boxShadow: [
                    BoxShadow(
                      color: _resultColor.withAlpha((255 * 0.5).round()),
                      spreadRadius: 2,
                      blurRadius: 8,
                      offset: Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(_resultIcon, size: 60, color: Colors.black87),
                    SizedBox(height: 10),
                    Text(
                      _resultMood,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                    SizedBox(height: 15),
                    if (result.contains('BMI:'))
                      Text(
                        'Your BMI: ${result.split('\n')[0].split(': ')[1]}',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 42,
                          fontWeight: FontWeight.w900,
                          color: Colors.black,
                        ),
                      ),
                    SizedBox(height: 10),
                    if (result.contains('Category:'))
                      Text(
                        result.split('\n')[1],
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w600,
                          color: Colors.black54,
                        ),
                      ),
                  ],
                ),
              ),

              SizedBox(height: 1),
            ],
          ),
        ),
      ),
    );
  }
}
