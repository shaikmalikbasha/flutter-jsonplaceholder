import 'package:json_annotation/json_annotation.dart';
import 'package:jsonplaceholder/features/users/domain/entities/user_entity.dart';

part 'user_model_json.g.dart';

@JsonSerializable(explicitToJson: true)
class UserModel extends UserEntity {
  @override
  final AddressModel address;

  @override
  final CompanyModel company;

  const UserModel({
    required super.id,
    required super.name,
    required super.username,
    required super.email,
    required this.address,
    required super.phone,
    required super.website,
    required this.company,
  }) : super(address: address, company: company);

  factory UserModel.fromJson(Map<String, dynamic> json) =>
      _$UserModelFromJson(json);

  Map<String, dynamic> toJson() => _$UserModelToJson(this);

  UserEntity toEntity() => UserEntity(
    id: id,
    name: name,
    username: username,
    email: email,
    address: address.toEntity(),
    phone: phone,
    website: website,
    company: company.toEntity(),
  );
}

@JsonSerializable(explicitToJson: true)
class AddressModel extends AddressEntity {
  @override
  final GeoModel geo;

  const AddressModel({
    required super.street,
    required super.suite,
    required super.city,
    required super.zipcode,
    required this.geo,
  }) : super(geo: geo);

  factory AddressModel.fromJson(Map<String, dynamic> json) =>
      _$AddressModelFromJson(json);

  Map<String, dynamic> toJson() => _$AddressModelToJson(this);

  AddressEntity toEntity() => AddressEntity(
    street: street,
    suite: suite,
    city: city,
    zipcode: zipcode,
    geo: geo.toEntity(),
  );
}

@JsonSerializable()
class GeoModel extends GeoEntity {
  const GeoModel({required super.lat, required super.lng});

  factory GeoModel.fromJson(Map<String, dynamic> json) =>
      _$GeoModelFromJson(json);

  Map<String, dynamic> toJson() => _$GeoModelToJson(this);

  GeoEntity toEntity() => GeoEntity(lat: lat, lng: lng);
}

@JsonSerializable()
class CompanyModel extends CompanyEntity {
  const CompanyModel({
    required super.name,
    required super.catchPhrase,
    required super.bs,
  });

  factory CompanyModel.fromJson(Map<String, dynamic> json) =>
      _$CompanyModelFromJson(json);

  Map<String, dynamic> toJson() => _$CompanyModelToJson(this);

  CompanyEntity toEntity() =>
      CompanyEntity(name: name, catchPhrase: catchPhrase, bs: bs);
}
