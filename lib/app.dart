
import 'package:material_ui/material_ui.dart';
import 'package:number_generator_app/screens/number_generator_screens.dart';

class MyApp extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: NumberGeneratorGame (),
      title: 'Flutter Widgets',
    );
  }
}
