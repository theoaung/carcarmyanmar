import 'package:flutter/material.dart';

// A shimmering gray placeholder box — used while real content is loading
class SkeletonBox extends StatefulWidget {
  final double height;
  final double? width;
  final BorderRadius? borderRadius;

  const SkeletonBox({
    super.key,
    required this.height,
    this.width,
    this.borderRadius,
  });

  @override
  State<SkeletonBox> createState() => _SkeletonBoxState();
}

class _SkeletonBoxState extends State<SkeletonBox> with SingleTickerProviderStateMixin {
  late AnimationController controller;
  late Animation<double> animation;

  @override
  void initState() {
    super.initState();
    controller = AnimationController(vsync: this, duration: const Duration(milliseconds: 1000))..repeat(reverse: true);
    animation = Tween<double>(begin: 0.3, end: 0.7).animate(controller);
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: animation,
      builder: (context, child) {
        return Container(
          height: widget.height,
          width: widget.width,
          decoration: BoxDecoration(
            color: Colors.grey.withValues(alpha: animation.value * 0.4),
            borderRadius: widget.borderRadius ?? BorderRadius.circular(8),
          ),
        );
      },
    );
  }
}

// A full skeleton "car card" shape — mimics buildCarCard's layout, but empty/shimmering
class SkeletonCarCard extends StatelessWidget {
  const SkeletonCarCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            const SkeletonBox(height: 64, width: 64),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SkeletonBox(height: 14, width: MediaQuery.of(context).size.width * 0.4),
                  const SizedBox(height: 8),
                  SkeletonBox(height: 12, width: MediaQuery.of(context).size.width * 0.3),
                  const SizedBox(height: 8),
                  SkeletonBox(height: 14, width: MediaQuery.of(context).size.width * 0.25),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// A list of skeleton cards — drop this in wherever a real list is loading
class SkeletonCarList extends StatelessWidget {
  final int count;
  const SkeletonCarList({super.key, this.count = 4});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: count,
      itemBuilder: (context, index) => const SkeletonCarCard(),
    );
  }
}