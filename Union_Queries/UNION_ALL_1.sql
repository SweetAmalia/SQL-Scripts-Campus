-- Welke studenten, docenten en externe deelnemers staan geregistreerd en wat is hun bijbehorende opleidings-, organisatie- of bedrijfscode?

SELECT d.Deelnemercode, d.Deelnemernaam, 'Student' AS Deelnemertype, s.Opleidingcode AS KenmerkCode
FROM Deelnemer d 
JOIN Student s ON d.Deelnemercode = s.Deelnemercode
UNION ALL
SELECT d.Deelnemercode, d.Deelnemernaam, 'Docent' AS Deelnemertype, doc.Organisatiecode AS KenmerkCode
FROM Deelnemer d 
JOIN Docent doc ON d.Deelnemercode = doc.Deelnemercode
UNION ALL
SELECT d.Deelnemercode, d.Deelnemernaam, 'Externe' AS Deelnemertype, e.Bedrijfscode AS KenmerkCode
FROM Deelnemer d 
JOIN Externe e ON d.Deelnemercode = e.Deelnemercode
ORDER BY Deelnemercode;