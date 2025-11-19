import 'package:bookingtest/core/enum/cubit_state/cubit_state.dart';
import 'package:bookingtest/features/bussiness/presentation/cubit/business_cubit.dart';
import 'package:bookingtest/features/bussiness/presentation/cubit/business_states.dart';
import 'package:bookingtest/features/bussiness/presentation/screens/google_map_screen.dart';
import 'package:bookingtest/features/classes/presentation/screens/bussiness_calasses_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CustomerHome extends StatelessWidget {
  const CustomerHome({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Businesses") , 
      
       actions: [
        IconButton(
  icon: const Icon(Icons.map , color: Colors.black,),
  onPressed: () {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const GoogleMapBusinessesScreen()),
    );
  },
),

      ],),
      body: BlocBuilder<BusinessCubit, BusinessStates>(
        builder: (context, state) {
          if (state.state == CubitState.loading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state.state == CubitState.failure) {
            return Center(child: Text(state.error ?? "Error"));
          }

          if (state.businesses.isEmpty) {
            return const Center(child: Text("No Businesses Found"));
          }

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: state.businesses.length,
            itemBuilder: (context, index) {
              final business = state.businesses[index];

              return ListTile(
                title: Text(business.name),
                subtitle: Text(business.address),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => BusinessClassesScreen(
                        businessId: business.id,
                      ),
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
