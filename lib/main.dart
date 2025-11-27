import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'register.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Blood Donor & Mood Tracker',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.red),
      home: const SplashScreen(),
    );
  }
}

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 5),
    )..forward();

    _animation = CurvedAnimation(parent: _controller, curve: Curves.easeIn);

    Future.delayed(const Duration(seconds: 5), () {
      if (!mounted) return;
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const VisionMissionScreen()),
      );
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AnimatedBuilder(
        animation: _animation,
        builder: (context, child) {
          return Opacity(opacity: _animation.value, child: child);
        },
        // Background image for splash screen
        child: Container(
          width: double.infinity,
          height: double.infinity,
          decoration: const BoxDecoration(
            image: DecorationImage(
              image: AssetImage('assets/imgbg.png'),
              fit: BoxFit.cover,
            ),
          ),
        ),
      ),
    );
  }
}

class VisionMissionScreen extends StatefulWidget {
  const VisionMissionScreen({super.key});

  @override
  State<VisionMissionScreen> createState() => _VisionMissionScreenState();
}

class _VisionMissionScreenState extends State<VisionMissionScreen> {
  @override
  void initState() {
    super.initState();

    Future.delayed(const Duration(seconds: 5), () {
      if (!mounted) return;
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const RegisterPage()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue.shade50,
      appBar: AppBar(
        title: const Text(
          'Vision & Mission',
          style: TextStyle(
            fontFamily: 'Montserrat',
            fontWeight: FontWeight.bold,
            fontSize: 24,//vision mission heading font 
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.blue.shade100,
        elevation: 0,
      ),
      body: Center(
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // VISION CARD
              _buildCircleCard(
                title: 'Vision',
                content:
                    'Our vision is to provide universal access to high-quality healthcare services, fostering a community where individuals can easily access blood donation resources and maintain their mental and physical well-being. We aim to create a world where no one is deprived of essential health support.',
                gradientColors: [Colors.teal, Colors.cyan, Colors.blueAccent],
                textColor: Colors.white,
              ),

              const SizedBox(width: 32),

              // MISSION CARD
              _buildCircleCard(
                title: 'Mission',
                content:
                    'Our mission is to empower individuals by offering convenient, reliable blood donation services and mood tracking tools. Through education, wellness articles, and timely blood camp schedules, we strive to promote mental and physical health awareness and help those in need, ensuring a healthier and happier community.',
                gradientColors: [
                  Colors.orange,
                  Colors.deepOrange,
                  Colors.amber,
                ],
                textColor: Colors.white,
              ),
            ],
          ),
        ),
      ),
    );
  }

  // This widget builds each circular card for Vision & Mission
  Widget _buildCircleCard({
    required String title,
    required String content,
    required Color textColor,
    required List<Color> gradientColors,
  }) {
    return Container(
      // Vision & Mission card size and shape
      width: 500, // width of the circular card
      height: 500, // height of the circular card
      decoration: BoxDecoration(
        shape: BoxShape.circle, //card circular
        gradient: LinearGradient( // Bg gradient colors
          colors: gradientColors,
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: const [ // Card shadow effect
          BoxShadow(
            color: Color.fromARGB(255, 121, 228, 247),
            blurRadius: 12,
            spreadRadius: 6,
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(30.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Title of the card (Vision / Mission)
            Text(
              title,
              style: TextStyle(
                color: textColor,
                fontSize: 24, // Title font size
                fontWeight: FontWeight.bold,
                fontFamily: 'Poppins',
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            // Content paragraph inside the card
            Text(
              content,
              style: TextStyle(
                color: textColor,
                fontSize: 18, // Content font size
                fontFamily: 'OpenSans',
              ),
              textAlign: TextAlign.justify,
            ),
          ],
        ),
      ),
    );
  }
}
