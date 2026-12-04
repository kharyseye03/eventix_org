/// « 0 entrée », « 1 entrée », « 176 entrées » : en français, 0 et 1 restent au singulier.
String formatCount(int count, String singular, String plural) =>
    '$count ${count <= 1 ? singular : plural}';
