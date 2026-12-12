USE Campus_Eventdesk_RIM;
GO

-- Controle VOOR foutieve transactie
SELECT Aanmeldingcode, Deelnemercode, Activiteitcode, Prijs, AanmeldStatus, BetaalStatus
FROM Aanmelding
WHERE Activiteitcode = 'ACT006'
ORDER BY Aanmeldingcode;
GO

BEGIN TRANSACTION;
BEGIN TRY
    -- Bewerking 1: Slaagt in eerste instantie (zet AAN013 op Geannuleerd + Moet terugbetaald worden)
    UPDATE Aanmelding
    SET AanmeldStatus = 'Geannuleerd',
        BetaalStatus = CASE 
            WHEN BetaalStatus = 'Betaald' THEN 'Moet terugbetaald worden'
            ELSE BetaalStatus
        END
    WHERE Aanmeldingcode = 'AAN013' 
      AND Activiteitcode = 'ACT006'
      AND AanmeldStatus = 'Bevestigd';

    IF @@ROWCOUNT = 0
        THROW 50001, 'Annuleren mislukt.', 1;

    -- Bewerking 2: Faalt bewust ('AAN999' bestaat niet op de wachtlijst)
    UPDATE Aanmelding
    SET AanmeldStatus = 'Bevestigd',
        Aanmelddatum = GETDATE()
    WHERE Aanmeldingcode = 'AAN999' 
      AND Activiteitcode = 'ACT006'
      AND AanmeldStatus = 'Wachtlijst';

    IF @@ROWCOUNT = 0
        THROW 50002, 'Wachtlijstcode AAN999 ongeldig. Annulering en terugbetaling worden teruggedraaid!', 1;

    COMMIT TRANSACTION;
END TRY
BEGIN CATCH
    IF @@TRANCOUNT > 0
        ROLLBACK TRANSACTION;
    PRINT 'Fout opgetreden - ROLLBACK uitgevoerd: ' + ERROR_MESSAGE();
END CATCH;

-- Controle NA foutieve transactie
-- Verwacht: AAN013 is nog steeds 'Bevestigd' en 'Betaald' dankzij ROLLBACK!
SELECT Aanmeldingcode, Deelnemercode, Activiteitcode, Prijs, AanmeldStatus, BetaalStatus
FROM Aanmelding
WHERE Activiteitcode = 'ACT006'
ORDER BY Aanmeldingcode;
GO