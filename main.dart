import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:google fonts/google fonts.dart';
import 'provider/schedule_provider.dart';
import 'services/ai_schedule_service.dart';
import 'screen/dashboard_scree.dart';

void main(){
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ScheduleProvider()),
        ChangeNotifierProvider(create: (_) => AiScheduleService()),
      ],

      child: const ScheduleResolverApp(),
    ),
  );
}

class ScheduleResolverApp extends StatelessWidget {
  const ScheduleResolverApp({super.key});

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return MaterialApp(
      title: 'Schedule Resolver',
      theme: ThemeData(
        coolorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        usMaterial3: true,
        textTheme: GoogleFonts.interTextTheme(Theme.of(context).textTheme),
      ),
      home: const DashbboardScreen(),
    );
  }
}