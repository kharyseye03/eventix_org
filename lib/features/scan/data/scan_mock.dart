import '../../../core/constants/constants.dart';
import '../../events/data/models/ticket_type.dart';
import 'models/paid_ticket.dart';
import 'scan_session.dart';

// shortcut: billets fictifs de « Nuit électrique » ; tout QR valide le prochain billet
// à scanner (puis un billet inventé), à remplacer par la vérification de l'API de contrôle
const _standard = TicketType(name: 'Standard', price: 2000, quota: 200);
const _premium = TicketType(name: 'Premium', price: 5000, quota: 30);
const _vip = TicketType(name: 'VIP', price: 10000, quota: 10);

final ScanSession scanSessionMock = ScanSession(
  gate: AppStrings.mainGate,
  fallbackTypes: const [_standard, _premium],
  tickets: {
    'nuit-electrique': [
      PaidTicket(
        number: 'NE-2406-00842',
        holder: 'Awa Ndiaye',
        type: _standard,
        scannedAt: DateTime(2027, 6, 24, 20, 42),
      ),
      const PaidTicket(
        number: 'NE-2406-00843',
        holder: 'Moussa Sow',
        type: _premium,
      ),
      PaidTicket(
        number: 'NE-2406-00839',
        holder: 'Fatou Diop',
        type: _standard,
        scannedAt: DateTime(2027, 6, 24, 20, 14),
      ),
      const PaidTicket(
        number: 'NE-2406-00844',
        holder: 'Ibrahima Ba',
        type: _vip,
      ),
      PaidTicket(
        number: 'NE-2406-00841',
        holder: 'Mariam Fall',
        type: _standard,
        scannedAt: DateTime(2027, 6, 24, 20, 41),
      ),
      PaidTicket(
        number: 'NE-2406-00840',
        holder: 'Ousmane Diallo',
        type: _standard,
        scannedAt: DateTime(2027, 6, 24, 20, 40),
      ),
      const PaidTicket(
        number: 'NE-2406-00845',
        holder: 'Aminata Sy',
        type: _premium,
      ),
      const PaidTicket(
        number: 'NE-2406-00846',
        holder: 'Cheikh Mbaye',
        type: _standard,
      ),
    ],
  },
);
