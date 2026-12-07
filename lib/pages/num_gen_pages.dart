import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';

class NumGenPages extends StatefulWidget {
  const new({super.key});

  @override
  State<NumGenPages> createState() => _NumGenPagesState();
}

class _NumGenPagesState extends State<NumGenPages> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF5F6FF), 
      appBar: AppBar(
        title: const Text(
          'Number Generator',
          style: TextStyle(
          fontWeight: FontWeight.bold, 
        ),
        ),
        centerTitle: true,
        backgroundColor: Colors.cyanAccent,
        foregroundColor: Colors.white,
      ), 
      body: SafeArea(child: SingleChildScrollView(
        child: Padding(padding: EdgeInsets.all(20),
        child: Column(
          children: [
            SizedBox(height: 25),
            Text("Choose the greater number!!!", 
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 23,
              fontWeight: FontWeight.bold,
              color: Color(0xFF292D60),
            ),
            ),
            SizedBox(height:10), 
            Text("Tap num you think is bigger...",
            style: TextStyle(
              fontSize: 15, 
              color:Colors.grey,
            ),
            ),

          ],
        ) )
      ))
    );
  }
}