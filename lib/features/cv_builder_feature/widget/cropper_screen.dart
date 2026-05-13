part of 'edit_resume_section.dart';

// Simple image cropper screen with movable/resizable crop box
class CropperScreen extends StatefulWidget {
  final Uint8List imageBytes;
  const CropperScreen({super.key, required this.imageBytes});

  @override
  State<CropperScreen> createState() => _CropperScreenState();
}

class _CropperScreenState extends State<CropperScreen> {
  late img.Image _decoded;
  // crop rect in local displayed coordinates
  Rect? _cropRect;
  Size _imageDisplaySize = Size.zero;

  @override
  void initState() {
    super.initState();
    _decoded = img.decodeImage(widget.imageBytes)!;
  }

  void _initCropRectIfNeeded() {
    if (_cropRect != null || _imageDisplaySize == Size.zero) return;
    final w = _imageDisplaySize.width;
    final h = _imageDisplaySize.height;
    final rectW = w * 0.7;
    final rectH = h * 0.7;
    _cropRect = Rect.fromLTWH((w - rectW) / 2, (h - rectH) / 2, rectW, rectH);
  }

  Offset? _lastPan;
  void _onPanStart(DragStartDetails d) {
    _lastPan = d.localPosition;
  }

  void _onPanUpdate(DragUpdateDetails d) {
    if (_cropRect == null) return;
    final delta = d.localPosition - (_lastPan ?? d.localPosition);
    _lastPan = d.localPosition;
    setState(() {
      _cropRect = _cropRect!.translate(delta.dx, delta.dy);
      // constrain
      _cropRect = _constrainRect(_cropRect!);
    });
  }

  Rect _constrainRect(Rect r) {
    final w = _imageDisplaySize.width;
    final h = _imageDisplaySize.height;
    double left = r.left.clamp(0.0, w - 10);
    double top = r.top.clamp(0.0, h - 10);
    double right = r.right.clamp(10.0, w);
    double bottom = r.bottom.clamp(10.0, h);
    final minW = 20.0, minH = 20.0;
    if (right - left < minW) right = left + minW;
    if (bottom - top < minH) bottom = top + minH;
    return Rect.fromLTRB(left, top, right, bottom);
  }

  // Handle corner drag to resize
  void _onHandleDrag(DragUpdateDetails d, String handle) {
    if (_cropRect == null) return;
    setState(() {
      Rect r = _cropRect!;
      if (handle == 'tl') {
        r = Rect.fromLTRB(
          r.left + d.delta.dx,
          r.top + d.delta.dy,
          r.right,
          r.bottom,
        );
      } else if (handle == 'tr') {
        r = Rect.fromLTRB(
          r.left,
          r.top + d.delta.dy,
          r.right + d.delta.dx,
          r.bottom,
        );
      } else if (handle == 'bl') {
        r = Rect.fromLTRB(
          r.left + d.delta.dx,
          r.top,
          r.right,
          r.bottom + d.delta.dy,
        );
      } else if (handle == 'br') {
        r = Rect.fromLTRB(
          r.left,
          r.top,
          r.right + d.delta.dx,
          r.bottom + d.delta.dy,
        );
      }
      _cropRect = _constrainRect(r);
    });
  }

  Future<Uint8List?> _performCrop() async {
    if (_cropRect == null || _imageDisplaySize == Size.zero) return null;
    final dispW = _imageDisplaySize.width;
    final dispH = _imageDisplaySize.height;
    // compute scale from displayed image to original pixels
    final scaleX = _decoded.width / dispW;
    final scaleY = _decoded.height / dispH;
    final left = (_cropRect!.left * scaleX).round().clamp(
      0,
      _decoded.width - 1,
    );
    final top = (_cropRect!.top * scaleY).round().clamp(0, _decoded.height - 1);
    final cropW = (_cropRect!.width * scaleX).round().clamp(
      1,
      _decoded.width - left,
    );
    final cropH = (_cropRect!.height * scaleY).round().clamp(
      1,
      _decoded.height - top,
    );

    final cropped = img.copyCrop(
      _decoded,
      x: left,
      y: top,
      width: cropW,
      height: cropH,
    );
    final jpg = img.encodeJpg(cropped, quality: 85);
    return Uint8List.fromList(jpg);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Crop Image'),
        backgroundColor: const Color(0xffff6900),
        actions: [
          TextButton(
            onPressed: () async {
              final cropped = await _performCrop();
              Navigator.of(context).pop(cropped);
            },
            child: const Text('Done', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final maxW = constraints.maxWidth;
          final maxH = constraints.maxHeight;
          // calculate display size preserving aspect ratio
          final imgAspect = _decoded.width / _decoded.height;
          double dispW = maxW;
          double dispH = dispW / imgAspect;
          if (dispH > maxH) {
            dispH = maxH;
            dispW = dispH * imgAspect;
          }
          _imageDisplaySize = Size(dispW, dispH);
          _initCropRectIfNeeded();

          return Center(
            child: Container(
              width: dispW,
              height: dispH,
              color: Colors.black,
              child: Stack(
                children: [
                  Positioned.fill(
                    child: Image.memory(widget.imageBytes, fit: BoxFit.contain),
                  ),
                  if (_cropRect != null) ...[
                    // dark overlay
                    Positioned.fill(
                      child: IgnorePointer(
                        ignoring: true,
                        child: CustomPaint(
                          painter: _OverlayPainter(rect: _cropRect!),
                        ),
                      ),
                    ),
                    // draggable crop rect
                    Positioned(
                      left: _cropRect!.left,
                      top: _cropRect!.top,
                      width: _cropRect!.width,
                      height: _cropRect!.height,
                      child: GestureDetector(
                        onPanStart: _onPanStart,
                        onPanUpdate: _onPanUpdate,
                        child: Container(
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.white, width: 2),
                            color: Colors.transparent,
                          ),
                          child: Stack(
                            children: [
                              // corner handles
                              _buildHandle(Alignment.topLeft, 'tl'),
                              _buildHandle(Alignment.topRight, 'tr'),
                              _buildHandle(Alignment.bottomLeft, 'bl'),
                              _buildHandle(Alignment.bottomRight, 'br'),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildHandle(Alignment alignment, String id) {
    return Align(
      alignment: alignment,
      child: GestureDetector(
        behavior: HitTestBehavior.translucent,
        onPanUpdate: (d) => _onHandleDrag(d, id),
        child: Container(
          width: 20,
          height: 20,
          margin: const EdgeInsets.all(4),
          decoration: BoxDecoration(
            color: Colors.white,
            shape: BoxShape.circle,
            border: Border.all(color: Colors.black26),
          ),
        ),
      ),
    );
  }
}

class _OverlayPainter extends CustomPainter {
  final Rect rect;
  _OverlayPainter({required this.rect});
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = Colors.black.withOpacity(0.6);
    final path = Path()..addRect(Rect.fromLTWH(0, 0, size.width, size.height));
    path.addRect(rect);
    canvas.drawPath(
      Path.combine(PathOperation.difference, path, Path()..addRect(rect)),
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant _OverlayPainter old) => old.rect != rect;
}
