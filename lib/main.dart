import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:projecttwo/core/network/dio_client.dart';
import 'package:projecttwo/core/theme/app_theme.dart';
import 'package:projecttwo/features/gadgets/data/datasources/gadget_remote_datasource.dart';
import 'package:projecttwo/features/gadgets/data/repositories/gadget_repository.dart';
import 'package:projecttwo/features/gadgets/presentation/bloc/gadget_bloc.dart';
import 'package:projecttwo/features/gadgets/presentation/bloc/gadget_event.dart';
import 'package:projecttwo/features/gadgets/presentation/screens/home_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Wire up: Dio → DataSource → Repository → Bloc
    final dio        = DioClient.instance;
    final dataSource = GadgetRemoteDataSource(dio);
    final repository = GadgetRepository(dataSource);

    return BlocProvider(
      create: (_) => GadgetBloc(repository)..add(LoadGadgets()),
      child: MaterialApp(
        title: 'Tech Vault',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.theme,
        home: const HomeScreen(),
      ),
    );
  }
}