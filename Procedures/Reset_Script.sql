USE Campus_Eventdesk_RIM;
GO

SET NOCOUNT ON;

BEGIN TRANSACTION;
BEGIN TRY
    -- Verwijder eventuele eerder toegevoegde test-aanmeldingen 
    DELETE FROM Aanmelding
    WHERE Aanmeldingcode IN ('AAN012', 'AAN013', 'AAN014', 'AAN901', 'AAN902', 'AAN903');

    -- Zet de activiteiten ACT006 en ACT008 klaar met hun juiste capaciteit
    IF EXISTS (SELECT 1 FROM Activiteit WHERE Activiteitcode = 'ACT006')
        UPDATE Activiteit
        SET ActiviteitCapaciteit = 2
        WHERE Activiteitcode = 'ACT006';

    IF EXISTS (SELECT 1 FROM Activiteit WHERE Activiteitcode = 'ACT008')
        UPDATE Activiteit
        SET ActiviteitCapaciteit = 3
        WHERE Activiteitcode = 'ACT008';

    -- Plaats de schone uitgangsrecords voor ACT006 terug (inclusief verplichte kolom Deelnamevorm)
    INSERT INTO Aanmelding (Aanmeldingcode, Deelnemercode, Activiteitcode, Aanmelddatum, Deelnamevorm, Prijs, AanmeldStatus, BetaalStatus)
    VALUES
        ('AAN012', 'D006', 'ACT006', '2026-11-01', 'Fysiek', 35.00, 'Bevestigd',  'Betaald'),
        ('AAN013', 'D007', 'ACT006', '2026-11-02', 'Fysiek', 35.00, 'Bevestigd',  'Betaald'),
        ('AAN014', 'D008', 'ACT006', '2026-11-03', 'Fysiek', 35.00, 'Wachtlijst', 'Moet betalen');

    COMMIT TRANSACTION;
    PRINT 'Reset geslaagd: testdata van opdracht 5 is geladen.';
END TRY
BEGIN CATCH
    IF @@TRANCOUNT > 0
        ROLLBACK TRANSACTION;
    PRINT 'Fout tijdens resetten van testdata: ' + ERROR_MESSAGE();
END CATCH;
GO

-- Controle: toon de schone uitgangssituatie van ACT006 en ACT008
SELECT Aanmeldingcode, Deelnemercode, Activiteitcode, Deelnamevorm, Prijs, AanmeldStatus, BetaalStatus
FROM Aanmelding
WHERE Activiteitcode IN ('ACT006', 'ACT008')
ORDER BY Activiteitcode, Aanmeldingcode;
GO