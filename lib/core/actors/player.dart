import 'dart:async';
import 'package:flame/components.dart';
import 'package:pixel_adventure/core/flame_game/pixel_adventure.dart';

enum CharacterStates{ idle, running }
class Player extends SpriteAnimationGroupComponent with HasGameReference<PixelAdventure>{

  Player({super.position});

  late final SpriteAnimation idleAnimation;

  @override
  FutureOr<void> onLoad() {
    _loadAnimations();
  }

  // load the animations of character
  void _loadAnimations() async{
    idleAnimation = SpriteAnimation.fromFrameData(game.images.fromCache("Main Characters/Mask Dude/Idle (32x32).png"), SpriteAnimationData.sequenced(
      amount: 11,
      stepTime: 0.05,
      textureSize: Vector2.all(32)
    ));

    // list of all animations
    animations = {
      CharacterStates.idle: idleAnimation
    };
    // set the current animations
    current = CharacterStates.idle;
  }
}