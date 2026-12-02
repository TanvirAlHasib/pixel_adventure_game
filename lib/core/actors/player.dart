import 'dart:async';
import 'package:flame/components.dart';
import 'package:pixel_adventure/core/flame_game/pixel_adventure.dart';

enum CharacterStates{ idle, running }
class Player extends SpriteAnimationGroupComponent with HasGameReference<PixelAdventure>{

  Player({super.position, this.playerName = "Mask Dude",});

  final String playerName;
  late final SpriteAnimation idleAnimation;
  late final SpriteAnimation runningAnimation;

  @override
  Future<void> onLoad() async {

    idleAnimation = await _loadAnimations(animationName: "Idle (32x32)", amount: 11, stepTime: 0.05);
    runningAnimation = await _loadAnimations(animationName: "Run (32x32)", amount: 11, stepTime: 0.05);

    // list of all animations
    animations = {
      CharacterStates.idle: idleAnimation,
      CharacterStates.running: runningAnimation
    };
    // set the current animations
    current = CharacterStates.running;
  }

  // load the animations of character
  Future<SpriteAnimation> _loadAnimations({required String animationName, required int amount, required double stepTime}) async{
    return SpriteAnimation.fromFrameData(game.images.fromCache("Main Characters/$playerName/$animationName.png"), SpriteAnimationData.sequenced(
      amount: amount,
      stepTime: stepTime,
      textureSize: Vector2.all(32)
    ));
  }
}