# Interactive Physics Widget

A Flutter mini-physics simulation where users can drag colored balls into matching colored containers. This project demonstrates advanced drag-and-drop interactions with visual feedback and success states.

## Features

- 🎯 **Draggable Objects**: Colorful balls that can be dragged around the screen
- 🎨 **Color Matching**: Match balls to containers of the same color
- 👆 **Visual Feedback**: Real-time visual cues during dragging
- ✅ **Success States**: Clear indication of correct matches
- ❌ **Incorrect Drop Handling**: Proper handling of mismatched drops
- 📱 **Interactive Physics**: Smooth dragging physics and animations

## Getting Started

### Prerequisites

- Flutter SDK (version 3.0 or higher)
- Dart (version 2.17 or higher)

### Installation

1. Clone this repository:
```bash
git clone https://github.com/your-username/interactive-physics-widget.git
```

2. Navigate to the project directory:
```bash
cd interactive-physics-widget
```

3. Install dependencies:
```bash
flutter pub get
```

4. Run the app:
```bash
flutter run
```

## Usage

The widget provides an interactive physics simulation where users can:

1. **Drag colored balls** around the screen
2. **Drop balls into matching colored containers**
3. **Receive visual feedback** during interactions
4. **See success animations** when correct matches are made

### Basic Implementation

```dart
import 'package:flutter/material.dart';
import 'package:your_package/physics_simulation_widget.dart';

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: Text('Physics Simulation'),
        ),
        body: PhysicsSimulationWidget(),
      ),
    );
  }
}
```

## Features in Detail

### Draggable Colored Balls
- **Multiple Colors**: At least 3 different colored balls (Red, Blue, Green)
- **Smooth Dragging**: Physics-based dragging with realistic movement
- **Visual States**: Different visual states for idle, dragging, and dropped

### Matching Colored Containers
- **Color Coordination**: Containers match the ball colors
- **Drop Targets**: Designated areas for accepting specific colored balls
- **Visual Feedback**: Containers react when balls are dragged over them

### Interactive Feedback
- **During Dragging**: 
  - Ball scale and opacity changes
  - Container highlighting
  - Shadow and elevation effects
- **On Success**:
  - Celebration animations
  - Color confirmation
  - Success messages
- **On Incorrect Drop**:
  - Error feedback
  - Ball return to original position
  - Visual indication of mismatch

## Color Scheme

| Ball Color | Container Color | Hex Code  |
|------------|-----------------|-----------|
| Red        | Red             | #FF5252   |
| Blue       | Blue            | #2196F3   |
| Green      | Green           | #4CAF50   |
| Yellow     | Yellow          | #FFEB3B   |

## Widget Structure

```
lib/
├── main.dart
├── widgets/
│   ├── physics_simulation.dart
│   ├── draggable_ball.dart
│   └── color_container.dart
├── models/
│   └── ball_model.dart
└── utils/
    ├── constants.dart
    └── animations.dart
```

## Implementation Details

### Key Widgets Used
- `Draggable`: For making balls draggable
- `DragTarget`: For creating drop zones
- `AnimatedContainer`: For smooth transitions
- `Transform`: For drag physics effects

### State Management
- Uses Flutter's built-in state management
- Tracks ball positions and match states
- Manages animation controllers

## Example Code Snippet

```dart
// Draggable ball implementation
Draggable(
  data: ballColor,
  feedback: Transform.scale(
    scale: 1.1,
    child: BallWidget(color: ballColor, isDragging: true),
  ),
  childWhenDragging: BallWidget(color: ballColor.withOpacity(0.5)),
  onDragEnd: (details) => _handleDragEnd(details, ballColor),
  child: BallWidget(color: ballColor),
);
```

## Contributing

We welcome contributions! Please feel free to submit pull requests or open issues for bugs and feature requests.

### Development Setup
1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Add tests if applicable
5. Submit a pull request

## License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## Acknowledgments

- Flutter team for excellent drag-and-drop APIs
- Material Design for color and animation inspiration
- Community contributors for feedback and improvements

## Support

If you have any questions or run into issues, please:
1. Check existing GitHub issues
2. Create a new issue with details about your problem
3. Provide Flutter version and device information

---

**Enjoy the interactive physics experience! 🎮**

*Built with ❤️ using Flutter*

https://github.com/user-attachments/assets/4ee1f6f0-2d74-4797-8dca-c00563368358
