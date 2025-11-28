import 'package:flutter/material.dart';

class RotatingIconWidget extends StatefulWidget {
  final Widget icon;
  final Duration duration;

  const RotatingIconWidget({super.key, required this.icon, this.duration = const Duration(seconds: 3)});

  @override
  RotatingIconState createState() => RotatingIconState();
}

class RotatingIconState extends State<RotatingIconWidget> with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(duration: widget.duration, vsync: this)..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return RotationTransition(turns: _controller, child: widget.icon);
  }
}
