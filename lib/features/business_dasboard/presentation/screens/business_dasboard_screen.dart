import 'package:bookingtest/core/enum/cubit_state/cubit_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../cubit/dashboard_cubit.dart';
import '../cubit/dashboard_states.dart';

class BusinessDashboard extends StatelessWidget {
  const BusinessDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Business Dashboard"),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () {
          
            },
          ),
        ],
      ),
      body: BlocBuilder<DashboardCubit, DashboardStates>(
        builder: (context, state) {
          if (state.state == CubitState.loading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state.state == CubitState.failure) {
            return Center(child: Text(state.error ?? "Error"));
          }

          if (state.bookings.isEmpty) {
            return const Center(child: Text("No bookings found"));
          }

          return ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: state.bookings.length,
            itemBuilder: (context, index) {
              final booking = state.bookings[index];

              return Card(
                child: ListTile(
                  title: Text("Class ID: ${booking.classId}"),
                  subtitle: Text("Date: ${booking.createdAt}"),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.check, color: Colors.green),
                        onPressed: () {
                          context.read<DashboardCubit>()
                              .confirmBooking(booking.id);
                        },
                      ),
                      IconButton(
                        icon: const Icon(Icons.close, color: Colors.red),
                        onPressed: () {
                          context.read<DashboardCubit>()
                              .cancelBooking(booking.id);
                        },
                      ),
                    ],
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
