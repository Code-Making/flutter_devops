import 'package:flutter_devops/flutter_devops.dart';

Future<void> main(List<String> arguments) async {
  final devops = FlutterDevops();
  await devops.run(arguments);
}
