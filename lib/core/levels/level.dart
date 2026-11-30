import 'dart:async';
import 'package:flame/components.dart';
import 'package:flame_tiled/flame_tiled.dart';

class Level extends World {
  late final TiledComponent tiledComponent;

  @override
  Future<void> onLoad() async {
    tiledComponent = await TiledComponent.load(
      'level_01.tmx',
      Vector2.all(16),
      prefix: 'assets/tiles/',
    );

    await add(tiledComponent);
  }
}
