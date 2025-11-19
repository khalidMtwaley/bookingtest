import 'package:bookingtest/core/cache/hive/hive_methods.dart';
import 'package:bookingtest/core/enum/cubit_state/cubit_state.dart';
import 'package:bookingtest/features/classes/data/models/classes_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../cubit/booking_cubit.dart';
import '../cubit/booking_states.dart';

class BookingScreen extends StatelessWidget {
  final ClassModel classModel;

  const BookingScreen({super.key, required this.classModel});

  @override
  Widget build(BuildContext context) {
    final String userId = HiveMethods.getUserId();
    final int userCredits = HiveMethods.getCredits();

    return Scaffold(
      appBar: AppBar(title: const Text("Confirm Booking")),
      body: BlocConsumer<BookingCubit, BookingStates>(
        listener: (context, state) {
          if (state.state == CubitState.success) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.message ?? "Booking Successful")),
            );
            Navigator.pop(context); // ترجع
          }

          if (state.state == CubitState.failure) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.error ?? "Error")),
            );
          }
        },
        builder: (context, state) {
          return Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  classModel.title,
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 10),
                Text("Price: ${classModel.price} Credits"),
                const SizedBox(height: 10),
                Text("Current credits: $userCredits"),
                const Spacer(),
                if (state.state == CubitState.loading)
                  const Center(child: CircularProgressIndicator())
                else
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      onPressed: () {
                        context.read<BookingCubit>().book(
                              userId: userId,
                              userCredits: userCredits,
                              classModel: classModel,
                            );
                      },
                      child: const Text(
                        "Confirm Booking",
                        style: TextStyle(fontSize: 18),
                      ),
                    ),
                  ),
              ],
            ),
          );
        },
      ),
    );
  }
}
