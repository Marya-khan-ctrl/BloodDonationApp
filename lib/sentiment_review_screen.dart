import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class SentimentReviewScreen extends StatelessWidget {
  final String userId;
  const SentimentReviewScreen({required this.userId, super.key});

  Color _getSentimentColor(String sentiment) {
    switch (sentiment) {
      case 'Positive':
        return Colors.green.shade200;  
      case 'Negative':
        return Colors.red.shade200;    
      case 'Neutral':
        return Colors.grey.shade300;  
      default:
        return Colors.white;        
    }
  }

  // Helper method to get icon based on sentiment
  IconData _getSentimentIcon(String sentiment) {
    switch (sentiment) {
      case 'Positive':
        return Icons.sentiment_satisfied_alt; 
      case 'Negative':
        return Icons.sentiment_dissatisfied;  
      case 'Neutral':
        return Icons.sentiment_neutral;        
      default:
        return Icons.help_outline;           
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.teal.shade50,  //bg
      appBar: AppBar(
        title: const Text('Sentiment Analysis'),  
        backgroundColor: Colors.teal.shade100,  //  app bar
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection('users')
            .doc(userId)
            .collection('mood_logs')
            .orderBy('timestamp', descending: true)
            .snapshots(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());  
          }

          if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            return const Center(child: Text('No reviews found.'));  // Centered text style
          }

          final reviews = snapshot.data!.docs;

          return ListView.builder(
            padding: const EdgeInsets.all(16), 
            itemCount: reviews.length,
            itemBuilder: (context, index) {
              final doc = reviews[index];
              final note = doc['note'] ?? '';
              final sentiment = doc['sentiment'] ?? 'Unknown';
              final mood = doc['mood'] ?? 'Not set';

              return Card(
                color: _getSentimentColor(sentiment),  // Card color based on sentiment
                margin: const EdgeInsets.symmetric(vertical: 8),  
                child: ListTile(
                  leading: Icon(
                    _getSentimentIcon(sentiment),
                    color: Colors.black54, 
                  ),
                  title: Text(
                    note,
                    style: const TextStyle(fontSize: 16),  // note 
                  ),
                  subtitle: Text(
                    'Mood: $mood\nSentiment: $sentiment',
                    style: const TextStyle(fontWeight: FontWeight.bold),  
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}