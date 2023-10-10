import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

class EnvironmentManager {
  late Ref ref;

  EnvironmentManager({required this.ref});

  String getApiUrl(){
    return dotenv.env['API_URL'] as String;
  }
}

final environmentManager = Provider<EnvironmentManager>(
  ((ref) => EnvironmentManager(ref: ref)),
);
