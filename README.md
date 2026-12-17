# practice_screen_app

A standalone copy of the instructor's practice screen from the Flutter
walkthrough, transcribed from the frames Islam sent on Telegram. It is here so
the screen can be run and compared on its own, without touching the course
project or the Magazine app.

## Run it

```
flutter pub get
flutter run
```

With a phone on USB, `flutter run` picks it up; otherwise pick the emulator
when Flutter asks. Requires Flutter 3.50.1 or newer (the pubspec asks for Dart
`^3.14.0`, so it resolves on 3.50.1 as well as 3.50.3).

## Test it

```
flutter test
```

Two widget tests: the two tabs and four rows of two cards render, and the
selected tab is the first one.

## What is in the box

- `lib/main.dart` - entry point, wraps the screen in a `MaterialApp`.
- `lib/practice_screen.dart` - the transcription: `PracticeScreen`,
  `Category`, `ImageItemWidget`, `ContainerWidget`.
- `assets/images/image-1.png`, `assets/images/image-2.png` - generated
  placeholders. The instructor's own images have the same names; these are not
  his pictures.

## What is transcribed and what is not

Read from the frames: the widget tree, `Row(spacing: 12)` with the two
`ContainerWidget`s ("المجلات" selected, "الأخبار" not), `ContainerWidget`'s
padding `symmetric(vertical: 13, horizontal: 50)` with `#F3201E` fill or
border and 16/w500 label, the `GridView.builder` with
`SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2,
mainAxisSpacing: 10, crossAxisSpacing: 10, childAspectRatio: 2 / 1)` over a
`List<Category>`, the caption colour `#EA1D1D` with horizontal 30 / vertical 1
padding and a 13 bottom margin at 16/w400/white, and the tabs sitting inside
the same scroll view as the cards.

Not visible in the frames: the inside of `ImageItemWidget` (written here as the
Stack and caption it had inline before the extraction, without the `Expanded`
that the earlier Row version needed), `shrinkWrap` and
`NeverScrollableScrollPhysics` on the grid (needed to keep it inside the single
scroll view), the length of the instructor's category list (eight here, four
rows of two, which is what the simulator showed), and any tap or selection
behaviour: `isSelected` is hardcoded, so the tabs do not switch anything.

The instructor's file also has a commented-out `ListView.separated` version of
the grid, kept as a comment here.
