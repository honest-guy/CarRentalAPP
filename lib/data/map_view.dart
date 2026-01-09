import 'package:flutter/material.dart';

class MapView1 extends StatelessWidget {
  const MapView1({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: double.infinity,
      color: const Color(0xFFE5E5E5), // light map grey
      child: Stack(
        children: [
          Positioned(
            top: 100,
            left: 40,
            child: _road(),
          ),
          Positioned(
            bottom: 160,
            right: 60,
            child: _road(),
          ),
          const Center(
            child: Icon(
              Icons.location_pin,
              size: 48,
              color: Colors.red,
            ),
          ),
          const Positioned(
            bottom: 120,
            left: 0,
            right: 0,
            child: Center(
              child: Text(
                "Map Placeholder",
                style: TextStyle(
                  color: Colors.black54,
                  fontSize: 14,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _road() {
    return Container(
      width: 120,
      height: 6,
      decoration: BoxDecoration(
        color: Colors.white70,
        borderRadius: BorderRadius.circular(4),
      ),
    );
  }
}

