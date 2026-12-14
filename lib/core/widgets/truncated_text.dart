import 'package:material_ui/material_ui.dart';

class TruncatedText extends StatefulWidget {
  const TruncatedText(this.data, {super.key, this.style});

  final String data;
  final TextStyle? style;

  @override
  State<TruncatedText> createState() => _TruncatedTextState();
}

class _TruncatedTextState extends State<TruncatedText> {
  bool isTruncated = true;

  @override
  Widget build(BuildContext context) {
    return Material(
      child: InkWell(
        onTap: () => setState(() {
          isTruncated = !isTruncated;
        }),
        child: Text(
          widget.data,
          maxLines: isTruncated ? 3 : 9999,
          overflow: .ellipsis,
          style: widget.style,
        ),
      ),
    );
  }
}
