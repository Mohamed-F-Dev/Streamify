import 'package:flutter/material.dart';

class MovieDescription extends StatefulWidget {
  final String description;

  const MovieDescription({super.key, required this.description});

  @override
  State<MovieDescription> createState() => _MovieDescriptionState();
}

class _MovieDescriptionState extends State<MovieDescription> {
  bool _isOverflow = false;
  bool _isExpanded = false;

  void _checkOverflow(final BuildContext context) {
    final textSpan = TextSpan(
      text: widget.description,
      style: const TextStyle(fontSize: 16, color: Colors.white70),
    );

    final tp = TextPainter(
      text: textSpan,
      maxLines: 3,
      textDirection: TextDirection.ltr,
    );

    // استخدم عرض الشاشة بدل رقم ثابت
    final maxWidth = MediaQuery.of(context).size.width - 32; // خصم padding بسيط
    tp.layout(maxWidth: maxWidth);

    setState(() {
      _isOverflow = tp.didExceedMaxLines;
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _checkOverflow(context);
  }

  @override
  Widget build(final BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AnimatedCrossFade(
          firstChild: Text(
            widget.description,
            maxLines: 3,
            overflow: TextOverflow.ellipsis,
            style: textTheme.labelLarge,
            textAlign: TextAlign.justify,
          ),
          secondChild: Text(
            widget.description,
            style: textTheme.labelLarge,
            textAlign: TextAlign.justify,
          ),
          crossFadeState: _isExpanded
              ? CrossFadeState.showSecond
              : CrossFadeState.showFirst,
          duration: const Duration(milliseconds: 300),
        ),
        const SizedBox(height: 1),
        if (widget.description.isNotEmpty && _isOverflow)
          GestureDetector(
            onTap: () {
              setState(() {
                _isExpanded = !_isExpanded;
              });
            },
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text(
                  _isExpanded ? "Show less" : "Show more",
                  style: textTheme.labelLarge?.copyWith(
                    color: Colors.blueAccent,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(width: 4),
                Icon(
                  _isExpanded ? Icons.expand_less : Icons.expand_more,
                  color: Colors.blueAccent,
                ),
              ],
            ),
          ),
      ],
    );
  }
}
