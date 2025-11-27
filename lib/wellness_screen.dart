import 'package:flutter/material.dart';

void main() {
  runApp(const WellnessApp());
}

class WellnessApp extends StatelessWidget {
  const WellnessApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Wellness Guide', 
      debugShowCheckedModeBanner: false, 
      theme: ThemeData(
        primarySwatch: Colors.teal,  //  theme
        scaffoldBackgroundColor: Colors.grey[100],  // Lbg
      ),
      home: const WellnessArticlesScreen(),  
    );
  }
}

class WellnessArticlesScreen extends StatefulWidget {
  const WellnessArticlesScreen({super.key});

  @override
  State<WellnessArticlesScreen> createState() => _WellnessArticlesScreenState();
}

class _WellnessArticlesScreenState extends State<WellnessArticlesScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mental Wellness Guide'),  // App bar
        centerTitle: true,  // Center title
      ),
      body: SingleChildScrollView(  
        padding: const EdgeInsets.all(16), 
        child: Column(  // Vertical layout
          children: [
            _buildHeaderSection(),  // Top image and title section
            const SizedBox(height: 20),  
            _buildGifSection(  // First wellness tip card
              title: '🧘‍♀️ Meditation & Clarity',
              description: 'Practicing mindfulness can reduce anxiety...',
              extendedDescription: 'Meditation is a practice that helps...',
              gifUrl: 'https://media.giphy.com/media/39QWHcIa5L9q37sorp/giphy.gif',
            ),
            const SizedBox(height: 20),
            _buildGifSection(  
              title: '💧 Stay Hydrated',
              description: 'Dehydration affects mood and cognitive function...',
              extendedDescription: 'Water is essential for many bodily functions...',
              gifUrl: 'https://cdn-icons-gif.flaticon.com/11688/11688510.gif',
              reverse: true,  
            ),
            const SizedBox(height: 20),
            _buildGifSection(  
              title: '😴 Quality Sleep',
              description: 'Proper sleep boosts emotional regulation...',
              extendedDescription: 'Sleep is a vital process that helps...',
              gifUrl: 'https://cdn-icons-gif.flaticon.com/11688/11688519.gif',
            ),
            const SizedBox(height: 20),
            _buildArticlesSection(),  // Key findings cards section
            const SizedBox(height: 40),
            const Align(  // Left-aligned ref heading
              alignment: Alignment.centerLeft,
              child: Text(
                'References:',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 8),
            const Align(  // Left-aligned ref text
              alignment: Alignment.centerLeft,
              child: Text(
                '• WHO: Mental Health Gap Action Programme (mhGAP)\n'
                '• National Institute of Mental Health (NIMH)\n'
                '• Harvard Health Publishing – Food and Mood\n'
                '• American Psychological Association – Emotional Health',
                style: TextStyle(fontSize: 14),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  // header section 
  Widget _buildHeaderSection() {
    return Column(
      children: [
        ClipRRect(  
          borderRadius: BorderRadius.circular(12),  
          child: Image.network(
            'https://images.unsplash.com/photo-1498837167922-ddd27525d352?ixlib=rb-1.2.1&auto=format&fit=crop&w=1350&q=80',
            height: 180,
            width: double.infinity,  
            fit: BoxFit.cover,  
          ),
        ),
        const SizedBox(height: 16),
        Text(
          'The Mind-Gut Connection',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Colors.teal[800],  
          ),
        ),
        const SizedBox(height: 8),
        const Text(
          'How your diet directly affects your mental wellbeing',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 16),
        ),
      ],
    );
  }

  // wellness tip card
  Widget _buildGifSection({
    required String title,
    required String description,
    required String gifUrl,
    required String extendedDescription,
    bool reverse = false,  //layout direction
  }) {
    return Container(
      padding: const EdgeInsets.all(16), 
      decoration: BoxDecoration(
        color: Colors.white,  // bg
        borderRadius: BorderRadius.circular(12),  
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withAlpha(51),  // grey shadow
            spreadRadius: 2,
            blurRadius: 5,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: reverse  // layout direction
                ? [
                      Image.network(gifUrl, height: 120, width: 120),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              title,
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(description),
                          ],
                        ),
                      ),
                    ]
                : [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              title,
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(description),
                          ],
                        ),
                      ),
                      const SizedBox(width: 16),
                      Image.network(gifUrl, height: 120, width: 120),
                    ],
          ),
          const SizedBox(height: 12),
          Text(extendedDescription, style: const TextStyle(fontSize: 14)),
        ],
      ),
    );
  }

  // key findings section
  Widget _buildArticlesSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Key Findings:',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        _buildFactCard('🥑', 'Healthy fats improve brain function'),
        _buildFactCard('🫐', 'Antioxidants reduce oxidative stress'),
        _buildFactCard('🍣', 'Omega-3s decrease inflammation'),
      ],
    );
  }

  // l fact card
  Widget _buildFactCard(String emoji, String text) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8), 
      child: Padding(
        padding: const EdgeInsets.all(12),  
        child: Row(
          children: [
            Text(emoji, style: const TextStyle(fontSize: 24)),  
            const SizedBox(width: 16),  
            Expanded(child: Text(text, style: const TextStyle(fontSize: 16))),
          ],
        ),
      ),
    );
  }
}