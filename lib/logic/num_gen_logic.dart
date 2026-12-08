import 'dart:math';

class NumGenLogic {
  int number1 = 0; 
  int number2 = 0; 

  int correct = 0; 
  int incorrect = 0; 
  int round = 0; 

  String result = ''; 
  bool gameOver = false; 

  Random random = Random(); 

  void GeneratorNumbers(){
    number1 = random.nextInt(100) +1;   // random number generate
    number2 = random.nextInt(100) +1; 
    
    while (number1 == number2){
      number2 = random.nextInt(100) + 1; 
    }
  }  


void checkAnswer(int selectedNumber) {
  if (selectedNumber == number1 && number1 > number2) {
    correct++;
    result = 'Correct!';
  } else if (selectedNumber == number2 && number2 > number1) {
    correct++;
    result = 'Correct!';
  } else {
    incorrect++;
    result = 'Incorrect!';
  }

  round++;

  if (round == 10) {
    gameOver = true;
  } else {
    GeneratorNumbers();
  }
}

  //Rest button 
  void resetGame(){
    correct = 0; 
    incorrect = 0; 
    round = 0; 

    result = ''; 
    gameOver = false; 

    GeneratorNumbers(); 
  }

  // message 
  String getFinalResult() {
  if (correct > incorrect) {
    return 'You Won!';
  } else if (incorrect > correct) {
    return 'You Lost!';
  } else {
    return "It's a Tie!";
  }
}
}