import 'package:flame/game.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pixel_adventure/core/flame_game/pixel_adventure.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GameWidget(
        game: PixelAdventure(),
      ),
    );
  }
}