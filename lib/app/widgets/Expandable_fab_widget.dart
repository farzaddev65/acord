import 'dart:math';
import 'package:flutter/material.dart';

class ExpandableFabWidget extends StatefulWidget {
  final List<Widget> children; // دکمه های کوچیک
  final double distance; // فاصله دکمه ها از دکمه اصلی
  final IconData openIcon;
  final IconData closeIcon;

  const ExpandableFabWidget({
    super.key,
    required this.children,
    this.distance = 100,
    this.openIcon = Icons.menu,
    this.closeIcon = Icons.close,
  });

  @override
  State<ExpandableFabWidget> createState() => _ExpandableFabState();
}

class _ExpandableFabState extends State<ExpandableFabWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  bool isOpen = false;

  @override
  void initState() {
    super.initState();
    _controller =
        AnimationController(vsync: this, duration: const Duration(milliseconds: 300));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _toggle() {
    if (isOpen) {
      _controller.reverse();
    } else {
      _controller.forward();
    }
    setState(() {
      isOpen = !isOpen;
    });
  }

  @override
  Widget build(BuildContext context) {
    final int itemCount = widget.children.length;

    return Stack(
      alignment: Alignment.center,
      clipBehavior: Clip.none,
      children: [
        // دکمه های کوچک
        ...List.generate(itemCount, (index) {
          final double angle = (2 * pi / itemCount) * index;
          return AnimatedBuilder(
            animation: _controller,
            builder: (context, child) {
              final double offsetX = cos(angle) * _controller.value * widget.distance;
              final double offsetY = sin(angle) * _controller.value * widget.distance;
              return Transform.translate(
                offset: Offset(offsetX, offsetY),
                child: Opacity(
                  opacity: _controller.value,
                  child: widget.children[index],
                ),
              );
            },
          );
        }),
        // دکمه اصلی
        FloatingActionButton(
          onPressed: _toggle,
          child: Icon(isOpen ? widget.closeIcon : widget.openIcon),
        ),
      ],
    );
  }
}
