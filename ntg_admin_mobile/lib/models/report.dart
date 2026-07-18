class ReportModel {
  final int id, userId, sentToId;
  final String userFirstName,
      userLastName,
      content,
      createdAt,
      sentToFirstName,
      sentToLastName;
  final String? fileLink;
  ReportModel(
      {required this.id,
      required this.userId,
      required this.userFirstName,
      required this.userLastName,
      required this.content,
      this.fileLink,
      required this.createdAt,
      required this.sentToId,
      required this.sentToFirstName,
      required this.sentToLastName});
  factory ReportModel.fromJson(Map<String, dynamic> j) => ReportModel(
        id: j['id'],
        userId: j['userId'] ?? 0,
        userFirstName: j['userFirstName'] ?? '',
        userLastName: j['userLastName'] ?? '',
        content: j['content'] ?? '',
        fileLink: j['fileLink'],
        createdAt: j['createdAt']?.toString() ?? '',
        sentToId: j['sentToId'] ?? 0,
        sentToFirstName: j['sentToFirstName'] ?? '',
        sentToLastName: j['sentToLastName'] ?? '',
      );
}
