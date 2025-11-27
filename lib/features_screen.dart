import 'package:flutter/material.dart';
import 'donor_screen.dart';
import 'location_screen.dart';
import 'sentiment_review_screen.dart';
import 'wellness_screen.dart';
import 'mood_tracker_screen.dart';
import 'blood_camps.dart';

class FeaturesScreen extends StatelessWidget {
  const FeaturesScreen({super.key});

  final List<Color> cardColors = const [
    Color(0xFFE3F2FD),  
    Color(0xFFFFF3E0),  
    Color.fromARGB(255, 241, 183, 227),  
    Color.fromARGB(255, 242, 194, 250), 
    Color.fromARGB(255, 247, 192, 192),  
    Color.fromARGB(255, 181, 232, 245),  
  ];
  
  get userId => null;  

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // bg
      backgroundColor: const Color.fromARGB(255, 243, 226, 169),
      
      // AppBar 
      appBar: AppBar(
        title: const Text(
          'OUR KEY FEATURES',
          style: TextStyle(
            fontFamily: 'Montserrat',  
            fontWeight: FontWeight.w700, 
            fontSize: 24,  
          ),
        ),
        centerTitle: true,  // Center align 
        backgroundColor: Colors.teal.shade100,  // bg
        elevation: 0,  
      ),
     
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),  
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,  // Left-align column children
          children: [
            const Text(
              'LibStream combines blood donation services with mental wellness tracking to provide a comprehensive health solution.',
              style: TextStyle(fontSize: 16, fontFamily: 'Roboto'),  
            ),
            const SizedBox(height: 24),  
            
            
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,  
              children: [
                //c1
                _buildFeatureCard(
                  color: cardColors[0],  // bg
                  title: 'Available Donors',
                  description: 'Quickly find blood donors available right now when you need them most.',
                  icon: Icons.search, 
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const DonorListScreen(),
                      ),
                    );
                  },
                ),
                const SizedBox(width: 8),  // Horizontal spacing between cards
                
                
                _buildFeatureCard(
                  color: cardColors[1],  // bg
                  title: 'Location-wise Search',
                  description: 'Search your nearest blood availability for yourself or your loved ones.',
                  icon: Icons.bloodtype,  
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const LocationListScreen(),
                      ),
                    );
                  },
                ),
                const SizedBox(width: 8),  // Horizontal spacing
                
                
                _buildFeatureCard(
                  color: cardColors[2], 
                  title: 'Review Sentiment Analysis',
                  description: 'Read about different reviews of peope about Pulse care.',
                  icon: Icons.book,  
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>  SentimentReviewScreen(userId: 'someUserId'),
                      ),
                    );
                  },
                ),
              ],
            ),
            const SizedBox(height: 24),  
            
          
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,  
              children: [
                
                _buildFeatureCard(
                  color: cardColors[3],  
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
                const SizedBox(width: 8),  
                
                _buildFeatureCard(
                  color: cardColors[4],  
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
                const SizedBox(width: 8),  
                
           
                _buildFeatureCard(
                  color: cardColors[5], 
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

  // Reusable card component builder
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
          color: color,  // bg
          elevation: 4,  // Shadow depth
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),  // Rounded corners
          ),
          margin: const EdgeInsets.only(bottom: 16),  // Bottom margin
          child: Padding(
            padding: const EdgeInsets.all(16.0), 
            child: Column(
              children: [
                Icon(icon, size: 40, color: Colors.teal),  
                const SizedBox(height: 12),  // Spacing between icon and title
                Text(
                  title,
                  textAlign: TextAlign.center,  
                  style: const TextStyle(
                    fontSize: 16,  
                    fontWeight: FontWeight.bold,  
                    fontFamily: 'Poppins',  
                  ),
                ),
                const SizedBox(height: 8),  // Spacing between title and description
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