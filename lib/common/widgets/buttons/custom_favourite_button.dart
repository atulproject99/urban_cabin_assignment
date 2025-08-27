import 'package:flutter/cupertino.dart';

import '../../constants/duration_constants.dart';
import '../../theme/app_colors.dart';
import 'custom_icon_button.dart';

class CustomFavouriteButton extends StatefulWidget {
  final bool isFavourite;
  final GestureTapCallback? onTap;
  final Color? color;

  const CustomFavouriteButton({
    super.key,
    this.isFavourite = false,
    this.onTap,
    this.color = AppColors.black,
  });

  @override
  State<CustomFavouriteButton> createState() => CustomFavouriteButtonState();
}

class CustomFavouriteButtonState extends State<CustomFavouriteButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;
  bool _isFavourite = false;

  @override
  void initState() {
    super.initState();
    _isFavourite = widget.isFavourite;
    _animationController = AnimationController(
      vsync: this,
      duration: DurationConstants.ms400,
    );

    _scaleAnimation = Tween<double>(begin: 1, end: 1.15).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.linear),
    );
  }

  @override
  void didUpdateWidget(covariant CustomFavouriteButton oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isFavourite != oldWidget.isFavourite) {
      setState(() {
        _animate();
      });
    }
  }

  /// Method to animate the button and toggle the favorite state.
  void _animate() {
    if (widget.isFavourite) {
      _animationController.forward().then((_) {
        setState(() {
          _isFavourite = true;
        });
        _animationController.reverse();
      });
    } else {
      setState(() {
        _isFavourite = false;
      });
    }
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animationController,
      builder: (context, child) {
        return Transform.scale(
          scale: _scaleAnimation.value,
          child: CustomIconButton(
            onTap: widget.onTap,
            iconData:
                _isFavourite
                    ? CupertinoIcons.suit_heart_fill
                    : CupertinoIcons.suit_heart,
            color: _isFavourite ? AppColors.blue : widget.color,
          ),
        );
      },
    );
  }
}
