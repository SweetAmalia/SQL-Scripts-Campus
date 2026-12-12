USE Campus_Eventdesk_RIM;
GO

DROP TRIGGER IF EXISTS trg_Aanmelding_CapaciteitControle;
GO

CREATE TRIGGER trg_Aanmelding_CapaciteitControle
ON Aanmelding
AFTER INSERT, UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    -- Controleer alleen als er in INSERTED rijen staan met de status 'Bevestigd'
    IF EXISTS (SELECT 1 FROM inserted WHERE AanmeldStatus = 'Bevestigd')
    BEGIN
        -- Vergelijk per betrokken activiteit het totaal aantal bevestigde aanmeldingen met de vastgestelde maximale ActiviteitCapaciteit
        IF EXISTS (
            SELECT 1
            FROM Activiteit a
            JOIN (
                SELECT Activiteitcode, COUNT(*) AS AantalBevestigd
                FROM Aanmelding
                WHERE AanmeldStatus = 'Bevestigd'
                  AND Activiteitcode IN (SELECT DISTINCT Activiteitcode FROM inserted)
                GROUP BY Activiteitcode
            ) tel ON a.Activiteitcode = tel.Activiteitcode
            WHERE tel.AantalBevestigd > a.ActiviteitCapaciteit
        )
        BEGIN
            ROLLBACK TRANSACTION;
            ;THROW 50003, 'Fout: Maximale capaciteit van deze activiteit is bereikt. Aanmelding kan niet worden bevestigd.', 1;
        END
    END
END;
GO