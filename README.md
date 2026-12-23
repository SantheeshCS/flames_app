# FLAMES

A Flutter version of the two-name word game. It compares letters and counts through Friends, Love, Affection, Marriage, Enemy and Siblings.

## Try it

Enter two names with some unmatched letters, calculate the result and open **History** to review earlier rounds in the same session. Results are just for fun.

## Run locally

Install Flutter and start an emulator or connect a device. Check the setup with `flutter doctor`, then run the following commands.

```sh
git clone https://github.com/SantheeshCS/flames_app.git
cd flames_app
flutter pub get
flutter run
```

The interface and state logic are in [lib/main.dart](lib/main.dart). See [pubspec.yaml](pubspec.yaml) for dependencies and SDK requirements.
