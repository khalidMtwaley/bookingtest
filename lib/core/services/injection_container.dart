import 'package:bookingtest/core/network/api_consumer.dart';
import 'package:bookingtest/core/network/app_interceptors.dart';
import 'package:bookingtest/core/network/dio_consumer.dart';
import 'package:bookingtest/features/auth/data/repo/auth_repo.dart';
import 'package:bookingtest/features/auth/data/repo/auth_repo_impl.dart';
import 'package:bookingtest/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:bookingtest/features/booking/data/repo/booking_repo.dart';
import 'package:bookingtest/features/booking/data/repo/booking_repo_impl.dart';
import 'package:bookingtest/features/booking/presentation/cubit/booking_cubit.dart';
import 'package:bookingtest/features/bussiness/data/repo/business_repo.dart';
import 'package:bookingtest/features/bussiness/data/repo/business_repo_impl.dart';
import 'package:bookingtest/features/bussiness/presentation/cubit/business_cubit.dart';
import 'package:bookingtest/features/classes/data/repo/classes_repo.dart';
import 'package:bookingtest/features/classes/data/repo/classes_repo_impl.dart';
import 'package:bookingtest/features/classes/presentation/cubit/classes_cubit.dart';
import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:hive/hive.dart';
import 'package:internet_connection_checker_plus/internet_connection_checker_plus.dart';
import 'package:path_provider/path_provider.dart';

import '../network/connection_checker.dart';

part 'injection_container.main.dart';