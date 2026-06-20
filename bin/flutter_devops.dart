// import 'package:flutter_devops/flutter_devops.dart' as flutter_devops;

// void main(List<String> arguments) {
//   print('Hello world: ${flutter_devops.calculate()}!');
// }

import 'dart:io';

import 'package:flutter_devops/flutter_devops.dart';

Future<void> main(List<String> arguments) async {
  exitCode = await FlutterDevops().run(arguments);
}
