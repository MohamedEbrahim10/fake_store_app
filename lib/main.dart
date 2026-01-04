import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'core/di.dart';
import 'core/network/dio_helper.dart';
import 'features/products/logic/products_cubit.dart';
import 'features/products/ui/products_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // ---- Initialize Dio ----
  DioHelper.init();

  // ---- Setup DI ----
  await setupDI();

  // ---- Run App ----
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(

      create: (context) => sl<ProductsCubit>()..getProducts(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'fake_store_app',
        theme: ThemeData(
          primarySwatch: Colors.blue,
        ),
        home: const ProductsScreen(),
      ),
    );
  }
}
