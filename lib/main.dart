import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'bloc/location_tracking_bloc.dart';
import 'repositories/readings_repository.dart';
import 'repositories/target_repository.dart';
import 'screens/location_tracking_screen.dart';
import 'services/location_service.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider(create: (_) => LocationService()),
        RepositoryProvider(create: (_) => TargetRepository()),
        RepositoryProvider(create: (_) => ReadingsRepository()),
      ],
      child: BlocProvider(
        create: (context) => LocationTrackingBloc(
          locationService: context.read<LocationService>(),
          targetRepository: context.read<TargetRepository>(),
          readingsRepository: context.read<ReadingsRepository>(),
        ),
        child: MaterialApp(
          title: 'Location Tracker',
          debugShowCheckedModeBanner: false,
          theme: ThemeData(
            colorScheme: ColorScheme.fromSeed(
              seedColor: Colors.blue,
              brightness: Brightness.light,
            ),
            useMaterial3: true,
          ),
          darkTheme: ThemeData(
            colorScheme: ColorScheme.fromSeed(
              seedColor: Colors.blue,
              brightness: Brightness.dark,
            ),
            useMaterial3: true,
          ),
          home: const LocationTrackingScreen(),
        ),
      ),
    );
  }
}
