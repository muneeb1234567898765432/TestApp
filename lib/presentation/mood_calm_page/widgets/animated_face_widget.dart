import 'package:flutter/material.dart';
import '../../../core/app_export.dart';

class AnimatedFaceWidget extends StatefulWidget {
  final String mood;
  final Color faceColor;
  final double angle;

  const AnimatedFaceWidget({
    Key? key,
    required this.mood,
    required this.faceColor,
    required this.angle,
  }) : super(key: key);

  @override
  _AnimatedFaceWidgetState createState() => _AnimatedFaceWidgetState();
}

class _AnimatedFaceWidgetState extends State<AnimatedFaceWidget>
    with TickerProviderStateMixin {
  late AnimationController _fadeController;
  late AnimationController _scaleController;
  late Animation<double> _fadeAnimation;
  late Animation<double> _scaleAnimation;
  String _currentFaceImage = ImageConstant.imgFace1;
  String _nextFaceImage = ImageConstant.imgFace2;

  // Face images mapping based on mood/angle
  final List<String> _faceImages = [
    ImageConstant.imgFace1,
    ImageConstant.imgFace2, 
    ImageConstant.imgFace3,
    ImageConstant.imgFace4,
  ];

  @override
  void initState() {
    super.initState();
    _fadeController = AnimationController(
      duration: Duration(milliseconds: 300),
      vsync: this,
    );
    _scaleController = AnimationController(
      duration: Duration(milliseconds: 300),
      vsync: this,
    );
    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _fadeController,
      curve: Curves.easeInOut,
    ));
    _scaleAnimation = Tween<double>(
      begin: 0.8,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _scaleController,
      curve: Curves.elasticOut,
    ));
  }

  @override
  void didUpdateWidget(AnimatedFaceWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.angle != widget.angle) {
      _updateFaceImage();
    }
  }

  void _updateFaceImage() {
    // Map angle to face image index
    int faceIndex = _getFaceIndexFromAngle(widget.angle);
    String newFaceImage = _faceImages[faceIndex];
    
    if (newFaceImage != _currentFaceImage) {
      setState(() {
        _nextFaceImage = newFaceImage;
      });
      
      // Start fade and scale animations
      _fadeController.forward();
      _scaleController.forward().then((_) {
        setState(() {
          _currentFaceImage = _nextFaceImage;
        });
        _fadeController.reset();
        _scaleController.reset();
      });
    }
  }

  int _getFaceIndexFromAngle(double angle) {
    // Normalize angle to 0-360
    double normalizedAngle = angle % 360;
    if (normalizedAngle < 0) normalizedAngle += 360;
    
    // Map angle to face index based on mood mapping:
    // Peaceful (0°): face1.png
    // Happy (90°): face2.png  
    // Content (180°): face3.png.png
    // Calm (270°): face4.png.png
    if (normalizedAngle >= 0 && normalizedAngle < 90) {
      return 0; // face1.png - Peaceful
    } else if (normalizedAngle >= 90 && normalizedAngle < 180) {
      return 1; // face2.png - Happy
    } else if (normalizedAngle >= 180 && normalizedAngle < 270) {
      return 2; // face3.png.png - Content
    } else {
      return 3; // face4.png.png - Calm
    }
  }

  @override
  void dispose() {
    _fadeController.dispose();
    _scaleController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 120.h,
      height: 120.h,
      child: Stack(
        children: [
          // Current face image - no container, just the image
          Center(
            child: CustomImageView(
              imagePath: _currentFaceImage,
              height: 100.h,
              width: 100.h,
              fit: BoxFit.contain,
            ),
          ),
          // Next face image with fade and scale animation
          AnimatedBuilder(
            animation: Listenable.merge([_fadeAnimation, _scaleAnimation]),
            builder: (context, child) {
              return Transform.scale(
                scale: _scaleAnimation.value,
                child: Opacity(
                  opacity: _fadeAnimation.value,
                  child: Center(
                    child: CustomImageView(
                      imagePath: _nextFaceImage,
                      height: 100.h,
                      width: 100.h,
                      fit: BoxFit.contain,
                    ),
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
