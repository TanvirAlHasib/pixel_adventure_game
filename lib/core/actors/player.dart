import 'dart:async';
import 'package:flame/components.dart';
import 'package:flutter/src/services/hardware_keyboard.dart';
import 'package:pixel_adventure/core/flame_game/pixel_adventure.dart';

enum CharacterStates{ idle, running }
enum PlayerDirection{idle, right, left}
class Player extends SpriteAnimationGroupComponent with HasGameReference<PixelAdventure>, KeyboardHandler{

  Player({super.position, this.playerName = "Virtual Guy",});

  PlayerDirection _playerDirection = PlayerDirection.idle;
  final String playerName;
  late final SpriteAnimation idleAnimation;
  late final SpriteAnimation runningAnimation;
  final double speed = 60;
  bool isRightFaced = true;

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

  // control movement by keyboard
  @override
  bool onKeyEvent(KeyEvent event, Set<LogicalKeyboardKey> keysPressed) {
    if(keysPressed.contains(LogicalKeyboardKey.arrowLeft) && keysPressed.contains(LogicalKeyboardKey.arrowRight)){
      _playerDirection = PlayerDirection.idle;
    } else if(keysPressed.contains(LogicalKeyboardKey.arrowLeft)){
      _playerDirection = PlayerDirection.left;
    } else if (keysPressed.contains(LogicalKeyboardKey.arrowRight)){
      _playerDirection = PlayerDirection.right;
    } else {
      _playerDirection = PlayerDirection.idle;
    }
    return super.onKeyEvent(event, keysPressed);
  }

  // updating the game in  every frames
  @override
  void update(double dt) {
    _updatePlayer(dt);
    super.update(dt);
  }

  // load the animations of character
  Future<SpriteAnimation> _loadAnimations({required String animationName, required int amount, required double stepTime}) async{
    return SpriteAnimation.fromFrameData(game.images.fromCache("Main Characters/$playerName/$animationName.png"), SpriteAnimationData.sequenced(
      amount: amount,
      stepTime: stepTime,
      textureSize: Vector2.all(32)
    ));
  }

  // update player movement
  void _updatePlayer(double dt) {
    double disX = 0;
    switch (_playerDirection) {
      case PlayerDirection.left:
        if(isRightFaced){
          flipHorizontallyAroundCenter();
          isRightFaced = false;
        }
        current = CharacterStates.running;
        disX -= (speed) * dt;
        break;
      case PlayerDirection.right:
        if(!isRightFaced){
          flipHorizontallyAroundCenter();
          isRightFaced = true;
        }
        current = CharacterStates.running;
        disX += (speed) * dt;
        break;
      default:
        current = CharacterStates.idle;
        break;
    }

    position += Vector2(disX, 0);
  }
}