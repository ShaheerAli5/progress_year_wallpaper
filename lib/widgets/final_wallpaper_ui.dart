import 'package:flutter/material.dart';

class FinalWallpaperUI extends StatefulWidget {
  final int currentDay;
  final String dotShape;

  const FinalWallpaperUI({required this.currentDay, this.dotShape = 'circle', super.key});

  @override
  State<FinalWallpaperUI> createState() => _FinalWallpaperUIState();
}

class _FinalWallpaperUIState extends State<FinalWallpaperUI> with SingleTickerProviderStateMixin {
  late AnimationController _glowController;

  @override
  void initState() {
    super.initState();
    _glowController = AnimationController(vsync: this, duration: const Duration(seconds: 1))
      ..repeat(reverse: true);
  }

  @override
  void dispose() {
    _glowController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    bool isDark = Theme.of(context).brightness == Brightness.dark;
    Color dotColor = isDark ? Colors.white : Colors.black;
    Color todayGlow = Colors.blueAccent;

    return Column(
      children: [
        Expanded(
          child: GridView.builder(
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 21,
              mainAxisSpacing: 4,
              crossAxisSpacing: 4,
            ),
            itemCount: 365,
            itemBuilder: (_, index) {
              bool filled = index + 1 <= widget.currentDay;
              bool today = index + 1 == widget.currentDay;

              Widget dot = AnimatedBuilder(
                animation: _glowController,
                builder: (context, child) {
                  double glow = today ? (_glowController.value * 6 + 2) : 0;
                  return Container(
                    decoration: BoxDecoration(
                      color: filled ? dotColor : dotColor.withOpacity(0.12),
                      shape: widget.dotShape == 'circle' ? BoxShape.circle : BoxShape.rectangle,
                      borderRadius: widget.dotShape == 'square' ? BorderRadius.circular(6) : null,
                      boxShadow: today
                          ? [
                        BoxShadow(
                          color: todayGlow.withOpacity(0.7),
                          blurRadius: glow,
                          spreadRadius: glow / 2,
                        )
                      ]
                          : [],
                    ),
                  );
                },
              );

              if (widget.dotShape == 'star') {
                dot = Center(
                  child: Text(
                    '⭐',
                    style: TextStyle(
                      fontSize: 12,
                      color: filled ? dotColor : dotColor.withOpacity(0.4),
                    ),
                  ),
                );
              }

              return dot;
            },
          ),
        ),
        const SizedBox(height: 30),
        ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: LinearProgressIndicator(
            minHeight: 9,
            value: widget.currentDay / 365,
            color: Colors.blueAccent,
            backgroundColor: dotColor.withOpacity(0.12),
          ),
        ),
      ],
    );
  }
}
