import 'package:bookingtest/core/enum/cubit_state/cubit_state.dart';
import 'package:bookingtest/core/theme/app_colors.dart';
import 'package:bookingtest/core/theme/app_text_style.dart';
import 'package:bookingtest/features/bussiness/presentation/cubit/business_cubit.dart';
import 'package:bookingtest/features/bussiness/presentation/cubit/business_states.dart';
import 'package:bookingtest/features/bussiness/presentation/screens/google_map_screen.dart';
import 'package:bookingtest/features/classes/presentation/screens/bussiness_calasses_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomerHome extends StatelessWidget {
  const CustomerHome({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Businesses"),

        // actions: [
        //   IconButton(
        //     icon: const Icon(Icons.map, color: Colors.white),
        //     onPressed: () {
        //       Navigator.push(
        //         context,
        //         MaterialPageRoute(
        //           builder: (_) => const GoogleMapBusinessesScreen(),
        //         ),
        //       );
        //     },
        //   ),
        // ],
      ),
      body: BlocBuilder<BusinessCubit, BusinessStates>(
        buildWhen: (previous, current) => previous.businesses != current.businesses,
        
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

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              16.verticalSpace,
              InkWell(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const GoogleMapBusinessesScreen(),
                    ),
                  );
                },
                child: Container(
                  decoration: BoxDecoration(
                    color: AppColor.mainAppColor(context).withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  margin: EdgeInsets.symmetric(horizontal: 16.w),

                  padding: EdgeInsets.all(10.w),
                  child: Text(
                    "open map to see businesses locations",
                    style: AppTextStyle.text12MBlack(
                      context,
                    ).copyWith(color: AppColor.mainAppColor(context)),
                  ),
                ),
              ),
              4.verticalSpace,
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: state.businesses.length,
                  itemBuilder: (context, index) {
                    final business = state.businesses[index];

                    return Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(8),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey.withOpacity(0.2),
                            spreadRadius: 2,
                            blurRadius: 5,
                            offset: const Offset(0, 3),
                          ),
                        ],
                      ),
                      child: ListTile(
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
                      ),
                    );
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
