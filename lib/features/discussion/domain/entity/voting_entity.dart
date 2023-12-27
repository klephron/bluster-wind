class VotingEntity {
  final int pollId;
  final int pollOptionId;
  VotingEntity({required this.pollId, required this.pollOptionId});
  factory VotingEntity.fromJson(Map<int, dynamic> json) => VotingEntity(
      pollId: json['pollId'], pollOptionId: json['pollOptionalId']);
  Map<String, dynamic> toJson() =>
      {"pollId": pollId, "pollOptionalId": pollOptionId};
}
