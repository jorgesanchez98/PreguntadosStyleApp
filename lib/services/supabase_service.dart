// lib/services/supabase_service.dart


import 'package:supabase_flutter/supabase_flutter.dart';


/// Thin wrapper so other files import a single place.
SupabaseClient supabaseClient() => Supabase.instance.client;