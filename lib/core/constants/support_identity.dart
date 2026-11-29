import 'package:supabase_flutter/supabase_flutter.dart';

/// Existing shared support identity. This is not an authorization check:
/// privileged operations remain enforced by the backend and separate web app.
class SupportIdentity {
  static const email = 'mubassirnasar@gmail.com';
  static bool get isCurrentAccount =>
      Supabase.instance.client.auth.currentUser?.email?.toLowerCase() == email;
}
