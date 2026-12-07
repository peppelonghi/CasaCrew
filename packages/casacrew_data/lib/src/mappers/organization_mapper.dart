import 'package:casacrew_domain/casacrew_domain.dart';
import 'package:casacrew_network/casacrew_network.dart';

extension OrganizationDtoMapper on OrganizationDto {
  Organization toDomain() => Organization(
    id: id,
    name: name,
    slug: slug,
  );
}
