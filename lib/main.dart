import 'package:helper_app/app/app.dart';
import 'package:helper_app/bootstrap.dart';

void main() {
  bootstrap((version) => App(androidSdkVersion: version));
}
