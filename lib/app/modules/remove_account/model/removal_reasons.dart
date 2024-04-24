class AccountRemovalReason {
  String? id;
  String? name;

  AccountRemovalReason({
    this.id,
    this.name,
  });

  factory AccountRemovalReason.fromJson(Map<String, dynamic> json) =>
      AccountRemovalReason(
        id: json['id'],
        name: json['name'],
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
      };
}
