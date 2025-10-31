import 'package:flutter/material.dart';
import '../utils/sound_manager.dart';

class SoundSettingsWidget extends StatefulWidget {
  const SoundSettingsWidget({super.key});

  @override
  State<SoundSettingsWidget> createState() => _SoundSettingsWidgetState();
}

class _SoundSettingsWidgetState extends State<SoundSettingsWidget> {
  final SoundManager _sound = SoundManager();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(0.8),
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text(
            'Sound Settings',
            style: TextStyle(
              color: Colors.white,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 20),
          
          // Toggle Sound Effects
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Sound Effects',
                style: TextStyle(color: Colors.white, fontSize: 18),
              ),
              Switch(
                value: _sound.soundEnabled,
                onChanged: (value) {
                  setState(() {
                    _sound.toggleSound();
                  });
                },
                activeColor: Colors.green,
              ),
            ],
          ),
          
          const SizedBox(height: 15),
          
          // Toggle Music
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Background Music',
                style: TextStyle(color: Colors.white, fontSize: 18),
              ),
              Switch(
                value: _sound.musicEnabled,
                onChanged: (value) {
                  setState(() {
                    _sound.toggleMusic();
                  });
                },
                activeColor: Colors.green,
              ),
            ],
          ),
          
          const SizedBox(height: 20),
          
          // Close button
          ElevatedButton(
            onPressed: () => Navigator.pop(context),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blue,
              padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
            ),
            child: const Text(
              'Close',
              style: TextStyle(fontSize: 18),
            ),
          ),
        ],
      ),
    );
  }
}

// Widget để hiển thị nút settings
class SoundSettingsButton extends StatelessWidget {
  const SoundSettingsButton({super.key});

  @override
  Widget build(BuildContext context) {
    return IconButton(
      icon: const Icon(Icons.settings, color: Colors.white),
      iconSize: 32,
      onPressed: () {
        showDialog(
          context: context,
          builder: (context) => Dialog(
            backgroundColor: Colors.transparent,
            child: const SoundSettingsWidget(),
          ),
        );
      },
    );
  }
}