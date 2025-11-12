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
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0D000000),
            blurRadius: 4,
            offset: Offset(0, 1),
          ),
        ],
      ),
      // Ensures both sides have equal height
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // LEFT: PRICE RIBBON
            ClipRRect(
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(10),
                bottomLeft: Radius.circular(10),
              ),
              child: Stack(
                children: [
                  // Full height color fill
                  Container(
                    width: 72,
                    color: const Color(0xFFB45C2F),
                  ),
                  // Dotted perforation
                  Positioned(
                    left: 72,
                    top: 0,
                    bottom: 0,
                    child: CustomPaint(
                      size: const Size(10, double.infinity),
                      painter: _PerforationPainter(),
                    ),
                  ),
                  // Rotated price text
                  Positioned.fill(
                    child: Center(
                      child: RotatedBox(
                        quarterTurns: 3,
                        child: FittedBox(
                          fit: BoxFit.scaleDown,
                          child: Text(
                            widget.price,
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w700,
                              fontSize: 22,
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
                padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Title and Apply
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          widget.title,
                          style: const TextStyle(
                            fontWeight: FontWeight.w700,
                            fontSize: 16,
                            color: Colors.black87,
                          ),
                        ),
                        InkWell(
                          onTap: widget.onApply,
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: const [
                              Icon(
                                Icons.local_offer_outlined,
                                color: Color(0xFFB45C2F),
                                size: 18,
                              ),
                              SizedBox(width: 4),
                              Text(
                                "Apply",
                                style: TextStyle(
                                  color: Color(0xFFB45C2F),
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),

                    // Description (expandable)
                    Text(
                      widget.description,
                      maxLines: _expanded ? null : 2,
                      overflow: _expanded
                          ? TextOverflow.visible
                          : TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 13.5,
                        color: Color(0xFF555555),
                        height: 1.4,
                      ),
                    ),
                    const SizedBox(height: 10),

                    Divider(
                      color: Colors.grey.shade300,
                      height: 1,
                      thickness: 1,
                    ),
                    const SizedBox(height: 10),

                    GestureDetector(
                      onTap: () => setState(() {
                        _expanded = !_expanded;
                      }),
                      child: Text(
                        _expanded ? 'Read less' : 'Read more',
                        style: const TextStyle(
                          fontSize: 13.5,
                          fontWeight: FontWeight.w600,
                          decoration: TextDecoration.underline,
                          color: Color(0xFF555555),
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
