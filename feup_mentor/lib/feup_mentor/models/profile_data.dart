class ProfileData {
  DateTime availability;
  List<String> categories;
  String maxMentees;
  String motivation;

  ProfileData(
      this.availability, this.categories, this.maxMentees, this.motivation);

  @override
  String toString() {
    return 'Availability: ${availability.day}/${availability.month}/${availability.year}\nCategories: ${categories}\nMax. Mentees: ${maxMentees}\nMotivation: ${motivation}\n';
  }

  // ignore: lines_longer_than_80_chars
  ProfileData.fromJson(Map<String, dynamic> json)
      : availability = DateTime.parse(json['availability']),
        categories = (json['categories'] as List<dynamic>)
            .map<String>((str) => str.toString())
            .toList(),
        maxMentees = json['mentees'],
        motivation = json['motivation'];

  Map<String, dynamic> toJson() => {
        'availability': availability.toString(),
        'categories': categories,
        'mentees': maxMentees,
        'motivation': motivation,
      };
}
