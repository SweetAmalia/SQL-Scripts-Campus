USE Campus_Eventdesk_RIM;
GO

-- SCHONE RESET VAN ALLE TESTDATA 
DELETE FROM Aanmelding;
DELETE FROM ActiviteitTag;
DELETE FROM ActiviteitCategorie;
DELETE FROM Activiteit;
DELETE FROM Deelnemers_ContactKanalen;
DELETE FROM Student;
DELETE FROM Docent;
DELETE FROM Externe;
DELETE FROM Deelnemer;
DELETE FROM ActiviteitTypeInfo;
GO

-- VOLLEDIGE BASIS- EN UITGEBREIDE TESTDATA INVOEGEN (Parent -> Child)

-- ActiviteitTypeInfo
INSERT INTO ActiviteitTypeInfo (ActiviteitType, ActiviteitAttribuut) VALUES
('Workshop', 'Interactief'),
('Lezing', 'Plenair'),
('Hackathon', 'Coding');
GO

-- Deelnemers (D001 t/m D018)
INSERT INTO Deelnemer (Deelnemercode, Deelnemernaam, DeelnemerLeeftijd, Deelnemertype) VALUES
('D001', 'Jan Jansen', 21, 'Student'),
('D002', 'Emma de Vries', 23, 'Student'),
('D003', 'Mohammed El Amrani', 20, 'Student'),
('D004', 'Sophie Bakker', 22, 'Student'),
('D005', 'Lucas van Dijk', 19, 'Student'),
('D006', 'Dr. Peter van de Berg', 45, 'Docent'),
('D007', 'Prof. Maria Santos', 52, 'Docent'),
('D008', 'Dr. Henk Visser', 38, 'Docent'),
('D009', 'Bram de Jong', 41, 'Externe'),
('D010', 'Lisa Mulder', 35, 'Externe'),
('D011', 'Klaas de Boer', 25, 'Student'),        -- Geen contactkanaal
('D012', 'Tessa Vermeer', 24, 'Student'),        -- Geen contactkanaal
('D013', 'Niels Hendriks', 22, 'Student'),
('D014', 'Dr. Anouk Smit', 49, 'Docent'),
('D015', 'Prof. Jeroen Kuiper', 57, 'Docent'),   -- Geen contactkanaal
('D016', 'Sander Meijer', 33, 'Externe'),
('D017', 'Fatima El Idrissi', 29, 'Externe'),
('D018', 'Ruben van Leeuwen', 20, 'Student');    -- Geen contactkanaal
GO

-- Subtypen (Student, Docent, Externe)
INSERT INTO Student (Deelnemercode, Opleidingcode) VALUES
('D001', 'INF-HBO'),
('D002', 'BI-HBO'),
('D003', 'INF-HBO'),
('D004', 'AI-MSC'),
('D005', 'CYB-MSC'),
('D011', 'INF-HBO'),
('D012', 'BI-HBO'),
('D013', 'CYB-MSC'),
('D018', 'INF-HBO');

INSERT INTO Docent (Deelnemercode, Organisatiecode) VALUES
('D006', 'ORG-IT'),
('D007', 'ORG-AI'),
('D008', 'ORG-IT'),
('D014', 'ORG-DATA'),
('D015', 'ORG-CYB');

INSERT INTO Externe (Deelnemercode, Bedrijfscode) VALUES
('D009', 'TECH-CORP'),
('D010', 'INNO-SOL'),
('D016', 'CLOUD-NL'),
('D017', 'SEC-OPS');
GO

-- Contactkanalen (D011, D012, D015 en D018 blijven bewust leeg voor COALESCE)
INSERT INTO Deelnemers_ContactKanalen (Deelnemercode, contactwaarde) VALUES
('D001', 'jan.jansen@campus3nf.nl'),
('D001', '+31612345678'),
('D002', 'emma.devries@campus3nf.nl'),
('D003', 'mo.elamrani@campus3nf.nl'),
('D004', 'sophie.bakker@campus3nf.nl'),
('D005', 'lucas.vandijk@campus3nf.nl'),
('D006', 'p.vandeberg@campus3nf.nl'),
('D007', 'm.santos@campus3nf.nl'),
('D008', 'h.visser@campus3nf.nl'),
('D009', 'bram@techcorp.com'),
('D010', 'lisa@innosol.nl'),
('D013', 'niels.hendriks@campus3nf.nl'),
('D014', 'a.smit@campus3nf.nl'),
('D014', '+31687654321'),
('D016', 'sander@cloudnl.nl'),
('D017', 'fatima@secops.nl');
GO

-- Activiteiten (ACT001 t/m ACT010: mix van volzet, bijna vol en bijna leeg)
INSERT INTO Activiteit (
    Activiteitcode, ActiviteitTitel, ActiviteitBeschrijving, 
    ActiviteitCapaciteit, ActiviteitType, VoorwaardeActiviteit, VervolgActiviteit, 
    SessieStartmoment, SessieEindmoment, Locatie
) VALUES
('ACT001', 'Introductie Python', 'Basisbeginselen van programmeren in Python', 30, 'Lezing', NULL, NULL, '2026-11-01 09:00:00', '2026-11-01 10:30:00', 'Auditorium A'),
('ACT002', 'Gevorderd Python & Pandas', 'Data-analyse met pandas en numpy', 25, 'Workshop', 'ACT001', NULL, '2026-11-01 11:00:00', '2026-11-01 13:00:00', 'Lab 1.2'),
('ACT003', 'AI Hackathon 2026', 'Bouw je eigen machine learning model in teams', 50, 'Hackathon', 'ACT002', NULL, '2026-11-02 09:00:00', '2026-11-02 17:00:00', 'Innovation Hub'),
('ACT004', 'Cloud Architectuur Basis', 'Inleiding tot cloud computing en AWS/Azure', 40, 'Lezing', NULL, NULL, '2026-11-03 10:00:00', '2026-11-03 12:00:00', 'Auditorium B'),
('ACT005', 'Kubernetes & Docker Hands-on', 'Containerisatie praktijktraining', 20, 'Workshop', 'ACT004', NULL, '2026-11-03 13:30:00', '2026-11-03 16:30:00', 'Lab 2.1'),
('ACT006', 'SQL Performance Tuning', NULL, 2, 'Workshop', NULL, NULL, '2026-11-05 13:00:00', '2026-11-05 16:00:00', 'Lab 3.0'),
('ACT007', 'Ethical Hacking Bootcamp', 'Praktijkdag penetratietesten en netwerkbeveiliging', 3, 'Hackathon', 'ACT005', NULL, '2026-11-06 09:00:00', '2026-11-06 17:00:00', 'Cyber Lab'),
('ACT008', 'Database Transacties & Locking', 'Diepgaande sessie over ACID en concurrency', 3, 'Workshop', 'ACT006', NULL, '2026-11-07 10:00:00', '2026-11-07 12:30:00', 'Lab 1.4'),
('ACT009', 'Keynote: Toekomst van Data Engineering', NULL, 40, 'Lezing', NULL, NULL, '2026-11-08 14:00:00', '2026-11-08 15:30:00', 'Grote Aula'),
('ACT010', 'NoSQL vs Relationeel in de Praktijk', 'Vergelijking van document stores en 3NF databases', 25, 'Lezing', NULL, NULL, '2026-11-09 11:00:00', '2026-11-09 12:30:00', 'Auditorium C');

UPDATE Activiteit SET VervolgActiviteit = 'ACT002' WHERE Activiteitcode = 'ACT001';
UPDATE Activiteit SET VervolgActiviteit = 'ACT003' WHERE Activiteitcode = 'ACT002';
UPDATE Activiteit SET VervolgActiviteit = 'ACT005' WHERE Activiteitcode = 'ACT004';
GO

-- Tags & Categorieën
INSERT INTO ActiviteitTag (Activiteitcode, Tag) VALUES
('ACT001', 'Python'), ('ACT001', 'Beginners'),
('ACT002', 'Python'), ('ACT002', 'DataScience'),
('ACT003', 'AI'), ('ACT003', 'MachineLearning'),
('ACT004', 'Cloud'),
('ACT005', 'DevOps'), ('ACT005', 'Docker'),
('ACT006', 'SQL'), ('ACT006', 'Performance'),
('ACT007', 'Security'),
('ACT008', 'SQL'),
('ACT009', 'DataEngineering'),
('ACT010', 'Databases');

INSERT INTO ActiviteitCategorie (Activiteitcode, Categorie) VALUES
('ACT001', 'Software Development'),
('ACT002', 'Data Science'),
('ACT003', 'Artificial Intelligence'),
('ACT004', 'Infrastructure'),
('ACT005', 'Infrastructure'),
('ACT006', 'Data Science'),
('ACT007', 'Cybersecurity'),
('ACT008', 'Software Development'),
('ACT009', 'Data Science'),
('ACT010', 'Software Development');
GO

-- Aanmeldingen (AAN001 t/m AAN024: alle statussen & betaalstatussen)
INSERT INTO Aanmelding (Aanmeldingcode, Deelnemercode, Activiteitcode, Deelnamevorm, Prijs, Aanmelddatum, AanmeldStatus, BetaalStatus) VALUES
('AAN001', 'D001', 'ACT001', 'Fysiek', 0.00,  '2026-10-10 10:00:00', 'Bevestigd',   'Gratis'),
('AAN002', 'D001', 'ACT002', 'Fysiek', 25.00, '2026-10-11 11:30:00', 'Bevestigd',   'Betaald'),
('AAN003', 'D002', 'ACT001', 'Online', 0.00,  '2026-10-12 09:15:00', 'Bevestigd',   'Gratis'),
('AAN004', 'D002', 'ACT003', 'Fysiek', 50.00, '2026-10-12 14:20:00', 'Bevestigd',   'Betaald'),
('AAN005', 'D003', 'ACT001', 'Online', 0.00,  '2026-10-13 08:45:00', 'Bevestigd',   'Gratis'),
('AAN006', 'D003', 'ACT002', 'Fysiek', 25.00, '2026-10-13 16:00:00', 'Wachtlijst',  'Moet betalen'),
('AAN007', 'D004', 'ACT003', 'Fysiek', 50.00, '2026-10-14 10:10:00', 'Bevestigd',   'Betaald'),
('AAN008', 'D005', 'ACT004', 'Online', 15.00, '2026-10-14 11:00:00', 'Bevestigd',   'Betaald'),
('AAN009', 'D009', 'ACT004', 'Fysiek', 30.00, '2026-10-14 12:30:00', 'Geannuleerd', 'Terugbetaald'),
('AAN010', 'D010', 'ACT005', 'Fysiek', 40.00, '2026-10-14 14:00:00', 'Bevestigd',   'Betaald'),
('AAN011', 'D011', 'ACT001', 'Online', 0.00,  '2026-10-14 15:45:00', 'Bevestigd',   'Gratis'),
('AAN012', 'D006', 'ACT006', 'Fysiek', 35.00, '2026-10-15 09:00:00', 'Bevestigd',   'Betaald'),
('AAN013', 'D007', 'ACT006', 'Fysiek', 35.00, '2026-10-15 09:15:00', 'Bevestigd',   'Betaald'),
('AAN014', 'D008', 'ACT006', 'Fysiek', 35.00, '2026-10-15 09:30:00', 'Wachtlijst',  'Moet betalen'),
('AAN015', 'D013', 'ACT007', 'Fysiek', 60.00, '2026-10-16 10:00:00', 'Bevestigd',   'Betaald'),
('AAN016', 'D016', 'ACT007', 'Fysiek', 75.00, '2026-10-16 10:15:00', 'Bevestigd',   'Betaald'),
('AAN017', 'D017', 'ACT007', 'Fysiek', 75.00, '2026-10-16 10:30:00', 'Bevestigd',   'Betaald'),
('AAN018', 'D014', 'ACT008', 'Fysiek', 30.00, '2026-10-17 11:00:00', 'Bevestigd',   'Betaald'),
('AAN019', 'D015', 'ACT008', 'Online', 30.00, '2026-10-17 11:20:00', 'Bevestigd',   'Moet betalen'),
('AAN020', 'D012', 'ACT009', 'Online', 0.00,  '2026-10-18 14:00:00', 'Bevestigd',   'Gratis'),
('AAN021', 'D016', 'ACT009', 'Fysiek', 20.00, '2026-10-18 14:30:00', 'Geannuleerd', 'Terugbetaald'),
('AAN022', 'D017', 'ACT009', 'Fysiek', 20.00, '2026-10-18 15:00:00', 'Geannuleerd', 'Moet terugbetaald worden'),
('AAN023', 'D018', 'ACT010', 'Fysiek', 15.00, '2026-10-19 09:00:00', 'Bevestigd',   'Betaald'),
('AAN024', 'D011', 'ACT010', 'Online', 15.00, '2026-10-19 09:45:00', 'Wachtlijst',  'Moet betalen');
GO