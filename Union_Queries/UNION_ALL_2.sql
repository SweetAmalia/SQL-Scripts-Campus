-- Welke aanmeldingen hebben nog een openstaande betaling of moeten nog worden terugbetaald?

SELECT Aanmeldingcode, Deelnemercode, Activiteitcode, Prijs, 'Nog te ontvangen' AS Betalingsrichting
FROM Aanmelding
WHERE BetaalStatus = 'Moet betalen'
UNION ALL
SELECT Aanmeldingcode, Deelnemercode, Activiteitcode, Prijs, 'Terug te betalen' AS Betalingsrichting
FROM Aanmelding
WHERE BetaalStatus = 'Moet terugbetaald worden'
ORDER BY Aanmeldingcode;