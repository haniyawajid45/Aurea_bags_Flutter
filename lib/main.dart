import 'package:flutter/material.dart';
import 'package:lace_up_bags/providers/bag_provider.dart';
import 'package:lace_up_bags/screens/home_screen.dart';
import 'package:lace_up_bags/screens/splash_screen.dart';
import 'package:provider/provider.dart';
import 'screens/details_screen.dart';
import 'providers/cart_provider.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (ctx) => BagProvider()),
        ChangeNotifierProvider(create: (ctx) => CartProvider()),
      ],
      child: MaterialApp(
        title: 'Aurea - Bags',
        theme: ThemeData(
          primarySwatch: Colors.orange,
          fontFamily: 'Roboto',
          appBarTheme: AppBarTheme(
            backgroundColor: Colors.white,
            foregroundColor: Colors.black,
            elevation: 0,
          ),
        ),
        debugShowCheckedModeBanner: false,
        initialRoute: '/',
        routes: {
          '/': (ctx) => SplashScreen(),
          '/home': (ctx) => HomeScreen(),
          '/details': (ctx) => DetailsScreen(),
        },
      ),
    );
  }
}
