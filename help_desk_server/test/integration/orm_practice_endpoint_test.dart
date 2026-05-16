import 'package:help_desk_server/src/generated/protocol.dart';
import 'package:test/test.dart';

import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('Exercice ORM — OrmPracticeEndpoint', (sessionBuilder, endpoints) {
    test(
      'seedSampleData insère des données puis getTicketDetails charge les relations',
      () async {
        final ticket = await endpoints.ormPractice.seedSampleData(sessionBuilder);

        expect(ticket.id, isNotNull);
        expect(ticket.title, contains('Exercice ORM'));
        expect(ticket.status, TicketStatus.inProgress);
        expect(ticket.createdBy, isNotNull);
        expect(ticket.createdBy!.email, 'alice.exercice@helpdesk.local');
        expect(ticket.assignedTo, isNotNull);
        expect(ticket.assignedTo!.role, UserRole.technician);

        final reloaded = await endpoints.ormPractice.getTicketDetails(
          sessionBuilder,
          ticket.id!,
        );

        expect(reloaded, isNotNull);
        expect(reloaded!.comments, isNotNull);
        expect(reloaded.comments!.length, greaterThanOrEqualTo(2));
        expect(reloaded.comments!.first.author, isNotNull);
        expect(reloaded.ticketTags, isNotNull);
        expect(reloaded.ticketTags!.length, greaterThanOrEqualTo(2));
        expect(reloaded.ticketTags!.first.tag?.name, isNotNull);
      },
    );
  });
}
