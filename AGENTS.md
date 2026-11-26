# Repository Guidelines

## Project structure

InnerWay is a bilingual Qt Quick application. Application startup lives in `src/main.cpp`. The C++ `AppController` exposes catalog, language, favorites, and journal data to QML. Put screens in `qml/` and reusable controls in `qml/components/`. Register new QML files in the `qt_add_qml_module` list in `CMakeLists.txt` so the application can load them.

## Build and run

Use CMake 3.21+, a C++17 compiler, and Qt 6.5+ with Quick and Quick Controls 2. From a Qt developer prompt, run these commands at the repository root. Adjust the Qt path to match your kit.

~~~powershell
cmake -S . -B build -G Ninja -DCMAKE_PREFIX_PATH=C:/Qt/6.8.0/msvc2022_64
cmake --build build
.\build\innerway.exe
~~~

These commands configure a Ninja build, compile the application, and launch it on Windows. For Android, open `CMakeLists.txt` in Qt Creator and run with an Android kit.

## Style and localization

Use four spaces for indentation. Follow `AppController` for C++ naming: PascalCase types, lowerCamelCase methods, and `m_` prefixes for private fields. Name page components like `JournalPage.qml`. Add interface labels in both languages to `data/ui.json`. Keep IDs consistent between the Ukrainian `data/catalog.json` and English `data/catalog_en.json` so saved favorites resolve after switching languages.

## Testing

The project defines no automated test target. Build and exercise the affected screen. For catalog changes, favorite an entry, switch languages, and confirm the same entry displays its translated text. For persistence changes, save a sample journal entry and verify it survives a restart.

## Commits and pull requests

Use a short commit subject identifying the behavior changed. In the pull request, explain the user-visible effect, link any related issue, and record the platform and checks performed. Include a screenshot for layout changes.
