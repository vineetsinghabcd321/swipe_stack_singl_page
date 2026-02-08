import 'dart:async';

import 'package:flutter/material.dart';

import '../models/models.dart';

class VerticalSwipeCarousel extends StatefulWidget {
  final List<BillCard> items;

  const VerticalSwipeCarousel({Key? key, required this.items}) : super(key: key);

  @override
  State<VerticalSwipeCarousel> createState() => _VerticalSwipeCarouselState();
}

class _VerticalSwipeCarouselState extends State<VerticalSwipeCarousel> {
  late final PageController _controller;

  @override
  void initState() {
    super.initState();
    _controller = PageController(viewportFraction: 0.9);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final items = widget.items;
    if (items.isEmpty) return const Center(child: Text('No items'));

    if (items.length <= 2) {
      // For <=2 items show them centered with spacing
      return Column(
        mainAxisSize: MainAxisSize.min,
        children: items.map((c) => Padding(padding: const EdgeInsets.symmetric(vertical: 0.0), child: _BillCardView(card: c))).toList(),
      );
    }

    return PageView.builder(
      scrollDirection: Axis.vertical,
      controller: _controller,
      itemCount: items.length,
      itemBuilder: (context, index) {
        return AnimatedBuilder(
          animation: _controller,
          builder: (context, child) {
            double value = 1.0;
            if (_controller.position.haveDimensions) {
              final page = (_controller.page ?? _controller.initialPage).toDouble();
              value = page - index.toDouble();
              double scale = 1 - (value.abs() * 0.15);
              if (scale < 0.85) scale = 0.85;
              if (scale > 1.0) scale = 1.0;
              value = scale;
            }

            return Center(
              child: Transform.scale(scale: value, child: child),
            );
          },
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 12.0, horizontal: 8.0),
            child: _BillCardView(card: items[index]),
          ),
        );
      },
    );
  }
}

class _BillCardView extends StatelessWidget {
  final BillCard card;

  const _BillCardView({Key? key, required this.card}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // DEBUG
    // ignore: avoid_print
    print('[DEBUG] _BillCardView build -> title:${card.title}, payment:${card.paymentAmount}, autoPay:${card.autoPayInfo}');
    return Material(
      elevation: 6,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        width: double.infinity,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                if (card.logoUrl.isNotEmpty)
                  SizedBox(
                      width: 48,
                      height: 32,
                      child: Image.network(
                        card.logoUrl,
                        fit: BoxFit.contain,
                        errorBuilder: (context, error, stackTrace) => const SizedBox.shrink(),
                      ))
                else
                  const SizedBox(width: 48, height: 32),
                const SizedBox(width: 12),
                Expanded(child: Text(card.title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold))),
              ],
            ),
            const SizedBox(height: 2),
            Text(card.subTitle, style: const TextStyle(color: Colors.black54, fontSize: 12)),
            const SizedBox(height: 2),
            // Payment amount container
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                  decoration: BoxDecoration(
                    color: Colors.grey[100],
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    card.paymentAmount.replaceAll('₹', 'Pay ₹'),
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  (card.footerText.isNotEmpty ? card.footerText : 'DUE IN 3 DAYS').toUpperCase(),
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: Colors.red[600],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _FooterText extends StatefulWidget {
  final BillCard card;

  const _FooterText({Key? key, required this.card}) : super(key: key);

  @override
  State<_FooterText> createState() => _FooterTextState();
}

class _FooterTextState extends State<_FooterText> {
  int _index = 0;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    final cfg = widget.card.flipperConfig;
    if (cfg != null && cfg.items.isNotEmpty) {
      _timer = Timer.periodic(Duration(milliseconds: cfg.flipDelay > 0 ? cfg.flipDelay : 1500), (t) {
        setState(() => _index = (_index + 1) % cfg.items.length);
      });
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final cfg = widget.card.flipperConfig;
    final text = cfg != null && cfg.items.isNotEmpty ? cfg.items[_index] : widget.card.footerText;
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 400),
      transitionBuilder: (child, anim) => RotationTransition(turns: anim, child: child),
      child: Text(text, key: ValueKey(text), style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.black87)),
    );
  }
}
