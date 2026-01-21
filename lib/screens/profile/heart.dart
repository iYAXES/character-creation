import 'package:character_creation/models/character.dart';
import 'package:character_creation/theme/theme.dart';
import 'package:flutter/material.dart';

class Heart extends StatefulWidget {
  const Heart({super.key, required this.character});

  final Character character;

  @override
  State<Heart> createState() => _HeartState();
}

class _HeartState extends State<Heart> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation _animationSize;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _controller = AnimationController(
      duration: Duration(milliseconds: 300),
      vsync: this,
    );

    //Animation Size
    _animationSize = TweenSequence([
      TweenSequenceItem<double>(tween: Tween(begin: 25, end: 45), weight: 50),
      TweenSequenceItem<double>(tween: Tween(begin: 45, end: 25), weight: 50),
    ]).animate(_controller);
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return IconButton(
          onPressed: () {
            setState(() {
              _controller.reset();
              _controller.forward();
              widget.character.toggleIsFav();
            });
          },
          icon: Icon(
            Icons.favorite,
            size: _animationSize.value,
            color: widget.character.isFav
                ? Colors.pinkAccent
                : AppColors.primaryColor,
          ),
        );
      },
    );
  }
}
