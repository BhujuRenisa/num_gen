import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';
import 'package:number_generator/pages/num_gen_pages.dart';

class MyApp extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: NumGenPages(),
    );
  }
}