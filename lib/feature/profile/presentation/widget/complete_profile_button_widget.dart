import 'package:flutter/material.dart';
import 'package:gas_flutter/core/constants/app_colors.dart';

class PremiumIncompleteProfileButton extends StatefulWidget {
  final VoidCallback onTap;

  const PremiumIncompleteProfileButton({super.key, required this.onTap});

  @override
  State<PremiumIncompleteProfileButton> createState() =>
      _PremiumIncompleteProfileButtonState();
}

class _PremiumIncompleteProfileButtonState
    extends State<PremiumIncompleteProfileButton> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final primary = AppColors.primaryColor.lightModeColor;
    final onPrimary = AppColors.whiteColor.lightModeColor;

    // Gradient border using primary shades
    final borderGradient = LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [
        primary.withOpacity(0.95),
        primary.withOpacity(0.65),
      ],
    );

    return AnimatedScale(
      scale: _pressed ? 0.98 : 1.0,
      duration: const Duration(milliseconds: 120),
      child: DecoratedBox(
        decoration: BoxDecoration(
          gradient: borderGradient,
          borderRadius: BorderRadius.circular(28),
          boxShadow: [
            BoxShadow(
              color: primary.withOpacity(0.22),
              blurRadius: 24,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(1.2), // border thickness
          child: ClipRRect(
            borderRadius: BorderRadius.circular(26.8),
            child: Stack(
              children: [
                // Solid primary fill
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                  color: primary,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Stack(
                        clipBehavior: Clip.none,
                        children: [
                          Icon(Icons.person_outline,
                              color: onPrimary, size: 18),
                          Positioned(
                            right: -2,
                            top: -2,
                            child: Container(
                              width: 7.5,
                              height: 7.5,
                              decoration: BoxDecoration(
                                color: Colors.red,
                                shape: BoxShape.circle,
                                border: Border.all(color: onPrimary, width: 1),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(width: 8),
                      Flexible(
                        child: Text(
                          'Your profile is incomplete — continue',
                          style: TextStyle(
                            color: onPrimary,
                            fontWeight: FontWeight.w700,
                            fontSize: 13,
                            letterSpacing: 0.2,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Icon(Icons.arrow_forward_ios, color: onPrimary, size: 14),
                    ],
                  ),
                ),

                // Subtle gloss highlight (top fade) — premium but not “animated”
                Positioned.fill(
                  child: IgnorePointer(
                    child: Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.center,
                          colors: [
                            Colors.white.withOpacity(0.14),
                            Colors.transparent,
                          ],
                        ),
                      ),
                    ),
                  ),
                ),

                // Press overlay for tactile feel (no animation loop)
                if (_pressed)
                  Positioned.fill(
                    child: Container(
                      color: Colors.black.withOpacity(0.06),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  void initState() {
    super.initState();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
  }

  @override
  void dispose() {
    super.dispose();
  }
}

// Wrap with this to get ripple + press feedback without adding animations
class PremiumIncompleteProfileCTA extends StatelessWidget {
  final VoidCallback onPressed;

  const PremiumIncompleteProfileCTA({super.key, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return Listener(
      onPointerDown: (_) {
        final state = context
            .findAncestorStateOfType<_PremiumIncompleteProfileButtonState>();
        state?._setPressed(true);
      },
      onPointerUp: (_) {
        final state = context
            .findAncestorStateOfType<_PremiumIncompleteProfileButtonState>();
        state?._setPressed(false);
      },
      onPointerCancel: (_) {
        final state = context
            .findAncestorStateOfType<_PremiumIncompleteProfileButtonState>();
        state?._setPressed(false);
      },
      child: GestureDetector(
        onTapDown: (_) {
          final state = context
              .findAncestorStateOfType<_PremiumIncompleteProfileButtonState>();
        },
        onTapUp: (_) => onPressed(),
        child: PremiumIncompleteProfileButton(onTap: onPressed),
      ),
    );
  }
}

extension on _PremiumIncompleteProfileButtonState {
  void _setPressed(bool v) {
    if (mounted && _pressed != v) {
      setState(() => _pressed = v);
    }
  }
}
