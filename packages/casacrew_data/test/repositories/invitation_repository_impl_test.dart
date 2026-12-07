import 'package:casacrew_data/src/datasource/invitation/invitation_remote_client.dart';
import 'package:casacrew_data/src/repositories/invitation_repository_impl.dart';
import 'package:casacrew_domain/casacrew_domain.dart';
import 'package:casacrew_network/casacrew_network.dart';
import 'package:casacrew_test_utils/casacrew_test_utils.dart';

class MockInvitationRemoteClient extends Mock
    implements InvitationRemoteClient {}

class InvitationRepositoryImplTest extends BaseTest {
  late MockInvitationRemoteClient remoteClient;
  late InvitationRepositoryImpl repository;

  @override
  void setUpEach() {
    remoteClient = MockInvitationRemoteClient();
    repository = InvitationRepositoryImpl(remoteClient: remoteClient);
  }

  @override
  void tests() {
    test('hasInvitation delegates to remoteClient.exists', () async {
      when(
        () => remoteClient.exists(
          organizationId: 'org-1',
          email: 'mario@agenzia.it',
        ),
      ).thenAnswer((_) async => true);

      final result = await repository.hasInvitation(
        organizationId: 'org-1',
        email: 'mario@agenzia.it',
      );

      expect((result as Success<bool>).data, isTrue);
      verify(
        () => remoteClient.exists(
          organizationId: 'org-1',
          email: 'mario@agenzia.it',
        ),
      ).called(1);
    });

    test('getInvitations maps remote DTOs to domain models', () async {
      final now = DateTime.utc(2026, 12, 7, 10);
      when(
        () => remoteClient.fetchByOrganization(organizationId: 'org-1'),
      ).thenAnswer(
        (_) async => [
          InvitationDto(
            id: 'inv-1',
            organizationId: 'org-1',
            email: 'mario@agenzia.it',
            role: 'agent',
            expiresAt: now.add(const Duration(days: 7)),
            createdAt: now,
          ),
        ],
      );

      final result = await repository.getInvitations(organizationId: 'org-1');

      expect((result as Success<List<Invitation>>).data, [
        Invitation(
          id: 'inv-1',
          organizationId: 'org-1',
          email: 'mario@agenzia.it',
          role: 'agent',
          expiresAt: now.add(const Duration(days: 7)),
          createdAt: now,
        ),
      ]);
    });

    test('returns Failure when remoteClient throws', () async {
      when(
        () => remoteClient.exists(
          organizationId: 'org-1',
          email: 'mario@agenzia.it',
        ),
      ).thenThrow(Exception('network error'));

      final result = await repository.hasInvitation(
        organizationId: 'org-1',
        email: 'mario@agenzia.it',
      );

      expect(result, isA<Failure<bool>>());
    });
  }
}

void main() => InvitationRepositoryImplTest().run();
