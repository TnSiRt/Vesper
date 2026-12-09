cd ~/lifeOS/android/vesper
git init -b main

cat << 'EOF' > .gitignore
.DS_Store
.dart_tool/
.flutter-plugins
.flutter-plugins-dependencies
.packages
.pub-preload-cache/
.pub/
build/
.idea/
*.iml
*.jks
*.keystore
key.properties
local.properties
EOF

cat << 'EOF' > README.md
# 📄 Vesper — Android PDF Reader (Flutter)

Lightweight, minimalist PDF document reader built with **Flutter** and **Dart**, focused on fast local file access via Android Storage Access Framework (SAF) and smooth native PDF rendering.

## ✨ Features

- **System File Picker Integration:** Seamless selection of `.pdf` documents from device storage using Android's native document provider (`file_picker`).
- **Native PDF Rendering:** Hardware-accelerated page rendering and navigation powered by `flutter_pdfview`.
- **Clean Separation of Concerns:** File system operations and document picking logic are decoupled into a dedicated module (`lib/file_work.dart`) separate from UI presentation (`lib/main.dart`).

## 🛠️ Tech Stack

| Technology | Purpose |
| :--- | :--- |
| **Flutter / Dart** | Cross-platform UI & application logic |
| **`file_picker`** | Native file system access & PDF selection (SAF) |
| **`flutter_pdfview`** | Native Android PDF rendering engine |

## 📂 Project Structure

```text
vesper/
├── lib/
│   ├── main.dart        # Application entry point & UI views
│   └── file_work.dart   # File system picking & path handling logic
├── android/             # Android native configuration & manifest
└── pubspec.yaml         # Project dependencies & SDK constraints
```

## 🚀 Getting Started

```bash
git clone https://github.com
cd vesper
flutter pub get
flutter run
```
EOF

git add .
git commit -m "feat: initial Vesper PDF reader release"
