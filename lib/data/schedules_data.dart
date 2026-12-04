/// ⚠️ HORAIRES D'EXEMPLE : remplacez-les par les horaires réels des lignes.
/// Structure : numéro de ligne -> direction -> type de journée -> heures.

const _semaineA = [
  '06:15', '06:45', '07:15', '07:45', '08:15', '08:45', '09:30', '10:15',
  '11:00', '11:45', '12:30', '13:15', '14:00', '14:45', '15:30', '16:15',
  '17:00', '17:45', '18:30', '19:15', '20:00',
];

const _semaineB = [
  '06:30', '07:00', '07:30', '08:00', '08:30', '09:00', '09:45', '10:30',
  '11:15', '12:00', '12:45', '13:30', '14:15', '15:00', '15:45', '16:30',
  '17:15', '18:00', '18:45', '19:30', '20:15',
];

const _samedi = [
  '07:00', '08:00', '09:00', '10:30', '12:00', '13:30', '15:00', '16:30',
  '18:00', '19:30',
];

const _dimanche = [
  '08:00', '09:30', '11:00', '13:00', '15:00', '17:00', '19:00',
];

const Map<String, Map<String, Map<String, List<String>>>> schedulesData = {
  '14': {
    'aller': {
      'ouvrable': _semaineA,
      'samedi': _samedi,
      'dimanche': _dimanche,
      'ferie': _dimanche,
    },
    'retour': {
      'ouvrable': _semaineB,
      'samedi': _samedi,
      'dimanche': _dimanche,
      'ferie': _dimanche,
    },
  },
  '25': {
    'aller': {
      'ouvrable': _semaineB,
      'samedi': _samedi,
      'dimanche': _dimanche,
      'ferie': _dimanche,
    },
    'retour': {
      'ouvrable': _semaineA,
      'samedi': _samedi,
      'dimanche': _dimanche,
      'ferie': _dimanche,
    },
  },
  '24': {
    'aller': {
      'ouvrable': _semaineA,
      'samedi': _samedi,
      'dimanche': _dimanche,
      'ferie': _dimanche,
    },
    'retour': {
      'ouvrable': _semaineB,
      'samedi': _samedi,
      'dimanche': _dimanche,
      'ferie': _dimanche,
    },
  },
};
