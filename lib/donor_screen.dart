import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'firebase_options.dart';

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
      title: 'Blood Donors App', // App title
      theme: ThemeData(
        fontFamily: 'Roboto',
        primarySwatch: Colors.red, //color 
        scaffoldBackgroundColor: const Color(0xFFF8F9FA), //bg
      ),
      home: const DonorListScreen(), 
      debugShowCheckedModeBanner: false, 
    );
  }
}

class DonorListScreen extends StatefulWidget {
  const DonorListScreen({super.key});

  @override
  State<DonorListScreen> createState() => _DonorListScreenState();
}

class _DonorListScreenState extends State<DonorListScreen> {
  @override
  Widget build(BuildContext context) {
    bool isWideScreen = MediaQuery.of(context).size.width > 800; 

    return Scaffold(
      appBar: AppBar(
        title: const Text('Available Donors'), // App bar title
        centerTitle: true, // Center title
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient( // bg
              colors: [Colors.red, Colors.redAccent],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
      ),
      body: Row( 
        crossAxisAlignment: CrossAxisAlignment.start, // Align children to top
        children: [
          Expanded( // Donor list on left
            flex: 2, // space
            child: StreamBuilder<QuerySnapshot>(
              stream: FirebaseFirestore.instance.collection('donors').snapshots(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator()); 
                }
                if (snapshot.hasError) {
                  return Center(child: Text('Error: ${snapshot.error}'));
                }
                if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
                  return Center( 
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.people_alt,
                          size: 60,
                          color: Colors.grey[400], // icon
                        ),
                        const SizedBox(height: 16), // Spacing
                        Text(
                          'No donors available',
                          style: TextStyle(
                            fontSize: 18,
                            color: Colors.grey[600], //text
                          ),
                        ),
                      ],
                    ),
                  );
                }

                final donors = snapshot.data!.docs
                    .map((doc) => doc.data() as Map<String, dynamic>)
                    .toList();

                return ListView.builder(
                  padding: const EdgeInsets.all(12), // List padding
                  itemCount: donors.length,
                  itemBuilder: (context, index) {
                    final donor = donors[index];
                    return AnimatedDonorCard(donor: donor, delay: index * 100); 
                  },
                );
              },
            ),
          ),
          if (isWideScreen) // Right side - Info cards
            Expanded(
              flex: 1, //  space
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 12),
                child: SingleChildScrollView(
                  child: Column(
                    children: const [
                      AnimatedInfoCard( // c1
                        title: 'Be the Lifeline',
                        description: 'By donating blood, you become a lifeline...',
                        icon: Icons.favorite,
                        delay: 300,
                      ),
                      SizedBox(height: 24), // Spacing between cards
                      AnimatedInfoCard( //c2
                        title: 'Hope flows through your veins',
                        description: 'With each drop of blood...',
                        icon: Icons.visibility,
                        delay: 600,
                      ),
                      SizedBox(height: 24),
                      AnimatedInfoCard( 
                        title: 'A gift of life',
                        description: 'When you receive blood...',
                        icon: Icons.volunteer_activism,
                        delay: 900,
                      ),
                      SizedBox(height: 24),
                      AnimatedInfoCard( 
                        title: 'Grateful for life',
                        description: 'Receiving blood is a reminder...',
                        icon: Icons.bloodtype,
                        delay: 1200,
                      ),
                      SizedBox(height: 24),
                      AnimatedInfoCard( 
                        title: 'How It Works',
                        description: 'Register, get matched...',
                        icon: Icons.sync_alt,
                        delay: 1500,
                      ),
                    ],
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

// Animated Donor Card Widget
class AnimatedDonorCard extends StatefulWidget {
  final Map<String, dynamic> donor;
  final int delay;

  const AnimatedDonorCard({
    super.key,
    required this.donor,
    required this.delay,
  });

  @override
  State<AnimatedDonorCard> createState() => _AnimatedDonorCardState();
}

class _AnimatedDonorCardState extends State<AnimatedDonorCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<Offset> _offsetAnimation;
  late Animation<double> _opacity;
  late Animation<double> _scale;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500), // Animation duration
    );

    _offsetAnimation = Tween<Offset>(
      begin: const Offset(1, 0), // Slide from right
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));

    _opacity = Tween<double>(begin: 0, end: 1).animate(_controller); // Fade in
    _scale = Tween<double>(
      begin: 0.9,
      end: 1,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.elasticOut));

    Future.delayed(Duration(milliseconds: widget.delay), () {
      if (mounted) _controller.forward(); 
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SlideTransition(
      position: _offsetAnimation, 
      child: FadeTransition(
        opacity: _opacity, 
        child: ScaleTransition(
          scale: _scale, 
          child: CompactDonorCard(donor: widget.donor), //card content
        ),
      ),
    );
  }
}

class CompactDonorCard extends StatelessWidget {
  final Map<String, dynamic> donor;

  const CompactDonorCard({super.key, required this.donor});

  @override
  Widget build(BuildContext context) {
    String name = donor['name']?.toString() ?? donor['username']?.toString() ?? 'Unknown';
    String bloodGroup = donor['bloodGroup']?.toString() ?? '?';
    String location = donor['location']?.toString() ?? donor['area']?.toString() ?? 'Unknown location';
    String firstLetter = name.isNotEmpty ? name[0].toUpperCase() : '?';

    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 4, // Shadow depth
      shadowColor: Colors.red[100], //shadow
      child: InkWell(
        borderRadius: BorderRadius.circular(12), 
        onTap: () {},
        child: Padding(
          padding: const EdgeInsets.all(14), 
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  CircleAvatar( // Profile initial
                    backgroundColor: Colors.red[700], 
                    radius: 22, // Size
                    child: Text(
                      firstLetter,
                      style: const TextStyle(
                        color: Colors.white, // text
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12), 
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          name,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 17,
                          ),
                        ),
                        const SizedBox(height: 4), 
                        Row(
                          children: [
                            Icon(
                              Icons.location_on,
                              size: 14, // Small icon
                              color: Colors.grey[600], 
                            ),
                            const SizedBox(width: 4),
                            Text(
                              location,
                              style: TextStyle(
                                fontSize: 13, //
                                color: Colors.grey[700], // bg
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  GestureDetector( 
                    onTap: () {
                      showDialog( 
                        context: context,
                        builder: (_) => AlertDialog(
                          title: const Text('Contact Donor'),
                          content: Text(
                            donor['phone']?.toString() ?? 'Phone number not available',
                            style: const TextStyle(fontSize: 16),
                          ),
                          actions: [
                            TextButton(
                              onPressed: () => Navigator.pop(context),
                              child: const Text('Close'),
                            ),
                          ],
                        ),
                      );
                    },
                    child: const Icon(Icons.phone, size: 24, color: Colors.red),
                  ),
                ],
              ),
              const SizedBox(height: 12), 
              Row( // Bottom row with blood group and last donation
                children: [
                  Container( // Blood group badge
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.red[100], // bg
                      borderRadius: BorderRadius.circular(4), 
                    ),
                    child: Text(
                      bloodGroup,
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: Colors.red, //  text
                      ),
                    ),
                  ),
                  const SizedBox(width: 12), // Spacing
                  Icon(Icons.calendar_today, size: 14, color: Colors.grey[600]), 
                  const SizedBox(width: 4),
                  Text(
                    'Last donation: ${donor['lastDonation'] ?? '?'}',
                    style: TextStyle(fontSize: 12, color: Colors.grey[700]), //  text
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// Animated Info Card for sidebar
class AnimatedInfoCard extends StatefulWidget {
  final String title;
  final String description;
  final IconData icon;
  final int delay;

  const AnimatedInfoCard({
    super.key,
    required this.title,
    required this.description,
    required this.icon,
    required this.delay,
  });

  @override
  State<AnimatedInfoCard> createState() => _AnimatedInfoCardState();
}

class _AnimatedInfoCardState extends State<AnimatedInfoCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<Offset> _slide;
  late Animation<double> _fade;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700), 
    );

    _slide = Tween<Offset>(
      begin: const Offset(0, 0.2), // Slide up from bottom
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));

    _fade = Tween<double>(begin: 0, end: 1).animate(_controller); // Fade in

    Future.delayed(Duration(milliseconds: widget.delay), () {
      if (mounted) _controller.forward(); 
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SlideTransition(
      position: _slide, // Slide animation
      child: FadeTransition(
        opacity: _fade, // Fade animation
        child: Card(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          elevation: 3, 
          child: Padding(
            padding: const EdgeInsets.all(16), 
            child: Column(
              children: [
                Icon(widget.icon, size: 36, color: Colors.red), //icon
                const SizedBox(height: 12), // Spacing
                Text(
                  widget.title,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87, //  text
                  ),
                ),
                const SizedBox(height: 8), 
                Text(
                  widget.description,
                  textAlign: TextAlign.center, // Centered text
                  style: const TextStyle(fontSize: 14, color: Colors.black54), // text
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}