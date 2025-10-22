import 'package:flutter/material.dart';
import '../../../core/app_export.dart';

class AnimatedIndicatorButton extends StatefulWidget {
  final Offset position;
  final bool isDragging;

  const AnimatedIndicatorButton({
    Key? key,
    required this.position,
    this.isDragging = false,
  }) : super(key: key);

  @override
  _AnimatedIndicatorButtonState createState() => _AnimatedIndicatorButtonState();
}

class _AnimatedIndicatorButtonState extends State<AnimatedIndicatorButton>
    with TickerProviderStateMixin {
  late AnimationController _scaleController;
  late AnimationController _pulseController;
  late Animation<double> _scaleAnimation;
  late Animation<double> _pulseAnimation;

  @override
  void initState() {
    super.initState();
    _scaleController = AnimationController(
      duration: Duration(milliseconds: 200),
      vsync: this,
    );
    _pulseController = AnimationController(
      duration: Duration(milliseconds: 1500),
      vsync: this,
    );
    
    _scaleAnimation = Tween<double>(
      begin: 1.0,
      end: 1.2,
    ).animate(CurvedAnimation(
      parent: _scaleController,
      curve: Curves.easeInOut,
    ));
    
    _pulseAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _pulseController,
      curve: Curves.easeInOut,
    ));
    
    // Start pulse animation
    _pulseController.repeat(reverse: true);
  }

  @override
  void didUpdateWidget(AnimatedIndicatorButton oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isDragging != oldWidget.isDragging) {
      if (widget.isDragging) {
        _scaleController.forward();
        _pulseController.stop();
      } else {
        _scaleController.reverse();
        _pulseController.repeat(reverse: true);
      }
    }
  }

  @override
  void dispose() {
    _scaleController.dispose();
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Transform.translate(
      offset: widget.position,
      child: AnimatedBuilder(
        animation: Listenable.merge([_scaleAnimation, _pulseAnimation]),
        builder: (context, child) {
          return Transform.scale(
            scale: _scaleAnimation.value,
              child: Container(
                width: 110.h,
                height: 110.h,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  boxShadow: [
                    // BoxShadow(
                    //   color: Color(0xFF2196F3).withOpacity(0.4 + (_pulseAnimation.value * 0.3)),
                    //   blurRadius: 15.h + (_pulseAnimation.value * 5.h),
                    //   offset: Offset(0, 5.h),
                    // ),
                    BoxShadow(
                      color: Colors.black.withOpacity(0.15),
                      blurRadius: 10.h,
                      offset: Offset(0, 3.h),
                    ),
                  ],
                ),
                child: Center(
                  child: CustomImageView(
                    imagePath: ImageConstant.imgMoodButton,
                    height: 200.h,
                    width: 200.h,
                    fit: BoxFit.contain,
                  ),
                ),
              ),
          );
        },
      ),
    );
  }
}
