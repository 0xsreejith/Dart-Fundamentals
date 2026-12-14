import 'dart:io';

void main() {
  do {
    stdout.write("Enter your name or type exit:  ");
    final input = stdin.readLineSync();
    if (input == "exit") {
      break;
    } else if ((input?.length ?? 0) == 0|| input==null) {
      stdout.writeln("No value entered!");
      continue;
    }

    switch(input.toLowerCase()){
      case 'john':
      case 'jane':
      stdout.writeln('Hello  $input, You have a great name!!');
      break;
      
      default:
      stdout.writeln('Hello  $input');
      break;

    }
  } while (true);
}
