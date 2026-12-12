USE Campus_Eventdesk_RIM;
GO

-- Testgeval 4: Capaciteit overschrijding bij nieuwe aanmelding
-- Poging om een 3e bevestigde aanmelding toe te voegen bij capaciteit 2 (wordt geblokkeerd door trigger)
INSERT INTO Aanmelding (Aanmeldingcode, Deelnemercode, Activiteitcode, Aanmelddatum, Deelnamevorm, Prijs, AanmeldStatus, BetaalStatus)
VALUES ('AAN902', 'D009', 'ACT006', '2026-11-06', 'Fysiek', 35.00, 'Bevestigd', 'Betaald');

-- Situatie NA mislukte insert (AAN902 is teruggedraaid en ontbreekt)
SELECT 'NA mislukte insert' AS Moment, Aanmeldingcode, Deelnemercode, Activiteitcode, Deelnamevorm, AanmeldStatus, BetaalStatus
FROM Aanmelding
WHERE Activiteitcode = 'ACT006';
GO