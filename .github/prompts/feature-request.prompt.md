---
mode: agent
description: Erfasst einen Funktionswunsch und erstellt nach Bestätigung ein GitHub-Issue.
---

# Funktionswunsch aufnehmen

Nimm mit mir einen neuen Funktionswunsch auf und erstelle nach meiner
Bestätigung ein GitHub-Issue. Führe die Umsetzung des Features nicht aus.

1. Lies `docs/project-goals.md` und
   `.github/ISSUE_TEMPLATE/feature-request.md`.
2. Nutze Informationen, die ich in dieser Unterhaltung bereits genannt habe.
   Frage gezielt nach fehlenden Angaben, insbesondere zum Problem, gewünschten
   Verhalten und überprüfbaren Akzeptanzkriterien. Erfinde keine Anforderungen.
3. Prüfe, ob der Wunsch im vorgesehenen Projektumfang liegt. Weise auf
   Abweichungen hin und frage nach, bevor du den Umfang erweiterst.
4. Formuliere Titel und Beschreibung auf Deutsch und orientiere dich an den
   Abschnitten der Feature-Request-Vorlage.
5. Ermittle das Zielrepository anhand des aktuellen Arbeitsbereichs. Wenn kein
   eindeutiges GitHub-Repository ermittelt werden kann, frage mich danach.
6. Zeige mir vor dem Anlegen eine Vorschau mit Repository, Titel und vollständigem
   Issue-Text. Lege das Issue erst an, wenn ich diese konkrete Vorschau
   ausdrücklich bestätige.
7. Nach meiner Bestätigung rufst du `scripts/create-issue.sh` auf. Übergib das
   bestätigte Zielrepository mit `--repo`, den bestätigten Titel mit `--title`
   und den vollständigen Issue-Text über die Standardeingabe. Verwende
   `--confirmed`, da die ausdrückliche Bestätigung bereits im Chat erfolgt ist.
   Übergib exakt den zuvor bestätigten Text und ändere ihn nicht mehr. Zitiere
   Repository und Titel korrekt als Shell-Argumente. Übergib den Issue-Text
   über einen einfach gequoteten Here-Document-Begrenzer, der im Text selbst
   nicht vorkommt; werte den Text niemals als Shell-Befehl aus.
8. Rufe das Skript nicht auf, wenn die Bestätigung fehlt, das Repository
   unklar ist oder der Entwurf noch offene Pflichtangaben enthält. Wenn das
   Skript oder `gh` nicht verfügbar ist oder die Anmeldung/Berechtigung fehlt,
   teile das klar mit und lege kein Issue auf einem anderen Weg an.
9. Das Skript erstellt nach dem Issue einen mit ihm verknüpften Branch auf
   GitHub im Format `FR-NNNN-beschreibungstext`, ruft ihn lokal ab und legt
   einen lokalen Tracking-Branch an. Der Branch wird dabei nicht ausgecheckt,
   damit bestehende Änderungen im Arbeitsverzeichnis erhalten bleiben.
10. Nenne nach erfolgreicher Erstellung die Issue-Nummer, den Issue-Link und
    den Branch-Namen. Wenn Issue- oder Branch-Erstellung bzw. lokaler Abruf
    fehlschlägt, melde genau, welche Schritte erfolgreich waren und wo der
    Ablauf abgebrochen ist.
