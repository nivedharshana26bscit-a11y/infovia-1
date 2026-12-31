import 'package:flutter_test/flutter_test.dart';
import 'package:infovia/features/auth/data/auth_service.dart';
import 'package:infovia/features/reference/data/bookmark_store.dart';
import 'package:infovia/features/services/data/service_catalog.dart';

void main() {
  group('AuthService', () {
    test('logs in with seeded demo account', () async {
      final auth = AuthService();
      final user = await auth.login(
        email: 'demo@infovia.app',
        password: 'Infovia@123',
      );
      expect(user.email, 'demo@infovia.app');
      expect(auth.currentUser, isNotNull);
    });

    test('rejects invalid credentials', () async {
      final auth = AuthService();
      expect(
        () => auth.login(email: 'demo@infovia.app', password: 'wrong'),
        throwsA(isA<AuthException>()),
      );
    });

    test('registers new user and rejects duplicate email', () async {
      final auth = AuthService();
      final user = await auth.register(
        name: 'Test User',
        email: 'newuser@infovia.app',
        password: 'Password@1',
      );
      expect(user.name, 'Test User');
      expect(
        () => auth.register(
          name: 'Another',
          email: 'newuser@infovia.app',
          password: 'Password@1',
        ),
        throwsA(isA<AuthException>()),
      );
    });

    test('supports password reset and logout', () async {
      final auth = AuthService();
      await auth.sendPasswordReset(email: 'demo@infovia.app');
      await auth.login(email: 'demo@infovia.app', password: 'Infovia@123');
      auth.logout();
      expect(auth.currentUser, isNull);
    });
  });

  group('Data Models & Store', () {
    test('ServiceCatalog exposes all four public services with complete data',
        () {
      expect(ServiceCatalog.items.length, 4);
      for (final item in ServiceCatalog.items) {
        expect(item.id, isNotEmpty);
        expect(item.eligibility, isNotEmpty);
        expect(item.basicQualification, isNotEmpty);
        expect(item.requiredDocuments, isNotEmpty);
        expect(item.steps, isNotEmpty);
        expect(item.realWorldExample, isNotEmpty);
      }
    });

    test('BookmarkStore toggles and removes items cleanly', () async {
      final store = BookmarkStore.instance;
      await store.toggle('residence-certificate');
      expect(store.isSaved('residence-certificate'), isTrue);
      await store.remove('residence-certificate');
      expect(store.isSaved('residence-certificate'), isFalse);
    });
  });
}
