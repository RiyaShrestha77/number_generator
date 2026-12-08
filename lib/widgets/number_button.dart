import 'package:material_ui/material_ui.dart';

class NumberButton extends StatefulWidget {
  final int number;
  final bool isDisabled;
  final VoidCallback onPressed;

  const NumberButton({
    super.key,
    required this.number,
    required this.isDisabled,
    required this.onPressed,
  });

  @override
  State<NumberButton> createState() => _NumberButtonState();
}

class _NumberButtonState extends State<NumberButton> {
  bool _isPressed = false;

  void _setPressed(bool value) {
    if (widget.isDisabled) return;
    setState(() => _isPressed = value);
  }

  @override
  Widget build(BuildContext context) {
    final BorderRadius borderRadius = BorderRadius.circular(18);
    final Color surfaceColor = widget.isDisabled
        ? const Color.fromARGB(255, 255, 201, 179)
        : (_isPressed ? const Color.fromARGB(255, 255, 141, 79) : Colors.amber[200]!);
    final Color borderColor =
        widget.isDisabled ? Colors.black26 : Colors.black87;
    final Color numberColor =
        widget.isDisabled ? Colors.black45 : Colors.black87;
    final Color hintColor =
        widget.isDisabled ? Colors.black38 : Colors.black54;

    return Semantics(
      button: true,
      enabled: !widget.isDisabled,
      label: 'Choose number ${widget.number}',
      child: AnimatedScale(
        scale: _isPressed ? 0.97 : 1.0,
        duration: const Duration(milliseconds: 90),
        curve: Curves.easeOut,
        child: SizedBox(
          height: 130,
          child: Material(
            color: surfaceColor,
            borderRadius: borderRadius,
            elevation: widget.isDisabled ? 0 : (_isPressed ? 1 : 4),
            shadowColor: Colors.black26,
            child: InkWell(
              onTap: widget.isDisabled ? null : widget.onPressed,
              onHighlightChanged: _setPressed,
              borderRadius: borderRadius,
              child: Container(
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  borderRadius: borderRadius,
                  border: Border.all(
                    color: borderColor,
                    width: 2,
                  ),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      '${widget.number}',
                      style: TextStyle(
                        fontSize: 38,
                        fontWeight: FontWeight.w800,
                        color: numberColor,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      widget.isDisabled ? 'DONE' : 'TAP',
                      style: TextStyle(
                        fontSize: 11,
                        letterSpacing: 1.5,
                        fontWeight: FontWeight.w600,
                        color: hintColor,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}