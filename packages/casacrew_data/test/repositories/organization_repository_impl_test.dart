import 'package:casacrew_data/src/datasource/organization/organization_remote_client.dart';
import 'package:casacrew_data/src/repositories/organization_repository_impl.dart';
import 'package:casacrew_domain/casacrew_domain.dart';
import 'package:casacrew_network/casacrew_network.dart';
import 'package:casacrew_test_utils/casacrew_test_utils.dart';

class MockOrganizationRemoteClient extends Mock
    implements OrganizationRemoteClient {}

class OrganizationRepositoryImplTest extends BaseTest {
  late MockOrganizationRemoteClient remoteClient;
  late OrganizationRepositoryImpl repository;

  @override
  void setUpEach() {
    remoteClient = MockOrganizationRemoteClient();
    repository = OrganizationRepositoryImpl(remoteClient: remoteClient);
  }

  @override
  void tests() {
    test('getOrganizations maps remote DTOs to domain models', () async {
      when(() => remoteClient.fetchAll()).thenAnswer(
        (_) async => const [
          OrganizationDto(id: 'org-1', name: 'Casa Crew Roma', slug: 'roma'),
        ],
      );

      final result = await repository.getOrganizations();

      final orgs = (result as Success<List<Organization>>).data;
      expect(orgs, [
        const Organization(id: 'org-1', name: 'Casa Crew Roma', slug: 'roma'),
      ]);
    });

    test('inviteUser delegates to remoteClient.createInvitation', () async {
      when(
        () => remoteClient.createInvitation(
          organizationId: 'org-1',
          email: 'agente@casacrew.it',
        ),
      ).thenAnswer((_) async {});

      final result = await repository.inviteUser(
        organizationId: 'org-1',
        email: 'agente@casacrew.it',
      );

      expect(result, isA<Success<void>>());
      verify(
        () => remoteClient.createInvitation(
          organizationId: 'org-1',
          email: 'agente@casacrew.it',
        ),
      ).called(1);
    });

    test('returns Failure when remoteClient throws', () async {
      when(() => remoteClient.fetchAll()).thenThrow(Exception('db error'));

      final result = await repository.getOrganizations();

      expect(result, isA<Failure<List<Organization>>>());
    });
  }
}

void main() => OrganizationRepositoryImplTest().run();
