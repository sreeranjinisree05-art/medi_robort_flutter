import 'dart:async';
import 'package:flutter/material.dart';

class RobotControlPage extends StatefulWidget {
  const RobotControlPage({super.key});

  @override
  State<RobotControlPage> createState() => _RobotControlPageState();
}

class _RobotControlPageState extends State<RobotControlPage> {
  Timer? _timer;
  String _lastCommand = 'S';
  bool _isConnected = true;
  double _robotBattery = 85.0;
  double _signalStrength = 90.0;
  final Map<String, Color> _commandColors = {
    'F': Colors.green,
    'B': Colors.orange,
    'L': Colors.blue,
    'R': Colors.blue,
    'S': Colors.red,
  };

  void startMoving(String command) {
    setState(() {
      _lastCommand = command;
    });
    sendCommand(command);

    _timer = Timer.periodic(const Duration(milliseconds: 200), (_) {
      sendCommand(command);
    });
  }

  void stopMoving() {
    _timer?.cancel();
    setState(() {
      _lastCommand = 'S';
    });
    sendCommand('S');
  }

  void sendCommand(String command) {
    debugPrint("Command: $command");
    // 🔴 SEND TO ROBOT (Bluetooth / WiFi)
  }

  void toggleConnection() {
    setState(() {
      _isConnected = !_isConnected;
    });
  }

  Widget _buildStatusIndicator() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(0.8),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.blueAccent, width: 1),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 12,
            height: 12,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: _isConnected ? Colors.green : Colors.red,
              boxShadow: [
                BoxShadow(
                  color: _isConnected ? Colors.green : Colors.red,
                  blurRadius: 8,
                  spreadRadius: 2,
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Text(
            _isConnected ? 'CONNECTED' : 'DISCONNECTED',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 12,
              fontWeight: FontWeight.bold,
              letterSpacing: 1.5,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBatteryIndicator() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(0.8),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.greenAccent, width: 1),
      ),
      child: Row(
        children: [
          Icon(
            Icons.battery_full,
            color: _robotBattery > 20 ? Colors.greenAccent : Colors.redAccent,
            size: 20,
          ),
          const SizedBox(width: 6),
          Text(
            '${_robotBattery.toInt()}%',
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSignalIndicator() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(0.8),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.cyanAccent, width: 1),
      ),
      child: Row(
        children: [
          Icon(Icons.signal_cellular_alt, color: Colors.cyanAccent, size: 20),
          const SizedBox(width: 6),
          Text(
            '${_signalStrength.toInt()}%',
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCommandDisplay() {
    return Container(
      width: 120,
      height: 120,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: RadialGradient(
          colors: [
            _commandColors[_lastCommand]!.withOpacity(0.3),
            _commandColors[_lastCommand]!.withOpacity(0.1),
          ],
          stops: const [0.5, 1.0],
        ),
        border: Border.all(color: _commandColors[_lastCommand]!, width: 3),
      ),
      child: Center(
        child: Text(
          _lastCommand,
          style: TextStyle(
            fontSize: 42,
            fontWeight: FontWeight.bold,
            color: _commandColors[_lastCommand],
            shadows: [
              Shadow(
                color: _commandColors[_lastCommand]!.withOpacity(0.5),
                blurRadius: 20,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget controlButton({
    required IconData icon,
    required String command,
    String? label,
    Color? baseColor,
  }) {
    final bool isActive = _lastCommand == command;
    final Color color = baseColor ?? Colors.blueAccent;

    return GestureDetector(
      onTapDown: (_) => startMoving(command),
      onTapUp: (_) => stopMoving(),
      onTapCancel: () => stopMoving(),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width: 100,
        height: 100,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: isActive
                ? [color.withOpacity(0.9), color]
                : [Colors.grey[800]!, Colors.grey[900]!],
          ),
          boxShadow: [
            BoxShadow(
              color: isActive
                  ? color.withOpacity(0.5)
                  : Colors.black.withOpacity(0.5),
              blurRadius: isActive ? 20 : 10,
              spreadRadius: isActive ? 2 : 0,
              offset: Offset(0, isActive ? 4 : 2),
            ),
          ],
          border: Border.all(
            color: isActive ? color.withOpacity(0.8) : Colors.grey[700]!,
            width: 2,
          ),
        ),
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                size: 36,
                color: isActive ? Colors.white : Colors.grey[400],
              ),
              if (label != null) ...[
                const SizedBox(height: 4),
                Text(
                  label,
                  style: TextStyle(
                    color: isActive ? Colors.white : Colors.grey[400],
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Colors.grey[900]!, Colors.black],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Header
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    IconButton(
                      onPressed: () {},
                      icon: const Icon(Icons.menu, color: Colors.white),
                    ),
                    const Text(
                      "ROBO CONTROL",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 2,
                      ),
                    ),
                    IconButton(
                      onPressed: toggleConnection,
                      icon: Icon(
                        Icons.power_settings_new,
                        color: _isConnected ? Colors.green : Colors.red,
                      ),
                    ),
                  ],
                ),
              ),

              // Status Indicators
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _buildStatusIndicator(),
                    _buildBatteryIndicator(),
                    _buildSignalIndicator(),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // Command Display
              _buildCommandDisplay(),

              const SizedBox(height: 40),

              // Control Pad
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Forward
                    controlButton(
                      icon: Icons.arrow_upward,
                      command: 'F',
                      label: 'FORWARD',
                      baseColor: Colors.greenAccent,
                    ),

                    const SizedBox(height: 20),

                    // Middle Row
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        controlButton(
                          icon: Icons.arrow_back,
                          command: 'L',
                          label: 'LEFT',
                          baseColor: Colors.blueAccent,
                        ),

                        const SizedBox(width: 40),

                        GestureDetector(
                          onTap: () => stopMoving(),
                          child: Container(
                            width: 100,
                            height: 100,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              gradient: RadialGradient(
                                colors: [
                                  Colors.redAccent.withOpacity(0.9),
                                  Colors.redAccent,
                                ],
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.redAccent.withOpacity(0.5),
                                  blurRadius: 20,
                                  spreadRadius: 2,
                                ),
                              ],
                            ),
                            child: const Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.stop, size: 36, color: Colors.white),
                                SizedBox(height: 4),
                                Text(
                                  'STOP',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 10,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),

                        const SizedBox(width: 40),

                        controlButton(
                          icon: Icons.arrow_forward,
                          command: 'R',
                          label: 'RIGHT',
                          baseColor: Colors.blueAccent,
                        ),
                      ],
                    ),

                    const SizedBox(height: 20),

                    // Backward
                    controlButton(
                      icon: Icons.arrow_downward,
                      command: 'B',
                      label: 'BACKWARD',
                      baseColor: Colors.orangeAccent,
                    ),

                    const SizedBox(height: 40),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildActionButton({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 80,
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.black.withOpacity(0.7),
          borderRadius: BorderRadius.circular(15),
          border: Border.all(color: Colors.blueAccent.withOpacity(0.5)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: Colors.blueAccent, size: 24),
            const SizedBox(height: 4),
            Text(
              label,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 10,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNavItem(IconData icon, String label, bool isActive) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(
          icon,
          color: isActive ? Colors.blueAccent : Colors.grey[600],
          size: 24,
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(
            color: isActive ? Colors.blueAccent : Colors.grey[600],
            fontSize: 10,
          ),
        ),
      ],
    );
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
}
