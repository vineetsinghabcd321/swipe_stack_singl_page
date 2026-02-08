import 'dart:async';

import 'package:flutter/material.dart';
import 'package:swipe_stack/models/models.dart';

String _statusTextFor(BillCard card) {
  final title = card.title.toUpperCase();
  if (title.contains('HDFC') || title.contains('SBI')) return 'DUE TODAY';
  return 'DUE IN 4 DAYS';
}

class BillsSectionDemo extends StatefulWidget {
  const BillsSectionDemo({Key? key}) : super(key: key);

  @override
  State<BillsSectionDemo> createState() => _BillsSectionDemoState();
}

class _BillsSectionDemoState extends State<BillsSectionDemo> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('States to handle'),
        elevation: 0,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // State 1: <= 2 items
            _buildStateSection(
              title: '1. <= 2 items',
              subtitle: 'UPCOMING BILLS (2)',
              children: Section.fromSmallData().children,
              isSmallState: true,
            ),
            const SizedBox(height: 32),

            // State 2: >2 items
            _buildStateSection(
              title: '2. >2 items (10 cards min)',
              subtitle: 'UPCOMING BILLS (9)',
              children: Section.fromLargeData().children,
              isSmallState: false,
            ),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  Widget _buildStateSection({
    required String title,
    required String subtitle,
    required List<BillCard> children,
    required bool isSmallState,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 12),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              subtitle,
              style: const TextStyle(
                fontSize: 12,
                color: Colors.grey,
                fontWeight: FontWeight.w500,
              ),
            ),
            GestureDetector(
              onTap: () {},
              child: const Text(
                'view all',
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.blue,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Container(
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey[300]!),
            borderRadius: BorderRadius.circular(12),
            color: Colors.white,
          ),
          padding: const EdgeInsets.all(16),
          child: isSmallState
              ? _buildSmallStateCards(children)
              : _buildCarouselCards(children),
        ),
      ],
    );
  }

  Widget _buildSmallStateCards(List<BillCard> cards) {
    return Column(
      children: cards
          .map((card) => Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: _buildCardRow(card),
              ))
          .toList(),
    );
  }

  Widget _buildCarouselCards(List<BillCard> cards) {
    return SizedBox(
      height: 200,
      child: StackedVerticalCarousel(items: cards),
    );
  }

  Widget _buildCardRow(BillCard card) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: Colors.grey[200]!),
        borderRadius: BorderRadius.circular(8),
      ),
      padding: const EdgeInsets.all(12),
      child: Row(
        children: [
          // Logo
          if (card.logoUrl.isNotEmpty)
            SizedBox(
              width: 40,
              height: 40,
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.grey[100],
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Image.network(
                  card.logoUrl,
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      color: Colors.grey[300],
                      child: const Icon(Icons.image_not_supported, size: 20),
                    );
                  },
                ),
              ),
            )
          else
            SizedBox(
              width: 40,
              height: 40,
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.grey[100],
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
            ),
          const SizedBox(width: 12),

          // Title, Subtitle, 
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  card.title,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  card.subTitle,
                  style: const TextStyle(
                    fontSize: 12,
                    color: Colors.grey,
                  ),
                ),
               
              ],
            ),
          ),
          const SizedBox(width: 12),

          // Payment button with status
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              PaymentButton(amount: card.paymentAmount),
              const SizedBox(height: 4),
              Text(
                (card.footerText.isNotEmpty ? card.footerText : _statusTextFor(card)).toUpperCase(),
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w600,
                  color: Colors.red[600],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildFooterText(BillCard card) {
    final cfg = card.flipperConfig;
    if (cfg != null && cfg.items.isNotEmpty) {
      return _FlippingText(config: cfg);
    } else {
      return Text(
        card.footerText,
        style: const TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.bold,
          color: Colors.black54,
        ),
      );
    }
  }
  Widget _buildState3Section() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          '3. Tag text to flip',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 12),
      ],
    );
  }
}

class _FlippingText extends StatefulWidget {
  final FlipperConfig config;

  const _FlippingText({Key? key, required this.config}) : super(key: key);

  @override
  State<_FlippingText> createState() => _FlippingTextState();
}

/// Reusable payment button widget to keep the payment container stable
class PaymentButton extends StatelessWidget {
  final String amount;
  final double horizontalPadding;
  final double verticalPadding;

  const PaymentButton({Key? key, required this.amount, this.horizontalPadding = 12, this.verticalPadding = 8}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.black,
        borderRadius: BorderRadius.circular(4),
      ),
      padding: EdgeInsets.symmetric(horizontal: horizontalPadding, vertical: verticalPadding),
      child: Text(
        amount.replaceAll('₹', 'Pay ₹'),
        style: const TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
        textAlign: TextAlign.center,
      ),
    );
  }
}

class _FlippingTextState extends State<_FlippingText> {
  late int _currentIndex;
  late Timer _timer;

  @override
  void initState() {
    super.initState();
    _currentIndex = 0;
    final delay = widget.config.flipDelay > 0 ? widget.config.flipDelay : 1500;
    _timer = Timer.periodic(Duration(milliseconds: delay), (timer) {
      if (mounted) {
        setState(() {
          _currentIndex = (_currentIndex + 1) % widget.config.items.length;
        });
      }
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 400),
      transitionBuilder: (child, animation) {
        return ScaleTransition(scale: animation, child: child);
      },
      child: Text(
        widget.config.items[_currentIndex],
        key: ValueKey<int>(_currentIndex),
        style: const TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.bold,
          color: Colors.black54,
        ),
      ),
    );
  }
}

/// Simple stacked carousel showing two overlapping cards (no animation)
class StackedVerticalCarousel extends StatefulWidget {
  final List<BillCard> items;

  const StackedVerticalCarousel({
    Key? key,
    required this.items,
  }) : super(key: key);

  @override
  State<StackedVerticalCarousel> createState() =>
      _StackedVerticalCarouselState();
}

class _StackedVerticalCarouselState extends State<StackedVerticalCarousel> {
  int _activeIndex = 0;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 2), (_) {
      _next();
    });
  }

  void _next() {
    setState(() {
      _activeIndex = (_activeIndex + 1) % widget.items.length;
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  Widget _buildFooterText(BillCard card) {
    final cfg = card.flipperConfig;
    if (cfg != null && cfg.items.isNotEmpty) {
      return _FlippingText(config: cfg);
    } else {
      return Text(
        card.footerText,
        style: const TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.bold,
          color: Colors.black54,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    if (widget.items.isEmpty) {
      return const SizedBox();
    }

    final listCard = widget.items[_activeIndex];
    final topCard = widget.items[(_activeIndex + 1) % widget.items.length];
    final middleCard =
        widget.items[(_activeIndex + 2) % widget.items.length];
    final bottomCard =
        widget.items[(_activeIndex + 3) % widget.items.length];

    return GestureDetector(
      onVerticalDragEnd: (_) => _next(),
      child: Column(
        children: [
          // Top card in list view style (rotates with carousel) - WITH STATUS
          _buildListCard(listCard),
          const SizedBox(height: 3),
          // 3-card stacked depth carousel below - WITHOUT STATUS
          SizedBox(
            height: 100,
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                /// THIRD CARD (deepest, back)
                Positioned(
                  top: 48,
                  left: 0,
                  right: 0,
                  child: Transform.scale(
                    scale: 0.90,
                    alignment: Alignment.topCenter,
                    child: Opacity(
                      opacity: 0.80,
                      child: _buildCard(bottomCard),
                    ),
                  ),
                ),

                /// SECOND CARD (middle)
                Positioned(
                  top: 24,
                  left: 0,
                  right: 0,
                  child: Transform.scale(
                    scale: 0.95,
                    alignment: Alignment.topCenter,
                    child: Opacity(
                      opacity: 0.90,
                      child: _buildCard(middleCard),
                    ),
                  ),
                ),

                /// TOP CARD (front)
                Positioned(
                  top: 0,
                  left: 0,
                  right: 0,
                  child: _buildCard(topCard),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // TOP CARD (List view style) - WITH Status text
  Widget _buildListCard(BillCard card) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: Colors.grey[100],
              borderRadius: BorderRadius.circular(6),
            ),
            child: card.logoUrl.isNotEmpty
                ? Image.network(
                    card.logoUrl,
                    fit: BoxFit.contain,
                    errorBuilder: (context, error, stackTrace) => const SizedBox.shrink(),
                  )
                : null,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  card.title,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  card.subTitle,
                  style: const TextStyle(
                    fontSize: 12,
                    color: Colors.grey,
                  ),
                ),
                const SizedBox(height: 4),
                if (card.autoPayInfo != null && card.autoPayInfo!.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.only(top: 4.0),
                    child: Text(
                      card.autoPayInfo!,
                      style: const TextStyle(
                        fontSize: 11,
                        color: Colors.green,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
              ],
            ),
          ),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                decoration: BoxDecoration(
                  color: Colors.black,
                  borderRadius: BorderRadius.circular(4),
                ),
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                child: Text(
                  card.paymentAmount.replaceAll('₹', 'Pay ₹'),
                  style: const TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
              const SizedBox(height: 4),
              Text(
                (card.footerText.isNotEmpty ? card.footerText : _statusTextFor(card)).toUpperCase(),
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w600,
                  color: Colors.red[600],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // STACKED CARDS (Carousel) - WITHOUT Status text
  Widget _buildCard(BillCard card) {
    return Container(
      height: 68,
      padding: const EdgeInsets.all(6),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey.shade200),
        boxShadow: [
          BoxShadow(
            blurRadius: 12,
            color: Colors.black.withOpacity(0.08),
          )
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: Colors.grey[100],
              borderRadius: BorderRadius.circular(6),
            ),
            child: card.logoUrl.isNotEmpty
                ? Image.network(
                    card.logoUrl,
                    fit: BoxFit.contain,
                    errorBuilder: (context, error, stackTrace) => const SizedBox.shrink(),
                  )
                : null,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  card.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                      fontWeight: FontWeight.bold, fontSize: 14),
                ),
                const SizedBox(height: 4),
                Text(
                  card.subTitle,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style:
                      const TextStyle(fontSize: 12, color: Colors.grey),
                ),
                const SizedBox(height: 4),
                if (card.autoPayInfo != null && card.autoPayInfo!.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.only(top: 4.0),
                    child: Text(
                      card.autoPayInfo!,
                      style: const TextStyle(
                        fontSize: 11,
                        color: Colors.green,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
              ],
            ),
          ),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              PaymentButton(amount: card.paymentAmount, horizontalPadding: 10, verticalPadding: 6),
              const SizedBox(height: 6),
              Text(
                (card.footerText.isNotEmpty ? card.footerText : _statusTextFor(card)).toUpperCase(),
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w600,
                  color: Colors.red[600],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}