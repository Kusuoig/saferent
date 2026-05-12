import 'package:flutter/material.dart';

class StarRatingWidget extends StatefulWidget {
  final double rating;
  final int? count;
  final bool isInput;
  final ValueChanged<int>? onRated;
  final int currentValue;

  const StarRatingWidget.display(
    this.rating, {
    super.key,
    this.count,
  })  : isInput = false,
        onRated = null,
        currentValue = 0;

  const StarRatingWidget.input(
    this.currentValue,
    this.onRated, {
    super.key,
  })  : rating = 0,
        count = null,
        isInput = true;

  @override
  State<StarRatingWidget> createState() => _StarRatingWidgetState();
}

class _StarRatingWidgetState extends State<StarRatingWidget> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 150),
    );
    _scaleAnimation = Tween<double>(begin: 0.8, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _handleTap(int index) {
    if (!widget.isInput || widget.onRated == null) return;
    widget.onRated!(index + 1);
    _controller.forward(from: 0.0);
  }

  @override
  Widget build(BuildContext context) {
    if (widget.isInput) {
      return ScaleTransition(
        scale: _scaleAnimation,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: List.generate(5, (index) {
            final isFilled = index < widget.currentValue;
            return GestureDetector(
              onTap: () => _handleTap(index),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4.0),
                child: Icon(
                  isFilled ? Icons.star : Icons.star_border,
                  color: const Color(0xFFCD3535),
                  size: 32,
                ),
              ),
            );
          }),
        ),
      );
    }

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        ...List.generate(5, (index) {
          IconData icon;
          if (index < widget.rating.floor()) {
            icon = Icons.star;
          } else if (index < widget.rating.ceil() && widget.rating % 1 != 0) {
            icon = Icons.star_half;
          } else {
            icon = Icons.star_border;
          }
          return Icon(
            icon,
            color: const Color(0xFFCD3535),
            size: 16,
          );
        }),
        const SizedBox(width: 4),
        Text(
          widget.rating.toStringAsFixed(1),
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 14,
          ),
        ),
        if (widget.count != null) ...[
          const SizedBox(width: 4),
          Text(
            '(${widget.count} reseñas)',
            style: const TextStyle(
              color: Colors.grey,
              fontSize: 12,
            ),
          ),
        ],
      ],
    );
  }
}
