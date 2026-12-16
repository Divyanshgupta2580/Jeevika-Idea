import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";
import "package:flutter_test/flutter_test.dart";
import "package:jeevika/features/auth/presentation/screens/login_screen.dart";
import "package:jeevika/main.dart";
import "package:shared_preferences/shared_preferences.dart";

void main() {
  testWidgets("LoginScreen renders Instant Demo Patient option", (
    WidgetTester tester,
  ) async {
    SharedPreferences.setMockInitialValues({});
    configureAppFonts();

    await tester.pumpWidget(
      const ProviderScope(
        child: MaterialApp(home: LoginScreen()),
      ),
    );
    await tester.pump();

    expect(find.text("JEEVIKA"), findsOneWidget);
    expect(find.text("Instant Demo Patient"), findsOneWidget);
  });
}
