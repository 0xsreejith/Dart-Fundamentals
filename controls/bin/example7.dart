import 'dart:io';

void main() {
  do {
    stdout.write("Enter your age or type exit:  ");
    final input = stdin.readLineSync();
    if (input == "exit") {
      break;
    } else if ((input?.length ?? 0) == 0|| input==null) {
      stdout.writeln("No value entered!");
      continue;
    }
    final age = int.tryParse(input);
    if(age == null){
      stdout.writeln('Invalid age Try again');
      continue;
    }

    switch(age){
      case 10:
      stdout.writeln('You are 10 years old. Greate!!');
      break;
      case 20:
      stdout.writeln('You are 20 years old. Nice!!');
      break;
      case 30:
      stdout.writeln('You are 30 years old. Awesome!!');
      break; 
      default:
      stdout.writeln('You are $age years old');
      break;

    }
  } while (true);
}
