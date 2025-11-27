import 'package:flutter/material.dart'; 
import 'package:cloud_firestore/cloud_firestore.dart';  
import 'donors_by_location_screen.dart'; 

class LocationListScreen extends StatelessWidget {
  const LocationListScreen({super.key});  

  @override
  Widget build(BuildContext context) {
    return Scaffold(  
      appBar: AppBar(
        title: const Text('Select Location'),  
        centerTitle: true,  // center 
        backgroundColor: Colors.red[700],  //bg
        foregroundColor: Colors.white,  //  text and icon color  AppBar 
      ),
      body: FutureBuilder<QuerySnapshot>(  
        future: FirebaseFirestore.instance.collection('donors').get(),  
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());  // 
          }
          if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));  
          }
          if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            return const Center(child: Text('No Locations Found'));  
          }

          final allDonors = snapshot.data!.docs;
          final locationsSet = <String>{};
          for (var doc in allDonors) {
            final data = doc.data() as Map<String, dynamic>;
            final location = data['location']?.toString() ?? '';
            if (location.isNotEmpty) {
              locationsSet.add(location);  
            }
          }
          final locations = locationsSet.toList();  

          return ListView.builder(  // scrollable list
            itemCount: locations.length,  
            itemBuilder: (context, index) {
              final location = locations[index];
              return ListTile(
                leading: const Icon(Icons.location_on, color: Colors.red),  // location icon
                title: Text(location),  //text for location
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => DonorsByLocationScreen(location: location),  
                    ),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}
