USE Campus_Eventdesk_RIM;
GO

-- Testgeval 3: Nieuwe aanmelding binnen maximale capaciteit
-- Voeg nieuwe bevestigde aanmelding toe binnen capaciteit (max 3)
INSERT INTO Aanmelding (Aanmeldingcode, Deelnemercode, Activiteitcode, Aanmelddatum, Deelnamevorm, Prijs, AanmeldStatus, BetaalStatus)
VALUES ('AAN901', 'D006', 'ACT008', '2026-11-05', 'Fysiek', 25.00, 'Bevestigd', 'Betaald');

-- Situatie NA mutatie bij ACT008
SELECT 'NA insert' AS Moment, Aanmeldingcode, Deelnemercode, Activiteitcode, Deelnamevorm, AanmeldStatus, BetaalStatus
FROM Aanmelding
WHERE Activiteitcode = 'ACT008';
GO