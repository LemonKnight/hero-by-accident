# Hero by Accident – Stand des Spieldesigns

**Wer durch Zufall zum Helden wird, bleibt dabei er selbst.** Die Figuren
wachsen in ihre Rolle hinein. Gerade an ihren Eigenheiten erkennt man am
Ende noch, wer sie zu Beginn des Abenteuers waren.

Hero by Accident ist ein Singleplayer-Fantasy-Autobattler für acht Teilnehmer.
Ein Mensch und sieben Bots entwickeln jeweils einen Helden durch einen
fortlaufenden Draft. Die Kämpfe laufen automatisch ab. Der Spieler entscheidet,
welche Fähigkeiten er erlernt, ausrüstet, aufwertet oder seinen Gegnern vorenthält.
Wer einen Pick zum Studieren nutzt, überlässt den anderen das Kartenangebot
und kann beim Levelaufstieg früher einen begehrten Support wählen. Wie die
Supports mit den eigenen Fähigkeiten zusammenwirken, prägt den Kampfstil.

Wirtschaftlicher Erfolg ist kein Projektziel. Für Designentscheidungen zählen
vor allem Spielspaß, strategische Tiefe und Wiederspielwert.

**Leitfrage für das Balancing**
Schneiden Spieler, die auf Kartenangebot, Arenen und Konkurrenz reagieren,
über viele Partien besser ab als Spieler, die immer denselben Build erzwingen?

Eine erkennbare Meta, unterschiedliche Stärkephasen und außergewöhnlich starke,
seltene Kombinationen sind erwünscht. Auch ein früher Vorteil darf eine Partie
entscheiden, selbst wenn er im Endgame keine Rolle mehr spielt.

## Spielablauf auf einen Blick

| Bereich | Aktueller Entwurf |
|---|---|
| Partie | Acht Draftsitze, bis zu fünf Phasen mit je vier PvP-Runden. Ein Sieger bis Runde 21 ist das Balancingziel. |
| Draft | Acht Schritte je Phase, verteilt auf 3–2–2–1 vor den Kämpfen. Jeder Pick zum Studieren kostet eine Karte. |
| Karten | **Klarer Favorit für den Spieltest sind 72 Hauptfähigkeiten** mit 576 Exemplaren und bis zu 72 Picks pro Sitz. Als Vergleich dienen 48 Fähigkeiten mit 384 Exemplaren und bis zu 48 Picks. |
| Bestand | Bei fünf Hauptplätzen bis zu 13 verschiedene Hauptfähigkeiten inklusive Reserve, zuzüglich möglicher Helden- und Eventboni. Abwürfe bleiben aus dem Draftpool entfernt. |
| Aufwertung | Im neuen Testmodell ergeben drei gleiche ★ eine ★★. Für ★★★ braucht es eine besondere Quelle. Das bisherige Modell 1–2–4 dient als Vergleich. |
| Supports | Bei Levelaufstiegen aus einem eigenen Vorrat auswählen und einer kompatiblen Hauptfähigkeit zuordnen. |
| Ausscheiden | Bei 0 Spieler-HP oder weniger. Ghosts draften weiter. Bei ungerader Spielerzahl kämpft ein aktiver Held gegen einen Klon. |

Die folgenden Regeln beschreiben das Ziel des Spiels. Testwerte und offene
Varianten sind im jeweiligen Abschnitt gekennzeichnet. Der
[Stand des Prototyps](#umsetzung-und-gestaltung) und die
[nächsten Schritte](#empfohlene-nächste-schritte) stehen weiter unten.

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
Die Zahlen zeigen den bisherigen Prototyp ohne Supportplätze. Für das
Zielmodell werden die Plätze einschließlich Supports neu verteilt.

| Held | Archetyp | Spielerische Tendenz | Aktiv | Passiv | Flexibel |
|---|---|---|---:|---:|---:|
| Waffenschmied | Krieger | Defensive, passive Fähigkeiten, Widerstandsfähigkeit | 3 | 4 | 1 |
| Bibliothekarin | Magierin | Aktive Fähigkeiten, Abklingzeiten, komplexe Kombinationen | 5 | 2 | 1 |
| Kartograf | Waldläufer | Flexible Builds, Vorteile beim Draft | 4 | 2 | 2 |
| Schneiderin | Unterstützerin | Regeneration, Verstärkungen, langfristig wachsende Effekte | 3 | 3 | 2 |

## Spielregeln und Testmodelle

### Helden und Fähigkeiten

- Für die Beta sind mindestens 32 Helden vorgesehen. Jeder Teilnehmer erhält
  drei exklusive Optionen. Bei genau 32 Helden werden 24 angeboten und acht
  bleiben außerhalb der Auswahl.
- Karten sind Fähigkeiten. Aktive Fähigkeiten werden im Kampf automatisch
  eingesetzt. Passive Fähigkeiten können dauerhaft wirken oder auf Ereignisse
  reagieren. Supportfähigkeiten verändern die direkt mit ihnen verbundene
  Fähigkeit. Aktive und passive Fähigkeiten kommen aus dem regulären Draft
  und lassen sich aufwerten. Supports werden beim Levelaufstieg freigeschaltet.
  Für den ersten Test haben sie keine Sternestufen.
- Jeder Held hat eine eigene Verteilung aktiver, passiver und flexibler Plätze.
  Flexible Plätze nehmen beide Fähigkeitstypen auf. Reaktive Fähigkeiten
  verwenden passive oder flexible Plätze. Jeder dieser Hauptplätze kann
  eigene, fest zugeordnete Supportplätze besitzen. Die Belegung eines
  flexiblen Platzes ändert die Zuordnung seiner Supportplätze nicht.
- Mehrere Exemplare derselben Hauptfähigkeit dürfen gleichzeitig ausgerüstet sein.
  Jedes ausgerüstete Exemplar belegt einen Platz.

### Supportplätze und Buildwechsel

**Bestandslimit pro Spieler.** Das Grundlimit für verschiedene
Hauptfähigkeiten beträgt 2,5 × Anzahl der Hauptplätze (aufgerundet).
Heldenfähigkeiten oder Eventbelohnungen können dieses Limit erhöhen.
Dadurch entstehen keine zusätzlichen Ausrüstungsplätze.
Ausrüstung und Reserve zählen zusammen.
Duplikate und Aufwertungen derselben Fähigkeit zählen nur einmal, Supports
zählen nicht mit. Bei fünf Hauptplätzen sind das 13 verschiedene Fähigkeiten.
Im Spieltest prüfen, ob sich damit zwei vollständige, unterschiedlich
besetzte Sets und drei weitere Wechseloptionen ergeben. Dabei die aktiven,
passiven und flexiblen Plätze des jeweiligen Helden berücksichtigen.

**Abwerfen beim Draften.** Überschreitet die Auswahl eines Draftschritts
das Limit, wählt der Spieler vor der Bestätigung aus, welche Fähigkeiten
er abwirft, bis das Limit wieder eingehalten ist. Bei zwei Picks wird die
Auswahl gemeinsam geprüft. Weitere Exemplare bekannter Fähigkeiten
benötigen keinen zusätzlichen Platz.

**Grundregel für den Abwurf.** Abgeworfene Exemplare bleiben für den Rest
des Runs aus dem Draftpool entfernt. Ohne ausdrückliche Sonderregel kann
niemand mehr auf sie zugreifen.

**Optionale Ausnahme für Heldenfähigkeiten und Belohnungen.** Ein Effekt
könnte einem Spieler erlauben, eine aus dem Spiel entfernte Karte direkt
in seinen Bestand zu übernehmen. Für das gezielte Denien ist vor allem
der Zugriff auf gegnerische Abwürfe interessant. Ob solche Effekte auch
andere entfernte Karten wie verfallene Packreste erreichen, bleibt offen.

**Testregel für den Abwurf.** Auch neu gewählte Fähigkeiten dürfen direkt
abgeworfen werden. Die Vorschau zeigt alle betroffenen Exemplare und
Aufwertungen, denn erst das letzte Exemplar gibt den Platz frei.

Ein Support belegt einen eigenen Platz und wirkt nur auf die Fähigkeit am
zugehörigen Hauptplatz. Der Held legt die Verteilung fest. Hat ein Held
zwei aktive Plätze mit zwei und drei Supportplätzen, lassen sich die fünf
Supports nur im Verhältnis 2 zu 3 voll ausnutzen. Auch statische und
reaktive passive Fähigkeiten können passende Supports erhalten.

**Testaufbau mit neun Plätzen.** Angestrebt sind acht bis zehn Plätze
einschließlich Supports. Für den ersten Vergleich bieten sich fünf Hauptplätze
und vier Supportplätze an. Damit lässt sich bei vier Levelaufstiegen jeder
Supportplatz belegen, sofern die gewählten Supports passen. Die Zuordnung
bleibt heldenspezifisch. Ein mögliches Beispiel zeigt die Tabelle.

| Hauptplatz | Mögliche Belegung | Zugeordnete Supportplätze |
|---|---|---:|
| Aktiv | Feuerball | 2 |
| Flexibel | Regeneration oder Heilzauber | 1 |
| Passiv | Vitalität | 1 |
| Flexibel | Angriff oder passive Verstärkung | 0 |
| Aktiv | Frostblitz | 0 |

Bei Varianten mit fünf Supportplätzen bleibt unter der aktuellen Levelkurve
mindestens einer frei. Ob das als zusätzlicher Spielraum für die Zuordnung
genügt, ist eine Testfrage.

Die Reserve soll gezielte Anpassungen erlauben. Gegen einen Gegner, der
sich bei jedem Treffer heilt, könnte ein Feuerbuild viele kleine Treffer
durch eine Explosion ersetzen. Im Test beobachten, ob ein bis drei Wechsel
meist genügen und der Kern des Builds erhalten bleibt. Vorerst keine
starre Wechselgrenze vorsehen.

### Sichtbare Keywords und Kompatibilität

**Die Keywords der Hauptfähigkeit entscheiden, welche Supports passen.**
Herkunft und Disziplin bestimmen unabhängig davon die Synergiezugehörigkeit.
Eine Fähigkeit der Disziplin Feuer verursacht beispielsweise nur dann
Feuerschaden, wenn ihr Effekt das auch vorsieht.

| Hauptfähigkeit | Sichtbare Keywords | Beispieleffekt |
|---|---|---|
| Feuerball | Aktiv · Zauber · Projektil · Schaden · Treffer | Verursacht 100 Schaden. |
| Regeneration | Passiv · Trigger · Heilung | Heilt bei erlittenem Schaden 20 HP. |
| Vitalität | Passiv · Attribut · Leben | Gewährt 100 maximale Kampf-HP. |

Ein Support zeigt seine Voraussetzung in denselben Begriffen an.
**Mehrfachausführung erfordert „Aktiv“ oder „Trigger“.** Damit kann sie
Feuerball und Regeneration wiederholen. Vitalität hat keine Ausführung,
die wiederholt werden könnte. Ein passender Attributssupport kann ihren
Bonus dagegen um 50 % auf 150 Kampf-HP erhöhen.

| Supportbeispiel | Voraussetzung | Wirkung |
|---|---|---|
| Mehrfachausführung | Aktiv **oder** Trigger | Führt den Effekt mehrfach aus. |
| Verstärkung | Attribut | Erhöht den Attributsbonus. |
| Lebensentzug | Schaden | Heilt abhängig vom verursachten Schaden. |
| Brandbeschleuniger | Feuer **und** DoT | Verteilt denselben Brandschaden über kürzere Zeit. |

Weitere Bedingungen können Keywords ausdrücklich ausschließen. Nur
spielmechanisch relevante Keywords aufnehmen. In der Detailansicht stehen
sie direkt unter dem Namen. Die kompakte Packansicht bleibt übersichtlich.
Beim Draft und Ausrüsten passende Fähigkeiten hervorheben. Bei Bedarf
erklärt ein Tooltip, welche Voraussetzung fehlt. Die Vorschau zeigt die
modifizierten Werte. Auch Heldenfähigkeiten und Synergieboni können auf
dieselben Keywords Bezug nehmen.

### Kampfsystem

- **Abklingzeiten.** Innerhalb eines Duells läuft die Zeit kontinuierlich.
  Es gibt keine abwechselnden Züge. Jede aktive Fähigkeit definiert ihre eigene
  Abklingzeit. Synergien und individuelle Heldenfähigkeiten können diese
  verkürzen.
- **HP-Skalierung.** Die maximalen Lebenspunkte eines Helden im Kampf
  müssen im Verlauf der Partie steigen. Idealerweise können Spieler durch
  eigene Entscheidungen beeinflussen, wie sich ihre maximalen HP entwickeln.
- **Decay.** Mit Einbruch der Nacht setzt Decay ein. Er muss jedes Duell
  in endlicher Zeit beenden,
  selbst wenn sich beide Helden dauerhaft stärker heilen, als sie Schaden
  erleiden.

### Tempo und laufende Abklingzeiten

Ändert sich das Tempo, bleibt der erreichte Fortschritt jeder laufenden
Abklingzeit erhalten. Das neue Tempo gilt sofort für den verbleibenden
Anteil, sowohl bei Beschleunigung als auch bei Verlangsamung.

Beispiel: Nach 5 Sekunden bei 0 % Tempo ist eine Fähigkeit mit 10 Sekunden
Basisabklingzeit zur Hälfte bereit. Steigt das Tempo auf +50 %, benötigt
die zweite Hälfte bei gleichbleibendem Tempo noch 5 / 1,5 ≈ 3,33 Sekunden.
Die Fähigkeit ist somit nach insgesamt rund 8,33 Sekunden bereit.

### Snapshotting zum Zeitpunkt der Aktion

Bei Ausführung einer Aktion hält die Simulation die für ihre Effekte
relevanten Werte des ausführenden Helden fest. Auch spätere Schadens- und
Heilungsticks dieser Aktion verwenden diese Werte. Läuft etwa nach dem
Feuerball ein Schadensbonus aus, behält der bereits ausgelöste Brand
seine Stärke. Später erhaltene Boni verstärken ihn ebenfalls nicht.
Die Defensive des Ziels wird bei jedem Treffer und jedem Schadenstick
neu ausgewertet. Ein nachträglich aktivierter Schild schützt also auch
vor den nächsten Ticks eines bereits laufenden Brands. Eine abgelaufene
Schadensreduktion wirkt ab diesem Zeitpunkt nicht mehr.
Jeder Tick startet weiterhin eine eigene Triggerkette.

### Heilung, Schaden und Reflexion

- Überheilung bei vollen HP löst standardmäßig keine Heilungstrigger aus.
  Eine Heldenfähigkeit kann diese Regel ausdrücklich ändern.
- Ein vollständig blockierter Angriff zählt nie als Treffer. Vollständig
  blockierter Schaden zählt nur dann als erlittener Schaden, wenn eine
  Heldenfähigkeit dies ausdrücklich vorsieht.
- Selbstschaden löst Trigger für erlittenen Schaden aus.
- DoT-Ticks zählen als Schaden und lösen keine Treffertrigger aus.
- Lebensentzug berechnet sich aus dem tatsächlich verursachten Schaden
  nach allen Reduktionen. Er zählt als Heilung und folgt der Überheilungsregel.
  Selbstschaden und der von einem Schild absorbierte Anteil gewähren keinen
  Lebensentzug.
- Bei nichtkritischem Schaden gilt für Lebensentzug die volle Heil-Kritchance.
  War der auslösende Schaden kritisch, beträgt die Chance auf eine kritische
  Heilung durch Lebensentzug die positive Differenz zwischen
  Heil- und normaler Kritchance. Bei 35 % Heil- und 20 % normaler Kritchance
  sind es 15 %, bei gleicher oder niedrigerer Heil-Kritchance 0 %.
- Reflektierter Schaden kann Lebensentzug und andere Schadenstrigger
  auslösen. Eine erneute Reflexion ist ausgeschlossen.
- DoT-Ticks und reflektierter Schaden können weitere DoTs anwenden. Die
  Anwendung bleibt in der laufenden Triggerkette. Erst die später fälligen
  Ticks starten jeweils eine eigene Kette.
- Heilung kann kritisch ausfallen. HoT- und DoT-Ticks können das
  standardmäßig nicht.

### HP-Kosten von Fähigkeiten (zurückgestellt)

Für den ersten Prototyp sind keine Fähigkeiten mit HP-Kosten vorgesehen.
Sobald eine konkrete Fähigkeit sie benötigt, die folgenden Überlegungen
an ihrem Beispiel prüfen.

**Grundregel.** HP-Kosten zählen nicht als Selbstschaden. Würde die Zahlung
die HP auf 0 oder darunter senken, bleibt die Fähigkeit einsatzbereit,
ohne dass ihre Abklingzeit beginnt.

**Vorschlag zur erneuten Prüfung.** Ein Action-Tick wäre ein logischer
Schritt nach Abschluss aller für denselben Zeitpunkt fälligen Triggerketten.
So könnte eine Heilung eine blockierte Fähigkeit noch am selben Zeitpunkt
ermöglichen. Jede blockierte Fähigkeit würde pro Zeitpunkt höchstens einmal
erneut geprüft. Anschließend würden die neu entstandenen Ketten vollständig
abgearbeitet. Dafür wäre kein festes Zeitraster nötig, das kleine
Tempounterschiede verschlucken könnte.

**Offene Frage bei gleichzeitigen Kosten.** Reichen die HP nur für einen
Teil der Fähigkeiten, könnte die Platzierung die Reihenfolge bestimmen.
Von links nach rechts würden unbezahlbare Fähigkeiten übersprungen und
die Kosten jeder bezahlbaren Fähigkeit sofort reserviert. Bei 25 HP und
Kosten von 20, 15 und 10 HP käme nur die erste Fähigkeit zum Zug.
Ob die Platzierung diese strategische Bedeutung erhalten soll, bleibt offen.

### Tod und gleichzeitige Ereignisse

Sobald ein Held 0 HP oder weniger erreicht, gilt er unwiderruflich als tot.
Negative HP bleiben erhalten. Die Simulation verarbeitet alle für exakt
denselben Zeitpunkt fälligen Ketten vollständig, eine nach der anderen.
Auch als tot markierte Helden führen alle fälligen Aktionen und Reaktionen
aus, einschließlich Heilung und Lebensentzug. Eine Heilung kann den
HP-Endstand erhöhen, hebt die Todesmarkierung aber nicht auf.

Erst danach entscheidet der Kampfstand. Ist nur ein Held als tot markiert,
verliert er. Sind beide als tot markiert, gelten folgende Regeln:

- Haben beide am Ende wieder mehr als 0 HP, gewinnt der höhere Anteil
  der verbleibenden HP an den jeweiligen maximalen HP.
- Andernfalls gewinnt der höhere HP-Endstand. So gewinnt 0 gegen −5
  und −5 gegen −20.
- Bei exaktem Gleichstand im maßgeblichen Vergleich verlieren beide.
  Für den Vergleich zählen die ungerundeten Werte.

### Trigger und Auslösungsketten

**Arbeitsmodell für den Spieltest: einmal pro Zweig.** Ein Trigger darf
auf jedes passende Ereignis reagieren, sofern er dieses Ereignis weder
direkt noch indirekt selbst ausgelöst hat. Jeder Zweig übernimmt nur die
Trigger-IDs seiner eigenen Vorgeschichte. Zwei ausgerüstete Exemplare
derselben Fähigkeit haben getrennte Trigger-IDs. Auch die Trigger von
Heldenfähigkeiten und Synergieboni werden einzeln erfasst.

**Warum wir diese Variante zuerst testen.** Ein Treffer löst Heilung A
und Heilung B aus. Wer „Bei jeder Heilung Brand verursachen“ gewählt hat,
erwartet für beide Heilungen eine Reaktion. Beide Zweige dürfen denselben
Brandtrigger auslösen, unabhängig davon, welche Heilung zuerst erfolgt.
Wie sich die beiden Brandanwendungen stapeln, regelt der Statuseffekt.

**Bisherige Alternative: einmal pro Kette.** Eine gemeinsame Liste sperrt
jeden ausgelösten Trigger für alle weiteren Zweige derselben Kette. Das
begrenzt die Zahl der Reaktionen und vereinfacht die Verarbeitung. Im
Beispiel löst aber nur die erste Heilung Brand aus. Für Spieler ist schwer
erkennbar, warum die zweite Heilung trotz passender Kartenbedingung keinen
Brand auslöst.
Die Alternative bleibt bis nach ausführlichen Spieltests offen.

**Änderbarkeit der Triggersperre.** Zunächst nur die Sperre pro Zweig
implementieren. Die Kampfengine bündelt an einer Stelle, wie sie die
Triggerhistorie weitergibt, prüft und ergänzt. So lässt sich die Regel
später ändern, ohne Karten, Fähigkeiten oder einzelne Effekte anzupassen.
Die Sperre pro Kette bleibt eine dokumentierte Alternative. Ein automatisierter
Test prüft die beiden Brandanwendungen bei Heilung A und B sowie die Sperre
bei einer Rückkopplung.

**Spieltests.** Vor der ersten Auflösung fragen, wie oft die Spieler Brand
erwarten, ohne die Sperrregel vorab zu erklären. Danach getrennt erheben,
ob sie den Ablauf erklären können und ob ihnen das Bauen und Spielen
der Kombination Spaß macht. Bei stark verzweigten
Builds zusätzlich beobachten, wie viele Reaktionen entstehen und ob das
Kampfprotokoll verständlich bleibt.

**Kettengrenzen.** Alle unmittelbaren Folgeereignisse beider Helden teilen
dieselbe Ketten-ID. Innerhalb einer laufenden Kette kann keine neue starten.
Die Simulation arbeitet die Kette vollständig ab, bevor sie das nächste
unabhängige Ereignis verarbeitet.

Beispielsweise löst erlittener Schaden eine Heilung aus. Ein Synergiebonus
erlaubt kritische Heilungen. Ein weiterer Trigger reagiert auf die kritische
Heilung mit einem Feuerball. Löst dessen Schaden über Lebensentzug erneut
eine kritische Heilung aus, darf derselbe Feuerballtrigger auf diesem Zweig
kein zweites Mal reagieren. Solche Verbindungen sollen unterschiedliche
Builds ermöglichen. Im Test prüfen, ob generische Multiplikatoren wie
kritische Trefferchance trotzdem in fast jedem Build zur Pflicht werden.

**Auslösung und Ausführung unterscheiden.** Mehrfachausführung kann eine
einmal ausgelöste Regeneration mehrfach heilen lassen. Der Trigger der
Regeneration selbst wurde nur einmal ausgelöst.

**Periodische Effekte im Arbeitsmodell.** Jeder zeitversetzte Schadens-
oder Heilungstick startet bei Fälligkeit eine eigene Kette. Ein Feuerball
und das unmittelbare Anwenden von Brand teilen eine Ketten-ID. Jeder
spätere Brandtick erhält eine neue. So können beide Seiten von häufigen
Ereignissen profitieren. Ein Brandtick mit
10 Schaden kann eine gegnerische Heilung um 15 HP auslösen und gleichzeitig
die offensiven Trigger des Angreifers aktivieren. Im Spieltest auf
zeitversetzte Rückkopplungen achten, besonders wenn ein Tick
einen weiteren Brand erzeugen kann. Die Kettengrenzen bei Mehrfachausführung
und verzögerten Wiederholungen sind ebenfalls offen.

### Schutz vor übermäßig vielen Auslösungen

Kreative Kombinationen sollen sich entfalten können. Im regulären Kampf
gibt es daher kein pauschales Limit für die Anzahl der Triggerauslösungen.

- **Stapelregeln.** Für jeden Statuseffekt festlegen, wie erneute Anwendungen
  Stärke, Dauer und Anzahl der Stapel verändern. Besonders prüfen, ob sich
  periodische Effekte durch ihre eigenen Ticks unbegrenzt vermehren können.
- **Technische Obergrenze.** Ein Sicherheitslimit schützt die Simulation
  vor Überlastung. Wird es erreicht, den Fall als Simulationsfehler melden.
  Keine Reaktionen stillschweigend verwerfen und daraus einen Sieger ableiten.
- **Diagnoseprotokoll.** Bei ungewöhnlich vielen Ereignissen Zeitpunkt,
  Ketten-ID, beteiligte Fähigkeiten und Auslösungen je Trigger erfassen.
  So lässt sich erkennen, welche Wechselwirkung die Ereigniszahl erhöht.

### Herkunft und Disziplin

Karten tragen zwei unabhängige Arten von Synergiezugehörigkeiten. Die Herkunft
beschreibt den Ursprung einer Fähigkeit, die Disziplin ihren Kampfstil.
Beide können eigene Synergieeffekte aktivieren. Mehrfachzugehörigkeiten sind
vorgesehen. Ihre genaue Verteilung und ihr Zusammenhang mit der Seltenheit
sind offen.

Die sieben bisherigen Disziplinen sind **Nahkampf, Assassine, Fernkampf,
Feuer, Wasser, Stärkung und Schwächung**. Beschwörungen bleiben vorerst außen
vor. Die Liste der Herkünfte ist noch offen.

**Umfang pro Partie.** Mindestens sechs Herkünfte (Origins) sollen zur
Auswahl stehen. Mit acht könnte jeder Spieler eine eigene verfolgen. Mit
sechs entsteht bei acht Spezialisten zwangsläufig Konkurrenz, auch wenn
sie über unterschiedliche Disziplinen andere Karten priorisieren. Für den
ersten Vergleich testen wir sechs Herkünfte und sieben Disziplinen. Das
ergibt 42 mögliche Paare. Nicht jedes Paar muss gleich häufig vorkommen.
Später könnten etwa sechs aus acht Herkünften pro Partie aktiv sein.

Bei späteren Erweiterungen sollen ganze Disziplinen zwischen Partien rotieren.
Wie viele gleichzeitig aktiv sind und wie Karten mit teilweise ausgeschlossenen
Disziplinen behandelt werden, ist noch zu klären.

Helden können durch ihre individuelle Fähigkeit selbst zu Synergien beitragen.
Ein Beispiel ist ein Bonus auf die am stärksten vertretene Synergie. Bei
Gleichstand gewinnt diejenige, die den aktuellen Wert zuerst erreicht hat.
Für diesen Vergleich sollte der eigene Bonus unberücksichtigt bleiben.

### Aufwertungen

**Neues Testmodell.** Drei Exemplare derselben Hauptfähigkeit ergeben
eine ★★. Die zweite Aufwertung auf ★★★ ist nur über eine besondere Quelle
möglich, etwa ein Event oder eine Fähigkeit des Schmieds. So können Spieler
im Draft um die erste Aufwertung konkurrieren. Wie häufig die zweite
Aufwertung angeboten wird, bleibt offen.

**Bisheriges Vergleichsmodell 1–2–4.** Zwei Exemplare derselben Fähigkeit
und Sternstufe ergeben eines der nächsten Stufe. Für ★★★ braucht man vier
Originalkarten. Damit bleiben Aufwertungen auch bei 42 bis 48 verschiedenen
Fähigkeiten erreichbar. Die Synergiepunkte 2–3–5 sind ein eigener Testvorschlag.

| Stufe | Exemplare insgesamt | Belegte Plätze | Punkte je zugehöriger Synergie |
|---|---:|---:|---:|
| ★ | 1 | 1 | 2 |
| ★★ | 2 | 1 | 3 |
| ★★★ | 4 | 1 | 5 |

**Aufwertungen sind irreversibel.** Wer zwei ausgerüstete Exemplare
kombiniert, gewinnt einen Platz und verliert je Zugehörigkeit einen Punkt.
Vier einzelne ★ liefern 8 Punkte, zwei ★★ liefern 6 und eine ★★★ liefert 5.
Gerade bei freien Plätzen können mehrere Auslösungen oder eine erreichte
Synergieschwelle wichtiger sein als die höhere Sternstufe.

| Modus | Verhalten |
|---|---|
| Vollautomatisch | Jede mögliche Aufwertung wird ausgeführt. |
| Semiautomatisch | Einmal pro Fähigkeit und Zielstufe je Partie nachfragen. Unabhängig von der Antwort erfolgen spätere Aufwertungen auf dieselbe Stufe manuell. |
| Manuell | Der Spieler löst jede Aufwertung selbst aus. |

Die Standardeinstellung bleibt offen. Ein Tutorial könnte den Verlust einer
Synergiestufe vorführen und anschließend die Wahl des Modus anbieten.

### Gemeinsamer Kartenpool

**Bevorzugter Entwurf mit 72 Hauptfähigkeiten.** Der größere Pool soll
mehr ungewöhnliche Triggerketten und situative Konter ermöglichen. Die
Entscheidung bleibt bis zum Vergleich mit 48 Fähigkeiten offen. Im Test
zählt, ob Spieler die zusätzlichen Kombinationen tatsächlich nutzen und
wie sie den Zeitaufwand für Auswahl und Abwürfe bewerten.

**Mehr Kombinationen bei überschaubarer Reserve.** Der Draftpool bestimmt,
welche Kombinationen in einer Partie möglich sind. Das persönliche Limit
bestimmt, wie viele Optionen beim Umbau vor einem Kampf gleichzeitig zur
Wahl stehen. So kann der Draft mehr Fähigkeiten anbieten, ohne die Reserve
entsprechend zu vergrößern. Bei vollem Bestand muss der Spieler abwägen,
ob eine neue Triggerkette oder ein Konter gegen den nächsten Gegner den
Verlust einer bisherigen Option rechtfertigt.

**Verteilung für beide Spieltestvarianten.** Jede Hauptfähigkeit kommt
3n + 2 Mal vor. Die zwei zusätzlichen Exemplare erlauben Konkurrenz um
die letzte reguläre Aufwertung. Supports haben einen eigenen Vorrat.

| Seltenheit | Exemplare je Fähigkeit | Max. reguläre Aufwertungen je Fähigkeit | 48 Fähigkeiten | 72 Fähigkeiten |
|---|---:|---:|---:|---:|
| Gewöhnlich | 11 | 3 | 16 × 11 | 24 × 11 |
| Selten | 8 | 2 | 16 × 8 | 24 × 8 |
| Episch | 5 | 1 | 16 × 5 | 24 × 5 |
| Gesamt | | | 384 | 576 |

Bei einer epischen Fähigkeit kann höchstens ein Spieler drei Exemplare
sammeln. Halten zwei Spieler je zwei, entscheidet das fünfte Exemplar.
Ein dritter Spieler kann das fünfte Exemplar nehmen und behalten. Damit
blockiert er beide Aufwertungen sicher, bindet aber einen Platz, wenn die
Fähigkeit neu für ihn ist. Wirft er sie sofort ab, spart er den Platz,
riskiert aber, dass ein Gegner mit Zugriff auf Abwürfe die Aufwertung
doch noch schafft. Im Test beobachten, wann Spieler dafür einen Platz
freihalten und wann sie lieber abwerfen oder studieren.

**Bisherige Simulation mit 1–2–4.** Alle acht Sitze haben bis zu 48 Picks. Der reguläre Pool umfasst daher
genau 384 Exemplare aktiver und passiver Fähigkeiten. Supports haben einen
eigenen Vorrat. Erreicht die Partie Phase 5, liegen beim Öffnen der
letzten Packs alle übrigen Karten im Umlauf. Ihre Verteilung bleibt geheim.
Zusätzliche Eventkarten müssten separat berücksichtigt werden.

**Zwei simulierte Varianten.** Die Angaben zählen Fähigkeiten × Exemplare.
Die folgenden Verteilungen gelten nur für die bisherigen Simulationen.

| Seltenheit | 42 Fähigkeiten | 48 Fähigkeiten | Max. ★★★ je Fähigkeit bei 1–2–4 |
|---|---:|---:|---:|
| Gewöhnlich | 14 × 12 | 16 × 12 | 3 |
| Selten | 16 × 9 | 16 × 8 | 2 |
| Episch | 12 × 6 | 16 × 4 | 1 |
| Gesamt | 384 | 384 | |

Legendäre Fähigkeiten sind Unikate außerhalb des Drafts. Erwerb und
Zeitpunkt sind offen.

**Gedraftete Karten kehren nie in den Pool zurück**, auch beim Ausscheiden
ihres Besitzers. Wer sich auf Konkurrenz einlässt, trägt die Folgen dauerhaft.
Gibt es nur vier Exemplare einer epischen Fähigkeit, genügt ein einziger
gegnerischer Pick, um die eigene ★★★ im regulären Draft auszuschließen.

Der Poolbestand umfasst ungeöffnete Exemplare und noch nicht gewählte Karten
in zirkulierenden Packs. Die Verteilung auf fremde Packs bleibt verborgen.
Zu Beginn des Draftabschnitts vor jedem Kampf werden Poolbestand und
Gegnerdecks gleichzeitig für Menschen und aktive Bots festgehalten.
Während der 3, 2, 2 oder 1 Draftschritte zieht jeder Sitz vom angezeigten
Bestand nur seine eigenen bestätigten Karten ab. Fremde Picks und verfallene
Restkarten fließen erst zu Beginn des nächsten Abschnitts in die Anzeige ein.

### Ablauf einer Phase

**Arbeitsstand für den Spieltest.** Jede Phase umfasst vier PvP-Kämpfe.
Vor den vier Kämpfen finden der Reihe nach drei, zwei, zwei und ein
Draftschritt statt. Events können dazwischenliegen
und zählen nicht als PvP-Runden. Zu Beginn jeder Phase öffnen alle acht
Draftteilnehmer einschließlich der Ghosts je ein Pack. Die Packs wandern
gemeinsam weiter, sobald alle Picks des Schritts feststehen.

Ein **Draftschritt** umfasst die gleichzeitigen Entscheidungen aller aktiven
Spieler und die anschließenden Ghostentscheidungen. Ein **Pick** ist die
einzelne Wahl zwischen Karte und Studieren. In Phase 1 hat jeder Sitz zwei
Picks pro Schritt, in den Phasen 2 bis 5 jeweils einen.

Die Tabelle zeigt den Verlauf, wenn alle Spieler Karten nehmen. Wer stattdessen
studiert, lässt mehr Karten für den nächsten Sitz im Pack. Die Zahl der
Draftschritte bleibt gleich.

| Kampf der Phase | Schritte | Phase 1, verfügbare Karten | Zuwachs | Ab Phase 2, verfügbare Karten | Zuwachs |
|---:|---:|---|---:|---|---:|
| 1 | 3 | 16 → 14 → 12 | +6 | 8 → 7 → 6 | +3 |
| 2 | 2 | 10 → 8 | +4 | 5 → 4 | +2 |
| 3 | 2 | 6 → 4 | +4 | 3 → 2 | +2 |
| 4 | 1 | 2 | +2 | 1 | +1 |

**Warum dieser Rhythmus?** Bis zu sechs Startkarten lassen schon vor dem ersten
Kampf eine Richtung erkennen. Drei frühe Auswahlen geben auch später jeder
Phase einen spürbaren Auftakt. Wer den Ablauf einmal gelernt hat, kann in
jeder Phase gleich planen. Im Spieltest prüfen, ob die Wartezeit bis zum
ersten Kampf passt. Ob Events zusätzliche Karten vergeben, bleibt offen.

**Spieltest zur Draftdauer.** Bei 40 Draftschritten und 20 Kämpfen zwei
Varianten mit gleichem Bestandslimit und gleichen Aufwertungsregeln vergleichen.
Die erste hat 48 Hauptfähigkeiten und bis zu 48 Picks pro Sitz (2–1–1–1–1
Picks je Schritt nach Phase), die zweite 72 und bis zu 72 Picks (2–2–2–2–1).
Bei einem Pick pro Schritt startet jedes Pack mit acht Karten, bei zwei
Picks mit 16 Karten.

Je Phase die Zeit vom Öffnen der Packs bis zur letzten Bestätigung messen
und den Draftanteil an der gesamten Spielzeit ausweisen. Pro Spieler
Auswahlzeit, Zeit für Abwürfe und Wartezeit auf andere getrennt erfassen.
Nach dem Run fragen, ab wann sich der Draft zu lang angefühlt hat und ob
die zusätzlichen Picks noch zu interessanten Buildwechseln geführt haben.

**Spannungsbogen als Testhypothese.** Zu Phasenbeginn können volle Packs
neue Kombinationen eröffnen. Wenn die Auswahl schrumpft, kann sich die
Aufmerksamkeit auf den nächsten Gegner und den Umbau aus der Reserve
verlagern. Im Spieltest nachfragen, ob die letzten Picks als willkommene
Pause oder als Leerlauf erlebt werden und ob der nächste Phasenbeginn
wieder spannende Entscheidungen bringt.

**Warum im 48er-Draft ab Phase 2 nur ein Pick?** Zwei Picks aus einem 8er-Pack würden
bei acht Spielern nur vier Packs zeigen. Mit einem Pick sieht jeder alle
acht Packs. Wer eine Aufwertung nimmt, muss unter Umständen dem
Nachbarn eine starke Karte überlassen. Auch nach dem ersten Ausscheiden
sieht jeder jedes Pack der Phase genau einmal.

| Phase | PvP-Runden | Maximal erhaltene reguläre Karten vor dem jeweiligen Kampf, kumuliert |
|---|---|---|
| 1 | 1–4 | 6, 10, 14, 16 |
| 2 | 5–8 | 19, 21, 23, 24 |
| 3 | 9–12 | 27, 29, 31, 32 |
| 4 | 13–16 | 35, 37, 39, 40 |
| 5 | 17–20 | 43, 45, 47, 48 |
| Mögliches Finale | 21 | höchstens 48, kein weiterer Draft |

Beim frühestmöglichen Ausscheiden in Runde 7 hat ein Spieler damit bis zu
23 der 48 regulären Karten. Im Test beobachten, ob bis dahin ein tragfähiger
Build entsteht und spätere Einzelpicks noch interessante Entscheidungen bieten.

Packs sollen garantierte Seltenheiten mit zufällig bestimmten Karten verbinden.
Die Chance auf seltenere Fähigkeiten steigt im Verlauf der Partie.

**Verteilung der Seltenheiten.** Die Gewichte gelten je Ziehung ohne
Zurücklegen. Sobald eine Seltenheit im ungeöffneten Vorrat erschöpft ist,
verteilt sich ihre Chance proportional auf die übrigen Gewichte. Die 64
gezogenen Karten werden vor der Verteilung auf die acht Sitze gemischt.

| Phase | Gewöhnlich | Selten | Episch |
|---|---:|---:|---:|
| 1 (fest je Pack) | 14 | 2 | 0 |
| 2 | 55 % | 35 % | 10 % |
| 3 | 35 % | 45 % | 20 % |
| 4 | 25 % | 45 % | 30 % |

In Phase 5 werden alle 64 übrigen Exemplare zufällig verteilt. Ab Phase 2
kann ein Pack keine, eine oder mehrere epische Karten enthalten.

**Startpacks als Balancingtest.** Jedes der acht Startpacks enthält genau
zwei seltene (blaue) und 14 gewöhnliche Karten. Das ergibt 16 seltene und
112 gewöhnliche Karten in der Lobby. Die Garantie gilt beim Öffnen. Beim
Weiterreichen werden bereits entnommene blaue Karten nicht ersetzt. Alle
16 Karten bleiben erkennbar. Entnommene Karten stehen vorne und tragen ein
rotes X. Danach folgen die verfügbaren Karten nach absteigender Seltenheit.

Die beiden seltenen Karten müssen keine gemeinsame Synergie haben. Wer früh
eine Buildrichtung verfolgt, kann zwei passende gewöhnliche Karten wählen,
eine davon mit einer blauen kombinieren oder beide blauen Karten nehmen.
Auch das gezielte Vorenthalten starker Karten ist eine mögliche Strategie.
Die nächste Person kann aus den Kreuzen Rückschlüsse ziehen, kennt aber die
Motive der Vorgänger nicht.

**Frühe Aufwertungen sind erwünscht.** Schon vor dem ersten Kampf darf
eine gewöhnliche ★★★ oder eine seltene ★★ entstehen. Wer zwei gewöhnliche
Duplikate nimmt, lässt unter Umständen beide blauen Karten weiterwandern.
Wer Blau priorisiert, kann auf ein zweites Exemplar spekulieren. Es gibt
keine Sperre nach Runde und keine Garantie gleich starker Startbuilds.
Im Test beide Fälle und ihr gemeinsames Auftreten getrennt erfassen.

Im Spieltest prüfen, ob die höhere Einzelstärke seltener Karten gegen die
bessere Verfügbarkeit gewöhnlicher Karten für Aufwertungen aufwiegt. Wie oft
werden null, eine oder zwei blaue Karten gewählt und warum? Wenn beide blauen
Karten unabhängig vom Helden fast immer die beste Wahl sind, fehlt der
gewünschte Entscheidungsspielraum.

### Studieren statt eine Karte zu nehmen

Für jeden Pick kann ein aktiver Spieler eine Karte nehmen oder **Studieren**
wählen. In Phase 1 sind pro Schritt zwei Karten, eine Karte plus einmal
Studieren oder zweimal Studieren möglich. Ab Phase 2 gibt es einen Pick
pro Schritt. Bereits erhaltene Karten lassen sich nicht in XP umwandeln.

**Studieren verbraucht einen Pick und lässt alle noch verfügbaren Karten
im Pack.** Man erhält Erfahrung, verzichtet aber auf eine eigene Karte
und auf die Möglichkeit, mit diesem Pick einem Gegner eine Karte
vorzuenthalten. Im letzten Schritt gibt es keinen nachfolgenden Sitz mehr.
Nur tatsächlich genommene Karten werden durchgekreuzt.
Nach dem achten Schritt werden alle Restkarten dauerhaft aus dem Pool
entfernt. Sie wandern weder weiter noch in spätere Phasen zurück.

Studieren beispielsweise zwei der ersten sieben Spieler bei einem 8er-Pack,
bleiben dem letzten drei Karten zur Wahl. Nimmt er eine, verfallen zwei.
Studiert er ebenfalls, verfallen alle drei. Selbst die einzige übrige Karte
kann genau zum eigenen Build passen. Die Entscheidung bleibt dann zwischen
dieser Karte und Erfahrung.

**Testwerte für Erfahrung.** Jeder abgeschlossene PvP-Kampf bringt unabhängig
vom Ergebnis 4 XP. Auch Events können Erfahrung als Belohnung anbieten.
Der Ertrag je Studieren sinkt pro Spieler innerhalb einer Phase und wird
zu Beginn der nächsten Phase zurückgesetzt. Gesammelte XP bleiben erhalten.

| Studieren in dieser Phase | 1. Mal | 2. Mal | 3. Mal | Danach |
|---|---:|---:|---:|---:|
| Zusätzliche XP | 4 | 2 | 1 | 0 |

**Bilanz nach fünf vollständigen Phasen** für einen durchgehend aktiven
Spieler, ohne Karten aus Events und ohne Kampf- oder Event-XP.

| Studieren pro Phase | Picks für XP | Reguläre Karten | XP aus Studieren |
|---|---:|---:|---:|
| Nie | 0 | 48 | 0 |
| Einmal | 5 | 43 | 20 |
| Zweimal | 10 | 38 | 30 |
| Dreimal | 15 | 33 | 35 |

**Balancingziel.** Ein- bis zweimal pro Phase zu studieren darf für
erfahrene Spieler üblich sein. Entscheidend ist, ob das
Angebot, die Konkurrenz und die nächste Levelschwelle den Zeitpunkt verändern.
Ein drittes Mal zu studieren sollte eine bewusste Abwägung bleiben. Bei
besonders guten Karten kann es sich lohnen, ganz darauf zu verzichten.
Prüfen, ob Spieler bei einem eingespielten Build weiterhin situative
Konter für die Reserve wählen.

### Event-XP und alternative Belohnungen

Ein Event kann beispielsweise die Wahl zwischen 4 XP und der Festlegung
einer zum Build passenden Arena anbieten. Für die Arena gelten die üblichen
Regeln bei gegnerischen Festlegungen. Event-XP verändern den Zähler fürs
Studieren nicht. Der nächste Pick bringt weiterhin genauso viel Erfahrung
wie vor dem Event.

| Entscheidung in einer Phase | XP aus Studieren | Event-XP | Zusätzliche XP | Für XP verwendete Picks |
|---|---:|---:|---:|---:|
| Dreimal studieren und Arena wählen | 7 | 0 | 7 | 3 |
| Zweimal studieren und Arena wählen | 6 | 0 | 6 | 2 |
| Einmal studieren und Event-XP wählen | 4 | 4 | 8 | 1 |
| Nur Event-XP wählen | 0 | 4 | 4 | 0 |

Wer einmal studiert und die Event-XP nimmt, erhält gegenüber dreimaligem
Studieren zwei zusätzliche Karten und liegt am Phasenende bei sonst gleichen
Bedingungen 1 XP vorn. Dafür entfällt die Arenawahl. Für die Supportauswahl
kann trotzdem der andere Spieler zuerst an der Reihe sein, wenn er die
Levelschwelle schon vor dem Event erreicht hat.

### Levelaufstieg und Reihenfolge der Supportwahl

Alle starten auf Level 1. Wer eine Schwelle erreicht, wählt genau einen
noch verfügbaren Support des zugehörigen Tiers aus dem gemeinsamen Vorrat.
Das Tier bestimmt, ab wann ein Support angeboten wird. Es ist unabhängig
von Seltenheit und Sternstufe der Hauptfähigkeit. Frühe Levelaufstiege
geben damit Zugriff auf eine größere Auswahl. Der gewählte Support gehört
zur eigenen Sammlung und kann auf passenden Plätzen ausgetauscht werden.

| Level | Gesamt-XP als Testwert | Support-Tier |
|---|---:|---|
| 2 | 10 | C |
| 3 | 26 | B |
| 4 | 46 | A |
| 5 | 70 | S |

**Zusammenspiel mit dem Draft.** Die ersten Support-Tiers sollen den Vorteil
frühen Levelns begrenzen. Später konkurriert der Zugang zu stärkeren Supports
mit hochwertigeren Draftkarten. Im Test prüfen, ob sich frühes Studieren
zuverlässig für mehrere Tiers auszahlt und ob unterschiedliche Builds
innerhalb eines Tiers unterschiedliche Supports bevorzugen.

**Die Auswahl erfolgt nach dem letzten Draftschritt vor dem Kampf.**
Für jedes Level wird festgehalten, wann die XP-Schwelle erstmals erreicht
wurde. Alle Entscheidungen eines Draftschritts gelten als gleichzeitig.

1. Wer die Schwelle in einer früheren PvP-Runde erreicht, wählt zuerst.
2. In derselben Runde hat der frühere Draftschritt Vorrang.
3. Für denselben Schritt eine anfangs ausgeloste Reihenfolge testen.
   Wer bei einem Gleichstand Vorrang erhält, rückt ans Ende dieser Reihenfolge.

Klickgeschwindigkeit und überschüssige XP entscheiden die Reihenfolge nicht.
Die genaue Einordnung von Kampf- und Event-XP sowie die Behandlung mehrerer
Levelaufstiege auf einmal sind noch offen.

**Beispiel vor Runde 3.** Zwei Spieler haben nach zwei Kämpfen je 8 XP
und bisher weder studiert noch Event-XP erhalten. Einer studiert im ersten
der beiden Draftschritte, der andere im zweiten. Beide erreichen 12 XP und
haben gleich viele Karten. Der erste wählt seinen C-Support zuerst. Dafür
hat er bei der potenziell besseren Kartenauswahl auf einen Pick verzichtet.
Wer wartet, sieht mehr vom eigenen Draft und riskiert, dass ein gewünschter
Support bereits vergeben ist.

Im Test prüfen, ob dieser Vorteil frühes Studieren zu attraktiv macht.
Offen sind die Zahl der Supports und Exemplare pro Tier sowie die Auswahl
für den letzten Spieler, wenn kaum noch kompatible Supports übrig sind.

### Deckverwaltung, Pool- und Gegnerübersicht im Draft

Der eigene Draft soll ohne Gegneranalyse spielbar sein. Gegnerdecks und
Poolzahlen sind auf Abruf zugänglich. Beim Öffnen und Schließen der
Detailansichten bleiben Pack, markierte Karten und geplante XP-Picks erhalten.

**Poolübersicht als Kartenkatalog.** Ein kleines Symbol neben „Gegner“ öffnet
jederzeit die „Kartenübersicht“. Neue Spieler sollen hier entdecken können,
welche Fähigkeiten es im Spiel gibt und was sie bewirken. Die Übersicht zeigt
alle regulären Draftkarten nach Seltenheit gruppiert, auch bei leerem Bestand.
Bild, Name und Effekt stehen im Vordergrund.

Am Rand jeder Karte steht in kleinerer, gut lesbarer Schrift der bekannte
Bestand im Verhältnis zur ursprünglichen Anzahl, etwa „4/12“. Ein dezenter
Hinweis unter der Liste erklärt die Zahlen, etwa „Verfügbar / gesamt · Stand
vor Kampf 3 · eigene Picks bereits abgezogen“. Niedrige Bestände erhalten
keine Warnfarbe und lösen keine Meldung aus. Wer während des Abschnitts einschätzen
will, welche Fähigkeiten umkämpft sind, kann die durchgekreuzten Karten in
den weitergereichten Packs vergleichen.

**Eigenes Deck.** Beim Überfahren des eingekreisten i neben dem Deck erscheint
eine Kurzstatistik. Sie trennt Herkunft und Disziplin und zählt je Synergie
aktive und passive Karten nach Sternstufe. Supports erscheinen separat
mit Tier und Zuordnung zum Hauptplatz. Karten mit
mehreren Zugehörigkeiten zählen in jeder passenden Zeile, insgesamt nur einmal.

Ein Klick auf das i öffnet die Deckverwaltung mit allen Karten, den belegten
und freien Plätzen sowie der Reserve. Dort kann man Fähigkeiten austauschen
und Karten aufwerten. Vor einer irreversiblen Aufwertung soll eine Vorschau
zeigen, wie sich Platzbedarf und Synergiepunkte ändern. Sobald die Schwellen
feststehen, kann die Übersicht auch den Abstand zur nächsten Stufe anzeigen.
Ob Reservekarten Synergiepunkte liefern, ist noch offen.

**Gegner.** Der Zugang liegt in der unteren Leiste neben „Zum Hauptmenü“.
Die Übersicht zeigt die Helden aller Gegner und ihr gesamtes Deck einschließlich
Reserve. Die zuletzt ausgerüsteten Fähigkeiten sind markiert. Zu jedem Gegner
gehört eine Synergieübersicht. Als weitere Angaben sind Lebenspunkte und der
nächste Gegner denkbar, sofern die Paarung bereits bekannt ist.

Der Informationsstand wird zu Beginn des Drafts vor jedem Kampf festgehalten.
Während aller drei Auswahlen vor dem ersten Kampf sieht man die gegnerischen
Helden ohne Karten. Erst im Draft vor dem zweiten Kampf werden die zuvor
gewählten Karten sichtbar. Die Tabelle zeigt Phase 1 ohne Studieren vor Aufwertungen.

| Draft vor Kampf | 1 | 2 | 3 | 4 |
|---|---:|---:|---:|---:|
| Sichtbare Exemplare je Gegner | 0 | 6 | 10 | 14 |

Auch Sternstufen, Ausrüstung und Synergien beziehen sich auf denselben Stand.
Die durchgekreuzten Karten im aktuellen Pack geben zusätzliche Hinweise, ohne
die laufenden Entscheidungen einzelnen Gegnern zuzuordnen.

### Ghosts im Draft

Wer ausscheidet, behält seinen Sitz als Ghost und draftet bis zum Partieende
weiter. Ghosts nehmen immer Karten, studieren nie und wählen keine Supports.
Angebrochene Packs laufen unverändert durch die Runde. Auch Picks
der Ghosts bleiben dauerhaft aus dem Pool entfernt. So bleiben die Zahl
geöffneter Packs und die Rotation gleich, selbst bei zwei aktiven Helden.

Zuerst wählen alle aktiven Spieler und Bots gleichzeitig mit den üblichen
Informationen. Dann wählen die Ghosts nacheinander mit voller Information.
Sie sehen alle Packs, Decks und aktuellen Picks einschließlich der bisherigen
Ghostentscheidungen. Die Reihenfolge für jeden Schritt neu auszulosen ist
ein Vorschlag, damit kein Sitz dauerhaft zuerst entscheidet.

**Prioritäten.** Nur bei Gleichstand entscheidet das nächste Kriterium.

1. Höchste verfügbare Seltenheit.
2. Beste Übereinstimmung mit den eigenen Synergien. Als ersten Test die
   eigenen Punkte aller passenden Zugehörigkeiten addieren.
3. Einem aktiven Gegner eine möglichst wertvolle Karte vorenthalten.
   Das gilt auch, wenn keine Karte zu den eigenen Synergien passt.
   Platz 1 bevorzugen und wiederholte Angriffe auf dieselbe Person abschwächen.
4. Verbleibenden Gleichstand zufällig auflösen.

**Testmodell für gezieltes Blockieren.** Für jedes Paar aus Karte und
aktivem Gegner den erwarteten Nutzen mit einem Platzierungsfaktor und einem
Faktor für bisherige Blockierungen multiplizieren. Eine unmittelbar mögliche
★★★-Aufwertung kann mehr zählen als eine ★★-Aufwertung oder eine zusätzliche
Synergiestufe. Das Paar mit dem höchsten positiven Wert bestimmt Karte und
Ziel. Bei fehlendem Nutzen entscheidet der Zufall.

Als Startwerte für Platz 1 bis 3 kommen 1,50 / 1,30 / 1,15 infrage, danach
1,00. Bei 0 / 1 / 2 / mindestens 3 gezielten Blockierungen in den letzten
acht Draftschritten wären die Faktoren 1,00 / 0,65 / 0,40 / 0,20.
Alle Ghosts teilen die Historie und aktualisieren sie sofort, auch innerhalb
desselben Schritts. Nur die gezielte Entscheidung in Schritt 3 zählt.
So kann bereits der nächste Ghost bei vergleichbarem Nutzen ein anderes
Ziel bevorzugen. Werte und Zeitfenster sind offen.

**Darstellung.** Ausgeschiedene Helden in der Gegnerübersicht mit einem
Geistsymbol kennzeichnen. Ein kurzer Tooltip genügt.

> **Geist** · Draftet weiter und bevorzugt seltene Karten, dann eigene
> Synergien. Bei Gleichstand nimmt er vor allem führenden Spielern wichtige
> Karten weg.

Das Regelwerk kann die vollständige Information, die Reihenfolge und den
Ausgleich zwischen Zielen erklären. Die genaue Formel mit Beispielen wäre
bei Bedarf Material für ein Wiki.

### Arenen

Jede Arena hat einen eigenen Hintergrund mit freiem Blick auf den Himmel.
Den Himmel möglichst als separate Ebene gestalten, die sich in allen
Arenen wiederverwenden lässt. Helligkeit und Farben des Himmels verändern
sich mit der Kampfzeit stufenlos vom Tag bis in die Nacht. Die allmähliche
Dämmerung kündigt Decay an.

Optional kann ein Filter die Arena im selben Maß wie den Himmel abdunkeln.
Die Zeitleiste und Kampfmeldungen bleiben vom Filter ausgenommen, damit
sie auch bei Nacht gut lesbar sind.

Für den sichtbaren Nachtbeginn und den Start von Decay gilt derselbe
Zeitpunkt in der Kampfsimulation. So bleiben Himmel und Kampfgeschehen
auch bei einem Wechsel der Wiedergabegeschwindigkeit synchron.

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

### Klone bei ungerader Spielerzahl

Ghosts kämpfen nie. Bei einer ungeraden Zahl aktiver Spieler trifft der
übrige Spieler auf den Klon eines anderen aktiven Helden. Das Original
bestreitet parallel sein eigenes Duell. Nur dieses Duell zählt für seine
Spieler-HP, Serien und permanenten Boni. Der Klon verschwindet nach dem
Kampf und hat weder eigene Picks noch Belohnungen.

Als Ausgangspunkt nach der Kampfvorbereitung den kampfrelevanten Zustand
kopieren, einschließlich Fähigkeiten, Sternestufen, Synergien, Attributen
und laufenden Effekten. Beide Kämpfe unabhängig auswürfeln. Klonkämpfe
möglichst gleichmäßig verteilen und für die Gegnerhistorie des Betroffenen
wie eine Begegnung mit dem Original zählen. Bei drei Spielern kann die
Rolle des Klongegners reihum wechseln.

### Spieler-HP und Partiedauer

Kampf-HP entscheiden das einzelne Duell. Spieler-HP bestimmen, wer in der
Partie bleibt. Eine Niederlage kostet einen **festen Betrag pro Phase**,
der mit jeder Phase steigt. Gegen einen Klon gilt der volle Phasenschaden.
Bei einem Sieg verliert man keine Spieler-HP. Der Sieg selbst gewährt
keinen dauerhaften Zuwachs an Kampfstärke.

Restleben und Kampfdauer beeinflussen den Verlust nicht. Ein Heiler kann
mehrfach zwischen 10 % und 100 % seiner Kampf-HP schwanken. Der Zeitpunkt
des letzten Heilimpulses sagt wenig darüber aus, wie knapp der Kampf war.

**Erste Version** mit 45 Spieler-HP und ohne zusätzlichen Schaden durch
Siegesserien. Startwert und Phasenschaden sind Balancingparameter.

| Phase | 1 | 2 | 3 | 4 | 5 |
|---|---:|---:|---:|---:|---:|
| Schaden je Niederlage | 6 | 7 | 8 | 9 | 10 |

**Ausscheiden.** Sobald die Spieler-HP auf null oder darunter fallen,
scheidet der Spieler aus. Bei sechs Niederlagen zum Start bleiben
45 − 4 × 6 − 2 × 7 = 7 HP. Die siebte Niederlage kostet die letzten 7 HP.
Es gibt keinen Schutz bis zu einer bestimmten Runde. Wer für langfristige
Skalierung frühe Niederlagen riskiert, kann damit auch früh scheitern.

Sobald ein Sieger feststeht, endet die Partie. Runde 21 ist ein Ziel für
die Schadenskurve. Die bisherigen Werte garantieren dieses Ende noch
nicht. Beginnen etwa zwei Finalisten Runde 21 mit 16 und 1 HP, kann der
erste bei unverändert 10 Schaden verlieren und mit 6 HP weiterspielen.
Der Draftprototyp endet unabhängig davon nach der Anzeige für Runde 21.

### Kampfsimulation und Wiedergabe

Die Simulation berechnet das Duell unabhängig von Bildrate und Animationen.
Identische Ausgangsbedingungen und derselbe Zufallsseed liefern dieselbe
Ereignisfolge und dasselbe Ergebnis. Die Darstellung spielt diese Ereignisse
anschließend ab.

Während der Wiedergabe lässt sich die Animationsgeschwindigkeit jederzeit
per Knopfdruck ändern, zum Beispiel mit 0,5×, 1×, 2× und 4×. Der Wechsel
wirkt sofort ab der aktuellen Position. „Überspringen“ führt direkt zum
Kampfergebnis. In beiden Fällen bleiben Simulation, Ergebnis und vollständiges
Kampfprotokoll unverändert.

### Kampfansicht mit gemeinsamer Zeitleiste (Entwurf)

Links steht der eigene Avatar, rechts der gegnerische. Dazwischen zeigt
eine gemeinsame Zeitleiste oben die eigenen Aktionen und unten die des
Gegners. Beide Reihen verwenden denselben Zeitmaßstab. Gleichzeitig
fällige Aktionen stehen dadurch direkt übereinander.

Für den ersten Layouttest eine feste Jetzt-Markierung vorsehen. Die Symbole
anstehender aktiver Fähigkeiten wandern auf sie zu. Ändert sich das Tempo,
verschieben sich die betroffenen Symbole entsprechend der verbleibenden
Abklingzeit. Für die Vorschau zählt der aktuelle Kampfzustand, damit die
Zeitleiste keine späteren Überraschungen aus der Simulation vorwegnimmt.

Die Zeitleiste zeigt als ersten Testwert höchstens die nächsten zehn
Sekunden Kampfzeit. Sobald der Nachtbeginn in dieses Zeitfenster fällt,
erscheint eine senkrechte Linie durch beide Aktionsreihen. Darüber steht
vorläufig „Ermüdung“. Die Linie bewegt sich kontinuierlich auf die
Jetzt-Markierung zu und erreicht sie genau mit dem Einsetzen von Decay.

Wirkt das Hauptduell allein zu leer, als Variante zwei zusätzliche Reihen
mit verkleinerten Ansichten der übrigen laufenden Duelle testen. Diese
Ansichten kommen ohne Zeitleisten aus. Prüfen, ob die Aktionen und
Kampfmeldungen im eigenen Duell weiterhin auf einen Blick erkennbar sind.

### Tödliche Treffer in der Kampfansicht

Sobald ein Held 0 HP oder weniger erreicht, bleibt sein Avatar erkennbar
und erhält eine dauerhafte Markierung für den Rest des Duells. Als Varianten
einen roten Filter mit dem Schriftzug „Tödlich getroffen“ oder eine
Schwarz-Weiß-Darstellung testen. Die Markierung bleibt auch nach einer
Heilung auf positive HP sichtbar. Sie kennzeichnet den tödlichen Treffer,
ohne den Kampfausgang vorwegzunehmen. Bei beidseitig tödlichen Treffern
kann der Held noch gewinnen. Der Avatar wird durchgehend beibehalten.

Die Ergebnisanzeige erklärt eine Niederlage trotz positiver HP anhand
des entscheidenden Ereignisses. Beispiel bei einseitigem tödlichem Treffer:
„Feuerball senkte deine HP auf −3. Die anschließende Heilung auf 12 HP
konnte den tödlichen Treffer nicht rückgängig machen.“ Bei zwei tödlich
getroffenen Helden zeigt sie stattdessen den entscheidenden Vergleich
der HP-Endstände oder der prozentualen HP-Anteile.

### Schwebende Schadenszahlen (Scrolling Combat Text)

Kampfmeldungen steigen neben dem betroffenen Helden kurz auf und blenden
aus. Für beide Helden gilt aus Sicht des Spielers dieselbe Anordnung:

- Links erscheint eingehender Schaden.
- Rechts erscheinen Heilung, Schild, Block und Ausweichen.

Die Zahlen kommen ohne Plus- und Minuszeichen aus. Farben helfen, die
Schadensquelle auf einen Blick zu erkennen.
Physischer Schaden und Blutung erscheinen rot, Gift giftgrün, Feuer und Brand
orange. Heilung erscheint hellgrün.
Schon in der Standardansicht ergänzen gut unterscheidbare Symbole die Farben,
etwa ein Tropfen für Gift und eine Flamme für Feuer. So lassen sich Gift
und Heilung auch ohne Unterscheidung der Grüntöne erkennen.
Aus der Farbzuordnung allein ergeben sich keine Schadensarten,
Resistenzen oder anderen Spielregeln.

**Optionaler Modus für bessere Lesbarkeit.** Als ersten Entwurf größere
Zahlen und Symbole, kräftige Konturen und kontrastreiche Hintergründe
für das Kampfprotokoll vorsehen. Im Spieltest mit Menschen mit eingeschränktem
Sehvermögen prüfen, ob die Anzeigen auch bei überlappenden Effekten und
unterschiedlichen Wiedergabegeschwindigkeiten lesbar bleiben.

### Kampfprotokoll

Nach jedem Duell muss sich der Kampf im Detail nachvollziehen lassen.
Im laufenden Kampf darf der Spieler dem Geschehen folgen, ohne jede
Einzelreaktion lesen zu müssen. Das Protokoll ist bei Bedarf zugänglich.

Für den ersten Test pro Ereignis Zeitpunkt, Quelle, Ziel, tatsächlich
angewandten Effekt und auslösendes Ereignis erfassen. Das Protokoll zeigt
standardmäßig eine kompakte Zeile je Triggerkette mit Zeitpunkt, Auslöser
und den wichtigsten Auswirkungen auf beide Helden. Beim Aufklappen werden
die einzelnen Ereignisse mit ihren jeweiligen Folgeaktionen sichtbar.
So kann der Spieler etwa von einem tödlichen Feuerball zu der kritischen
Heilung zurückgehen, die ihn ausgelöst hat. Eine Übersicht je Fähigkeit
kann Schaden, Heilung, Schilde sowie Auslösungen und Ausführungen getrennt
ausweisen. Ein zeitlicher HP-Verlauf wäre eine spätere Ergänzung.

## Vorläufige Balancingziele

- **Partielänge.** Die Schadenswerte sollen ein erstes Ausscheiden ab
  Kampf 7 und einen Sieger bis Kampf 21 ermöglichen. Bei Änderungen beide
  Grenzen neu prüfen. Keine Phase muss mit einer bestimmten Häufigkeit
  erreicht werden. Über fünf volle Phasen kommen 384 Karten in Umlauf.
  Jeder für XP verwendete Pick verringert die Zahl genommener Karten um eins.
- **Endgame.** Richtwert für die Sammlung eines Finalisten sind zwei bis
  vier mögliche ★★★, bei besonders günstigem Verlauf fünf bis sechs.
  Getrennt messen, wie viele davon tatsächlich kombiniert und ausgerüstet
  werden. Bei fünf Hauptplätzen kann eine sechste ★★★ nur in der Reserve liegen.
- **Leistung.** Zwei ★-Exemplare sollen zusammen grundsätzlich stärker sein
  als ein ★★-Exemplar. Ein ★★★-Exemplar darf dagegen zwei ★★-Exemplare
  übertreffen. Synergieschwellen und die Anzahl einzelner Auslösungen können
  die Entscheidung trotzdem umkehren.
- **Bots.** Unterschiedliche Risikobereitschaft, Planung und Flexibilität sollen
  zu unterschiedlichen Draftentscheidungen führen. Aktive Bots spielen nach denselben
  Grundregeln wie der Mensch. Starre Strategien dienen als Vergleich für
  spätere Simulationen.

### Vergleichssimulation ohne Studieren und Supportwahl

[Draftsimulation](tests/draft_balance.mjs) mit `node tests/draft_balance.mjs 5000`
ausführen. Drei Pools, zwei Aufwertungssysteme und vier Draftstrategien
ergeben 120.000 Partien. 1–3–6 dient hier als historischer Vergleich
zum Arbeitsmodell 1–2–4. Der Vergleichspool mit 20 Fähigkeiten enthält
10 × 22 gewöhnliche, 6 × 18 seltene und 4 × 14 epische Exemplare.

Die Tabelle zeigt ausgewogene Picks nach Seltenheit, Synergien und
Duplikaten. Gezählt werden mögliche ★★★ bei maximaler Kombination aller
Karten einschließlich Reserve. Die Startquote bezieht sich auf alle Spieler,
die übrigen Werte auf aktive Spieler vor dem letzten simulierten Kampf.

| Fähigkeiten | Exemplare | Mindestens eine ★★★ vor Kampf 1 | Ø ★★★ am Ende | Anteil mit 2–4 ★★★ |
|---:|---|---:|---:|---:|
| 20 | 1–3–6 | 2,9 % | 2,75 | 89,7 % |
| 20 | 1–2–4 | 41,9 % | 6,28 | 4,4 % |
| 42 | 1–3–6 | 0,5 % | 1,24 | 35,4 % |
| 42 | 1–2–4 | 23,8 % | 4,12 | 62,0 % |
| 48 | 1–3–6 | 0,3 % | 1,23 | 35,3 % |
| 48 | 1–2–4 | 18,3 % | 4,01 | 65,4 % |

Bei 42 Fähigkeiten und 1–2–4 reichen die Mittelwerte von 0,76 ★★★ bei
zufälligen Picks über 2,99 bei Synergiefokus bis 4,78 bei Duplikatfokus.
Mindestens eine epische ★★★ ist bei ausgewogenen Picks mit sechs Exemplaren
im 42er-Pool für 13,9 % möglich, mit vier im 48er-Pool für 2,2 %.
Deshalb auch fünf bis sechs epische Exemplare in größeren Pools testen.

**Grenzen.** Jeder Pick ergibt eine Karte. Die Werte sind eine Referenz
für die nächste Simulation. Wie oft Aufwertungen bei 38 statt 48 Karten
gelingen, ist damit noch offen. Die Simulation endet spätestens nach Kampf 20 und verwendet
gleiche Siegchancen, vereinfachte Ghosts und nach Phase 1 zufällig verteilte
Seltenheiten. Sie misst weder ausgerüstete Sternestufen noch den Nutzen der
Synergiepunkte 2–3–5 oder den Einfluss eines starken Starts auf die Siegquote.

## Ideen für Karten und Events

### Passive Fähigkeiten und dauerhafte Entwicklung

**Wann will ich stark sein?** Wer einen begrenzten Platz für langfristige
Entwicklung nutzt, riskiert heute Spieler-HP. Frühe Niederlagen kosten
weniger als späte. Zugleich weiß niemand beim Draft, wie viele Kämpfe
noch bleiben, um die Investition zurückzuverdienen.

**Was kostet mich der nächste Sieg?** Ein starker Start kann dazu einladen,
sofortigen Druck auszubauen. Nach einem schwachen Draft kann es sich lohnen,
eine frühe Niederlage für mehr Wachstum hinzunehmen. Da eine knappe und
eine deutliche Niederlage gleich viele Spieler-HP kosten, hängt die Abwägung
besonders davon ab, ob ein zusätzlicher Kampfbonus das Ergebnis ändern kann.

| Einschätzung vor dem Duell | Mögliche Entscheidung |
|---|---|
| Deutlich überlegen | Einen Platz für Wachstum freimachen, solange der Sieg wahrscheinlich bleibt. |
| Knapp überlegen | Die unmittelbare Stärke behalten und den Sieg absichern. |
| Knapp unterlegen | Einen Konter ausrüsten, der das Duell drehen kann. |
| Deutlich unterlegen | Wenn die Spieler-HP reichen, die Niederlage riskieren und auf Wachstum setzen. |

Im Test beobachten, ob die Gegnervorschau solche Wechsel auslöst und ob
starke Starts zu oft gleichzeitig sichere Siege und maximale Skalierung
erlauben. Als Vergleichsbasis bleibt der Phasenschaden ohne Serienbonus.

| Beispielkarte | Sofort, solange ausgerüstet | Zuwachs nach dem Kampf |
|---|---|---|
| Krafttraining | +20 Angriffskraft | Keiner |
| Gladiator | +15 Angriffskraft | +1 dauerhaft pro Sieg |
| Lehrling | Keine Angriffskraft | +3 dauerhaft pro Kampf |

Die Zahlen illustrieren das Verhältnis. Selbst mit acht Siegen liefert
Gladiator vor Kampf 9 insgesamt +23, Lehrling bereits +24. Gladiator hilft
dafür ab Kampf 1 beim Gewinnen. Wer den Siegbonus will, muss die Karte
draften und einen Platz dafür einsetzen. Siegesabhängige Karten sollen
langsamer wachsen als vergleichbare siegunabhängige Karten. Sie dürfen im
Endgame ihren Platz vollständig verlieren und trotzdem gute frühe Picks sein.

Auch Aktionen im Duell können Wachstum auslösen. **Unverwüstlich** könnte
für jede einzelne Heilung um mindestens 20 HP dauerhaft 1 maximale Kampf-HP
gewähren, höchstens fünfmal pro Kampf. Das Limit begrenzt den Vorteil langer
Kämpfe. Zuwachs pro Runde, Sieg oder erfüllter Bedingung sind Designvarianten.

**Arbeitsmodell für den Austausch.** Nur ausgerüstete Fähigkeiten erzeugen
Fortschritt. Dauerhafte Boni gehören dem Helden bis zum Partieende. Beim
Ablegen von Gladiator entfallen die 15 sofortigen Punkte, die verdienten
Punkte bleiben. Aufwertungen könnten nur künftigen Zuwachs verbessern.

### Siegesserien und verlierbare Stapel

Als Variante können Siege Stapel auf einer Fähigkeit aufbauen. Eine Niederlage
könnte alle Stapel, die Hälfte oder eine feste Anzahl kosten. Ein höherer
Zuwachs pro Sieg kann dieses Risiko ausgleichen. Offen ist, ob eine Karte
in der Reserve ihre Stapel geschützt behält und sie erst beim erneuten
Ausrüsten wieder wirken. Das würde vor einem schwierigen Duell die Wahl
zwischen aktueller Kampfstärke und dem Sichern der Stapel eröffnen.

**Zusätzlicher Spielerschaden durch Siegesserien bleibt eine Testidee.**
Die Ausgangsregel ist der feste Phasenschaden. Für einen Vergleich könnte
ab Phase 3 der dritte und vierte Sieg in Folge je 1 zusätzlichen Schaden
verursachen, ab dem fünften Sieg jeweils 2. So bleibt Runde 7 als früheste
Eliminierung erhalten. Prüfen, ob frühe Stärke dadurch genug Druck auf
langfristige Builds ausübt oder die Gegnerzuweisung zu viel Gewicht erhält.
Auch Fähigkeiten allein könnten Serien spielerisch relevant machen.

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
   - Nach welcher Kampfdauer beginnt die Nacht und wie wirkt Decay?
     Welche Builds begünstigt oder
     benachteiligt die jeweilige Variante?
   - Wie werden gleichzeitig einsatzbereite Fähigkeiten abgewickelt und
     mehrere Verkürzungen der Abklingzeit verrechnet?
   - Wie funktionieren Angriffe, Attribute, Ressourcen, Statusveränderungen
     und weitere Siegbedingungen?
2. **Fähigkeiten und Plätze.** Wie verteilen sich die acht bis zehn Plätze
   pro Held auf Hauptfähigkeiten und Supports? Sind alle Plätze von Beginn
   an verfügbar? Wie groß ist die Reserve und zählt sie für Synergien?
   Darf derselbe Support mehrfach an einer Fähigkeit hängen? Kann ein
   Support die Voraussetzung für einen weiteren herstellen, etwa wenn
   Lebensentzug einem Feuerball einen Heilungseffekt hinzufügt?
3. **Synergien.** Welche Herkünfte, Schwellenwerte und Effekte gibt es?
   Wie wirken sich rotierende Disziplinen auf die Heldenauswahl aus?
4. **Ghosts und Finale.** Bleiben die Synergiepunkte eines Ghosts beim
   Ausscheiden eingefroren oder verändern spätere Picks seine Präferenzen?
   Wie bestimmen wir die aktuelle Rangfolge für Blockierungen? Welche
   Schadensprogression sichert möglichst ohne Sonderregel einen Sieger bis
   Runde 21? Was passiert, wenn dann noch mehrere Spieler übrig sind?
5. **Kartenangebot.** Welche Anzahl unterschiedlicher Fähigkeiten und welche
   Packverteilung unterstützen die angestrebten Aufwertungen? Wie oft
   bleiben je Held Supportplätze mangels kompatibler Angebote ungenutzt?
6. **Studieren und Supportwahl.** Wann werden Kampf- und Event-XP für
   die Reihenfolge gewertet? Wie lösen wir Gleichstände und mehrere
   Levelaufstiege im selben Schritt auf? Was passiert bei Angeboten ohne
   kompatiblen Support oder bei XP nach dem letzten Level?
7. **Events.** Wie häufig stehen XP, Arenawahl und andere Belohnungen zur
   Wahl? Wie passen PvE und legendäre Fähigkeiten in den Ablauf?

## Umsetzung und Gestaltung

Deutsch und Englisch werden ab dem ersten Prototyp gemeinsam gepflegt.
Neue Spieltexte erhalten in beiden Godot-Sprachdateien (`i18n/de.po` und
`i18n/en.po`) denselben Schlüssel. Die Sprache lässt sich im Hauptmenü
wechseln. Beim ersten Start gilt die Systemsprache, bei anderen Sprachen
als Deutsch oder Englisch wird Englisch verwendet.

Der Godot-4-Prototyp umfasst Hauptmenü, Heldenauswahl und alle fünf
Draftphasen. [Der Ablauftest](tests/draft_flow.gd) prüft 40 Draftschritte
mit 48 genommenen Karten bis zur Anzeige von Runde 21. Die Kämpfe sind
überspringbare Platzhalter. Ausscheiden und Events werden noch nicht
simuliert. Sieben Bots wählen zufällig und studieren mit 20 % Wahrscheinlichkeit
einmal pro Schritt, solange das XP bringt. Die acht Packs rotieren gemeinsam.
Der Testpool verteilt 192 gewöhnliche, 128 seltene und 64 epische Karten
möglichst gleichmäßig auf sechs gewöhnliche, sechs seltene und vier epische
Beispielfähigkeiten. Zwei zufällige seltene Fähigkeiten erhalten je ein
zusätzliches Exemplar (22 statt 21). Restkarten verfallen nach acht Schritten.

Übersprungene Kämpfe geben sofort 4 XP. Vor dem nächsten Kampf wählen die
Sitze ihre Supports in der Reihenfolge der erreichten Schwellen. Jedes Tier
enthält vorläufig drei aktive, drei passive und zwei flexibel zuweisbare
Supports. Über das i lassen sich Supports zuordnen und Karten manuell
aufwerten. Die Gegneransicht zeigt die Decks vom Rundenbeginn. Ausrüstung,
konkrete Supporteffekte und Kampfprotokoll stehen noch aus.

**Lesbarkeit der Karten.** Der Rahmen vermittelt die Seltenheit auch bei
Hover, Auswahl, im eigenen Deck und bei entnommenen Karten. Für gewöhnliche
Karten ist schlichtes graues Metall vorgesehen, für seltene Blau mit silbernen
Details, für epische Violett mit Ornamenten und für legendäre individuelles
Gold. Im Prototyp genügen Farbe und Rahmenstärke. Ein Häkchen kennzeichnet
die aktuelle Auswahl. Sterne stehen für Aufwertungen, kleine Symbole sollen
später Synergien anzeigen. Eigene Illustrationen entstehen erst für erprobte
Fähigkeiten und sollen Wirkung, Herkunft und Humor der Spielwelt vermitteln.

Beim Überfahren einer Karte erscheint kurz deren Detailansicht. Sobald die
Maus keine Karte mehr berührt, erscheint wieder die zuletzt angeklickte Karte.
Das gilt auch für das überlappend dargestellte Deck. Erklärungen zu
Schlüsselwörtern und Heldenfähigkeiten sind später per Tooltip vorgesehen.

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

Der Draft verbindet die Konkurrenz um Karten mit dem Wettlauf um Supports.
Wer studiert, lässt dem nächsten Sitz mehr Auswahl. Die begrenzten Plätze und die
irreversiblen Aufwertungen machen bereits den zweiten identischen Fund zu
einer Entscheidung. Ob diese Entscheidungen über viele Partien interessant
bleiben, ist die wichtigste ungeprüfte Annahme.

| Risiko | Worauf wir beim Testen achten sollten |
|---|---|
| Zu wenig brauchbare Karten | Wie oft passen weder Effekte noch Platztypen oder Synergien zum Build? Im letzten Schritt verbleibende Auswahl und Häufigkeit des Studierens messen. |
| Häufigkeit der Aufwertungen | Im neuen Modell je Seltenheit erfassen, wie oft drei Exemplare angeboten, genommen und kombiniert wurden und die ★★ zum Einsatz kam. Aufwertungen durch besondere Quellen separat zählen. Für den Vergleich mit 1–2–4 die bisherigen Vierergruppen auswerten. |
| Frühes Studieren dominiert | Sichert ein früher XP-Vorsprung wiederholt die erste Supportwahl? Prüfen, wann Spieler für eine Aufwertung, einen Konter oder einen Gegenpick auf XP verzichten. |
| Einseitige Supportwahl | Wie häufig wählen verschiedene Builds denselben Support zuerst? Wie oft bleiben Plätze wegen fehlender Kompatibilität leer? |
| Vorhersehbare oder beliebige Bots | Starre Bots lassen sich ausnutzen. Bei zufälligen Picks verlieren Draftsignale ihren Wert. Prüfen, ob ein Bot auf Konkurrenz reagiert und wann sich ein Wechsel auszahlt. |
| Undurchsichtige Kämpfe | Können Spieler im Kampfprotokoll die entscheidende Auslösungskette finden und eine andere Draft- oder Ausrüstungsentscheidung vorschlagen? |
| Zu viel Verwaltungsaufwand | Beobachten, wie häufig Spieler die Poolübersicht konsultieren müssen und ob sie vor einer Aufwertung den Verlust einer Synergiestufe erkennen. |
| Zu dominante Einzelmechaniken | Prüfen, ob sich die sieben Disziplinen spielerisch unterscheiden und ob spätere legendäre Belohnungen den bisherigen Partieverlauf entwerten. |
| Produktionsumfang | Bei 32 Helden, sieben Disziplinen und drei zusätzlichen Porträtstufen ergeben sich einschließlich der Grundformen 704 Porträts. Vor einer Beauftragung den tatsächlichen Bedarf klären. |

Bei festen 384 Karten sinkt mit steigender Zahl unterschiedlicher Fähigkeiten
die mittlere Anzahl der Exemplare. Deshalb Vielfalt, Verteilung nach
Seltenheit und erreichbare Aufwertungen gemeinsam beurteilen.

## Empfohlene nächste Schritte

**Nächster Meilenstein ist eine spielbare Phase mit vier Kämpfen.** Nach der
Heldenwahl und den drei ersten Auswahlen folgen Ausrüstung, automatischer
Kampf und Ergebnis. Danach geht es mit demselben Deck und den Folgen des
Kampfes zurück in den Draft, bis die Phase endet. Zunächst dürfen Fähigkeiten
und Gegner vereinfacht sein. Jede größere Etappe soll direkt ausprobierbar
sein. Beobachten, ob die erste Kampfentscheidung zu lange auf sich warten
lässt, ob man beim Kampf mitfiebert und ob man das nächste Pack öffnen will.

Helden, Fähigkeiten, Seltenheiten und Synergien schrittweise als austauschbare
Daten definieren. Draft, Deckverwaltung und Kampf sollen denselben Spielzustand
nutzen. Die Oberfläche zeigt diesen Zustand an und übermittelt Entscheidungen.
So lassen sich Inhalte erweitern, sobald der Ablauf mit wenigen Karten trägt.

1. **Den Draft vervollständigen.** Acht Sitze aus demselben Pool versorgen,
   Packs weiterreichen und Restkarten entfernen. Kartenwahl und Studieren
   gemeinsam auswerten. Im Test die erste Supportwahl, ihre Reihenfolge,
   die Zuordnung zu Hauptplätzen und irreversible Aufwertungen abdecken.
2. **Die erste Phase mit Kämpfen verbinden.** Ausrüstung, Reserve und
   Gegneransicht einbinden. Ein Duell mit Schaden, Heilung und einer
   ausgelösten Reaktion bis zum Ergebnis durchspielen. Kampfprotokoll,
   Spieler-HP und XP nach jedem Kampf prüfen.
3. **Den vollständigen Verlauf erproben.** Bis zu fünf Draftphasen mit
   einer neutralen Arena, bevorzugt 72 Hauptfähigkeiten (48 zum Vergleich), sechs Herkünften und
   sieben Disziplinen testen. Ausscheiden, Ghosts, Klone und das Spielende
   einbeziehen. Die Vergleichssimulation um Studieren und Supportwahl
   erweitern. Mit gleichen Start-Seeds Levelzeitpunkte, Auswahlreihenfolge,
   verfügbare Konter und erreichte Sternestufen je Phase vergleichen.
   Event-XP zunächst als separate Testvariante behandeln.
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
- Wann lohnt sich Studieren trotz eines attraktiven Kartenangebots?
- Lässt sich eine überraschende Niederlage im Kampfprotokoll erklären?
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
aktive Bots ausschließlich mit der öffentlichen Poolübersicht, dem eigenen
Pack und den übrigen für sie sichtbaren Daten entscheiden. Erst die separate
Auswertung der Ghosts erhält den vollständigen Draftzustand.

Reproduzierbare Simulationen und protokollierbare Entscheidungen helfen
schon bei der Fehlersuche im Singleplayer. Eine Netzwerkschicht ist für den
ersten Prototyp nicht vorgesehen.

Vor einem Online-Test sind die verbindliche Prüfung des Spielzustands,
die Geheimhaltung fremder Packs und die gemeinsame Auflösung gleichzeitiger
Picks zu klären. Weitere offene Fragen sind Zeitlimits, ausbleibende
Entscheidungen, Wiederverbindungen und die vorübergehende Übernahme durch
einen Bot.
