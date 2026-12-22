 import 'package:material_ui/material_ui.dart';

import 'pages/dashboard_page.dart';

const appColor = Colors.blue;

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Classwork 3',

      theme: ThemeData(colorSchemeSeed: appColor, useMaterial3: true),

      home: const DashboardPage(),
    );
  }
}
