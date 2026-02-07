📱 Project Overview

This project is a Flutter implementation of an accordion-style product collection list, built as part of a Flutter Intern assignment.

The app displays a scrollable list of collection cards. Each collection can be expanded or collapsed to reveal additional product images with smooth animations, closely following the provided design and requirements.

✨ Features

Scrollable list of collection cards
Each card includes:
Collection title
Horizontal list of product images
+N overlay when more images are available
Accordion behavior:
Tap to expand or collapse a collection
Only one collection can be expanded at a time
Smooth expand/collapse animations
Rounded corners and elevation for cards
Uses network images / placeholders
Clean and modular code structure

🚀 Getting Started

Prerequisites
Flutter SDK 3.38.9
Dart SDK ^3.10.1
FVM (recommended)


🔧 Run the Project (Using FVM)

This project uses FVM to ensure consistent Flutter and Dart versions.

fvm install 3.38.9
fvm use 3.38.9
fvm flutter pub get
fvm flutter run


⚠️ Always use fvm flutter instead of flutter to avoid SDK mismatch issues.

🧠 Implementation Approach

Used a single expanded index to ensure only one accordion is open at a time

Managed expand/collapse using AnimatedSize / AnimatedContainer for smooth animations

Image overlays (+N) are conditionally rendered

Separated UI into reusable widgets for better readability and scalability