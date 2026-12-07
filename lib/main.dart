import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'core/network/api_client.dart';
import 'data/datasources/fitness_remote_data_source.dart';
import 'data/datasources/fitness_local_data_source.dart';
import 'data/repositories/fitness_repository_impl.dart';
import 'domain/repositories/fitness_repository.dart';
import 'domain/usecases/get_fitness_data_usecase.dart';
import 'presentation/cubit/fitness_cubit.dart';
import 'screens/home_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
    ),
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Core Network Client
    final apiClient = ApiClient();

    // Data Layer: Data Sources & Repository Implementation
    final remoteDataSource = FitnessRemoteDataSourceImpl(apiClient: apiClient);
    final localDataSource = FitnessLocalDataSourceImpl();
    final FitnessRepository repository = FitnessRepositoryImpl(
      remoteDataSource: remoteDataSource,
      localDataSource: localDataSource,
    );

    // Domain Layer: Use Cases
    final getFitnessDataUseCase = GetFitnessDataUseCase(repository);

    return RepositoryProvider<FitnessRepository>.value(
      value: repository,
      child: BlocProvider(
        create: (context) => FitnessCubit(getFitnessDataUseCase)..fetchFitnessData(),
        child: MaterialApp(
          title: 'Laborator nr4 - REST & Clean Architecture',
          debugShowCheckedModeBanner: false,
          theme: ThemeData(
            useMaterial3: true,
            brightness: Brightness.dark,
            scaffoldBackgroundColor: const Color(0xFF101115),
            primaryColor: const Color(0xFF20C766),
            colorScheme: const ColorScheme.dark(
              primary: Color(0xFF20C766),
              secondary: Color(0xFF1E222B),
              surface: Color(0xFF1E222B),
            ),
            fontFamily: 'Roboto',
          ),
          home: const HomeScreen(),
        ),
      ),
    );
  }
}
