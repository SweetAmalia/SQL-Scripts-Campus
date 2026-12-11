-- Welke deelnemers hebben nog een openstaande betaling of staan op een wachtlijst?

SELECT d.Deelnemercode, d.Deelnemernaam
FROM Deelnemer d
JOIN Aanmelding a ON d.Deelnemercode = a.Deelnemercode
WHERE a.BetaalStatus = 'Moet betalen'
UNION
SELECT d.Deelnemercode, d.Deelnemernaam
FROM Deelnemer d
JOIN Aanmelding a ON d.Deelnemercode = a.Deelnemercode
WHERE a.AanmeldStatus = 'Wachtlijst'
ORDER BY Deelnemercode;