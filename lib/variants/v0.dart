import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class V0 extends StatefulWidget {
  const V0({super.key});

  @override
  State<V0> createState() => _V0State();
}

class _V0State extends State<V0> {
  double _width = 150;
  double _height = 150;
  double _topRightRadius = 20;

  late TextEditingController _widthController;
  late TextEditingController _heightController;
  late TextEditingController _radiusController;

  @override
  void initState() {
    super.initState();
    _widthController = TextEditingController(text: _width.toStringAsFixed(2));
    _heightController = TextEditingController(text: _height.toStringAsFixed(2));
    _radiusController = TextEditingController(text: _topRightRadius.toStringAsFixed(2));
  }

  @override
  void dispose() {
    _widthController.dispose();
    _heightController.dispose();
    _radiusController.dispose();
    super.dispose();
  }

  void _updateFromTextField(TextEditingController controller, void Function(double) apply) {
    final text = controller.text.trim();
    if (text.isEmpty) return;

    final value = double.tryParse(text.replaceAll(',', '.'));
    if (value == null) return;

    apply(value);
  }

  @override
  Widget build(BuildContext context) {
    const minSize = 10.0;
    const maxSize = 400.0;
    const minRadius = 0.0;
    const maxRadius = 200.0;

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          const Text('Width:'),
          Row(
            children: [
              Expanded(
                child: Slider(
                  value: _width.clamp(minSize, maxSize),
                  min: minSize,
                  max: maxSize,
                  onChanged: (v) {
                    setState(() {
                      _width = v;
                      _widthController.text = v.toStringAsFixed(2);
                    });
                  },
                ),
              ),
              const SizedBox(width: 8),
              SizedBox(
                width: 80,
                child: TextField(
                  controller: _widthController,
                  keyboardType: const TextInputType.numberWithOptions(decimal: true),
                  inputFormatters: [
                    FilteringTextInputFormatter.allow(RegExp(r'^[0-9]*[.,]?[0-9]*$'))
                  ],
                  decoration: const InputDecoration(
                    border: OutlineInputBorder(),
                    isDense: true,
                    contentPadding: EdgeInsets.symmetric(horizontal: 8, vertical: 10),
                  ),
                  onSubmitted: (_) {
                    _updateFromTextField(_widthController, (val) {
                      setState(() {
                        _width = val.clamp(minSize, maxSize);
                        _widthController.text = _width.toStringAsFixed(2);
                      });
                    });
                  },
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),

          const Text('Height:'),
          Row(
            children: [
              Expanded(
                child: Slider(
                  value: _height.clamp(minSize, maxSize),
                  min: minSize,
                  max: maxSize,
                  onChanged: (v) {
                    setState(() {
                      _height = v;
                      _heightController.text = v.toStringAsFixed(2);
                    });
                  },
                ),
              ),
              const SizedBox(width: 8),
              SizedBox(
                width: 80,
                child: TextField(
                  controller: _heightController,
                  keyboardType: const TextInputType.numberWithOptions(decimal: true),
                  inputFormatters: [
                    FilteringTextInputFormatter.allow(RegExp(r'^[0-9]*[.,]?[0-9]*$'))
                  ],
                  decoration: const InputDecoration(
                    border: OutlineInputBorder(),
                    isDense: true,
                    contentPadding: EdgeInsets.symmetric(horizontal: 8, vertical: 10),
                  ),
                  onSubmitted: (_) {
                    _updateFromTextField(_heightController, (val) {
                      setState(() {
                        _height = val.clamp(minSize, maxSize);
                        _heightController.text = _height.toStringAsFixed(2);
                      });
                    });
                  },
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),

          const Text('Radius:'),
          Row(
            children: [
              Expanded(
                child: Slider(
                  value: _topRightRadius.clamp(minRadius, maxRadius),
                  min: minRadius,
                  max: maxRadius,
                  onChanged: (v) {
                    setState(() {
                      _topRightRadius = v;
                      _radiusController.text = v.toStringAsFixed(2);
                    });
                  },
                ),
              ),
              const SizedBox(width: 8),
              SizedBox(
                width: 80,
                child: TextField(
                  controller: _radiusController,
                  keyboardType: const TextInputType.numberWithOptions(decimal: true),
                  inputFormatters: [
                    FilteringTextInputFormatter.allow(RegExp(r'^[0-9]*[.,]?[0-9]*$'))
                  ],
                  decoration: const InputDecoration(
                    border: OutlineInputBorder(),
                    isDense: true,
                    contentPadding: EdgeInsets.symmetric(horizontal: 8, vertical: 10),
                  ),
                  onSubmitted: (_) {
                    _updateFromTextField(_radiusController, (val) {
                      setState(() {
                        _topRightRadius = val.clamp(minRadius, maxRadius);
                        _radiusController.text = _topRightRadius.toStringAsFixed(2);
                      });
                    });
                  },
                ),
              ),
            ],
          ),

          const SizedBox(height: 20),

          Center(
            child: Container(
              width: _width,
              height: _height,
              decoration: BoxDecoration(
                color: Colors.red,
                borderRadius: BorderRadius.only(
                  topRight: Radius.circular(_topRightRadius),
                ),
              ),
            ),
          ),

          const SizedBox(height: 24),
        ],
      ),
    );
  }
}
