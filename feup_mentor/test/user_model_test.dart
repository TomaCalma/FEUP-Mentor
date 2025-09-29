import 'package:flutter_test/flutter_test.dart';
import 'package:uni/feup_mentor/models/user.dart';

void main() {
  group("Serialization tests for user model.", () {
    test("Serialize user data.", () {
    final User data = User("203000000", "User example", "up203000000@fe.up.pt");

    final json = data.toJson();

    expect(
        json,
        equals({
          "id": "203000000",
          "name": "User example",
          "email": "up203000000@fe.up.pt"
        }));
  });

  test("Deserialize user data.", () {
    final Map<String, dynamic> data = {
        "id": "203000000",
        "name": "User example",
        "email": "up203000000@fe.up.pt"
      };

    final User fromJson = User.fromJson(data);

    expect(fromJson.id, "203000000");
    expect(fromJson.name, "User example");
    expect(fromJson.email, "up203000000@fe.up.pt");
  });

  test("Deserialize serialized user data.", () {
    final User data = User("203000000", "User example", "up203000000@fe.up.pt");

    final result = User.fromJson(data.toJson());

    expect(data.id, equals(result.id));
    expect(data.name, equals(result.name));
    expect(data.email, equals(result.email));
  });
  });
}
