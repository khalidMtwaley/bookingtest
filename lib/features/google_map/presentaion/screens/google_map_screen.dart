import 'package:bookingtest/core/enum/cubit_state/cubit_state.dart';
import 'package:bookingtest/features/bussiness/data/models/bussiness_model.dart';
import 'package:bookingtest/features/bussiness/presentation/cubit/business_cubit.dart';
import 'package:bookingtest/features/bussiness/presentation/cubit/business_states.dart';
import 'package:bookingtest/features/classes/presentation/screens/bussiness_calasses_screen.dart';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/services.dart';
import 'dart:typed_data';
import 'dart:ui' as ui;

class GoogleMapBusinessesScreen extends StatefulWidget {
  const GoogleMapBusinessesScreen({super.key});

  @override
  State<GoogleMapBusinessesScreen> createState() =>
      _GoogleMapBusinessesScreenState();
}

class _GoogleMapBusinessesScreenState extends State<GoogleMapBusinessesScreen> {
  GoogleMapController? mapController;
  final Set<Marker> markers = {};
  BitmapDescriptor? customIcon;

  @override
  void initState() {
    super.initState();
    _loadCustomIcon();
    context.read<BusinessCubit>().loadBusinesses();
  }

  Future<void> _loadCustomIcon() async {
    customIcon = await _getBytesFromAsset(
      'assets/images/training center.png',
      width: 150,
    );
    setState(() {});
  }

  Future<BitmapDescriptor> _getBytesFromNetworkImage(
    String url, {
    int width = 100,
  }) async {
    final ByteData data = await NetworkAssetBundle(Uri.parse(url)).load("");
    final Uint8List bytes = data.buffer.asUint8List();

    final ui.Codec codec = await ui.instantiateImageCodec(
      bytes,
      targetWidth: width,
    );
    final ui.FrameInfo fi = await codec.getNextFrame();
    final ByteData? byteData = await fi.image.toByteData(
      format: ui.ImageByteFormat.png,
    );

    return BitmapDescriptor.fromBytes(byteData!.buffer.asUint8List());
  }

  Future<BitmapDescriptor> _getBytesFromAsset(
    String path, {
    int width = 100,
  }) async {
    final ByteData data = await rootBundle.load(path);
    final ui.Codec codec = await ui.instantiateImageCodec(
      data.buffer.asUint8List(),
      targetWidth: width,
    );
    final ui.FrameInfo fi = await codec.getNextFrame();
    final ByteData? byteData = await fi.image.toByteData(
      format: ui.ImageByteFormat.png,
    );

    return BitmapDescriptor.fromBytes(byteData!.buffer.asUint8List());
  }

  void _addMarkers(List<BusinessModel> businesses) {
    markers.clear();

    for (var b in businesses) {
      markers.add(
        Marker(
          markerId: MarkerId(b.id),
          position: LatLng(b.lat, b.lng),
          icon: customIcon ?? BitmapDescriptor.defaultMarker,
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
      appBar: AppBar(
        title: const Text("Businesses Map"),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: BlocConsumer<BusinessCubit, BusinessStates>(
        buildWhen: (previous, current) =>
            previous.businesses != current.businesses,
        listenWhen: (previous, current) =>
            previous.businesses != current.businesses,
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
              zoom: 16,
            ),
            markers: markers,
          );
        },
      ),
    );
  }
}
