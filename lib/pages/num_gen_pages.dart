import 'package:material_ui/material_ui.dart';

class NumGenPages extends StatelessWidget {
  const NumGenPages({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Number Generator'),
        centerTitle: true,
        backgroundColor: const Color.fromARGB(255, 103, 171, 171),
        foregroundColor: Colors.white,
      ), 
      body: SingleChildScrollView(
        child: Padding(padding: EdgeInsets.all(20),
        child:Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(height:30), 
            Text('Choose the Greater Number!!', 
            style:TextStyle(
              fontWeight: FontWeight.bold,
            ),
            ), 
            SizedBox(height: 30), 
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Container(
                  width: 120, 
                  height: 120,
                  color: const Color.fromARGB(255, 54, 191, 255),
                  child: Center(
                    child: Text('24', style: TextStyle(fontSize: 35),
                    ),
                  ),
                ),
                Container(
                  width: 120,
                   height:120, 
                   color: Color.fromARGB(255, 54, 191, 255),
                   child: Center(
                    child:Text('76', 
                    style: TextStyle(fontSize: 35), 
                    ),
                   ),
                ),
              ],
            ),
            SizedBox(height: 30), 
            Text('Select a number above', 
            style: TextStyle(fontSize: 18), 
            ), 
            SizedBox(height: 30), 
            Text('Your Results', 
            style: TextStyle(
              fontSize: 22, 
              fontWeight: FontWeight.bold,
            ),
            ),
            SizedBox(height: 20), 
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Column(
                  children: [
                    Text('7', style: TextStyle(
                      fontSize: 30,
                      color: Colors.lightGreen,
                    ),
                    ),
                    Text('Correct'),
                  ],
                ),
                Column(
                  children: [
                    Text('3', 
                    style: TextStyle(
                      fontSize: 30, 
                      color: Colors.red, 
                    ),
                    ),
                    Text('Incorrect'), 
                  ], 
                ), 
              ],
            ),
            SizedBox(height: 30), 
            ElevatedButton(onPressed: () {},
             child: Text('Reset Game'), 
             ), 
          ],
        ),
        )
      )
      
    );
  }
}
