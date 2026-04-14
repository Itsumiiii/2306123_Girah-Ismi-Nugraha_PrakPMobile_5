import 'package:flutter/material.dart';

class QuestWidget extends StatefulWidget {
  final String title;
  final String reward;
  const QuestWidget({super.key, required this.title, required this.reward});

  @override
  State<QuestWidget> createState() => _QuestWidgetState();
}

class _QuestWidgetState extends State<QuestWidget> {
  bool _isAccepted = false;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        setState(() {
          _isAccepted = !_isAccepted;
        });
        ScaffoldMessenger.of(context).hideCurrentSnackBar();
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(_isAccepted ? 'Quest Accepted!' : 'Quest Cancelled!'),
            duration: const Duration(milliseconds: 1500),
          ),
        );
      },
      child: Ink(
        padding: .all(12),
        decoration: BoxDecoration(
          color: _isAccepted ? Colors.green.withAlpha(30) : Colors.white,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: _isAccepted
                ? Colors.green.withAlpha(150)
                : Colors.teal.withAlpha(60),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withAlpha(15),
              blurRadius: 8,
              offset: Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: _isAccepted
                    ? Colors.green.withAlpha(40)
                    : Color(0xFF00897B).withAlpha(20),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(
                Icons.task_alt,
                color: _isAccepted ? Colors.green : Color(0xFF00897B),
              ),
            ),
            SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.title,
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Reward: ${widget.reward}',
                    style: TextStyle(color: Color(0xFF00695C), fontSize: 12),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
