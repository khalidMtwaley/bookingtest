import 'package:bookingtest/features/booking/presentation/screens/booking_screens.dart';
import 'package:bookingtest/features/classes/data/models/classes_model.dart';
import 'package:flutter/material.dart';


class ClassDetailsScreen extends StatelessWidget {
  final ClassModel classModel;

  const ClassDetailsScreen({super.key, required this.classModel});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(classModel.title)),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // --------- Title ----------
            Text(
              classModel.title,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            // --------- Description ----------
            Text(
              classModel.description,
              style: const TextStyle(fontSize: 16),
            ),

            const SizedBox(height: 20),

            // --------- Capacity & Price ----------
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Capacity: ${classModel.capacity}",
                  style: const TextStyle(fontSize: 16),
                ),
                Text(
                  "Price: ${classModel.price} Credits",
                  style: const TextStyle(fontSize: 16),
                ),
              ],
            ),

            const SizedBox(height: 10),

            // --------- Time ----------
            Text("Start: ${classModel.startTime}"),
            Text("End: ${classModel.endTime}"),

            const Spacer(),

            // --------- Book Now button ----------
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => BookingScreen(classModel: classModel),
                    ),
                  );
                },
                child: const Text(
                  "Book Now",
                  style: TextStyle(fontSize: 18),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
