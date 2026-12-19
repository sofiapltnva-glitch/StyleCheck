1. Visual Studio: File > New > Project > Empty Project (C++), save INSIDE this folder as "StyleDemo" (solution dir = this folder).
   Add src/main.cpp (Add > Existing Item). Directory.Build.props (PowerShell check, no Python needed) enables /W4, /WX and the pre-build check automatically.
2. Demo 1 (style): in main.cpp change "while (count > 0)" to "while(count > 0)" and indent a line with a tab -> Rebuild, script stops build.
3. Fix style. Demo 2 (C4305): change 0.1f to 0.1 -> Rebuild, MSVC stops with C4305.
4. Restore 0.1f -> Rebuild succeeds.
