import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:projecttwo/core/network/dio_client.dart';
import 'package:projecttwo/core/theme/app_theme.dart';
import 'package:projecttwo/features/products/data/datasources/product_remote_datasource.dart';
import 'package:projecttwo/features/products/data/repositories/product_repository.dart';
import 'package:projecttwo/features/products/presentation/bloc/product_bloc.dart';
import 'package:projecttwo/features/products/presentation/bloc/product_event.dart';
import 'package:projecttwo/features/products/presentation/screens/home_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Wire up: Dio → DataSource → Repository → Bloc
    final dio        = DioClient.instance;
    final dataSource = ProductRemoteDataSource(dio);
    final repository = ProductRepository(dataSource);

    return BlocProvider(
      create: (_) => ProductBloc(repository)..add(LoadProducts()),
      child: MaterialApp(
        title: 'Shop',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.theme,
        home: const HomeScreen(),
      ),
    );
  }
}