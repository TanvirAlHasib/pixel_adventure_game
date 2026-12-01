import 'dart:async';
import 'package:flame/components.dart';
import 'package:flame_tiled/flame_tiled.dart';
import 'package:pixel_adventure/core/actors/player.dart';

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
    //adding player to the map
    final spawnLocation = tiledComponent.tileMap.getLayer<ObjectGroup>("spawnLocation");
    for(final spawnLayer in spawnLocation!.objects){
      switch (spawnLayer.class_) {
        case "Player":
          add(Player(position: Vector2(spawnLayer.x, spawnLayer.y)));
          break;
        default:
      }
    }
  }
}
