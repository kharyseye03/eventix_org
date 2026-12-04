import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../core/constants/constants.dart';

/// Saisie du code de vérification : une case par chiffre.
///
/// Un seul champ invisible reçoit la saisie et les cases ne font que l'afficher :
/// le collage, l'effacement et le remplissage automatique du SMS marchent tout seuls.
class OtpInput extends StatefulWidget {
  const OtpInput({super.key, required this.onChanged, this.length = 6});

  final ValueChanged<String> onChanged;
  final int length;

  @override
  State<OtpInput> createState() => _OtpInputState();
}

class _OtpInputState extends State<OtpInput> {
  final _controller = TextEditingController();
  final _focusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    // Redessine les cases quand le champ prend ou perd le focus (case active)
    _focusNode.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final code = _controller.text;
    final activeIndex = _focusNode.hasFocus ? code.length : -1;

    return SizedBox(
      height: AppDimens.otpBoxHeight,
      child: Stack(
        children: [
          ExcludeSemantics(
            child: Row(
              children: [
                for (var i = 0; i < widget.length; i++) ...[
                  if (i > 0) const SizedBox(width: AppDimens.spaceS),
                  Expanded(
                    child: _DigitBox(
                      digit: i < code.length ? code[i] : '',
                      active: i == activeIndex,
                    ),
                  ),
                ],
              ],
            ),
          ),
          // Champ réel, transparent, posé sur les cases pour capter le toucher
          Positioned.fill(
            child: TextField(
              controller: _controller,
              focusNode: _focusNode,
              autofocus: true,
              keyboardType: TextInputType.number,
              autofillHints: const [AutofillHints.oneTimeCode],
              inputFormatters: [
                FilteringTextInputFormatter.digitsOnly,
                LengthLimitingTextInputFormatter(widget.length),
              ],
              showCursor: false,
              enableInteractiveSelection: false,
              style: const TextStyle(color: Colors.transparent),
              decoration: const InputDecoration(
                filled: false,
                border: InputBorder.none,
                enabledBorder: InputBorder.none,
                focusedBorder: InputBorder.none,
                counterText: '',
                labelText: AppStrings.otpFieldLabel,
                labelStyle: TextStyle(color: Colors.transparent),
                floatingLabelBehavior: FloatingLabelBehavior.never,
              ),
              onChanged: (value) {
                setState(() {});
                widget.onChanged(value);
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _DigitBox extends StatelessWidget {
  const _DigitBox({required this.digit, required this.active});

  final String digit;
  final bool active;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: MediaQuery.disableAnimationsOf(context)
          ? Duration.zero
          : AppDurations.fast,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: active ? AppColors.primarySurface : AppColors.surface,
        borderRadius: BorderRadius.circular(AppDimens.radiusM),
        border: Border.all(
          color: active ? AppColors.primary : AppColors.border,
          width: active ? AppDimens.borderWidthFocused : AppDimens.borderWidth,
        ),
      ),
      child: Text(digit, style: AppTextStyles.otpDigit),
    );
  }
}
