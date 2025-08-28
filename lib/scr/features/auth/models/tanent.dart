import 'package:equatable/equatable.dart';

class Tenant extends Equatable {
  final String id;
  final String name;
  final String subdomain;
  final String? description;
  final String? industry;
  final String? companySize;
  final String? logoUrl;
  final String? website;
  final String? phoneNumber;
  final String? address;
  final String? city;
  final String? state;
  final String? country;
  final String? postalCode;
  final String timezone;
  final String defaultLanguage;
  final bool isActive;
  final DateTime createdAt;
  final DateTime? updatedAt;
  final DateTime? subscriptionEndsAt;
  final String subscriptionPlan;
  final int maxUsers;
  final int maxAgents;
  final int maxPhoneNumbers;

  const Tenant({
    required this.id,
    required this.name,
    required this.subdomain,
    this.description,
    this.industry,
    this.companySize,
    this.logoUrl,
    this.website,
    this.phoneNumber,
    this.address,
    this.city,
    this.state,
    this.country,
    this.postalCode,
    required this.timezone,
    required this.defaultLanguage,
    required this.isActive,
    required this.createdAt,
    this.updatedAt,
    this.subscriptionEndsAt,
    required this.subscriptionPlan,
    required this.maxUsers,
    required this.maxAgents,
    required this.maxPhoneNumbers,
  });

  factory Tenant.fromJson(Map<String, dynamic> json) {
    return Tenant(
      id: json['id'] as String,
      name: json['name'] as String,
      subdomain: json['subdomain'] as String,
      description: json['description'] as String?,
      industry: json['industry'] as String?,
      companySize: json['companySize'] as String?,
      logoUrl: json['logoUrl'] as String?,
      website: json['website'] as String?,
      phoneNumber: json['phoneNumber'] as String?,
      address: json['address'] as String?,
      city: json['city'] as String?,
      state: json['state'] as String?,
      country: json['country'] as String?,
      postalCode: json['postalCode'] as String?,
      timezone: json['timezone'] as String,
      defaultLanguage: json['defaultLanguage'] as String,
      isActive: json['isActive'] as bool,
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: json['updatedAt'] != null ? DateTime.parse(json['updatedAt'] as String) : null,
      subscriptionEndsAt: json['subscriptionEndsAt'] != null ? DateTime.parse(json['subscriptionEndsAt'] as String) : null,
      subscriptionPlan: json['subscriptionPlan'] as String,
      maxUsers: json['maxUsers'] as int,
      maxAgents: json['maxAgents'] as int,
      maxPhoneNumbers: json['maxPhoneNumbers'] as int,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'subdomain': subdomain,
      if (description != null) 'description': description,
      if (industry != null) 'industry': industry,
      if (companySize != null) 'companySize': companySize,
      if (logoUrl != null) 'logoUrl': logoUrl,
      if (website != null) 'website': website,
      if (phoneNumber != null) 'phoneNumber': phoneNumber,
      if (address != null) 'address': address,
      if (city != null) 'city': city,
      if (state != null) 'state': state,
      if (country != null) 'country': country,
      if (postalCode != null) 'postalCode': postalCode,
      'timezone': timezone,
      'defaultLanguage': defaultLanguage,
      'isActive': isActive,
      'createdAt': createdAt.toIso8601String(),
      if (updatedAt != null) 'updatedAt': updatedAt!.toIso8601String(),
      if (subscriptionEndsAt != null) 'subscriptionEndsAt': subscriptionEndsAt!.toIso8601String(),
      'subscriptionPlan': subscriptionPlan,
      'maxUsers': maxUsers,
      'maxAgents': maxAgents,
      'maxPhoneNumbers': maxPhoneNumbers,
    };
  }

  Tenant copyWith({
    String? id,
    String? name,
    String? subdomain,
    String? description,
    String? industry,
    String? companySize,
    String? logoUrl,
    String? website,
    String? phoneNumber,
    String? address,
    String? city,
    String? state,
    String? country,
    String? postalCode,
    String? timezone,
    String? defaultLanguage,
    bool? isActive,
    DateTime? createdAt,
    DateTime? updatedAt,
    DateTime? subscriptionEndsAt,
    String? subscriptionPlan,
    int? maxUsers,
    int? maxAgents,
    int? maxPhoneNumbers,
  }) {
    return Tenant(
      id: id ?? this.id,
      name: name ?? this.name,
      subdomain: subdomain ?? this.subdomain,
      description: description ?? this.description,
      industry: industry ?? this.industry,
      companySize: companySize ?? this.companySize,
      logoUrl: logoUrl ?? this.logoUrl,
      website: website ?? this.website,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      address: address ?? this.address,
      city: city ?? this.city,
      state: state ?? this.state,
      country: country ?? this.country,
      postalCode: postalCode ?? this.postalCode,
      timezone: timezone ?? this.timezone,
      defaultLanguage: defaultLanguage ?? this.defaultLanguage,
      isActive: isActive ?? this.isActive,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      subscriptionEndsAt: subscriptionEndsAt ?? this.subscriptionEndsAt,
      subscriptionPlan: subscriptionPlan ?? this.subscriptionPlan,
      maxUsers: maxUsers ?? this.maxUsers,
      maxAgents: maxAgents ?? this.maxAgents,
      maxPhoneNumbers: maxPhoneNumbers ?? this.maxPhoneNumbers,
    );
  }

  @override
  List<Object?> get props => [
    id,
    name,
    subdomain,
    description,
    industry,
    companySize,
    logoUrl,
    website,
    phoneNumber,
    address,
    city,
    state,
    country,
    postalCode,
    timezone,
    defaultLanguage,
    isActive,
    createdAt,
    updatedAt,
    subscriptionEndsAt,
    subscriptionPlan,
    maxUsers,
    maxAgents,
    maxPhoneNumbers,
  ];
}