#include "raylib-cpp/src/raylib-cpp.hpp"

auto main() -> int
{
  raylib::Window window(800, 600, "raylib-cpp example");
  window.SetTargetFPS(60);

  while (!window.ShouldClose())
  {
    window.BeginDrawing();
    window.ClearBackground(RAYWHITE);
    raylib::DrawText("Hello, raylib-cpp!", 190, 200, 20, LIGHTGRAY);
    window.EndDrawing();
  }

  return 0;
}