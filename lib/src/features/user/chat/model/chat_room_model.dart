class ChatRoomsModel {
  final int currentPage;
  final List<SingleChatRoomModel> data;
  final String firstPageUrl;
  final int from;
  final int lastPage;
  final String lastPageUrl;
  final List<ChatRoomLinkModel> links;
  final String? nextPageUrl;
  final String path;
  final int perPage;
  final String? prevPageUrl;
  final int to;
  final int total;

  ChatRoomsModel({
    required this.currentPage,
    required this.data,
    required this.firstPageUrl,
    required this.from,
    required this.lastPage,
    required this.lastPageUrl,
    required this.links,
    required this.nextPageUrl,
    required this.path,
    required this.perPage,
    required this.prevPageUrl,
    required this.to,
    required this.total,
  });

  factory ChatRoomsModel.fromJson(Map<String, dynamic> json) {
    return ChatRoomsModel(
      currentPage: json['current_page'] as int,
      data: (json['data'] as List)
          .map((e) => SingleChatRoomModel.fromJson(e))
          .toList(),
      firstPageUrl: json['first_page_url'] as String,
      from: json['from'] as int,
      lastPage: json['last_page'] as int,
      lastPageUrl: json['last_page_url'] as String,
      links: (json['links'] as List)
          .map((e) => ChatRoomLinkModel.fromJson(e))
          .toList(),
      nextPageUrl: json['next_page_url'] as String?,
      path: json['path'] as String,
      perPage: json['per_page'] as int,
      prevPageUrl: json['prev_page_url'] as String? ?? null,
      to: json['to'] as int,
      total: json['total'] as int,
    );
  }
}

class SingleChatRoomModel {
  final int id;
  final String type;
  final int createdBy;
  final int archived;
  final DateTime createdAt;
  final DateTime updatedAt;
  final List<ChatMemberModel> members;

  SingleChatRoomModel({
    required this.id,
    required this.type,
    required this.createdBy,
    required this.archived,
    required this.createdAt,
    required this.updatedAt,
    required this.members,
  });

  factory SingleChatRoomModel.fromJson(Map<String, dynamic> json) {
    return SingleChatRoomModel(
      id: json['id'] as int,
      type: json['type'] as String,
      createdBy: json['created_by'] as int,
      archived: json['archived'] as int,
      createdAt: DateTime.parse(json['created_at']),
      updatedAt: DateTime.parse(json['updated_at']),
      members: (json['members'] as List)
          .map((e) => ChatMemberModel.fromJson(e))
          .toList(),
    );
  }
}

class ChatMemberModel {
  final int id;
  final int? eventId;
  final String name;
  final String? surName;
  final String email;
  final String? emailVerifiedAt;
  final String? contactNumber;
  final String? image;
  final String? pin;
  final String? pinExpiresAt;
  final String? stripeAccountId;
  final String walletBalance;
  final int isOnline;
  final String? lastSeen;
  final DateTime createdAt;
  final DateTime updatedAt;
  final ChatPivotModel pivot;

  ChatMemberModel({
    required this.id,
    this.eventId,
    required this.name,
    this.surName,
    required this.email,
    this.emailVerifiedAt,
    this.contactNumber,
    this.image,
    this.pin,
    this.pinExpiresAt,
    this.stripeAccountId,
    required this.walletBalance,
    required this.isOnline,
    this.lastSeen,
    required this.createdAt,
    required this.updatedAt,
    required this.pivot,
  });

  factory ChatMemberModel.fromJson(Map<String, dynamic> json) {
    return ChatMemberModel(
      id: json['id'] as int,
      eventId: json['event_id'] as int?,
      name: json['name'] as String,
      surName: json['sur_name'] as String?,
      email: json['email'] as String,
      emailVerifiedAt: json['email_verified_at'] as String?,
      contactNumber: json['contact_number'] as String?,
      image: json['image'] as String?,
      pin: json['pin'] as String?,
      pinExpiresAt: json['pin_expires_at'] as String?,
      stripeAccountId: json['stripe_account_id'] as String?,
      walletBalance: json['wallet_balance'] as String,
      isOnline: json['is_online'] as int,
      lastSeen: json['last_seen'] as String?,
      createdAt: DateTime.parse(json['created_at']),
      updatedAt: DateTime.parse(json['updated_at']),
      pivot: ChatPivotModel.fromJson(json['pivot']),
    );
  }
}

class ChatPivotModel {
  final int chatRoomId;
  final int userId;
  final DateTime createdAt;
  final DateTime updatedAt;
  final String? lastReadAt;
  final int isArchived;

  ChatPivotModel({
    required this.chatRoomId,
    required this.userId,
    required this.createdAt,
    required this.updatedAt,
    this.lastReadAt,
    required this.isArchived,
  });

  factory ChatPivotModel.fromJson(Map<String, dynamic> json) {
    return ChatPivotModel(
      chatRoomId: json['chat_room_id'] as int,
      userId: json['user_id'] as int,
      createdAt: DateTime.parse(json['created_at']),
      updatedAt: DateTime.parse(json['updated_at']),
      lastReadAt: json['last_read_at'] as String?,
      isArchived: json['is_archived'] as int,
    );
  }
}

class ChatRoomLinkModel {
  final String? url;
  final String label;
  final bool active;

  ChatRoomLinkModel({
    this.url,
    required this.label,
    required this.active,
  });

  factory ChatRoomLinkModel.fromJson(Map<String, dynamic> json) {
    return ChatRoomLinkModel(
      url: json['url'] as String?,
      label: json['label'] as String,
      active: json['active'] as bool,
    );
  }
}

class ChatRoomModel {
  final String type;
  final int createdBy;
  final String updatedAt;
  final String createdAt;
  final int id;
  final int archived;

  ChatRoomModel({
    required this.type,
    required this.createdBy,
    required this.updatedAt,
    required this.createdAt,
    required this.id,
    required this.archived,
  });

  // Method to convert object to map
  Map<String, dynamic> toMap() {
    return {
      'type': type,
      'created_by': createdBy,
      'updated_at': updatedAt,
      'created_at': createdAt,
      'id': id,
      'archived': archived
    };
  }

  // Factory constructor to create object from map
  factory ChatRoomModel.fromMap(Map<String, dynamic> map) {
    return ChatRoomModel(
      archived: map["archived"] ?? 0,
      type: map['type'] ?? '',
      createdBy: map['created_by'] ?? 0,
      updatedAt: map['updated_at'] ?? '',
      createdAt: map['created_at'] ?? '',
      id: map['id'] ?? 0,
    );
  }
}
