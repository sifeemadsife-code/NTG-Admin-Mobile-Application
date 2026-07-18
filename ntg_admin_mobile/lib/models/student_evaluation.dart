class StudentEvaluation {
  final int id;
  final String evaluationDate, evaluationText;
  final int? score;
  final String? evaluationNote;
  final String userFirstName, userLastName;
  StudentEvaluation(
      {required this.id,
      required this.evaluationDate,
      this.score,
      required this.evaluationText,
      this.evaluationNote,
      required this.userFirstName,
      required this.userLastName});
  factory StudentEvaluation.fromJson(Map<String, dynamic> j) =>
      StudentEvaluation(
        id: j['id'],
        evaluationDate: j['evaluationDate']?.toString() ?? '',
        score: j['score'],
        evaluationText: j['evaluationText'] ?? '',
        evaluationNote: j['evaluationNote'],
        userFirstName: j['userFirstName'] ?? '',
        userLastName: j['userLastName'] ?? '',
      );
}
