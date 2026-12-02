# ET0893 Lab Assignment Practice: Parallel Resistor Calculator

Sample solution for Part 1 of the ET0893 Mobile Applications Development Lab Assignment Practice.

The app takes two resistor values and shows their total resistance in parallel:

    R = (R1 x R2) / (R1 + R2)

It shows a SnackBar message when a box is empty or a value is 0 or less, and **Clear** resets both boxes and the result.

## Run it

1. Install Flutter and VS Code (with the Flutter extension).
2. Download this repo: click **Code**, then **Download ZIP**, and unzip it.
3. In VS Code, click **File > Open Folder** and choose the unzipped folder.
4. In the terminal, type `flutter pub get`.
5. Press **F5** (or type `flutter run -d chrome`).

You should see the **Parallel Resistor Calculator by XYZ** app. Type 12 and 34.2, then click **Calculate**: it shows `Total resistor: 8.88 ohm.`

The code is in [`lib/main.dart`](lib/main.dart).
