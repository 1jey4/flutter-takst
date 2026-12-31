import 'package:flutter/material.dart';

class AnimatedWelcomeScreen extends StatefulWidget {
  final VoidCallback? onGetStarted;

  const AnimatedWelcomeScreen({
    super.key,
    this.onGetStarted,
  });

  @override
  State<AnimatedWelcomeScreen> createState() => _AnimatedWelcomeScreenState();
}

class _AnimatedWelcomeScreenState extends State<AnimatedWelcomeScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _rotationAnimation;
  late final Animation<double> _fadeAnimation;
  late final Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();
    _initAnimations();
    _controller.forward();
  }

  void _initAnimations() {
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1800),
    );

    _rotationAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.0, 0.6, curve: Curves.easeOutBack),
      ),
    );

    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.25, 0.75, curve: Curves.easeIn),
      ),
    );

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0.0, 1.5),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.45, 1.0, curve: Curves.easeOutCubic),
      ),
    );
  }

  void _replayAnimations() {
    _controller.forward(from: 0.0);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('الشاشة الترحيبية المتحركة'),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _buildRotatingLogo(),
                const SizedBox(height: 32),
                _buildFadingWelcomeText(),
                const SizedBox(height: 40),
                _buildSlidingActionButton(),
                const SizedBox(height: 16),
                _buildReplayButton(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildRotatingLogo() {
    return RotationTransition(
      turns: _rotationAnimation,
      child: Container(
        width: 120,
        height: 120,
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Colors.blue, Colors.indigo],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(28),
          boxShadow: [
            BoxShadow(
              color: Colors.blue.withValues(alpha: 0.3),
              blurRadius: 16,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: const Icon(
          Icons.task_alt_rounded,
          size: 64,
          color: Colors.white,
        ),
      ),
    );
  }

  Widget _buildFadingWelcomeText() {
    return FadeTransition(
      opacity: _fadeAnimation,
      child: const Column(
        children: [
          Text(
            'مرحباً بك في تطبيق إدارة المهام',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 10),
          Text(
            'نظّم مهامك وملاحظاتك وبيانات الطلاب بسهولة باستخدام Flutter.',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 15,
              color: Colors.grey,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSlidingActionButton() {
    return SlideTransition(
      position: _slideAnimation,
      child: SizedBox(
        width: double.infinity,
        child: FilledButton.icon(
          onPressed: widget.onGetStarted ?? () => Navigator.of(context).pop(),
          style: FilledButton.styleFrom(
            padding: const EdgeInsets.symmetric(vertical: 16),
          ),
          icon: const Icon(Icons.arrow_forward_rounded),
          label: const Text(
            'ابدأ الآن',
            style: TextStyle(fontSize: 16),
          ),
        ),
      ),
    );
  }

  Widget _buildReplayButton() {
    return OutlinedButton.icon(
      key: const Key('replay_animations_button'),
      onPressed: _replayAnimations,
      icon: const Icon(Icons.replay_rounded),
      label: const Text('إعادة تشغيل الحركات'),
    );
  }
}
