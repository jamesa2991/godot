# 🧪 Chemistry Quest

A totally legal chemistry-themed 2D platformer where you collect crystals for... research purposes! Built with Godot 4.2.

## ✨ Features

- **Hazmat Hero** - Play as a scientist in a yellow hazmat suit! 🧑‍🔬
- **Crystal Collection** - Collect glowing green crystals (for science!) 💎
- **Climbable Ladders** - Climb up and down wooden ladders! 🪜
- **One-Way Platforms** - Jump up through platforms from below! 🔼
- **Smooth Movement** - Left/Right movement with realistic physics
- **Jump Mechanics** - Space bar to jump with realistic gravity
- **Desert Environment** - New Mexico-inspired sandy landscape 🏜️
- **Bobbing Crystals** - Animated collectibles that bob up and down
- **Camera Follow** - Smooth camera tracking
- **Multiple Platforms** - Jump between platforms to collect all crystals

## 🎮 Controls

| Key | Action |
|-----|--------|
| `A` or `←` | Move Left |
| `D` or `→` | Move Right |
| `W`, `↑`, or `SPACE` | Jump / Climb Up (on ladder) |
| `S` or `↓` | Climb Down (on ladder) |
| `ESC` | Quit |

## 🚀 How to Run

### Prerequisites

- [Godot 4.2+](https://godotengine.org/download) installed

### Running the Game

1. **Open Godot Engine**
2. **Import Project**:
   - Click "Import"
   - Navigate to this project folder
   - Select `project.godot`
   - Click "Import & Edit"
3. **Run the Game**:
   - Press `F5` or click the Play button (▶️)
   - Enjoy!

### Alternative: Command Line

```bash
# Navigate to project directory
cd godot-platformer

# Run with Godot (if in PATH)
godot --path . 

# Or specify Godot executable path
/path/to/Godot.app/Contents/MacOS/Godot --path .
```

## 📁 Project Structure

```
godot-platformer/
├── project.godot           # Godot project configuration
├── icon.svg               # Project icon
├── scenes/
│   ├── main.tscn         # Main game scene with platforms
│   └── player.tscn       # Player character scene
├── scripts/
│   └── player.gd         # Player movement script
└── assets/               # (Empty - add your sprites here!)
```

## 🎨 Customization Ideas

### Easy Modifications:

1. **Change Player Speed**
   - Edit `SPEED` in `scripts/player.gd` (default: 300)

2. **Change Jump Height**
   - Edit `JUMP_VELOCITY` in `scripts/player.gd` (default: -400)

3. **Change Gravity**
   - Edit in `project.godot` under `[physics]` (default: 980)

4. **Change Colors**
   - Player: Blue rectangle in `player.tscn`
   - Platforms: Brown rectangles in `main.tscn`
   - Background: Light blue in `main.tscn`

### Add More Features:

- **Double Jump**: Track jump count in player script
- **Collectibles**: Add coin/star pickups
- **Enemies**: Create enemy scenes with patrol behavior
- **Power-ups**: Speed boost, higher jumps, etc.
- **Multiple Levels**: Create more scene files
- **Animations**: Replace ColorRect with animated sprites
- **Sounds**: Add jump/landing sound effects
- **Particles**: Jump dust, landing effects

## 🔧 Development Tips

### Adding Sprites

1. Add your sprite images to `assets/` folder
2. In Godot, replace `ColorRect` nodes with `Sprite2D` nodes
3. Drag your sprite onto the `Texture` property

### Creating New Levels

1. Duplicate `main.tscn` → `level2.tscn`
2. Rearrange platforms
3. Change main scene in `project.godot`

### Debugging

- **F7**: Step through code line by line
- **Print statements**: Use `print("Debug:", variable)`
- **Remote inspector**: Check values while game runs

## 🎓 Learning Resources

- [Godot Official Docs](https://docs.godotengine.org/)
- [GDScript Basics](https://docs.godotengine.org/en/stable/tutorials/scripting/gdscript/gdscript_basics.html)
- [2D Movement Tutorial](https://docs.godotengine.org/en/stable/tutorials/2d/2d_movement.html)

## 🐛 Troubleshooting

**Player falls through floor:**
- Check collision layers in Inspector
- Player should be on layer 1
- Platforms should be on layer 2

**Can't jump:**
- Make sure you're pressing Space/W/↑
- Check that player is on the floor (`is_on_floor()`)

**Camera doesn't follow:**
- Camera2D should be child of Player node
- `position_smoothing_enabled` should be true

## 📝 License

MIT License - Feel free to use this as a starting point for your own games!

## 🎉 Credits

Built with ❤️ using [Godot Engine](https://godotengine.org/)

---

**Have fun making games!** 🎮✨

