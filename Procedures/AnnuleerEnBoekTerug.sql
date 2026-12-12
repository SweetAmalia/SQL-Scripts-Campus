USE Campus_Eventdesk_RIM;
GO

CREATE PROCEDURE usp_AnnuleerEnBoekTerug
    @TeAnnulerenAanmeldingcode VARCHAR(10),
    @WachtlijstAanmeldingcode  VARCHAR(10) = NULL,
    @Activiteitcode            VARCHAR(10)
AS
BEGIN
    SET NOCOUNT ON;

    -- Toon situatie VOOR uitvoering van de transactie
    SELECT 'VOOR mutatie' AS Moment, Aanmeldingcode, Deelnemercode, Activiteitcode, AanmeldStatus, BetaalStatus
    FROM Aanmelding
    WHERE Activiteitcode = @Activiteitcode
    ORDER BY Aanmeldingcode;

    BEGIN TRY
        BEGIN TRANSACTION;

        -- Validatie: bestaat de te annuleren aanmelding en is deze 'Bevestigd'?
        IF NOT EXISTS (
            SELECT 1
            FROM Aanmelding
            WHERE Aanmeldingcode = @TeAnnulerenAanmeldingcode
              AND Activiteitcode = @Activiteitcode
              AND AanmeldStatus  = 'Bevestigd'
        )
        BEGIN
            ;THROW 50001, 'Fout: De opgegeven te annuleren aanmelding bestaat niet bij deze activiteit of heeft niet de status Bevestigd.', 1;
        END

        -- Validatie: als een wachtlijstaanmelding is meegegeven, moet deze geldig zijn
        IF @WachtlijstAanmeldingcode IS NOT NULL
        BEGIN
            IF NOT EXISTS (
                SELECT 1
                FROM Aanmelding
                WHERE Aanmeldingcode = @WachtlijstAanmeldingcode
                  AND Activiteitcode = @Activiteitcode
                  AND AanmeldStatus  = 'Wachtlijst'
            )
            BEGIN
                ;THROW 50002, 'Fout: De opgegeven wachtlijstaanmelding bestaat niet bij deze activiteit of staat niet op de wachtlijst.', 1;
            END
        END

        -- Annuleer de aanmelding en werk de betaalstatus bij indien al betaald
        UPDATE Aanmelding
        SET AanmeldStatus = 'Geannuleerd',
            BetaalStatus  = CASE 
                                WHEN BetaalStatus = 'Betaald' THEN 'Moet terugbetaald worden'
                                ELSE BetaalStatus
                            END
        WHERE Aanmeldingcode = @TeAnnulerenAanmeldingcode
          AND Activiteitcode = @Activiteitcode;

        -- Schuif de wachtlijstaanmelding door naar 'Bevestigd' (indien opgegeven)
        IF @WachtlijstAanmeldingcode IS NOT NULL
        BEGIN
            UPDATE Aanmelding
            SET AanmeldStatus = 'Bevestigd'
            WHERE Aanmeldingcode = @WachtlijstAanmeldingcode
              AND Activiteitcode = @Activiteitcode;
        END

        COMMIT TRANSACTION;
        PRINT 'Stored procedure succesvol uitgevoerd: annulering en eventuele doorschuiving verwerkt.';

        -- Toon situatie NA succesvolle commit
        SELECT 'NA mutatie' AS Moment, Aanmeldingcode, Deelnemercode, Activiteitcode, AanmeldStatus, BetaalStatus
        FROM Aanmelding
        WHERE Activiteitcode = @Activiteitcode
        ORDER BY Aanmeldingcode;
    END TRY
    BEGIN CATCH
        IF @@TRANCOUNT > 0
            ROLLBACK TRANSACTION;

        -- Toon situatie NA rollback (indien er een fout is opgetreden)
        SELECT 'NA rollback' AS Moment, Aanmeldingcode, Deelnemercode, Activiteitcode, AanmeldStatus, BetaalStatus
        FROM Aanmelding
        WHERE Activiteitcode = @Activiteitcode
        ORDER BY Aanmeldingcode;

        ;THROW;
    END CATCH
END;
GO