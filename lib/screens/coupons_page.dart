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
    final screenWidth = MediaQuery.of(context).size.width;
    final scale = (screenWidth / 390).clamp(0.85, 1.2);

    return Scaffold(
      backgroundColor: AppTheme.pageBg,

      // AppBar with logo and burger menu
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0.8,
        centerTitle: false,
        leadingWidth: 130 * scale,
        leading: Padding(
          padding: EdgeInsets.only(left: 16.0 * scale),
          child: Image.asset(
            'assets/logo.png',
            height: 40 * scale,
            fit: BoxFit.contain,
          ),
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.menu, color: Colors.black87, size: 26 * scale),
            onPressed: () => _showSnack(context, "Menu tapped!"),
          ),
          SizedBox(width: 6 * scale),
        ],
      ),

      body: Stack(
        children: [
          ListView(
            padding: EdgeInsets.only(bottom: 160 * scale),
            children: [
              Padding(
                padding: EdgeInsets.fromLTRB(8 * scale, 10 * scale, 8 * scale, 10 * scale),
                child: Row(
                  children: [
                    IconButton(
                      onPressed: () {},
                      icon: Icon(Icons.arrow_back, size: 24 * scale),
                    ),
                    Text(
                      "Coupons",
                      style: TextStyle(
                        fontSize: 18 * scale,
                        fontWeight: FontWeight.w600,
                        color: Colors.black87,
                      ),
                    ),
                  ],
                ),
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

              Padding(
                padding: EdgeInsets.only(left: 22.0 * scale, top: 12 * scale, bottom: 6 * scale),
                child: Text(
                  'Payment offers:',
                  style: TextStyle(
                    fontSize: 15 * scale,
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

          // Reward banner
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

      // Bottom sticky summary bar
      bottomNavigationBar: Container(
        padding: EdgeInsets.symmetric(horizontal: 14 * scale, vertical: 10 * scale),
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
                      children: [
                        Text(
                          '₹19,500',
                          style: TextStyle(
                            decoration: TextDecoration.lineThrough,
                            color: Colors.black54,
                            fontSize: 13 * scale,
                          ),
                        ),
                        SizedBox(width: 8 * scale),
                        Text(
                          '₹16,000',
                          style: TextStyle(
                            fontSize: 16 * scale,
                            fontWeight: FontWeight.w800,
                            color: Colors.black87,
                          ),
                        ),
                        SizedBox(width: 6 * scale),
                        Text(
                          'for 2 nights',
                          style: TextStyle(fontSize: 12 * scale, color: Colors.black54),
                        ),
                      ],
                    ),
                    SizedBox(height: 6 * scale),
                    Text(
                      '24 Apr - 26 Apr | 8 guests',
                      style: TextStyle(fontSize: 12 * scale, color: Colors.black54),
                    ),
                  ],
                ),
              ),
              ElevatedButton(
                onPressed: () => _showSnack(context, 'Reserved successfully!'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.brandBrown,
                  padding: EdgeInsets.symmetric(horizontal: 20 * scale, vertical: 12 * scale),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8 * scale),
                  ),
                ),
                child: Text(
                  'Reserve',
                  style: TextStyle(fontSize: 15 * scale, color: Colors.white),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
