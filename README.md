# Travello

A travel app UI built with Flutter: a splash screen that hands off to sign in, a sign in screen, a sign up screen, and a home shell with a four-tab bottom navigation bar.

The app is front-end only. There is no backend, no authentication and no stored data. The screens navigate between each other and the form fields are laid out but not wired up. The gaps are listed under [Status](#status).

## Screenshots

<table>
  <tr>
    <td align="center"><img src="docs/screenshots/splash.png" width="200" alt="Splash screen"><br><sub>Splash</sub></td>
    <td align="center"><img src="docs/screenshots/login.png" width="200" alt="Sign in screen"><br><sub>Sign in</sub></td>
    <td align="center"><img src="docs/screenshots/signup.png" width="200" alt="Sign up screen"><br><sub>Sign up</sub></td>
  </tr>
</table>

## Screens

### Splash
`lib/splach_screen.dart`

Full-bleed `#FF3951` background with the app illustration and the Travello wordmark, both centered. A `Timer` starts in `initState` and after 3 seconds calls `Navigator.pushReplacement` to the sign in screen, so the splash cannot be reached again with the back button. The callback checks `mounted` before navigating.

### Sign in
`lib/login.dart`

"Welcome back" heading over "sign in to access your account", then an email field and a password field on a light grey fill, a custom "Remember Me" checkbox, and a "Forgot password?" link on the same row. The primary "Next" button fills the width and pushes the home screen. Under it, "New member? Register now" opens the sign up screen. The password field's eye icon is a static asset.

### Sign up
`lib/register.dart`

"Get Started" heading over "by creating a free account.", then four fields: full name, email, phone number and password. A terms checkbox sits with a line of small print where "Terms" and "conditions" are tappable spans. The "Next" button pushes the home screen and "Already a member? Login in" pops back to sign in. The body scrolls, so the form stays reachable when the keyboard is open.

### Home
`lib/home.dart`

A shell: an `AppBar` and a fixed `BottomNavigationBar` with four tabs (Home, Cart, Favorite, Account). Each tab uses a PNG icon tinted per state, `#FF3951` when selected and `#8A8A8A` when not, with matching label sizes. Tapping a tab updates `currentIndex` with `setState`. The body is empty for now.

## Widgets

`lib/checkbox.dart` holds `CustomCheckbox`, a 12x12 rounded box that fills grey with a small check mark when on. It is used by both the sign in and sign up screens, and it takes a `value` and an `onChanged` callback, so the parent screen owns the state.

## Tech

| Area | Choice |
| --- | --- |
| Language | Dart |
| Framework | Flutter (Material) |
| Dart SDK constraint | `^3.14.0`, set in `pubspec.yaml` |
| Third-party runtime packages | none in use. `material_ui` is declared as a dependency but nothing imports it |
| Platforms scaffolded | Android, iOS, web |
| State | local `setState` only, no state management package |
| Tests | none yet, see [Tests](#tests) |

## Project structure

```
lib/
├── main.dart            entry point, MaterialApp with the splash as home
├── splach_screen.dart   splash screen, 3 second timer
├── login.dart           sign in screen
├── register.dart        sign up screen
├── home.dart            home shell with the bottom navigation bar
└── checkbox.dart        CustomCheckbox widget
assets/
└── icons/               PNG icons, the Travello wordmark and the splash illustration
android/ ios/ web/       platform scaffolding
```

The Dart package is named `practice_screen_app`, so internal imports read `package:practice_screen_app/...`. That name is a leftover from the project this one started from and does not match the app name yet.

## Design tokens

| Token | Value | Used for |
| --- | --- | --- |
| Primary | `#FF3951` | splash background, primary buttons, links, selected tab |
| Heading | `#333333` | screen headings |
| Subtitle | `#252525` | subtitles under the headings |
| Field fill | `#F3F3F3` | text field background |
| Field text | `#7A7A7A` | hint and input text |
| Inactive icon | `#8A8A8A` | unselected navigation icons |
| Border | `#CBCBCB` | checkbox outline |
| Surface | `#FFFFFF` | screen background |

Buttons use 10px corner radius, fields use a 10px radius with no border, and the primary button label is 20pt at weight 600.

## Getting started

### Requirements

- Flutter on the stable channel, with a Dart SDK that satisfies `^3.14.0` (declared in `pubspec.yaml`).
- An Android emulator or device, an iOS simulator on macOS, or Chrome for the web build.

### Run

```bash
git clone https://github.com/islamam112006-hash/Travello.git
cd Travello
flutter pub get
flutter run
```

`flutter run` asks which device to use when more than one is attached. To pick one directly:

```bash
flutter devices
flutter run -d <device-id>
```

### Build

```bash
flutter build apk --release      # Android
flutter build web                # web
```

## Tests

There is no `test/` directory in this repo yet, so `flutter test` has nothing to run. `flutter_test` and `flutter_lints` are already in `pubspec.yaml`, and `analysis_options.yaml` includes the `flutter_lints` rule set, so a test suite can be added without changing the project setup.

The first tests worth having: a widget test that the splash shows its two images and pushes the sign in screen once the timer fires, a test that the sign in screen renders both fields and the checkbox toggles, and a test that each bottom navigation tab updates the selected index.

## Status

This is the UI layer of the app. Known gaps, so none of them are a surprise:

- **The home tab has no content.** `lib/home.dart` renders an app bar and the navigation bar, with an empty `Column` as the body. Switching tabs changes the selected icon and nothing else.
- **The forms do not validate or submit.** The sign in and sign up fields have no `TextEditingController` and no validators, the password field is not set to `obscureText`, and both "Next" buttons go straight to the home screen. The "Remember Me" and terms checkboxes are not checked before continuing.
- **No authentication, storage or network layer.** There is no API client, no local storage and no session handling.
- **"Forgot password?", "Terms" and "conditions" are placeholders.** Their tap handlers are empty.
- **No tests.** See above.
- **`assets/images/` is declared in `pubspec.yaml` but the folder is not in the repo**, so that entry points at nothing. `material_ui` is declared as a dependency and never imported.
- **The "Next" buttons ask for the `Mulish` font family, but no font is declared in `pubspec.yaml`**, so they render in the default font.

## Design

The four screens implement a travel app design that was used as the brief for this build. The Flutter code in this repo is the implementation. Icons, the wordmark and the splash illustration are PNG assets under `assets/icons/`.

## License

No license has been set for this project.

---

Built by [Islam Ayman](https://github.com/islamam112006-hash) · [LinkedIn](https://www.linkedin.com/in/islam-ayman-b7239b345/)
