import 'package:flutter/material.dart';
import 'mood_tracker_screen.dart';
import 'blood_camps.dart';
import 'wellness_screen.dart';

class FeatureCardsScreen extends StatelessWidget {
  const FeatureCardsScreen({super.key});

  final List<Color> cardColors = const [
    Color(0xFFE3F2FD), 
    Color(0xFFFFF3E0),  
    Color.fromARGB(255, 241, 183, 227),  
    Color.fromARGB(255, 242, 194, 250),  
    Color.fromARGB(255, 247, 192, 192),  
    Color.fromARGB(255, 181, 232, 245),  
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // bg of  entire screen 
      backgroundColor: const Color.fromARGB(255, 225, 208, 153),
      
      // AppBar styling
      appBar: AppBar(
        title: const Text(
          'OUR KEY FEATURES',
          style: TextStyle(
            fontFamily: 'Montserrat',  
            fontWeight: FontWeight.w700,  
            fontSize: 24,  
          ),
        ),
        centerTitle: true,  // Centering the title
        backgroundColor: Colors.teal.shade100,  //title bg 
        elevation: 0,  // Removing shadow
      ),
      
      // Main content area
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),  
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,  
          children: [
            // Description text styling
            const Text(
              'LibStream combines blood donation services with mental wellness tracking to provide a comprehensive health solution.',
              style: TextStyle(fontSize: 16, fontFamily: 'Roboto'),  
            ),
            const SizedBox(height: 24),  
            
            // Row containing feature cards
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,  //  cards to top
              children: [
                // card1
                _buildFeatureCard(
                  color: cardColors[0],  // color
                  title: 'Mood Tracking',
                  description: 'Monitor your emotional well-being with daily mood logging and visualization.',
                  icon: Icons.sentiment_very_satisfied,  
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => MoodTrackerScreen(),
                      ),
                    );
                  },
                ),
                const SizedBox(width: 8),  // Adding horizontal space between cards
                
                // c2
                _buildFeatureCard(
                  color: cardColors[1],  //color
                  title: 'Camps Schedules',
                  description: 'Find the camps about blood donation and mood psychological camps to save yourself.',
                  icon: Icons.self_improvement, 
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const BloodCampApp(),
                      ),
                    );
                  },
                ),
                const SizedBox(width: 8),  // Adding horizontal space between cards
                
                // c3
                _buildFeatureCard(
                  color: cardColors[2],  
                  title: 'Wellness Articles',
                  description: 'Read expert articles on maintaining both physical and mental wellness.',
                  icon: Icons.article,  
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => WellnessArticlesScreen(),
                      ),
                    );
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // Helper function to build feature cards without again styling
  Widget _buildFeatureCard({
    required Color color,
    required String title,
    required String description,
    required IconData icon,
    void Function()? onTap,
  }) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,  
        child: Card(
          color: color,  // Card background color
          elevation: 4,  // Adding shadow
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),  // Rounded corners
          ),
          margin: const EdgeInsets.only(bottom: 16),  // Bottom margin
          child: Padding(
            padding: const EdgeInsets.all(16.0),  //  padding
            child: Column(
              children: [
                Icon(icon, size: 40, color: Colors.teal),  // Large teal icon
                const SizedBox(height: 12),  // Space between icon and title
                Text(
                  title,
                  textAlign: TextAlign.center,  // Centered text
                  style: const TextStyle(
                    fontSize: 16,  // Medium font size
                    fontWeight: FontWeight.bold,  
                    fontFamily: 'Poppins', 
                  ),
                ),
                const SizedBox(height: 8),  // Space between title and description
                Text(
                  description,
                  textAlign: TextAlign.center,  
                  style: const TextStyle(fontSize: 14, fontFamily: 'OpenSans'),  
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}