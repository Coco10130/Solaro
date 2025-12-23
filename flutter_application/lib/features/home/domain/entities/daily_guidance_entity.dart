class DailyGuidanceEntity {
  final List<String> dos;
  final List<String> donts;

  DailyGuidanceEntity({required this.dos, required this.donts});

  factory DailyGuidanceEntity.fallback() {
    return DailyGuidanceEntity(dos: ['Loading...'], donts: ['Loading...']);
  }
}
