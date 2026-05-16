import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

/// Endpoint pédagogique — Module 2 : insert ORM + relations `include`.
///
/// Côté client Flutter : `client.ormPractice.seedSampleData()` puis
/// `client.ormPractice.getTicketDetails(ticketId)`.
///
/// Après modification : `serverpod generate`.
class OrmPracticeEndpoint extends Endpoint {
  static const _employeeEmail = 'alice.exercice@helpdesk.local';
  static const _technicianEmail = 'bob.exercice@helpdesk.local';

  /// Insère un jeu de données d'exemple (utilisateurs, ticket, commentaires,
  /// étiquettes) puis retourne le ticket rechargé avec toutes ses relations.
  Future<Ticket> seedSampleData(Session session) async {
    final employee = await _getOrCreateUser(
      session,
      email: _employeeEmail,
      fullName: 'Alice Martin',
      role: UserRole.employee,
      department: 'RH',
    );

    final technician = await _getOrCreateUser(
      session,
      email: _technicianEmail,
      fullName: 'Bob Technicien',
      role: UserRole.technician,
      department: 'IT',
    );

    final ticket = await Ticket.db.insertRow(
      session,
      Ticket(
        title: 'Exercice ORM — PC ne démarre plus',
        description: 'Écran noir au démarrage après mise à jour Windows.',
        category: TicketCategory.it,
        priority: TicketPriority.high,
        createdById: employee.id!,
      ),
    );

    await Comment.db.insertRow(
      session,
      Comment(
        ticketId: ticket.id!,
        authorId: employee.id!,
        body: 'Le problème a commencé ce matin après la mise à jour.',
      ),
    );

    await Comment.db.insertRow(
      session,
      Comment(
        ticketId: ticket.id!,
        authorId: technician.id!,
        body: 'Note interne : vérifier le pilote graphique.',
        isInternal: true,
      ),
    );

    final vpnTag = await _getOrCreateTag(session, 'VPN');
    final windowsTag = await _getOrCreateTag(session, 'Windows');

    await TicketTag.db.insertRow(
      session,
      TicketTag(ticketId: ticket.id!, tagId: vpnTag.id!),
    );
    await TicketTag.db.insertRow(
      session,
      TicketTag(ticketId: ticket.id!, tagId: windowsTag.id!),
    );

    await Ticket.db.updateRow(
      session,
      ticket.copyWith(
        assignedToId: technician.id,
        status: TicketStatus.inProgress,
      ),
    );

    return (await _loadTicketWithRelations(session, ticket.id!))!;
  }

  /// Recharge un ticket par id avec créateur, assigné, commentaires (+ auteurs)
  /// et étiquettes liées.
  Future<Ticket?> getTicketDetails(Session session, int ticketId) async {
    return _loadTicketWithRelations(session, ticketId);
  }

  Future<AppUser> _getOrCreateUser(
    Session session, {
    required String email,
    required String fullName,
    required UserRole role,
    String? department,
  }) async {
    final existing = await AppUser.db.findFirstRow(
      session,
      where: (t) => t.email.equals(email),
    );
    if (existing != null) return existing;

    return AppUser.db.insertRow(
      session,
      AppUser(
        email: email,
        fullName: fullName,
        role: role,
        department: department,
      ),
    );
  }

  Future<Tag> _getOrCreateTag(Session session, String name) async {
    final existing = await Tag.db.findFirstRow(
      session,
      where: (t) => t.name.equals(name),
    );
    if (existing != null) return existing;

    return Tag.db.insertRow(session, Tag(name: name));
  }

  Future<Ticket?> _loadTicketWithRelations(Session session, int ticketId) {
    return Ticket.db.findById(
      session,
      ticketId,
      include: Ticket.include(
        createdBy: AppUser.include(),
        assignedTo: AppUser.include(),
        comments: Comment.includeList(
          include: Comment.include(author: AppUser.include()),
          orderBy: (t) => t.createdAt,
        ),
        ticketTags: TicketTag.includeList(
          include: TicketTag.include(tag: Tag.include()),
        ),
      ),
    );
  }

  Future<List<Ticket>> listOpenTickets(Session session) {
    final ticketList = Ticket.db.find(
      session,
      where: (t) => t.status.equals(TicketStatus.open),
      orderBy: (t) => t.createdAt,
      orderDescending: true,
      include: Ticket.include(createdBy: AppUser.include()),
    );

    return ticketList;
  }
}
