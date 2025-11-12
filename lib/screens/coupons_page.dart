import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/coupon_card.dart';
import '../widgets/reward_banner.dart';

class CouponsPage extends StatelessWidget {
  const CouponsPage({super.key});

  void _showSnack(BuildContext context, String text) {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(text),
        backgroundColor: AppTheme.brandBrownDark,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.pageBg,

      // AppBar with bigger logo and trailing burger icon
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0.8,
        centerTitle: false,
        leadingWidth: 120,
        leading: Padding(
          padding: const EdgeInsets.only(left: 16.0),
          child: Image.asset(
            'assets/logo.png',
            height: 40, // increased size
            fit: BoxFit.contain,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.menu, color: Colors.black87, size: 26),
            onPressed: () => _showSnack(context, "Menu tapped!"),
          ),
          const SizedBox(width: 6),
        ],
      ),

      body: Stack(
        children: [
          ListView(
            padding: const EdgeInsets.only(bottom: 160),
            children: [
              // Back arrow + "Coupons" title below AppBar
              Row(
                children: [
                  IconButton(
                    onPressed: () {},
                    icon: const Icon(Icons.arrow_back),
                  ),
                  const Text(
                    "Coupons",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: Colors.black87,
                    ),
                  ),
                ],
              ),

              // Coupon cards
              CouponCard(
                price: '₹6,900',
                title: 'LONGSTAY',
                description:
                '15% off when you book for 5 days or more and 20% off when you book for 30 days or more. This offer is valid for all Spacez properties, and applies automatically at checkout when your booking meets the duration requirements. Enjoy your extended stay with more savings!',
                onApply: () => _showSnack(context, 'Coupon applied successfully!'),
              ),
              CouponCard(
                price: '₹6,900',
                title: 'LONGSTAY',
                description:
                '15% off when you book for 5 days or more and 20% off when you book for 30 days or more.',
                onApply: () => _showSnack(context, 'Coupon applied successfully!'),
              ),

              const Padding(
                padding: EdgeInsets.only(left: 22.0, top: 12, bottom: 6),
                child: Text(
                  'Payment offers:',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: Colors.black87,
                  ),
                ),
              ),

              CouponCard(
                price: '₹6,900',
                title: 'LONGSTAY',
                description:
                '15% off when you book for 5 days or more and 20% off when you book for 30 days or more.',
                onApply: () => _showSnack(context, 'Coupon applied successfully!'),
              ),
            ],
          ),

          // ✅ Reward banner above the bottom bar
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: RewardBanner(
              text: '🏆  Book now & Unlock exclusive rewards!',
              onTap: () => _showSnack(context, 'Rewards unlocked!'),
            ),
          ),
        ],
      ),

      // ✅ Bottom sticky booking summary bar
      bottomNavigationBar: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        decoration: const BoxDecoration(
          color: Colors.white,
          border: Border(top: BorderSide(color: Color(0x12000000))),
        ),
        child: SafeArea(
          top: false,
          child: Row(
            children: [
              Expanded(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: const [
                        Text(
                          '₹19,500',
                          style: TextStyle(
                            decoration: TextDecoration.lineThrough,
                            color: Colors.black54,
                            fontSize: 13,
                          ),
                        ),
                        SizedBox(width: 8),
                        Text(
                          '₹16,000',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w800,
                            color: Colors.black87,
                          ),
                        ),
                        SizedBox(width: 6),
                        Text(
                          'for 2 nights',
                          style: TextStyle(fontSize: 12, color: Colors.black54),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    const Text(
                      '24 Apr - 26 Apr | 8 guests',
                      style: TextStyle(fontSize: 12, color: Colors.black54),
                    ),
                  ],
                ),
              ),
              ElevatedButton(
                onPressed: () => _showSnack(context, 'Reserved successfully!'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.brandBrown,
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: const Text(
                  'Reserve',
                  style: TextStyle(fontSize: 15, color: Colors.white),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
