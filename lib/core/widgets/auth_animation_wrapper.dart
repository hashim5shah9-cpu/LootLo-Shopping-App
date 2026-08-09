import 'package:flutter/material.dart';

import 'animated_character.dart';

class AuthAnimationWrapper extends StatefulWidget {
  final Widget child;
  final VoidCallback? onComplete;
  final bool triggerExit;

  const AuthAnimationWrapper({
    super.key,
    required this.child,
    this.onComplete,
    this.triggerExit = false,
  });

  @override
  State<AuthAnimationWrapper> createState() => _AuthAnimationWrapperState();
}

class _AuthAnimationWrapperState extends State<AuthAnimationWrapper>
    with TickerProviderStateMixin {
  late AnimationController _enterController;
  late AnimationController _pullInController;
  late AnimationController _idleController;
  late AnimationController _exitController;
  late AnimationController _armController;

  CharacterState _characterState = CharacterState.idle;
  double _armExtend = 0.0;
  bool _exitTriggered = false;

  @override
  void initState() {
    super.initState();

    _enterController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    );

    _pullInController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );

    _idleController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2000),
    );

    _exitController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );

    _armController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 400),
    );

    _armController.addListener(() {
      setState(() {
        _armExtend = _armController.value;
      });
    });

    _startEnterAnimation();
  }

  void _startEnterAnimation() async {
    setState(() => _characterState = CharacterState.idle);

    await Future.delayed(const Duration(milliseconds: 200));
    if (!mounted) return;

    setState(() => _characterState = CharacterState.pullingIn);
    await _armController.forward(from: 0.0);

    if (!mounted) return;
    await _enterController.forward(from: 0.0);

    if (!mounted) return;
    await _pullInController.forward(from: 0.0);

    setState(() => _characterState = CharacterState.holding);
    _idleController.repeat();
  }

  void _startExitAnimation() async {
    if (_exitTriggered) return;
    _exitTriggered = true;

    _idleController.stop();
    setState(() => _characterState = CharacterState.pullingOut);

    await _armController.reverse(from: 1.0);
    if (!mounted) return;

    setState(() => _characterState = CharacterState.exiting);
    await _exitController.forward(from: 0.0);

    if (!mounted) return;
    widget.onComplete?.call();
  }

  @override
  void didUpdateWidget(AuthAnimationWrapper oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.triggerExit && !oldWidget.triggerExit && !_exitTriggered) {
      _startExitAnimation();
    }
  }

  @override
  void dispose() {
    _enterController.dispose();
    _pullInController.dispose();
    _idleController.dispose();
    _exitController.dispose();
    _armController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    final characterEnterX = Tween<double>(
      begin: screenWidth * 0.5,
      end: 24.0,
    ).animate(CurvedAnimation(
      parent: _enterController,
      curve: Curves.elasticOut,
    ));

    final formPullX = Tween<double>(
      begin: screenWidth * 0.6,
      end: 0.0,
    ).animate(CurvedAnimation(
      parent: _pullInController,
      curve: Curves.easeOutCubic,
    ));

    final exitX = Tween<double>(
      begin: 0.0,
      end: screenWidth * 0.7,
    ).animate(CurvedAnimation(
      parent: _exitController,
      curve: Curves.easeInCubic,
    ));

    final characterExitX = Tween<double>(
      begin: 24.0,
      end: screenWidth * 0.6,
    ).animate(CurvedAnimation(
      parent: _exitController,
      curve: const Interval(0.3, 1.0, curve: Curves.easeIn),
    ));

    final formScale = Tween<double>(
      begin: 1.0,
      end: 0.92,
    ).animate(CurvedAnimation(
      parent: _exitController,
      curve: const Interval(0.0, 0.5, curve: Curves.easeIn),
    ));

    final formOpacity = Tween<double>(
      begin: 1.0,
      end: 0.0,
    ).animate(CurvedAnimation(
      parent: _exitController,
      curve: const Interval(0.4, 0.9, curve: Curves.easeIn),
    ));

    return AnimatedBuilder(
      animation: Listenable.merge([
        _enterController,
        _pullInController,
        _exitController,
        _armController,
      ]),
      builder: (context, child) {
        double charX;
        double formOffsetX;
        double scale = 1.0;
        double opacity = 1.0;

        if (_exitController.isAnimating || _exitController.isCompleted) {
          charX = characterExitX.value;
          formOffsetX = exitX.value;
          scale = formScale.value;
          opacity = formOpacity.value;
        } else if (_enterController.isAnimating || _enterController.isCompleted) {
          charX = characterEnterX.value;
          formOffsetX = _pullInController.isAnimating || _pullInController.isCompleted
              ? formPullX.value
              : screenWidth * 0.6;
        } else {
          charX = screenWidth * 0.5;
          formOffsetX = screenWidth * 0.6;
        }

        return Stack(
          clipBehavior: Clip.none,
          children: [
            // Form content
            Transform.translate(
              offset: Offset(formOffsetX, 0),
              child: Transform.scale(
                scale: scale,
                alignment: Alignment.center,
                child: Opacity(
                  opacity: opacity,
                  child: Padding(
                    padding: const EdgeInsets.only(top: 200),
                    child: widget.child,
                  ),
                ),
              ),
            ),

            // Character
            Positioned(
              top: MediaQuery.of(context).size.height * 0.22,
              left: charX,
              child: Transform.scale(
                scale: _exitController.isAnimating ? 0.8 : 1.0,
                child: AnimatedCharacter(
                  state: _characterState,
                  armExtend: _armExtend,
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
