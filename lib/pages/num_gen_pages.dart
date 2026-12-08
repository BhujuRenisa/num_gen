import 'package:material_ui/material_ui.dart';
import 'package:number_generator/logic/num_gen_logic.dart';

class NumGenPages extends StatefulWidget {
  const NumGenPages({super.key});

  @override
  State<NumGenPages> createState() => _NumGenPagesState();
}

class _NumGenPagesState extends State<NumGenPages> {
   NumGenLogic game = NumGenLogic();
  @override
  void initState(){
    super.initState(); 
    game.GeneratorNumbers(); 
  }
 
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
                GestureDetector(
                  onTap: (){
                    if(!game.gameOver){
                      setState(() {
                        game.checkAnswer(game.number1);
                      });
                    }
                  },
                
                child: Container(
                  width: 120, 
                  height: 120,
                  color: const Color.fromARGB(255, 228, 231, 228),
                  child: Center(
                    child: Text('${game.number1}', style: TextStyle(fontSize: 35),
                    ),
                  ),
                ),
                ),
                GestureDetector(
                  onTap: () {
                    if(!game.gameOver){
                      setState(() {
                        game.checkAnswer(game.number2);
                      });
                    }
                  },
                
                child: Container(
                  width: 120,
                   height:120, 
                   color: const Color.fromARGB(255, 228, 231, 228),
                   child: Center(
                    child:Text('${game.number2}', 
                    style: TextStyle(fontSize: 35), 
                    ),
                   ),
                ),
                ),
              ],
            ),
            SizedBox(height: 30), 
            Text(
              game.gameOver? game.getFinalResult(): game.result.isEmpty
              ? 'select a number above': game.result, 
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
                    Text('${game.correct}', style: TextStyle(
                      fontSize: 30,
                      color: Colors.lightGreen,
                    ),
                    ),
                    Text('Correct'),
                  ],
                ),
                Column(
                  children: [
                    Text('${game.incorrect}', 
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
            ElevatedButton(onPressed: () {
              setState(() {
                game.resetGame();
              });
            },
             child: Text('Reset Game'), 
             ), 
          ],
        ),
        )
      )
      
    );
  
  }
}
