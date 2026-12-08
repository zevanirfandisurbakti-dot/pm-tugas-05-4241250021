import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pawon_pagi_umkm/main.dart';

void main() {
  testWidgets('menu dapat ditandai sebagai favorit', (tester) async {
    await tester.pumpWidget(const MenuUmkmApp());

    expect(find.text('Pawon Pagi'), findsWidgets);
    expect(find.text('Nasi Bakar Ayam Kemangi'), findsOneWidget);

    final favoriteButton = find.byKey(const ValueKey('favorite-nasi-bakar'));
    await tester.ensureVisible(favoriteButton);
    await tester.tap(favoriteButton);
    await tester.pump();

    expect(find.byIcon(Icons.favorite), findsOneWidget);
    expect(
      find.text('Nasi Bakar Ayam Kemangi ditambahkan ke favorit.'),
      findsOneWidget,
    );
  });

  testWidgets('filter kategori menampilkan menu yang sesuai', (tester) async {
    await tester.pumpWidget(const MenuUmkmApp());
    final filterMinuman = find.byKey(const ValueKey('filter-Minuman'));
    await tester.ensureVisible(filterMinuman);
    await tester.tap(filterMinuman);
    await tester.pumpAndSettle();

    expect(find.text('Es Teh Lemon'), findsOneWidget);
    expect(find.text('Nasi Bakar Ayam Kemangi'), findsNothing);
  });
}
