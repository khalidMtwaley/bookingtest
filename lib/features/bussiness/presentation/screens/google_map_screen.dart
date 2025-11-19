import 'package:bookingtest/core/enum/cubit_state/cubit_state.dart';
import 'package:bookingtest/features/bussiness/data/models/bussiness_model.dart';
import 'package:bookingtest/features/bussiness/presentation/cubit/business_cubit.dart';
import 'package:bookingtest/features/bussiness/presentation/cubit/business_states.dart';
import 'package:bookingtest/features/classes/presentation/screens/bussiness_calasses_screen.dart';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:flutter_bloc/flutter_bloc.dart';



class GoogleMapBusinessesScreen extends StatefulWidget {
  const GoogleMapBusinessesScreen({super.key});

  @override
  State<GoogleMapBusinessesScreen> createState() =>
      _GoogleMapBusinessesScreenState();
}

class _GoogleMapBusinessesScreenState
    extends State<GoogleMapBusinessesScreen> {
  GoogleMapController? mapController;
  final Set<Marker> markers = {};

  @override
  void initState() {
    super.initState();
    context.read<BusinessCubit>().loadBusinesses();
  }

  void _addMarkers(List<BusinessModel> businesses) {
    markers.clear();

    for (var b in businesses) {
      markers.add(
        Marker(
          markerId: MarkerId(b.id),
          position: LatLng(b.lat, b.lng),
          infoWindow: InfoWindow(
            title: b.name,
            snippet: b.address,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => BusinessClassesScreen(businessId: b.id),
                ),
              );
            },
          ),
        ),
      );
    }

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Businesses Map")),
      body: BlocConsumer<BusinessCubit, BusinessStates>(
        listener: (context, state) {
          if (state.businesses.isNotEmpty) {
            _addMarkers(state.businesses);
          }
        },
        builder: (context, state) {
          if (state.state == CubitState.loading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state.state == CubitState.failure) {
            return Center(child: Text(state.error ?? "Something went wrong"));
          }

          return GoogleMap(
            onMapCreated: (controller) => mapController = controller,
            initialCameraPosition: CameraPosition(
              target: state.businesses.isNotEmpty
                  ? LatLng(state.businesses[0].lat, state.businesses[0].lng)
                  : const LatLng(30.05, 31.23), 
              zoom: 14,
            ),
            markers: markers,
          );
        },
      ),
    );
  }
}
