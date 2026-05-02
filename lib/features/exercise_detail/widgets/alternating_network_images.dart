import 'dart:async';

import 'package:flutter/material.dart';

/// Alterna entre duas URLs (quadros 0 e 1 do free-exercise-db) para simular movimento.
class AlternatingNetworkImages extends StatefulWidget {
  const AlternatingNetworkImages({
    super.key,
    required this.imageUris,
    this.interval = const Duration(milliseconds: 900),
    this.borderRadius = const BorderRadius.all(Radius.circular(20)),
    this.backgroundColor = const Color(0xFFF1F2F4),
    this.fit = BoxFit.contain,
  });

  final List<Uri> imageUris;
  final Duration interval;
  final BorderRadius borderRadius;
  final Color backgroundColor;
  final BoxFit fit;

  @override
  State<AlternatingNetworkImages> createState() =>
      _AlternatingNetworkImagesState();
}

class _AlternatingNetworkImagesState extends State<AlternatingNetworkImages> {
  late int _index;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _index = 0;
    _restartTimer();
  }

  @override
  void didUpdateWidget(covariant AlternatingNetworkImages oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.imageUris.toString() != widget.imageUris.toString() ||
        oldWidget.interval != widget.interval) {
      _restartTimer();
    }
  }

  void _restartTimer() {
    _timer?.cancel();
    if (widget.imageUris.length < 2) return;
    _timer = Timer.periodic(widget.interval, (_) {
      if (!mounted) return;
      setState(() {
        _index = 1 - _index;
      });
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final uris = widget.imageUris;
    if (uris.isEmpty) {
      return const SizedBox.shrink();
    }
    if (uris.length == 1) {
      return _ImageTile(
        uri: uris.single,
        borderRadius: widget.borderRadius,
        backgroundColor: widget.backgroundColor,
        fit: widget.fit,
      );
    }

    return ClipRRect(
      borderRadius: widget.borderRadius,
      child: ColoredBox(
        color: widget.backgroundColor,
        child: AspectRatio(
          aspectRatio: 4 / 3,
          child: AnimatedSwitcher(
            duration: const Duration(milliseconds: 280),
            switchInCurve: Curves.easeOut,
            switchOutCurve: Curves.easeOut,
            child: _ImageTile(
              key: ValueKey<String>('${uris[_index]}'),
              uri: uris[_index],
              borderRadius: BorderRadius.zero,
              backgroundColor: widget.backgroundColor,
              fit: widget.fit,
            ),
          ),
        ),
      ),
    );
  }
}

class _ImageTile extends StatelessWidget {
  const _ImageTile({
    super.key,
    required this.uri,
    required this.borderRadius,
    required this.backgroundColor,
    required this.fit,
  });

  final Uri uri;
  final BorderRadius borderRadius;
  final Color backgroundColor;
  final BoxFit fit;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: borderRadius,
      child: ColoredBox(
        color: backgroundColor,
        child: Image.network(
          uri.toString(),
          fit: fit,
          alignment: Alignment.center,
          gaplessPlayback: true,
          loadingBuilder: (context, child, loadingProgress) {
            if (loadingProgress == null) return child;
            return Center(
              child: SizedBox(
                width: 28,
                height: 28,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  value: loadingProgress.expectedTotalBytes != null
                      ? loadingProgress.cumulativeBytesLoaded /
                            loadingProgress.expectedTotalBytes!
                      : null,
                ),
              ),
            );
          },
          errorBuilder: (context, error, stackTrace) => const Center(
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Text(
                'Não foi possível carregar a imagem.\nVerifique a conexão.',
                textAlign: TextAlign.center,
                style: TextStyle(color: Color(0xFF7A7E86), fontSize: 13),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
