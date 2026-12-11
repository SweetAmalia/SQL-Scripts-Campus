USE Campus_Eventdesk_RIM;
GO

INSERT INTO ActiviteitTypeInfo (ActiviteitType, ActiviteitAttribuut) VALUES
('Workshop', 'Interactief'),
('Lezing', 'Plenair'),
('Hackathon', 'Coding');
GO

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
('D011', 'Klaas de Boer', 25, 'Student');
GO

INSERT INTO Student (Deelnemercode, Opleidingcode) VALUES
('D001', 'INF-HBO'),
('D002', 'BI-HBO'),
('D003', 'INF-HBO'),
('D004', 'AI-MSC'),
('D005', 'CYB-MSC'),
('D011', 'INF-HBO');
GO

INSERT INTO Docent (Deelnemercode, Organisatiecode) VALUES
('D006', 'ORG-IT'),
('D007', 'ORG-AI'),
('D008', 'ORG-IT');
GO

INSERT INTO Externe (Deelnemercode, Bedrijfscode) VALUES
('D009', 'TECH-CORP'),
('D010', 'INNO-SOL');
GO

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
('D010', 'lisa@innosol.nl');
GO

INSERT INTO Activiteit (Activiteitcode, ActiviteitTitel, ActiviteitBeschrijving, ActiviteitCapaciteit, ActiviteitType, VoorwaardeActiviteit, VervolgActiviteit, SessieStartmoment, SessieEindmoment, Locatie) VALUES
('ACT001', 'Introductie Python', 'Basisbeginselen van programmeren in Python', 30, 'Lezing', NULL, NULL, '2026-11-01 09:00:00', '2026-11-01 10:30:00', 'Auditorium A'),
('ACT002', 'Gevorderd Python & Pandas', 'Data-analyse met pandas en numpy', 25, 'Workshop', 'ACT001', NULL, '2026-11-01 11:00:00', '2026-11-01 13:00:00', 'Lab 1.2'),
('ACT003', 'AI Hackathon 2026', 'Bouw je eigen machine learning model in teams', 50, 'Hackathon', 'ACT002', NULL, '2026-11-02 09:00:00', '2026-11-02 17:00:00', 'Innovation Hub'),
('ACT004', 'Cloud Architectuur Basis', 'Inleiding tot cloud computing en AWS/Azure', 40, 'Lezing', NULL, NULL, '2026-11-03 10:00:00', '2026-11-03 12:00:00', 'Auditorium B'),
('ACT005', 'Kubernetes & Docker Hands-on', 'Containerisatie praktijktraining', 20, 'Workshop', 'ACT004', NULL, '2026-11-03 13:30:00', '2026-11-03 16:30:00', 'Lab 2.1');
GO

-- Vervolgactiviteiten koppelen nadat alle basisrecords bestaan
UPDATE Activiteit SET VervolgActiviteit = 'ACT002' WHERE Activiteitcode = 'ACT001';
UPDATE Activiteit SET VervolgActiviteit = 'ACT003' WHERE Activiteitcode = 'ACT002';
UPDATE Activiteit SET VervolgActiviteit = 'ACT005' WHERE Activiteitcode = 'ACT004';
GO

INSERT INTO ActiviteitTag (Activiteitcode, Tag) VALUES
('ACT001', 'Python'),
('ACT001', 'Beginners'),
('ACT002', 'Python'),
('ACT002', 'DataScience'),
('ACT003', 'AI'),
('ACT003', 'MachineLearning'),
('ACT004', 'Cloud'),
('ACT005', 'DevOps'),
('ACT005', 'Docker');
GO

INSERT INTO ActiviteitCategorie (Activiteitcode, Categorie) VALUES
('ACT001', 'Software Development'),
('ACT002', 'Data Science'),
('ACT003', 'Artificial Intelligence'),
('ACT004', 'Infrastructure'),
('ACT005', 'Infrastructure');
GO

INSERT INTO Aanmelding (Aanmeldingcode, Deelnemercode, Activiteitcode, Deelnamevorm, Prijs, Aanmelddatum, AanmeldStatus) VALUES
('AAN001', 'D001', 'ACT001', 'Fysiek', 0.00, '2026-10-10 10:00:00', 'Bevestigd'),
('AAN002', 'D001', 'ACT002', 'Fysiek', 25.00, '2026-10-11 11:30:00', 'Bevestigd'),
('AAN003', 'D002', 'ACT001', 'Online', 0.00, '2026-10-12 09:15:00', 'Bevestigd'),
('AAN004', 'D002', 'ACT003', 'Fysiek', 50.00, '2026-10-12 14:20:00', 'Bevestigd'),
('AAN005', 'D003', 'ACT001', 'Online', 0.00, '2026-10-13 08:45:00', 'Bevestigd'),
('AAN006', 'D003', 'ACT002', 'Fysiek', 25.00, '2026-10-13 16:00:00', 'Wachtlijst'),
('AAN007', 'D004', 'ACT003', 'Fysiek', 50.00, '2026-10-14 10:10:00', 'Bevestigd'),
('AAN008', 'D005', 'ACT004', 'Online', 15.00, '2026-10-14 11:00:00', 'Bevestigd'),
('AAN009', 'D009', 'ACT004', 'Fysiek', 30.00, '2026-10-14 12:30:00', 'Geannuleerd'),
('AAN010', 'D010', 'ACT005', 'Fysiek', 40.00, '2026-10-14 14:00:00', 'Bevestigd'),
('AAN011', 'D011', 'ACT001', 'Online', 0.00, '2026-10-14 15:45:00', 'Bevestigd');
GO