import 'package:flutter/material.dart';

class ReviewContentWithSeeMore extends StatefulWidget {
  final String content;

  // ignore: use_key_in_widget_constructors
  const ReviewContentWithSeeMore({required this.content});

  @override
  // ignore: library_private_types_in_public_api
  _ReviewContentWithSeeMoreState createState() =>
      _ReviewContentWithSeeMoreState();
}

class _ReviewContentWithSeeMoreState extends State<ReviewContentWithSeeMore> {
  bool _isExpanded = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          _isExpanded
              ? widget.content
              : widget.content.length > 100
                  ? '${widget.content.substring(0, 100)}...'
                  : widget.content,
          style: TextStyle(fontSize: 14.0),
          maxLines: _isExpanded ? null : 3,
          overflow: _isExpanded ? TextOverflow.visible : TextOverflow.ellipsis,
        ),
        if (widget.content.length > 100)
          TextButton(
            onPressed: () {
              setState(() {
                _isExpanded = !_isExpanded;
              });
            },
            child: Text(
              _isExpanded ? 'See Less' : 'See More',
              style: TextStyle(color: Colors.blue),
            ),
          ),
      ],
    );
  }
}