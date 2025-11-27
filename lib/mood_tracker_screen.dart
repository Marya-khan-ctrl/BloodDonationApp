import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:intl/intl.dart';
import 'package:table_calendar/table_calendar.dart';

class MoodTrackerScreen extends StatefulWidget {
  @override
  _MoodTrackerScreenState createState() => _MoodTrackerScreenState();
}

class _MoodTrackerScreenState extends State<MoodTrackerScreen> {
  final TextEditingController _noteController = TextEditingController();  
  final String userId = "test_user";  

  List<Map<String, dynamic>> _reports = [];  // Stores mood reports
  bool _isLoading = false;  // Loading reports

  String? _selectedMood;  
  DateTime _focusedDay = DateTime.now(); 
  DateTime? _selectedDay;
 final List<Map<String, String>> moodEmojis = [
   {'emoji': '😴', 'name': 'Sleepy'},
  {'emoji': '😕', 'name': 'Confused'},
  {'emoji': '😟', 'name': 'Worried'},
  {'emoji': '😔', 'name': 'Sad'},
  {'emoji': '😊', 'name': 'Happy'},
  {'emoji': '😁', 'name': 'Excited'},
  {'emoji': '😡', 'name': 'Angry'},
  {'emoji': '😢', 'name': 'Crying'},
  {'emoji': '😇', 'name': 'Innocent'},
  {'emoji': '😱', 'name': 'Scared'},
  {'emoji': '😌', 'name': 'Relieved'},
  {'emoji': '🤔', 'name': 'Thinking'},
  {'emoji': '🤯', 'name': 'Mind Blown'},
  {'emoji': '🙃', 'name': 'Upside Down'},
  {'emoji': '🥳', 'name': 'Celebrating'},
  {'emoji': '🤩', 'name': 'Amazed'},
  {'emoji': '😋', 'name': 'Delicious'},
  {'emoji': '😎', 'name': 'Cool'},
  {'emoji': '🥺', 'name': 'Pleading'},
  {'emoji': '😶', 'name': 'Speechless'},
  {'emoji': '😜', 'name': 'Playful'},
  {'emoji': '😤', 'name': 'Frustrated'},
  {'emoji': '🥴', 'name': 'Dizzy'},
  {'emoji': '😷', 'name': 'Sick'},
  {'emoji': '🤑', 'name': 'Money'},
  {'emoji': '🤐', 'name': 'Mute'},
  {'emoji': '😈', 'name': 'Evil'},
  {'emoji': '😇', 'name': 'Angel'},
  {'emoji': '🌪️', 'name': 'Chaotic'}, 
  {'emoji': '😺', 'name': 'Cat Face'},
  {'emoji': '👻', 'name': 'Ghost'},
  {'emoji': '🤓', 'name': 'Nerd'},
  {'emoji': '😬', 'name': 'Awkward'},
  {'emoji': '😴', 'name': 'Tired'}, 
  {'emoji': '💤', 'name': 'Snoring'},
  {'emoji': '❤️', 'name': 'Love'},
  {'emoji': '⚡', 'name': 'Energetic'},
  {'emoji': '🧠', 'name': 'Focused'},
  ];

  Future<void> saveMood() async {
    final String mood = _selectedMood ?? '';  
    final String note = _noteController.text.trim();  
    final String dateKey = DateFormat('yyyy-MM-dd').format(_selectedDay ?? DateTime.now());  

    if (mood.isEmpty) return;  

    try {
      await FirebaseFirestore.instance
          .collection('users')
          .doc(userId)
          .collection('mood_logs')
          .doc(dateKey)
          .set({
            'mood': mood,
            'note': note,
            'timestamp': Timestamp.fromDate(_selectedDay ?? DateTime.now()),
          });

      _noteController.clear();  
      setState(() {
        _selectedMood = null; 
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Mood saved for $dateKey"),
          backgroundColor: const Color.fromARGB(255, 88, 189, 91),  // snackbar bg
        ),
      );
    } catch (e) {
      print("Error saving mood: $e");
    }
  }

  Future<void> generateReport() async {
    setState(() => _isLoading = true);  

    try {
      QuerySnapshot snapshot = await FirebaseFirestore.instance
          .collection('users')
          .doc(userId)
          .collection('mood_logs')
          .orderBy('timestamp', descending: false)
          .get();

      setState(() {
        _reports = snapshot.docs
            .map((doc) => {
                  'date': doc.id,
                  'mood': doc['mood'],
                  'note': doc['note'],
                })
            .toList();
      });
    } catch (e) {
      print("Error fetching report: $e");
    } finally {
      setState(() => _isLoading = false);  
    }
  }

  @override
  void initState() {
    super.initState();
    _selectedDay = DateTime.now(); 
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 231, 205, 243),  //bg screen
      appBar: AppBar(
        title: Text('Mood Tracker'), 
        centerTitle: true,  //  app bar title
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16),  
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,  // Left-align children
              children: [
                const Text(
                  'Select your mood',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 10),  
                
                Wrap(
                  spacing: 10,  //horiontal space
                  runSpacing: 10,  // Vertical space
                  children: moodEmojis.map((mood) {
                    final isSelected = mood['emoji'] == _selectedMood;
                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          _selectedMood = mood['emoji']; 
                        });
                      },
                      child: Column(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(10),  
                            decoration: BoxDecoration(
                              color: isSelected
                                  ? Colors.green.shade100  //  when selected
                                  : Colors.grey.shade200,  // when not selected
                              borderRadius: BorderRadius.circular(8),  
                              border: isSelected
                                  ? Border.all(color: Colors.green, width: 2)  // border when selected
                                  : Border.all(color: const Color.fromARGB(255, 151, 203, 245)),  //  border
                            ),
                            child: Text(
                              mood['emoji']!,
                              style: const TextStyle(fontSize: 28),  
                            ),
                          ),
                          const SizedBox(height: 5),  // Spacing between emoji and label
                          Text(
                            mood['name']!,
                            style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                    );
                  }).toList(),
                ),
                const SizedBox(height: 20),  

                TextField(
                  controller: _noteController,
                  decoration: InputDecoration(
                    labelText: 'Note (optional)',
                    border: OutlineInputBorder(), 
                  ),
                ),
                const SizedBox(height: 10),

                TableCalendar(
                  firstDay: DateTime.utc(2020, 1, 1),  
                  lastDay: DateTime.utc(2030, 12, 31),  
                  focusedDay: _focusedDay,
                  selectedDayPredicate: (day) => isSameDay(_selectedDay, day),
                  onDaySelected: (selected, focused) {
                    setState(() {
                      _selectedDay = selected;  
                      _focusedDay = focused; 
                    });
                  },
                  onPageChanged: (focused) {
                    _focusedDay = focused;  
                  },
                  calendarStyle: const CalendarStyle(
                    todayDecoration: BoxDecoration(
                      color: Colors.teal,  //  highlight for current day
                      shape: BoxShape.circle,  // Circular highlight
                    ),
                  ),
                ),
                const SizedBox(height: 10),

                Row(
                  children: [
                    Expanded(  
                      child: ElevatedButton(
                        onPressed: saveMood,
                        child: const Text('Track Mood'),
                      ),
                    ),
                    const SizedBox(width: 10),  // Button spacing
                    Expanded(
                      child: ElevatedButton(
                        onPressed: generateReport,
                        child: const Text('Generate Report'),  
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),

                // Reports section
                _isLoading
                    ? const Center(child: CircularProgressIndicator()) 
                    : _reports.isEmpty
                        ? const Center(child: Text("No reports yet."))  
                        : ListView.builder(
                            shrinkWrap: true,  
                            physics: NeverScrollableScrollPhysics(),  
                            itemCount: _reports.length,
                            itemBuilder: (context, index) {
                              final log = _reports[index];
                              return Card(
                                child: ListTile(
                                  title: Text("📅 Date: ${log['date']}"),  
                                  subtitle: Text(
                                    "Mood: ${log['mood']}\nNote: ${log['note']}",  // display
                                  ),
                                ),
                              );
                            },
                          ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}