import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:animated_text_kit/animated_text_kit.dart';
import 'dart:math';

void main() async {
  WidgetsFlutterBinding.ensureInitialized(); 
  if (kIsWeb) { 
    await Firebase.initializeApp(
      options: const FirebaseOptions(
        apiKey: "AIzaSyAdLWOujNb1_qhbVEvILVWl0guWZ1KzD4w",
        authDomain: "blood-donation-app-2b7f9.firebaseapp.com",
        projectId: "blood-donation-app-2b7f9",
        storageBucket: "blood-donation-app-2b7f9.appspot.com",
        messagingSenderId: "550787322173",
        appId: "1:550787322173:web:6b8269a52a857929567554",
      ),
    );
  } else { 
    await Firebase.initializeApp();
  }

  runApp(const BloodCampApp()); 
}

class BloodCampApp extends StatelessWidget {
  const BloodCampApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Blood Donation Camps', 
      debugShowCheckedModeBanner: false, 
      theme: ThemeData(primarySwatch: Colors.red), 
      home: CampListScreen(), 
    );
  }
}

class CampListScreen extends StatelessWidget {
  final CollectionReference campsRef = FirebaseFirestore.instance.collection('camps'); 

  CampListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row( // Main layout 
        children: [
          // Left sidebar panel
          Container(
            width: 200, //  width sidebar
            color: const Color.fromARGB(255, 255, 166, 175), //bg
            padding: const EdgeInsets.all(15), 
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center, 
              children: [
                const Icon(Icons.bloodtype, size: 50, color: Colors.red),
                const SizedBox(height: 15), // Spacing
                AnimatedTextKit( // Animated text component
                  animatedTexts: [
                    TyperAnimatedText( // First animated text
                      'Donate Blood, Save Lives!',
                      textStyle: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.red, // Red text
                      ),
                    ),
                    TyperAnimatedText( 
                      'Be a Hero Today.',
                      textStyle: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.redAccent, 
                      ),
                    ),
                  ],
                  isRepeatingAnimation: true, // Loop animation
                  repeatForever: true, //loop imti infinite
                ),
              ],
            ),
          ),
          // Main content area
          Expanded(
            child: StreamBuilder<QuerySnapshot>(
              stream: campsRef.orderBy('date').snapshots(), 
              builder: (context, snapshot) {
                if (snapshot.hasError) return Text('Error: ${snapshot.error}');
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator()); 
                }

                final camps = snapshot.data!.docs; 

                return Padding(
                  padding: const EdgeInsets.all(10),
                  child: GridView.builder(
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2, // 2 columns grid
                      mainAxisSpacing: 12, // Vertical spacing between cards
                      crossAxisSpacing: 12, // Horizontal spacing between cards
                      childAspectRatio: 2.0, // Width to height ratio
                    ),
                    itemCount: camps.length,
                    itemBuilder: (context, index) {
                      var camp = camps[index];
                      return CampCard(camp: camp); // Custom camp card widget
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class CampCard extends StatelessWidget {
  final QueryDocumentSnapshot camp; // Camp data
  final List<Color> cardColors = [ 
    const Color(0xFFFFE6E6), 
    const Color(0xFFFDEBD0),
    const Color(0xFFEAF2F8),
    const Color(0xFFE8F8F5), 
    const Color(0xFFFFF9E6), 
    const Color(0xFFF9EBEA), 
    const Color(0xFFF4ECF7), 
  ];

  CampCard({super.key, required this.camp});

  @override
  Widget build(BuildContext context) {
    final random = Random();
    final bgColor = cardColors[random.nextInt(cardColors.length)]; // Random card color

    return Card(
      color: bgColor, // Card bg
      elevation: 3, 
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start, // Left-align content
          mainAxisSize: MainAxisSize.min, 
          children: [
            // Camp name
            Text(
              camp['name'] ?? '', 
              style: const TextStyle(
                fontSize: 16, 
                fontWeight: FontWeight.bold,
                color: Colors.red // text
              ),
              maxLines: 2, // Limit to 2 lines
              overflow: TextOverflow.ellipsis, 
            ),
            const SizedBox(height: 8), 
            
           
            Row(
              children: [
                const Icon(Icons.location_on, color: Colors.red, size: 14), 
                const SizedBox(width: 4),
                Expanded(
                  child: Text(
                    camp['location'] ?? '',
                    style: const TextStyle(fontSize: 12), // text
                  ),
                ),
              ],
            ),
            const SizedBox(height: 6), 
           
            Row(
              children: [
                const Icon(Icons.calendar_today, color: Colors.red, size: 14), 
                const SizedBox(width: 4), 
                Text(
                  '${camp['date']} | ${camp['time']}',
                  style: const TextStyle(fontSize: 12), 
                ),
              ],
            ),
            const SizedBox(height: 8), // Spacing
            
        
            if (camp['description'] != null && camp['description'].toString().trim().isNotEmpty)
              Flexible(
                child: Text(
                  camp['description'],
                  style: const TextStyle(fontSize: 14, color: Colors.black87), 
                  maxLines: 3, 
                  overflow: TextOverflow.ellipsis, 
                ),
              ),
            const SizedBox(height: 8),
            
            // Participant count
            StreamBuilder<QuerySnapshot>(
              stream: camp.reference.collection('participants').snapshots(),
              builder: (context, snapshot) {
                final count = snapshot.data?.docs.length ?? 0;
                return Text(
                  '$count participants',
                  style: const TextStyle(fontSize: 14, color: Colors.grey), 
                );
              },
            ),
            const SizedBox(height: 8),
            
            // Join button
            Align(
              alignment: Alignment.centerRight, // Right-align button
              child: ElevatedButton(
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (context) => JoinCampForm(camp: camp),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.redAccent, // button
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(6), 
                  ),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 4,
                  ),
                  minimumSize: const Size(0, 50), //  height
                ),
                child: const Text(
                  'Join',
                  style: TextStyle(color: Colors.white, fontSize: 14), // text
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class JoinCampForm extends StatefulWidget {
  final QueryDocumentSnapshot camp; 

  const JoinCampForm({super.key, required this.camp});

  @override
  _JoinCampFormState createState() => _JoinCampFormState();
}

class _JoinCampFormState extends State<JoinCampForm> {
  final _formKey = GlobalKey<FormState>(); 
  final _nameController = TextEditingController(); 
  final _contactController = TextEditingController(); 
  final _bloodTypeController = TextEditingController(); 

  @override
  void dispose() {
    _nameController.dispose();
    _contactController.dispose();
    _bloodTypeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Join Camp'), 
      content: Form(
        key: _formKey,
        child: SingleChildScrollView( // Scrollable form
          child: Column(
            mainAxisSize: MainAxisSize.min, 
            children: [
              // Name field
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(labelText: 'Your Name'), // Label
                validator: (value) => value == null || value.isEmpty ? 'Please enter your name' : null,
              ),
              // Contact field
              TextFormField(
                controller: _contactController,
                decoration: const InputDecoration(labelText: 'Contact Number'), 
                validator: (value) => value == null || value.isEmpty ? 'Please enter your contact number' : null,
                keyboardType: TextInputType.phone, 
              ),
             
              TextFormField(
                controller: _bloodTypeController,
                decoration: const InputDecoration(
                  labelText: 'Blood Type (optional)', 
                ),
              ),
            ],
          ),
        ),
      ),
      actions: [
        // Cancel button
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        // Join button
        TextButton(
          onPressed: () async {
            if (_formKey.currentState?.validate() ?? false) {
              try {
                await widget.camp.reference.collection('participants').add({
                  'name': _nameController.text.trim(),
                  'contact': _contactController.text.trim(),
                  'bloodType': _bloodTypeController.text.trim().isEmpty 
                      ? 'Not specified' 
                      : _bloodTypeController.text.trim(),
                  'joinedAt': FieldValue.serverTimestamp(),
                });

                if (!mounted) return;
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Successfully joined the camp!'), 
                  ),
                );
                Navigator.of(context).pop();
              } catch (error) {
                if (!mounted) return;
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Failed to join camp: $error')), 
                );
              }
            }
          },
          child: const Text('Join'),
        ),
      ],
    );
  }
}