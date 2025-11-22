import 'package:bookingtest/core/enum/cubit_state/cubit_state.dart';
import 'package:bookingtest/features/classes/presentation/cubit/classes_cubit.dart';
import 'package:bookingtest/features/classes/presentation/cubit/classes_states.dart';
import 'package:bookingtest/features/classes/presentation/screens/class_details_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class BusinessClassesScreen extends StatefulWidget {
  final String businessId;

  const BusinessClassesScreen({super.key, required this.businessId});

  @override
  State<BusinessClassesScreen> createState() => _BusinessClassesScreenState();
}

class _BusinessClassesScreenState extends State<BusinessClassesScreen> {
  @override
  void initState() {
    super.initState();
    context.read<ClassesCubit>().loadClasses(widget.businessId);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Available Classes")),

      body: BlocBuilder<ClassesCubit, ClassesStates>(
        builder: (context, state) {
          if (state.state == CubitState.loading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state.state == CubitState.failure) {
            return Center(child: Text(state.error ?? "Error"));
          }

          if (state.classes.isEmpty) {
            return const Center(child: Text("No Classes Found"));
          }

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: state.classes.length,
            itemBuilder: (context, index) {
              final classItem = state.classes[index];

              return Card(
                child: ListTile(
                  contentPadding: const EdgeInsets.all(16),
                  title: Text(classItem.title),
                  subtitle: Text(classItem.description),
                  trailing: Text("${classItem.price} Credits"),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) =>
                            ClassDetailsScreen(classModel: classItem),
                      ),
                    );
                  },
                ),
              );
            },
          );
        },
      ),
    );
  }
}
