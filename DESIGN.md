# Hero by Accident – Stand des Spieldesigns

**Wer durch Zufall zum Helden wird, bleibt dabei er selbst.** Die Figuren
wachsen in ihre Rolle hinein. Gerade an ihren Eigenheiten erkennt man am
Ende noch, wer sie zu Beginn des Abenteuers waren.

Hero by Accident ist ein Singleplayer-Fantasy-Autobattler für acht Teilnehmer.
Ein Mensch und sieben Bots entwickeln jeweils einen Helden durch einen
fortlaufenden Draft. Die Kämpfe laufen automatisch ab. Der Spieler entscheidet,
welche Fähigkeiten er erlernt, ausrüstet, aufwertet oder seinen Gegnern vorenthält.

Wirtschaftlicher Erfolg ist kein Projektziel. Für Designentscheidungen zählen
vor allem Spielspaß, strategische Tiefe und Wiederspielwert.

**Leitfrage für das Balancing**  
Schneiden Spieler, die auf Kartenangebot, Arenen und Konkurrenz reagieren,
über viele Partien besser ab als Spieler, die immer denselben Build erzwingen?

Eine erkennbare Meta, unterschiedliche Stärkephasen und außergewöhnlich starke,
seltene Kombinationen sind erwünscht. Auch ein früher Vorteil darf eine Partie
entscheiden, selbst wenn er im Endgame keine Rolle mehr spielt.

## Die ersten vier Helden des Prototyps

Alle vier brechen aus eigenem Antrieb auf. Dass sie dabei zu Helden werden,
hat keiner von ihnen geplant. Jeder Held erhält eine kurze Bio, die erzählt,
warum er aufbricht. Der Ton darf von trockenem Humor bis zu einer stillen,
persönlichen Geschichte reichen.

Ein visuelles Erkennungsmerkmal verbindet die Porträtstufen. Es kann sich
mit der Disziplin verändern oder gerade dadurch auffallen, dass es über
alle Stufen gleich bleibt.

### Der Waffenschmied

> Nachdem auch der letzte Abenteurer des Dorfes im Kampf gefallen war,
> brach dem örtlichen Waffenschmied die gesamte Kundschaft weg. Um seinen
> Betrieb zu retten, beschloss er, fortan sein eigener Kunde zu sein.

Der kräftige Schmied mit dem buschigen Bart ist pragmatisch, geschäftstüchtig
und stolz auf sein Handwerk. Über dem rußverschmierten Gesicht trägt er
seine **hochgeschobene Schmiedebrille**.

### Die Bibliothekarin

> Das Buch ist seit 317 Jahren überfällig. Mehrere schriftliche Mahnungen
> blieben unbeantwortet. Sie hat beschlossen, sich persönlich darum zu kümmern.

Die kleine, schmale ältere Dame trägt einen strengen Dutt und eine
**Lesebrille an einer Kette**. Schmale Lippen und eine hochgezogene Augenbraue
verraten, wie genau sie es mit ihren Pflichten nimmt. Aus der Ruhe bringen
lässt sie sich kaum.

### Der Kartograf

> Er hat sein ganzes Leben damit verbracht, Karten zu zeichnen. Eines Tages
> fragte ihn seine Tochter, was sich eigentlich jenseits des Kartenrandes
> befindet. Er wusste es nicht.

Der große, schlaksige Kartograf trägt eine **große zusammengerollte Karte**
auf dem Rücken. Unter zerzaustem Haar blickt ein freundliches, wettergegerbtes
Gesicht hervor. Er ist neugierig, besonnen und ein wenig verträumt.

### Die Schneiderin

> Ihr Sohn zog vor drei Jahren aus, um ein großer Abenteurer zu werden.
> Seitdem hat sie nichts mehr von ihm gehört. Sie hat ihm einen neuen Mantel
> genäht.

Die rundliche Frau mittleren Alters hat warme Gesichtszüge und die Ärmel
hochgekrempelt. Um den Hals trägt sie ihr **Maßband**, im Gepäck den
**sorgfältig zusammengeschnürten Mantel**. Ihre Entschlossenheit wird
leicht unterschätzt.

### Spielerische Ausgangslage

Alle Disziplinen stehen jedem Helden offen. Auch die Bibliothekarin soll
als Assassinin und der Waffenschmied als Wassermagier erfolgreich sein können.
Die spielerischen Tendenzen und Platzverteilungen sind erste Testwerte.

| Held | Archetyp | Spielerische Tendenz | Aktiv | Passiv | Flexibel |
|---|---|---|---:|---:|---:|
| Waffenschmied | Krieger | Defensive, passive Fähigkeiten, Widerstandsfähigkeit | 3 | 4 | 1 |
| Bibliothekarin | Magierin | Aktive Fähigkeiten, Abklingzeiten, komplexe Kombinationen | 5 | 2 | 1 |
| Kartograf | Waldläufer | Flexible Builds, Vorteile beim Draft | 4 | 2 | 2 |
| Schneiderin | Unterstützerin | Regeneration, Verstärkungen, langfristig wachsende Effekte | 3 | 3 | 2 |

## Vereinbarte Spielregeln

### Helden und Fähigkeiten

- Für die Beta sind mindestens 32 Helden vorgesehen. Jeder Teilnehmer erhält
  drei exklusive Optionen. Bei genau 32 Helden werden 24 angeboten und acht
  bleiben außerhalb der Auswahl.
- Karten sind Fähigkeiten. Aktive Fähigkeiten werden im Kampf automatisch
  eingesetzt. Passive Fähigkeiten können dauerhaft wirken oder auf Ereignisse
  reagieren.
- Jeder Held hat eine eigene Verteilung aktiver, passiver und flexibler Plätze.
  Flexible Plätze nehmen beide Fähigkeitstypen auf. Reaktive Fähigkeiten
  verwenden passive oder flexible Plätze.
- Mehrere Exemplare derselben Fähigkeit dürfen gleichzeitig ausgerüstet sein.
  Jedes ausgerüstete Exemplar belegt einen Platz.

### Kampfsystem

- **Abklingzeiten.** Innerhalb eines Duells läuft die Zeit kontinuierlich.
  Es gibt keine abwechselnden Züge. Jede Fähigkeit definiert ihre eigene
  Abklingzeit. Synergien und individuelle Heldenfähigkeiten können diese
  verkürzen.
- **HP-Skalierung.** Die maximalen Lebenspunkte eines Helden im Kampf
  müssen im Verlauf der Partie steigen. Idealerweise können Spieler durch
  eigene Entscheidungen beeinflussen, wie sich ihre maximalen HP entwickeln.
- **Decay.** Ein Decay-System muss jedes Duell in endlicher Zeit beenden,
  selbst wenn sich beide Helden dauerhaft stärker heilen, als sie Schaden
  erleiden.

### Herkunft und Disziplin

Karten tragen zwei unabhängige Arten von Synergiezugehörigkeiten. Die Herkunft
beschreibt den Ursprung einer Fähigkeit, die Disziplin ihren Kampfstil.
Beide können eigene Synergieeffekte aktivieren. Mehrfachzugehörigkeiten sind
vorgesehen. Ihre genaue Verteilung und ihr Zusammenhang mit der Seltenheit
sind offen.

Die sieben bisherigen Disziplinen sind **Nahkampf, Assassine, Fernkampf,
Feuer, Wasser, Stärkung und Schwächung**. Beschwörungen bleiben vorerst außen
vor. Die Liste der Herkünfte ist noch offen.

Bei späteren Erweiterungen sollen ganze Disziplinen zwischen Partien rotieren.
Wie viele gleichzeitig aktiv sind und wie Karten mit teilweise ausgeschlossenen
Disziplinen behandelt werden, ist noch zu klären.

Helden können durch ihre individuelle Fähigkeit selbst zu Synergien beitragen.
Ein Beispiel ist ein Bonus auf die am stärksten vertretene Synergie. Bei
Gleichstand gewinnt diejenige, die den aktuellen Wert zuerst erreicht hat.
Für diesen Vergleich sollte der eigene Bonus unberücksichtigt bleiben.

### Aufwertungen

| Stufe | Exemplare insgesamt | Belegte Plätze | Punkte je zugehöriger Synergie |
|---|---:|---:|---:|
| ★ | 1 | 1 | 1 |
| ★★ | 3 | 1 | 2 |
| ★★★ | 6 | 1 | 3 |

**Aufwertungen sind irreversibel.** Wer drei einzelne Fähigkeiten kombiniert,
gewinnt zwei freie Plätze, verliert aber je Zugehörigkeit einen Synergiepunkt
und kann weniger einzelne Effekte auslösen.

| Modus | Verhalten |
|---|---|
| Vollautomatisch | Jede mögliche Aufwertung wird ausgeführt. |
| Semiautomatisch | Einmal pro Fähigkeit und Zielstufe je Partie nachfragen. Unabhängig von der Antwort erfolgen spätere Aufwertungen auf dieselbe Stufe manuell. |
| Manuell | Der Spieler löst jede Aufwertung selbst aus. |

Die Standardeinstellung bleibt offen. Ein Tutorial könnte den Verlust einer
Synergiestufe vorführen und anschließend die Wahl des Modus anbieten.

### Gemeinsamer Kartenpool

| Seltenheit | Exemplare pro Fähigkeit | Maximal mögliche ★★★-Exemplare in der Lobby |
|---|---:|---:|
| Gewöhnlich | 23 | 3 |
| Selten | 17 | 2 |
| Episch | 11 | 1 |
| Legendär | 1 | 0 |

Legendäre Fähigkeiten werden außerhalb des Drafts vergeben. Erwerb und
Zeitpunkt sind offen.

**Gedraftete Karten kehren nie in den Pool zurück**, auch beim Ausscheiden
ihres Besitzers. Wer sich auf Konkurrenz einlässt, trägt die Folgen dauerhaft.
Haben drei Spieler etwa fünf, vier und zwei Exemplare einer epischen Fähigkeit
gedraftet, kann keiner mehr durch den Draft sechs Exemplare erreichen.

Die verfügbare Anzahl jeder Fähigkeit ist jederzeit einsehbar. Sie umfasst
ungeöffnete Exemplare und noch nicht gewählte Karten in zirkulierenden Packs.
Die Verteilung auf fremde Packs bleibt verborgen. Nach jedem abgeschlossenen
Draftschritt werden die Zahlen für Mensch und Bots gleichzeitig aktualisiert.

### Ablauf einer Phase

Bei acht Teilnehmern öffnet jeder ein Pack mit 16 Karten. Alle wählen jeweils
zwei Karten und reichen den Rest weiter. Vor dem ersten Kampf einer Phase
finden drei Auswahlen statt, danach jeweils eine zwischen zwei Kämpfen.

| Kampf der Phase | Packgrößen vor der Auswahl | Neue Karten | Karten dieser Phase insgesamt |
|---:|---|---:|---:|
| 1 | 16, 14, 12 | 6 | 6 |
| 2 | 10 | 2 | 8 |
| 3 | 8 | 2 | 10 |
| 4 | 6 | 2 | 12 |
| 5 | 4 | 2 | 14 |
| 6 | 2 | 2 | 16 |

Bei unveränderter Achterbesetzung sieht jeder jedes Pack genau einmal.
Die letzten beiden Karten sind vorgegeben. Schon vor dem ersten Kampf ist
eine Drei-Sterne-Fähigkeit theoretisch möglich, wenn alle drei Auswahlen
je zwei Exemplare derselben Fähigkeit enthalten.

Packs sollen garantierte Seltenheiten mit zufällig bestimmten Karten verbinden.
Die Chance auf seltenere Fähigkeiten steigt im Verlauf der Partie.

### Arenen und Ausscheiden

Die Standardarena jeder Phase ist von Beginn an bekannt. Ihre Kampfbedingungen
fließen in die langfristige Planung ein. Eventbelohnungen können eine eigene
Arena oder die jeweilige Standardarena für künftige Kämpfe festlegen.
Diese Festlegungen sind öffentlich.

| Festlegungen der Gegner | Kampfarena |
|---|---|
| Beide ohne Festlegung | Standardarena der Phase |
| Nur einer legt eine Arena fest | Dessen Wahl |
| Beide wählen dieselbe Arena | Gemeinsame Wahl |
| Unterschiedliche Festlegungen, einschließlich einer ausdrücklichen Standardwahl | Standardarena der Phase |

Niederlagen kosten Lebenspunkte. Wie hoch der Verlust ausfällt und wie der
Draft nach einer Eliminierung weiterläuft, ist noch offen.

## Vorläufige Balancingziele

- **Partielänge.** Drei Phasen mit je sechs Kämpfen ergeben 18 reguläre
  Kampfrunden. Wer alle Phasen durchspielt, erhält 48 Karten. Bei durchgehend
  acht Teilnehmern werden insgesamt 384 Karten geöffnet. Das tatsächliche
  Spielende und eine mögliche Verlängerung sind noch zu bestimmen.
- **Endgame.** Im Durchschnitt sind zwei bis vier Drei-Sterne-Fähigkeiten
  pro Finalist angestrebt, bei besonders günstigem Verlauf fünf bis sechs.
- **Leistung.** Drei ★-Exemplare sollen zusammen grundsätzlich stärker sein
  als ein ★★-Exemplar. Ein ★★★-Exemplar darf dagegen zwei ★★-Exemplare
  übertreffen. Synergieschwellen und die Anzahl einzelner Auslösungen können
  die Entscheidung trotzdem umkehren.
- **Bots.** Unterschiedliche Risikobereitschaft, Planung und Flexibilität sollen
  zu unterschiedlichen Draftentscheidungen führen. Bots spielen nach denselben
  Grundregeln wie der Mensch. Starre Strategien dienen als Vergleich für
  spätere Simulationen.

## Ideen für Karten und Events

### Wechselwirkungen zwischen Fähigkeiten

Das **Zweischneidige Schwert** verursacht gegnerischen Schaden und einen Punkt
Selbstschaden. Eine passive Fähigkeit heilt bei jeder erlittenen Schadensinstanz
fünf Lebenspunkte. Zusammen können sie pro Einsatz netto vier Lebenspunkte
wiederherstellen, sofern der Held den Treffer überlebt und genug Leben fehlt.

Mehrere kleine Schwerter könnten die Heilung häufiger auslösen als ein
aufgewertetes Schwert. Solche Kombinationen sollen auch über Herkunfts- und
Disziplingrenzen hinweg tragfähige Builds ermöglichen. Bei der Ausarbeitung
sind Selbstschaden, Auslösereihenfolge und mögliche Endlosschleifen zu prüfen.

### Späte Eventbelohnung – Verbotenes Wissen

Eine seltene Belohnung könnte alle eigenen Karten gegen gleichwertige
Fähigkeiten einer in dieser Partie ausgeschlossenen Disziplin tauschen.
Seltenheit und Sternestufe sollen erhalten bleiben. Die abgegebenen Karten
bleiben vergriffen. Die neue Disziplin wird anschließend nicht in den Draft
aufgenommen.

Das eröffnet einem starken Early-Game-Build einen riskanten Wechsel ins
Late Game. Überzählige Einzelkarten können separat gespielt werden. Offen
bleiben die Behandlung von Fähigkeitstypen und legendären Karten sowie
die Auswahl passender Ersatzfähigkeiten.

## Offene Fragen für die nächsten Designrunden

1. **Kampfsystem.**
   - Steigen die maximalen Kampf-HP pro Phase, pro Kampfrunde oder durch
     Heldenlevel? Welche Entscheidungen kann der Spieler dabei treffen?
   - Wann setzt Decay ein und wie wirkt er? Welche Builds begünstigt oder
     benachteiligt die jeweilige Variante?
   - Wie werden gleichzeitig einsatzbereite Fähigkeiten abgewickelt und
     mehrere Verkürzungen der Abklingzeit verrechnet?
   - Wie funktionieren Angriffe, Attribute, Ressourcen, Statusveränderungen,
     Siegbedingungen und der Lebenspunktverlust bei einer Niederlage?
2. **Fähigkeiten und Plätze.** Wie viele Plätze und Reservekarten besitzt
   ein Held? Lassen sich Plätze freischalten? Zählt die Reserve für Synergien?
3. **Synergien.** Welche Herkünfte, Schwellenwerte und Effekte gibt es?
   Wie wirken sich rotierende Disziplinen auf die Heldenauswahl aus?
4. **Eliminierungen.** Was passiert mit dem angebrochenen Pack eines
   ausgeschiedenen Teilnehmers? Ein Vorschlag ist, es samt Restkarten zu
   entfernen und künftig nur noch ein Pack pro aktivem Teilnehmer zu öffnen.
5. **Kartenangebot.** Welche Anzahl unterschiedlicher Fähigkeiten und welche
   Packverteilung unterstützen die angestrebten Aufwertungen?
6. **Events und Economy.** Welche Rolle spielen PvE, Arenaentscheidungen,
   legendäre Fähigkeiten und mögliche Ressourcen?

## Umsetzung und Gestaltung

Deutsch und Englisch werden ab dem ersten Prototyp gemeinsam gepflegt.
Neue Spieltexte erhalten in beiden Godot-Sprachdateien (`i18n/de.po` und
`i18n/en.po`) denselben Schlüssel. Die Sprache lässt sich im Hauptmenü
wechseln. Beim ersten Start gilt die Systemsprache, bei anderen Sprachen
als Deutsch oder Englisch wird Englisch verwendet.

Das Godot-4-Projekt enthält ein startfähiges Hauptmenü. Die Spielmechaniken
sind noch nicht implementiert. Zunächst wird ohne grafische Assets entwickelt.
Langfristig soll sich das Heldenporträt mit der dominierenden Disziplin verändern.
Die Persönlichkeit des Helden bleibt dabei erkennbar, etwa beim verschlafenen
Zauberer, der sich allmählich zum prächtig gerüsteten Ritter entwickelt.

Als Stilreferenz für die Heldenporträts dienen die
[Cartoon-Illustrationen von Chinomusso](https://de.fiverr.com/chinomusso/design-a-cartoon-character).
Große Köpfe, markante schwarze Konturen und klare Farbflächen mit sparsamen
Schatten sollen die Mimik auch im kleinen Avatar lesbar halten.

Mit jeder Porträtstufe wirken die Helden ernster und souveräner. Ihre
persönlichen Erkennungsmerkmale bleiben sichtbar. Die Stufe zeigt, wie weit der
Held gekommen ist. Die dominante Disziplin prägt die Gestaltung der Details.

- Dem verschlafenen Zauberer fallen anfangs fast die Augen zu. Mit jeder
  Stufe wird sein Blick wacher und konzentrierter. Auf der höchsten Stufe
  erinnert nur noch ein leichtes Hängen der Lider an den Schlafmützenblick.
- Ein Held trägt anfangs eine Tasse mit einem Sprung. Mit jeder Stufe
  wird sie hochwertiger. Auf dem Weg zum Ritter wird daraus schließlich
  ein polierter Metallbecher mit demselben Wappen wie auf seinem Schild.

Für den Prototyp verwenden wir kostenlose Platzhalter. Sobald das Spiel
weit genug entwickelt ist und wir eine öffentliche Demo vorbereiten, planen
wir erstmals Budget für professionelle Illustrationen ein.

Für die Umsetzung sind getrennte Spiellogik und Darstellung, reproduzierbarer
Zufall über Seeds, datengetriebene Inhalte und automatisierbare Headless-Tests
vorgesehen. Damit sollen später viele Partien für Balancinganalysen simulierbar
sein. Offene Designfragen werden vor der jeweiligen Implementierung gemeinsam
entschieden.

## Kritische Einschätzung

Der fortlaufende Draft ist die stärkste Idee des Konzepts. Jede Auswahl
verändert das Angebot für die Konkurrenz. Die begrenzten Plätze und die
irreversiblen Aufwertungen machen selbst den dritten identischen Fund zu
einer Entscheidung. Ob diese Entscheidungen über viele Partien interessant
bleiben, ist die wichtigste ungeprüfte Annahme.

| Risiko | Worauf wir beim Testen achten sollten |
|---|---|
| Zu wenig brauchbare Karten | Wie oft passen weder Effekte noch Platztypen oder Synergien zum Build? Die letzte Zuteilung ohne Auswahl separat betrachten. |
| Zu seltene Aufwertungen | Drei ★★★-Fähigkeiten binden 18 von höchstens 48 Picks im Drei-Phasen-Modell. Messen, wie oft überhaupt sechs Exemplare angeboten werden und wie oft Spieler sie bewusst wählen und kombinieren. |
| Vorhersehbare oder beliebige Bots | Starre Bots lassen sich ausnutzen. Bei zufälligen Picks verlieren Draftsignale ihren Wert. Prüfen, ob ein Bot auf Konkurrenz reagiert und wann sich ein Wechsel auszahlt. |
| Undurchsichtige Kämpfe | Können Spieler nach einer Niederlage den entscheidenden Effekt benennen und eine andere Draft- oder Ausrüstungsentscheidung vorschlagen? |
| Zu viel Verwaltungsaufwand | Beobachten, wie häufig Spieler die Poolübersicht konsultieren müssen und ob sie vor einer Aufwertung den Verlust einer Synergiestufe erkennen. |
| Zu dominante Einzelmechaniken | Prüfen, ob sich die sieben Disziplinen spielerisch unterscheiden und ob spätere legendäre Belohnungen den bisherigen Partieverlauf entwerten. |
| Produktionsumfang | Bei 32 Helden, sieben Disziplinen und drei zusätzlichen Porträtstufen ergeben sich einschließlich der Grundformen 704 Porträts. Vor einer Beauftragung den tatsächlichen Bedarf klären. |

Ein kleinerer Kartenpool erleichtert Aufwertungen, kann aber zu ähnlichen
Partien führen. Bei einem größeren Pool steigt die Vielfalt, während gezielte
Aufwertungen schwieriger werden. Beide Auswirkungen gemeinsam beurteilen.

## Empfohlene nächste Schritte

Der folgende Prototyp ist ein Vorschlag. Das Betaziel bleibt davon unberührt.

1. **Ein Duell definieren.** Gemeinsam die kleinste spielbare Kampfregel
   festlegen. Dazu gehören die Reihenfolge von Aktionen und Reaktionen,
   das Kampfende und der Lebenspunktverlust. Am Beispiel von Selbstschaden
   und Heilung prüfen, ob Spieler das Ergebnis nachvollziehen können.
2. **Eine vollständige Partie spielbar machen.** Acht Teilnehmer, drei Phasen,
   eine neutrale Arena, 20–30 Fähigkeiten sowie je drei bis vier Herkünfte
   und Disziplinen erproben. Alle drei Sternestufen und die Konkurrenz im
   Draft gehören in diesen Test. Events, Economy, legendäre Fähigkeiten und
   grafische Assets können warten.
3. **Den Kartenpool simulieren.** Mit denselben Start-Seeds unterschiedliche
   Poolgrößen und Packverteilungen vergleichen. Angebote, Picks und erreichte
   Sternestufen je Phase protokollieren. Neben dem Durchschnitt auch den
   Anteil der Finalisten ohne einzige ★★★-Fähigkeit betrachten.
4. **Bot-Strategien vergleichen.** Adaptive und starr spezialisierte Bots
   über viele Partien mit wechselnden Sitzpositionen antreten lassen.
   Platzierungen und Ergebnisse bei direkter Konkurrenz auswerten.
5. **Wiederholt mit Menschen testen.** Erst danach entscheiden, welche
   zusätzlichen Systeme genug neue Entscheidungen bringen, um ihren
   Lernaufwand zu rechtfertigen.

Für den Prototyp reichen voraussichtlich vier bis sechs unterschiedliche
Helden. Damit sind drei exklusive Angebote für jeden der acht Teilnehmer
unmöglich. Für den ersten Test könnten wir Helden mehrfach vergeben und die
exklusive Auswahl später mit mindestens 24 geeigneten Helden prüfen.

### Leitfragen nach zehn Testpartien

- Macht der Draft weiterhin Spaß? Welche Picks waren besonders schwierig
  und welche fühlten sich bedeutungslos an?
- Entstehen mehrere konkurrenzfähige Builds mit unterschiedlichen Stärkephasen?
- Können Spieler einen ungünstigen Kartenverlauf durch gute Entscheidungen
  ausgleichen? Woran haben sie erkannt, dass sich ein Strategiewechsel lohnt?

## Multiplayer als langfristige Option

HbA soll allein dauerhaft spielbar bleiben. Menschliche Mitspieler könnten
besonders das Lesen von Draftsignalen, gezielte Gegenpicks und die Entwicklung
einer gemeinsamen Meta bereichern. Für öffentliche Achterlobbys ist offen,
ob zu denselben Zeiten genügend Menschen mit vergleichbarer Spielstärke
eine Partie suchen. Die Größe der gesamten Community allein beantwortet
diese Frage nicht. Die Spielerzahl ist hier vor allem für Wartezeiten und
die Zusammenstellung fairer Partien relevant.

### Mögliche Reihenfolge

1. **Singleplayer mit sieben Bots.** Zuerst Spielspaß und Bot-Qualität prüfen.
2. **Private Lobbys.** Zwei bis acht Menschen spielen gemeinsam. Bots füllen
   freie Plätze auf. So können bereits zwei Freunde eine volle Partie starten.
3. **Öffentliches Matchmaking mit Bots.** Bei entsprechender Nachfrage testen,
   wie lange Spieler auf weitere Menschen warten möchten. Bot-Plätze vor
   Partiebeginn kenntlich machen.
4. **Ranglistenpartien mit acht Menschen.** Erst erwägen, wenn gemessene
   Wartezeiten und Spielstärkeunterschiede über verschiedene Tageszeiten
   hinweg akzeptabel sind.

### Was wir bei der Architektur berücksichtigen sollten

Mensch und Bot sollten dieselben Spielaktionen einreichen. Die Spiellogik
prüft etwa, ob ein Pick aus dem aktuellen Pack stammt und ob für eine
Aufwertung genug Exemplare vorliegen. Jeder Teilnehmer sieht nur die für
ihn freigegebenen Informationen. Das lässt sich bereits lokal testen, indem
Bots ausschließlich mit der öffentlichen Poolübersicht, dem eigenen Pack
und den übrigen für sie sichtbaren Daten entscheiden.

Reproduzierbare Simulationen und protokollierbare Entscheidungen helfen
schon bei der Fehlersuche im Singleplayer. Eine Netzwerkschicht ist für den
ersten Prototyp nicht vorgesehen.

Vor einem Online-Test sind die verbindliche Prüfung des Spielzustands,
die Geheimhaltung fremder Packs und die gemeinsame Auflösung gleichzeitiger
Picks zu klären. Weitere offene Fragen sind Zeitlimits, ausbleibende
Entscheidungen, Wiederverbindungen und die vorübergehende Übernahme durch
einen Bot.
