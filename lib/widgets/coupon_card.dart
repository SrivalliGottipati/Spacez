import 'package:flutter/material.dart';

class CouponCard extends StatefulWidget {
  final String price;
  final String title;
  final String description;
  final VoidCallback onApply;

  const CouponCard({
    super.key,
    required this.price,
    required this.title,
    required this.description,
    required this.onApply,
  });

  @override
  State<CouponCard> createState() => _CouponCardState();
}

class _CouponCardState extends State<CouponCard> {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final scale = (screenWidth / 390).clamp(0.85, 1.2); // for small & large screens

    return Container(
      margin: EdgeInsets.symmetric(
        horizontal: 16 * scale,
        vertical: 10 * scale,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10 * scale),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0D000000),
            blurRadius: 4,
            offset: Offset(0, 1),
          ),
        ],
      ),
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // LEFT: PRICE RIBBON
            ClipRRect(
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(10 * scale),
                bottomLeft: Radius.circular(10 * scale),
              ),
              child: Stack(
                children: [
                  Container(
                    width: screenWidth * 0.18,
                    color: const Color(0xFFB45C2F),
                  ),
                  Positioned(
                    right: 0,
                    left: 65,
                    top: 0,
                    bottom: 0,
                    child: CustomPaint(
                      size: const Size(10, double.infinity),
                      painter: _PerforationPainter(),
                    ),
                  ),
                  Positioned.fill(
                    child: Center(
                      child: RotatedBox(
                        quarterTurns: 3,
                        child: FittedBox(
                          fit: BoxFit.scaleDown,
                          child: Text(
                            widget.price,
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w700,
                              fontSize: 22 * scale,
                              letterSpacing: 0.8,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // RIGHT: CONTENT SECTION
            Expanded(
              child: Container(
                color: const Color(0xFFFFF9F5),
                padding: EdgeInsets.fromLTRB(
                  16 * scale,
                  14 * scale,
                  16 * scale,
                  14 * scale,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Title and Apply
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Flexible(
                          child: Text(
                            widget.title,
                            style: TextStyle(
                              fontWeight: FontWeight.w700,
                              fontSize: 16 * scale,
                              color: Colors.black87,
                            ),
                          ),
                        ),
                        InkWell(
                          onTap: widget.onApply,
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.local_offer_outlined,
                                color: const Color(0xFFB45C2F),
                                size: 18 * scale,
                              ),
                              SizedBox(width: 4 * scale),
                              Text(
                                "Apply",
                                style: TextStyle(
                                  color: const Color(0xFFB45C2F),
                                  fontWeight: FontWeight.w600,
                                  fontSize: 14 * scale,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 6 * scale),

                    // Description (expandable)
                    Text(
                      widget.description,
                      maxLines: _expanded ? null : 2,
                      overflow: _expanded
                          ? TextOverflow.visible
                          : TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 13.5 * scale,
                        color: const Color(0xFF555555),
                        height: 1.4,
                      ),
                    ),
                    SizedBox(height: 10 * scale),

                    Divider(
                      color: Colors.grey.shade300,
                      height: 1,
                      thickness: 1,
                    ),
                    SizedBox(height: 10 * scale),

                    GestureDetector(
                      onTap: () => setState(() {
                        _expanded = !_expanded;
                      }),
                      child: Text(
                        _expanded ? 'Read less' : 'Read more',
                        style: TextStyle(
                          fontSize: 13.5 * scale,
                          fontWeight: FontWeight.w600,
                          decoration: TextDecoration.underline,
                          color: const Color(0xFF555555),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ---------- Custom Painter for perforation ----------
class _PerforationPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    const double dotRadius = 2.6;
    const double spacing = 9.0;

    final paint = Paint()
      ..color = const Color(0xFFFFF9F5)
      ..style = PaintingStyle.fill;

    double y = spacing / 2;
    while (y < size.height) {
      canvas.drawCircle(Offset(0, y), dotRadius, paint);
      y += spacing;
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
