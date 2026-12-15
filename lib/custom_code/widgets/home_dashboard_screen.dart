// Automatic FlutterFlow imports
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/custom_code/widgets/index.dart'; // Imports other custom widgets
import 'package:flutter/material.dart' hide RepeatMode;
// Begin custom widget code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'dart:math' as math;

class HomeDashboardScreen extends StatefulWidget {
  final double? width;
  final double? height;
  final String imagePath;
  final Future Function()? onCardTap;
  final Future Function()? onTermsTap;
  final Future Function()? onPrivacyTap;

  const HomeDashboardScreen({
    Key? key,
    this.width,
    this.height,
    this.imagePath = 'https://picsum.photos/seed/plane/800/600',
    this.onCardTap,
    this.onTermsTap,
    this.onPrivacyTap,
  }) : super(key: key);

  @override
  State<HomeDashboardScreen> createState() => _HomeDashboardScreenState();
}

class _HomeDashboardScreenState extends State<HomeDashboardScreen>
    with TickerProviderStateMixin {
  late final AnimationController _entranceController;
  late final AnimationController _ambientController;

  late final Animation<double> _headerFade;
  late final Animation<Offset> _headerSlide;
  late final Animation<double> _cardFade;
  late final Animation<Offset> _cardSlide;
  late final Animation<double> _footerFade;

  bool _isCardPressed = false;

  // لوحة ألوان كوكبت احترافية
  static const Color _bgTop = Color(0xFF050A14);
  static const Color _bgMid = Color(0xFF0A1426);
  static const Color _bgBottom = Color(0xFF050912);
  static const Color _accentCyan = Color(0xFF38BDF8);
  static const Color _accentBlue = Color(0xFF2563EB);
  static const Color _cardSurface = Color(0xFF0D192E);

  @override
  void initState() {
    super.initState();

    _entranceController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 850),
    );

    _ambientController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 3600),
    )..repeat(reverse: true);

    _headerFade = CurvedAnimation(
      parent: _entranceController,
      curve: const Interval(0.0, 0.55, curve: Curves.easeOutCubic),
    );
    _headerSlide = Tween<Offset>(
      begin: const Offset(0, -0.18),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: _entranceController,
        curve: const Interval(0.0, 0.55, curve: Curves.easeOutCubic),
      ),
    );

    _cardFade = CurvedAnimation(
      parent: _entranceController,
      curve: const Interval(0.18, 0.82, curve: Curves.easeOutCubic),
    );
    _cardSlide = Tween<Offset>(
      begin: const Offset(0, 0.08),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: _entranceController,
        curve: const Interval(0.18, 0.82, curve: Curves.easeOutCubic),
      ),
    );

    _footerFade = CurvedAnimation(
      parent: _entranceController,
      curve: const Interval(0.45, 1.0, curve: Curves.easeOut),
    );

    _entranceController.forward();
  }

  @override
  void dispose() {
    _entranceController.dispose();
    _ambientController.dispose();
    super.dispose();
  }

  Widget _buildFallbackImage() {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF0F2240), Color(0xFF081224)],
        ),
      ),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: _accentCyan.withOpacity(0.12),
                border: Border.all(color: _accentCyan.withOpacity(0.3)),
              ),
              child: const Icon(
                Icons.flight_takeoff_rounded,
                color: _accentCyan,
                size: 36,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              'A320 SYSTEMS',
              style: TextStyle(
                color: Colors.white.withOpacity(0.55),
                fontSize: 12,
                fontWeight: FontWeight.w600,
                letterSpacing: 1.5,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildImage(String path) {
    String trimmedPath = path.trim();

    if (trimmedPath.isEmpty) {
      trimmedPath = 'https://picsum.photos/seed/plane/800/600';
    }

    // تحويل رابط جيتهاب من صفحة HTML إلى رابط الصورة المباشر تلقائياً
    if (trimmedPath.contains('github.com') && trimmedPath.contains('/blob/')) {
      trimmedPath = trimmedPath
          .replaceFirst('github.com', 'raw.githubusercontent.com')
          .replaceFirst('/blob/', '/');
    }

    Widget imageWidget;
    if (trimmedPath.startsWith('http://') ||
        trimmedPath.startsWith('https://')) {
      imageWidget = Image.network(
        trimmedPath,
        fit: BoxFit.cover,
        loadingBuilder: (context, child, loadingProgress) {
          if (loadingProgress == null) return child;
          return Container(
            color: _cardSurface,
            child: const Center(
              child: SizedBox(
                width: 28,
                height: 28,
                child: CircularProgressIndicator(
                  color: _accentCyan,
                  strokeWidth: 2.5,
                ),
              ),
            ),
          );
        },
        errorBuilder: (context, error, stackTrace) => _buildFallbackImage(),
      );
    } else {
      imageWidget = Image.asset(
        trimmedPath,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) => _buildFallbackImage(),
      );
    }

    // حركة تكبير ناعمة ومستمرة تعطي حيوية لصورة الطائرة
    return AnimatedBuilder(
      animation: _ambientController,
      builder: (context, child) {
        final double scale = 1.0 + (_ambientController.value * 0.045);
        return Transform.scale(
          scale: scale,
          child: child,
        );
      },
      child: imageWidget,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: widget.width ?? double.infinity,
      height: widget.height ?? double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [_bgTop, _bgMid, _bgBottom],
          stops: [0.0, 0.52, 1.0],
        ),
      ),
      child: Stack(
        children: [
          // إضاءة محيطية علوية ناعمة باللون الأزرق السماوي
          Positioned(
            top: -90,
            right: -70,
            child: Container(
              width: 280,
              height: 280,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    _accentBlue.withOpacity(0.22),
                    _accentCyan.withOpacity(0.06),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),

          // خطوط HUD هندسية خفيفة جداً في الخلفية لطابع الطيران
          Positioned.fill(
            child: IgnorePointer(
              child: CustomPaint(
                painter: _CockpitGridPainter(),
              ),
            ),
          ),

          // تفعيل SafeArea بالكامل لحماية المحتوى من النوتش والحواف السفلية
          SafeArea(
            top: true,
            bottom: true,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20.0, 14.0, 20.0, 14.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // الهيدر العلوي
                  FadeTransition(
                    opacity: _headerFade,
                    child: SlideTransition(
                      position: _headerSlide,
                      child: _buildHeader(),
                    ),
                  ),

                  const SizedBox(height: 20),

                  // الكارت الرئيسي التفاعلي
                  Expanded(
                    child: FadeTransition(
                      opacity: _cardFade,
                      child: SlideTransition(
                        position: _cardSlide,
                        child: _buildHeroCard(),
                      ),
                    ),
                  ),

                  const SizedBox(height: 18),

                  // الفوتر: Terms of use & Privacy policy
                  FadeTransition(
                    opacity: _footerFade,
                    child: _buildFooter(),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // شارة علوية بطابع Flight Deck
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  color: _accentCyan.withOpacity(0.10),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: _accentCyan.withOpacity(0.28),
                    width: 1,
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    AnimatedBuilder(
                      animation: _ambientController,
                      builder: (context, _) {
                        return Container(
                          width: 7,
                          height: 7,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: _accentCyan,
                            boxShadow: [
                              BoxShadow(
                                color: _accentCyan.withOpacity(
                                  0.35 + (_ambientController.value * 0.55),
                                ),
                                blurRadius: 6 + (_ambientController.value * 4),
                                spreadRadius: 1,
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                    const SizedBox(width: 7),
                    const Text(
                      'FLIGHT DECK QUIZ PREP',
                      style: TextStyle(
                        color: _accentCyan,
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 1.3,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 10),
              const Text(
                'Airbus A320',
                style: TextStyle(
                  fontSize: 34,
                  fontWeight: FontWeight.w800,
                  color: Colors.white,
                  letterSpacing: -0.4,
                  height: 1.1,
                ),
              ),
              const SizedBox(height: 8),
              // خط إضاءة سفلي تحت العنوان
              Container(
                width: 46,
                height: 3.5,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(4),
                  gradient: const LinearGradient(
                    colors: [_accentCyan, _accentBlue],
                  ),
                ),
              ),
            ],
          ),
        ),

        // أيقونة طائرة زجاجية أنيقة على اليمين
        Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(15),
            color: Colors.white.withOpacity(0.05),
            border: Border.all(
              color: Colors.white.withOpacity(0.12),
              width: 1,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.25),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: const Icon(
            Icons.airplanemode_active_rounded,
            color: _accentCyan,
            size: 24,
          ),
        ),
      ],
    );
  }

  Widget _buildHeroCard() {
    return GestureDetector(
      onTapDown: (_) => setState(() => _isCardPressed = true),
      onTapUp: (_) => setState(() => _isCardPressed = false),
      onTapCancel: () => setState(() => _isCardPressed = false),
      onTap: () async {
        if (widget.onCardTap != null) {
          await widget.onCardTap!();
        }
      },
      child: AnimatedScale(
        scale: _isCardPressed ? 0.975 : 1.0,
        duration: const Duration(milliseconds: 140),
        curve: Curves.easeOutQuad,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          width: double.infinity,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(26),
            border: Border.all(
              color: _isCardPressed
                  ? _accentCyan.withOpacity(0.75)
                  : _accentCyan.withOpacity(0.26),
              width: 1.3,
            ),
            boxShadow: [
              BoxShadow(
                color: _accentBlue.withOpacity(_isCardPressed ? 0.32 : 0.18),
                blurRadius: _isCardPressed ? 26 : 20,
                spreadRadius: 1,
                offset: const Offset(0, 10),
              ),
              BoxShadow(
                color: Colors.black.withOpacity(0.55),
                blurRadius: 18,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(25),
            child: Stack(
              fit: StackFit.expand,
              children: [
                // صورة الطائرة من البراميتر مع حركة تكبير ناعمة
                _buildImage(widget.imagePath),

                // تدرج سينمائي يبرز الصورة في المنتصف ويضمن وضوح النص في الأسفل
                Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        const Color(0xFF040914).withOpacity(0.52),
                        Colors.transparent,
                        const Color(0xFF050B17).withOpacity(0.68),
                        const Color(0xFF040812).withOpacity(0.95),
                      ],
                      stops: const [0.0, 0.34, 0.68, 1.0],
                    ),
                  ),
                ),

                // شارة علوية زجاجية داخل الكارت
                Positioned(
                  top: 18,
                  left: 18,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 7,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFF071122).withOpacity(0.72),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: Colors.white.withOpacity(0.14),
                        width: 1,
                      ),
                    ),
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.menu_book_rounded,
                          color: _accentCyan,
                          size: 15,
                        ),
                        SizedBox(width: 7),
                        Text(
                          'SYSTEMS & PROCEDURES',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 1.0,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                // المحتوى السفلي داخل الكارت + زرار البدء التفاعلي
                Positioned(
                  left: 20,
                  right: 20,
                  bottom: 20,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Text(
                        'All Subjects',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 30,
                          fontWeight: FontWeight.w800,
                          letterSpacing: -0.3,
                          height: 1.15,
                          shadows: [
                            Shadow(
                              color: Colors.black87,
                              blurRadius: 10,
                              offset: Offset(0, 2),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Explore all essential study materials and flight systems in one place.',
                        style: TextStyle(
                          color: Colors.white.withOpacity(0.84),
                          fontSize: 15,
                          height: 1.45,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      const SizedBox(height: 18),

                      // شريط البدء الاحترافي أسفل الكارت
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 12,
                        ),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16),
                          gradient: LinearGradient(
                            begin: Alignment.centerLeft,
                            end: Alignment.centerRight,
                            colors: [
                              Colors.white.withOpacity(0.11),
                              _accentCyan.withOpacity(0.16),
                            ],
                          ),
                          border: Border.all(
                            color: _accentCyan.withOpacity(0.35),
                            width: 1,
                          ),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Row(
                              children: [
                                Icon(
                                  Icons.bolt_rounded,
                                  color: _accentCyan,
                                  size: 20,
                                ),
                                SizedBox(width: 8),
                                Text(
                                  'Start Studying',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 15.5,
                                    fontWeight: FontWeight.w700,
                                    letterSpacing: 0.2,
                                  ),
                                ),
                              ],
                            ),

                            // دائرة السهم مع حركة انزلاق خفيفة تجذب الانتباه
                            AnimatedBuilder(
                              animation: _ambientController,
                              builder: (context, child) {
                                final double dx = math.sin(
                                        _ambientController.value * math.pi) *
                                    3.0;
                                return Transform.translate(
                                  offset: Offset(dx, 0),
                                  child: child,
                                );
                              },
                              child: Container(
                                width: 34,
                                height: 34,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  gradient: const LinearGradient(
                                    colors: [_accentCyan, _accentBlue],
                                    begin: Alignment.topLeft,
                                    end: Alignment.bottomRight,
                                  ),
                                  boxShadow: [
                                    BoxShadow(
                                      color: _accentCyan.withOpacity(0.45),
                                      blurRadius: 10,
                                      offset: const Offset(0, 3),
                                    ),
                                  ],
                                ),
                                child: const Icon(
                                  Icons.arrow_forward_rounded,
                                  color: Colors.white,
                                  size: 18,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildFooter() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.035),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: Colors.white.withOpacity(0.07),
          width: 1,
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () async {
              if (widget.onTermsTap != null) {
                await widget.onTermsTap!();
              }
            },
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 2, horizontal: 4),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.description_outlined,
                    size: 15,
                    color: _accentCyan.withOpacity(0.85),
                  ),
                  const SizedBox(width: 6),
                  Text(
                    'Terms of use',
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.78),
                      fontSize: 13.5,
                      fontWeight: FontWeight.w500,
                      decoration: TextDecoration.underline,
                      decorationColor: Colors.white.withOpacity(0.45),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Container(
            width: 1,
            height: 14,
            color: Colors.white.withOpacity(0.14),
          ),
          GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () async {
              if (widget.onPrivacyTap != null) {
                await widget.onPrivacyTap!();
              }
            },
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 2, horizontal: 4),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.shield_outlined,
                    size: 15,
                    color: _accentCyan.withOpacity(0.85),
                  ),
                  const SizedBox(width: 6),
                  Text(
                    'Privacy policy',
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.78),
                      fontSize: 13.5,
                      fontWeight: FontWeight.w500,
                      decoration: TextDecoration.underline,
                      decorationColor: Colors.white.withOpacity(0.45),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _CockpitGridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final Paint linePaint = Paint()
      ..color = const Color(0xFF38BDF8).withOpacity(0.035)
      ..strokeWidth = 1.0
      ..style = PaintingStyle.stroke;

    const double step = 44.0;
    for (double x = 0; x < size.width; x += step) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), linePaint);
    }
    for (double y = 0; y < size.height; y += step) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), linePaint);
    }

    // قوس رادار خفيف في أعلى اليمين
    final Paint arcPaint = Paint()
      ..color = const Color(0xFF38BDF8).withOpacity(0.06)
      ..strokeWidth = 1.2
      ..style = PaintingStyle.stroke;

    canvas.drawCircle(
        Offset(size.width * 0.92, size.height * 0.08), 110, arcPaint);
    canvas.drawCircle(
        Offset(size.width * 0.92, size.height * 0.08), 175, arcPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
