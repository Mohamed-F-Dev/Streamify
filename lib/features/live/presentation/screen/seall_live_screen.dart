import 'package:flutter/material.dart';
import 'package:nova_flix/core/helper/class/app_resposive.dart';
import 'package:nova_flix/features/live/domain/entity/live_entitiy.dart';
import 'package:nova_flix/features/live/presentation/widget/card_live_screend.dart';

class SeallLiveScreen extends StatefulWidget {
  final String text;
  final List<LiveEntitiy> lives;
  const SeallLiveScreen({super.key, required this.text, required this.lives});

  @override
  State<SeallLiveScreen> createState() => _SeallLiveScreenState();
}

class _SeallLiveScreenState extends State<SeallLiveScreen> {
  @override
  Widget build(final BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.text, style: Theme.of(context).textTheme.bodyMedium),
      ),
      body: GridView.builder(
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: AppResposive.instance.isTablet(context) ? 4 : 3,
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
        ),
        itemCount: widget.lives.length,
        itemBuilder: (context, index) {
          return Hero(
            tag: "${widget.lives[index].name}/ss",
            child: CardLive(liveEntitiy: widget.lives[index]),
          );
        },
      ),
    );
  }
}
