USE Campus_Eventdesk_RIM;
GO


-- Controle VOOR succesvolle transactie
SELECT Aanmeldingcode, Deelnemercode, Activiteitcode, Prijs, AanmeldStatus, BetaalStatus
FROM Aanmelding
WHERE Activiteitcode = 'ACT006'
ORDER BY Aanmeldingcode;
GO


BEGIN TRANSACTION;
BEGIN TRY
    DECLARE @TeAnnulerenCode VARCHAR(10) = 'AAN012';
    DECLARE @WachtlijstCode VARCHAR(10) = 'AAN014';
    DECLARE @ActiviteitCode VARCHAR(10) = 'ACT006';
    DECLARE @MaxCapaciteit INT;
    DECLARE @AantalBevestigd INT;

    -- Bewerking 1: Bevestigde aanmelding annuleren en terugbetaling klaarzetten indien betaald
    UPDATE Aanmelding
    SET AanmeldStatus = 'Geannuleerd',
        BetaalStatus = CASE 
            WHEN BetaalStatus = 'Betaald' THEN 'Moet terugbetaald worden'
            ELSE BetaalStatus
        END
    WHERE Aanmeldingcode = @TeAnnulerenCode 
      AND Activiteitcode = @ActiviteitCode
      AND AanmeldStatus = 'Bevestigd';

    IF @@ROWCOUNT = 0
        THROW 50001, 'Annuleren mislukt: aanmelding bestaat niet of was niet bevestigd.', 1;

    -- Bewerking 2: Eerstvolgende wachtlijstplaats omzetten naar Bevestigd
    UPDATE Aanmelding
    SET AanmeldStatus = 'Bevestigd',
        Aanmelddatum = GETDATE()
    WHERE Aanmeldingcode = @WachtlijstCode 
      AND Activiteitcode = @ActiviteitCode
      AND AanmeldStatus = 'Wachtlijst';

    IF @@ROWCOUNT = 0
        THROW 50002, 'Doorschuiven mislukt: wachtlijstaanmelding niet gevonden voor deze activiteit.', 1;

    -- Controle bedrijfsregel: Aantal bevestigde deelnemers mag capaciteit niet overschrijden
    SELECT @MaxCapaciteit = ActiviteitCapaciteit 
    FROM Activiteit 
    WHERE Activiteitcode = @ActiviteitCode;

    SELECT @AantalBevestigd = COUNT(*) 
    FROM Aanmelding 
    WHERE Activiteitcode = @ActiviteitCode AND AanmeldStatus = 'Bevestigd';

    IF @AantalBevestigd > @MaxCapaciteit
        THROW 50003, 'Capaciteit overschreden! Transactie wordt teruggedraaid.', 1;

    COMMIT TRANSACTION;
    PRINT 'Transactie geslaagd en gecommit.';
END TRY
BEGIN CATCH
    IF @@TRANCOUNT > 0
        ROLLBACK TRANSACTION;
    PRINT 'Fout opgetreden - ROLLBACK uitgevoerd: ' + ERROR_MESSAGE();
END CATCH;

-- Controle NA succesvolle transactie
-- Verwacht: AAN012 = Geannuleerd / Moet terugbetaald worden, AAN014 = Bevestigd / Moet betalen
SELECT Aanmeldingcode, Deelnemercode, Activiteitcode, Prijs, AanmeldStatus, BetaalStatus
FROM Aanmelding
WHERE Activiteitcode = 'ACT006'
ORDER BY Aanmeldingcode;
GO