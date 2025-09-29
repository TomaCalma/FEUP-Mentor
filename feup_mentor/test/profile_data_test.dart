import 'package:flutter_test/flutter_test.dart';
import 'package:uni/feup_mentor/models/profile_data.dart';

void main() {
  group("Serialization tests for profile data.", () {
    test("Serialize mentor profile data.", () {
      final ProfileData data = ProfileData(DateTime(2023, 1, 1),
          const ["Erasmus", "Integração"], "3", "Hello World!");

      final json = data.toJson();

      expect(
          json,
          equals({
            "availability": DateTime(2023, 1, 1).toString(),
            "categories": ["Erasmus", "Integração"],
            "mentees": "3",
            "motivation": "Hello World!"
          }));
    });

    test("Deserialize mentor profile data.", () {
      final Map<String, dynamic> data = {
        "availability": DateTime(2023, 1, 1).toString(),
        "categories": ["Erasmus", "Integração"],
        "mentees": "3",
        "motivation": "Hello World!"
      };

      final ProfileData fromJson = ProfileData.fromJson(data);

      expect(fromJson.availability, DateTime(2023, 1, 1));
      expect(fromJson.categories, const ["Erasmus", "Integração"]);
      expect(fromJson.maxMentees, "3");
      expect(fromJson.motivation, "Hello World!");
    });

    test("Deserialize serialized mentor profile data.", () {
      final ProfileData data = ProfileData(DateTime(2023, 1, 1),
          const ["Erasmus", "Integração"], "3", "Hello World!");

      final result = ProfileData.fromJson(data.toJson());

      expect(data.availability, equals(result.availability));
      expect(data.categories, equals(result.categories));
      expect(data.maxMentees, equals(result.maxMentees));
      expect(data.motivation, equals(result.motivation));
  });
  });
}
