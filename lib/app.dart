import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'presentation/viewmodels/products_view_model.dart';
import 'presentation/viewmodels/users_view_model.dart';
import 'presentation/viewmodels/carts_view_model.dart';
import 'presentation/views/splash/splash_page.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ProductsViewModel()),
        ChangeNotifierProvider(create: (_) => UsersViewModel()),
        ChangeNotifierProvider(create: (_) => CartsViewModel()),
      ],
      child: MaterialApp(
        title: 'FakeStore Manager',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          primaryColor: const Color(0xFFD32F2F),
          scaffoldBackgroundColor: const Color(0xFFFAFAFA),
          appBarTheme: const AppBarTheme(
            backgroundColor: Color(0xFFD32F2F),
            foregroundColor: Colors.white,
            centerTitle: true,
          ),
          colorScheme: ColorScheme.fromSeed(
            seedColor: const Color(0xFFD32F2F),
            primary: const Color(0xFFD32F2F),
            secondary: const Color(0xFFFF9800),
          ),
        ),
        home: const SplashPage(),
      ),
    );
  }
}

