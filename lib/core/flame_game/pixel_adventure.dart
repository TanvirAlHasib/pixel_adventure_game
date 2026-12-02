import 'dart:async';
import 'dart:ui';
import 'package:flame/camera.dart';
import 'package:flame/events.dart';
import 'package:flame/game.dart';
import 'package:flame/particles.dart';
import 'package:pixel_adventure/core/levels/level.dart';

class PixelAdventure extends FlameGame with HasKeyboardHandlerComponents{
  final Level level = Level();
  late final CameraComponent cam;

  @override
  Color backgroundColor() => Color(0XFF211F30);

  @override
  Future<void> onLoad() async {
    // load all the images
    await images.loadAllImages();

    cam = CameraComponent.withFixedResolution(world: level, width: 640, height: 470);
    cam.viewfinder.anchor = Anchor.topLeft;
    await addAll([level, cam]);
  }
}