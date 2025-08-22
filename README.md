# Raylib-cpp Project

A simple raylib-cpp project that demonstrates basic window creation and text rendering.

## Prerequisites

- C++ compiler with C++23 support (g++ or clang++)
- Make build system
- macOS with Xcode Command Line Tools (for macOS)

## Project Structure

```
.
├── main.cpp           # Main application source code
├── Makefile          # Build configuration
├── raylib/           # Raylib library source code
├── raylib-cpp/       # Raylib C++ wrapper
└── README.md         # This file
```

## Build Instructions

### Step 1: Build Raylib Library

Before building the main project, you need to compile the raylib library:

```bash
# Navigate to raylib source directory and build the static library
cd raylib/src
make
cd ../..
```

This will create `libraylib.a` in the `raylib/src/` directory.

### Step 2: Build the Project

Once raylib is built, you can build the main project using the provided Makefile:

```bash
# Build the project
make

# Or build everything from scratch (including raylib)
make rebuild
```

### Step 3: Run the Application

```bash
# Run the compiled executable
make run

# Or run directly
./main
```

## Makefile Targets

The Makefile provides several useful targets:

- `make` or `make all` - Build the project
- `make clean` - Remove the executable
- `make clean-raylib` - Clean raylib build files
- `make clean-all` - Clean everything (project + raylib)
- `make run` - Build and run the executable
- `make rebuild` - Clean and rebuild everything from scratch
- `make help` - Show available targets

## Manual Compilation

If you prefer to compile manually without the Makefile:

```bash
# First, build raylib (if not already done)
cd raylib/src && make && cd ../..

# Then compile the main project
g++ -std=c++23 main.cpp -L./raylib/src -lraylib -framework OpenGL -framework IOKit -framework Cocoa -framework CoreVideo -o main
```

## Troubleshooting

### Common Issues

1. **Undefined symbols error**: Make sure raylib is built first by running `make` in `raylib/src/`
2. **Framework not found**: Ensure you have Xcode Command Line Tools installed on macOS
3. **C++23 not supported**: Update your compiler or change to `-std=c++20` in the Makefile

### Dependencies

On macOS, the project links against these frameworks:

- OpenGL
- IOKit
- Cocoa
- CoreVideo

These are typically available with Xcode Command Line Tools.

## What This Project Does

The application creates a 800x600 window and displays "Hello, raylib-cpp!" text. It demonstrates:

- Basic raylib-cpp window creation
- Setting target FPS
- Basic drawing loop with text rendering
- Proper window cleanup

## Next Steps

You can extend this project by:

- Adding sprites and textures
- Implementing game logic
- Adding audio
- Creating multiple scenes
- Adding input handling

Refer to the [raylib documentation](https://www.raylib.com/) and [raylib-cpp examples](https://github.com/RobLoach/raylib-cpp) for more advanced features.
