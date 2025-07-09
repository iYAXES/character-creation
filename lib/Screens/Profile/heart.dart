import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:seepco_house/models/character.dart';
import 'package:seepco_house/theme.dart';

class Heart extends StatefulWidget {
  const Heart({super.key, required this.character});

  final Character character;
  @override
  State<Heart> createState() => _HeartState();
}

class _HeartState extends State<Heart> with TickerProviderStateMixin {
  late AnimationController _controller;
  late Animation _animationSize;

  @override
  void initState() {
    _controller =
        AnimationController(duration: Duration(milliseconds: 500), vsync: this);

    //Tween to set the size of animation
    _animationSize = TweenSequence([
      TweenSequenceItem<double>(tween: Tween(begin: 25, end: 40), weight: 50),
      TweenSequenceItem<double>(tween: Tween(begin: 40, end: 25), weight: 50),
    ]).animate(_controller);

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
        animation: _controller,
        builder: (context, child) {
          return IconButton(
              onPressed: () {
                _controller.reset();
                _controller.forward();
                widget.character.toggleIsfav();
              },
              icon: Icon(
                Icons.favorite,
                size: _animationSize.value,
                color: widget.character.isFav
                    ? AppColors.primaryColor
                    : Colors.grey,
              ));
        });
  }
}
