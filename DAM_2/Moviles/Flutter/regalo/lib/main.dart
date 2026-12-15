import 'dart:math';
import 'package:flutter/material.dart';

// ================= PERSONALIZA AQUÍ =================
const String kNombre = 'Janire';
const int kEdad = 22; // número de velas (máx. 30 se dibujan)
const String kMensaje =
    'Hoy es tu día y quería regalarte algo que no se pudiera envolver '
    'en papel. Gracias por todos los momentos, las risas y por ser '
    'exactamente como eres. Ojalá este año te traiga todo lo bonito '
    'que mereces, y más.\n\nPide un deseo. Seguro que se cumple.';
const String kFirma = 'Con todo mi cariño ♥';
// ====================================================

const int kVelas = kEdad > 30 ? 30 : kEdad;

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Feliz cumpleaños',
        theme: ThemeData(useMaterial3: true),
        home: const GiftPage(),
      );
}

enum Stage { gift, cake, letter }

class _Balloon {
  final double x, size, offset, phase;
  final int speed;
  final Color color;
  _Balloon(this.x, this.size, this.offset, this.phase, this.speed, this.color);
}

class GiftPage extends StatefulWidget {
  const GiftPage({super.key});

  @override
  State<GiftPage> createState() => _GiftPageState();
}

class _GiftPageState extends State<GiftPage> with TickerProviderStateMixin {
  late final AnimationController _balloons = AnimationController(
      vsync: this, duration: const Duration(seconds: 24))
    ..repeat();
  late final AnimationController _open = AnimationController(
      vsync: this, duration: const Duration(milliseconds: 1100));
  late final AnimationController _flame = AnimationController(
      vsync: this, duration: const Duration(milliseconds: 350))
    ..repeat(reverse: true);

  final Random _rnd = Random(7);
  late final List<_Balloon> _list = List.generate(16, (i) {
    const colors = [
      Color(0xFFFF6B8B),
      Color(0xFFFFC857),
      Color(0xFF6BCB77),
      Color(0xFF4D96FF),
      Color(0xFFB983FF),
      Color(0xFFFF9F68),
    ];
    return _Balloon(
      _rnd.nextDouble(),
      46 + _rnd.nextDouble() * 34,
      _rnd.nextDouble(),
      _rnd.nextDouble() * 2 * pi,
      1 + _rnd.nextInt(2),
      colors[i % colors.length],
    );
  });

  Stage _stage = Stage.gift;
  bool _balloonsOn = false;
  bool _blowing = false;
  final List<bool> _lit = List.filled(kVelas, true);

  @override
  void dispose() {
    _balloons.dispose();
    _open.dispose();
    _flame.dispose();
    super.dispose();
  }

  Future<void> _openGift() async {
    if (_open.isAnimating || _open.value > 0) return;
    setState(() => _balloonsOn = true);
    await _open.forward();
    if (mounted) setState(() => _stage = Stage.cake);
  }

  Future<void> _blow() async {
    if (_blowing) return;
    setState(() => _blowing = true);
    final delay = Duration(milliseconds: min(150, 2200 ~/ kVelas));
    for (var i = 0; i < _lit.length; i++) {
      await Future.delayed(delay);
      if (!mounted) return;
      setState(() => _lit[i] = false);
    }
    await Future.delayed(const Duration(milliseconds: 1000));
    if (mounted) setState(() => _stage = Stage.letter);
  }

  // ---------------------------------------------------------------- GIFT
  Widget _loop(double angle) => Transform.rotate(
        angle: angle,
        child: Container(
          width: 34,
          height: 26,
          decoration: BoxDecoration(
            border: Border.all(color: const Color(0xFFFFC107), width: 6),
            borderRadius: BorderRadius.circular(14),
          ),
        ),
      );

  Widget _lid() => SizedBox(
        width: 210,
        height: 78,
        child: Stack(
          alignment: Alignment.bottomCenter,
          clipBehavior: Clip.none,
          children: [
            Container(
              width: 210,
              height: 48,
              decoration: BoxDecoration(
                color: const Color(0xFFC62828),
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            Container(width: 30, height: 48, color: const Color(0xFFFFC107)),
            Positioned(
              top: 4,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [_loop(-0.4), const SizedBox(width: 6), _loop(0.4)],
              ),
            ),
          ],
        ),
      );

  Widget _boxBody() => Container(
        width: 190,
        height: 130,
        decoration: const BoxDecoration(
          color: Color(0xFFE53935),
          borderRadius: BorderRadius.vertical(bottom: Radius.circular(10)),
        ),
        child: Center(
          child: Container(width: 30, color: const Color(0xFFFFC107)),
        ),
      );

  Widget _gift() {
    return GestureDetector(
      onTap: _openGift,
      child: AnimatedBuilder(
        animation: Listenable.merge([_open, _flame]),
        builder: (context, _) {
          final t = _open.value;
          final idle = t == 0 ? 1 + 0.05 * _flame.value : 1.0;
          final lidUp = Curves.easeOut.transform(t);
          final fade = 1 - ((t - 0.6) / 0.4).clamp(0.0, 1.0);
          return Opacity(
            opacity: fade,
            child: Transform.scale(
              scale: idle + 0.15 * t,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Transform.translate(
                    offset: Offset(0, -140 * lidUp),
                    child: Transform.rotate(
                        angle: -0.5 * lidUp, child: _lid()),
                  ),
                  _boxBody(),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  // ---------------------------------------------------------------- CAKE
  Widget _candle(int i) {
    const cols = [
      Color(0xFFFF8A80),
      Color(0xFF80D8FF),
      Color(0xFFFFE57F),
      Color(0xFFB9F6CA),
    ];
    return SizedBox(
      width: 10,
      height: 50,
      child: Column(
        children: [
          SizedBox(
            height: 18,
            child: AnimatedScale(
              scale: _lit[i] ? 1 : 0,
              duration: const Duration(milliseconds: 250),
              alignment: Alignment.bottomCenter,
              child: AnimatedBuilder(
                animation: _flame,
                builder: (c, _) => Transform.scale(
                  scale: 0.9 + 0.2 * _flame.value,
                  alignment: Alignment.bottomCenter,
                  child: Container(
                    width: 9,
                    height: 16,
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        begin: Alignment.bottomCenter,
                        end: Alignment.topCenter,
                        colors: [Color(0xFFFF9800), Color(0xFFFFEB3B)],
                      ),
                      borderRadius:
                          const BorderRadius.all(Radius.elliptical(9, 16)),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.orange.withOpacity(0.6),
                          blurRadius: 8,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
          Container(width: 2, height: 4, color: Colors.brown),
          Container(
            width: 8,
            height: 28,
            decoration: BoxDecoration(
              color: cols[i % cols.length],
              borderRadius: BorderRadius.circular(2),
            ),
          ),
        ],
      ),
    );
  }

  Widget _tier(double w, double h, Color c) => Container(
        width: w,
        height: h,
        decoration: BoxDecoration(
          color: c,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Align(
          alignment: Alignment.topCenter,
          child: Container(
            height: 18,
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(16),
                topRight: Radius.circular(16),
                bottomLeft: Radius.circular(10),
                bottomRight: Radius.circular(10),
              ),
            ),
          ),
        ),
      );

  Widget _cake() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        AnimatedOpacity(
          opacity: _blowing ? 0 : 1,
          duration: const Duration(milliseconds: 400),
          child: const Text(
            '¡Pide un deseo y\ntoca las velas para apagarlas!',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w600,
              color: Color(0xFF4A2C6F),
            ),
          ),
        ),
        const SizedBox(height: 12),
        GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: _blow,
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: SizedBox(
              width: 180,
              child: Wrap(
                alignment: WrapAlignment.center,
                spacing: 6,
                runSpacing: 4,
                children: [for (var i = 0; i < kVelas; i++) _candle(i)],
              ),
            ),
          ),
        ),
        _tier(190, 60, const Color(0xFFF8BBD0)),
        const SizedBox(height: 4),
        _tier(260, 84, const Color(0xFFF48FB1)),
        Container(
          width: 310,
          height: 14,
          decoration: BoxDecoration(
            color: Colors.white70,
            borderRadius: BorderRadius.circular(7),
          ),
        ),
      ],
    );
  }

  // -------------------------------------------------------------- LETTER
  Widget _roll() => Container(
        width: 316,
        height: 22,
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF8D6E43), Color(0xFFE2C48E), Color(0xFF8D6E43)],
          ),
          borderRadius: BorderRadius.circular(11),
          boxShadow: const [
            BoxShadow(color: Colors.black26, blurRadius: 6, offset: Offset(0, 3))
          ],
        ),
      );

  Widget _paper(double t) {
    const ink = Color(0xFF5B3A1A);
    final shown =
        (kMensaje.length * ((t - 0.4) / 0.6).clamp(0.0, 1.0)).floor();
    const style = TextStyle(
      fontFamily: 'serif',
      fontSize: 17,
      height: 1.5,
      fontStyle: FontStyle.italic,
    );
    return Container(
      width: 296,
      padding: const EdgeInsets.fromLTRB(22, 22, 22, 26),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFFF3E2B8), Color(0xFFE9D2A0), Color(0xFFF3E2B8)],
        ),
        border: Border.symmetric(
          vertical: BorderSide(color: Color(0x558D6E43), width: 2),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Text(
            'Feliz cumpleaños,',
            textAlign: TextAlign.center,
            style: TextStyle(
                fontFamily: 'serif', fontSize: 20, color: ink),
          ),
          Text(
            kNombre,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontFamily: 'serif',
              fontSize: 32,
              fontWeight: FontWeight.bold,
              fontStyle: FontStyle.italic,
              color: ink,
            ),
          ),
          const Text('❦',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 22, color: Color(0xFF8D6E43))),
          const SizedBox(height: 8),
          // Texto completo siempre presente (transparente) para que no cambie la altura
          RichText(
            text: TextSpan(
              style: style,
              children: [
                TextSpan(
                    text: kMensaje.substring(0, shown),
                    style: const TextStyle(color: ink)),
                TextSpan(
                    text: kMensaje.substring(shown),
                    style: const TextStyle(color: Colors.transparent)),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Align(
            alignment: Alignment.centerRight,
            child: Opacity(
              opacity: ((t - 0.9) / 0.1).clamp(0.0, 1.0),
              child: const Text(
                kFirma,
                style: TextStyle(
                  fontFamily: 'serif',
                  fontSize: 18,
                  fontStyle: FontStyle.italic,
                  color: ink,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _letter() {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: const Duration(milliseconds: 6500),
      builder: (context, t, _) {
        final unroll = Curves.easeInOut.transform((t / 0.35).clamp(0.0, 1.0));
        return SingleChildScrollView(
          padding: const EdgeInsets.symmetric(vertical: 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _roll(),
              ClipRect(
                child: Align(
                  alignment: Alignment.topCenter,
                  heightFactor: unroll,
                  child: _paper(t),
                ),
              ),
              _roll(),
            ],
          ),
        );
      },
    );
  }

  // ---------------------------------------------------------------- BUILD
  Widget _stageWidget() {
    switch (_stage) {
      case Stage.gift:
        return Column(
          key: const ValueKey('gift'),
          mainAxisSize: MainAxisSize.min,
          children: [
            _gift(),
            const SizedBox(height: 32),
            AnimatedOpacity(
              opacity: _balloonsOn ? 0 : 1,
              duration: const Duration(milliseconds: 400),
              child: const Text(
                'Toca el regalo 🎁',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF4A2C6F),
                ),
              ),
            ),
          ],
        );
      case Stage.cake:
        return TweenAnimationBuilder<double>(
          key: const ValueKey('cake'),
          tween: Tween(begin: 0.6, end: 1),
          duration: const Duration(milliseconds: 900),
          curve: Curves.easeOutBack,
          builder: (c, s, child) => Transform.scale(scale: s, child: child),
          child: _cake(),
        );
      case Stage.letter:
        return KeyedSubtree(key: const ValueKey('letter'), child: _letter());
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFFFDE2F3), Color(0xFFBFD7FF)],
          ),
        ),
        child: Stack(
          children: [
            Positioned.fill(
              child: IgnorePointer(
                child: AnimatedOpacity(
                  opacity: _balloonsOn ? 1 : 0,
                  duration: const Duration(milliseconds: 1500),
                  child: AnimatedBuilder(
                    animation: _balloons,
                    builder: (c, _) => CustomPaint(
                      painter: _BalloonPainter(_list, _balloons.value),
                    ),
                  ),
                ),
              ),
            ),
            SafeArea(
              child: Center(
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 700),
                  child: _stageWidget(),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _BalloonPainter extends CustomPainter {
  final List<_Balloon> list;
  final double t;
  _BalloonPainter(this.list, this.t);

  @override
  void paint(Canvas canvas, Size size) {
    for (final b in list) {
      final p = (t * b.speed + b.offset) % 1.0;
      final y = size.height + 120 - p * (size.height + 300);
      final x = b.x * size.width + sin(t * 2 * pi * 3 + b.phase) * 14;
      final w = b.size, h = b.size * 1.25;

      final string = Paint()
        ..color = Colors.white.withOpacity(0.7)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.2;
      canvas.drawPath(
        Path()
          ..moveTo(x, y + h / 2)
          ..quadraticBezierTo(x + 10, y + h / 2 + 30, x, y + h / 2 + 60),
        string,
      );

      final body = Paint()..color = b.color.withOpacity(0.9);
      canvas.drawOval(
          Rect.fromCenter(center: Offset(x, y), width: w, height: h), body);
      canvas.drawPath(
        Path()
          ..moveTo(x, y + h / 2 - 2)
          ..lineTo(x - 5, y + h / 2 + 6)
          ..lineTo(x + 5, y + h / 2 + 6)
          ..close(),
        body,
      );
      canvas.drawOval(
        Rect.fromCenter(
            center: Offset(x - w * 0.2, y - h * 0.2),
            width: w * 0.18,
            height: h * 0.28),
        Paint()..color = Colors.white.withOpacity(0.45),
      );
    }
  }

  @override
  bool shouldRepaint(_BalloonPainter old) => old.t != t;
}
