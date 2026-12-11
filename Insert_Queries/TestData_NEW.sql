USE Campus_Eventdesk_RIM;
GO

-- UITBREIDING AANMELDINGEN TABEL: BETAALSTATUS
ALTER TABLE Aanmelding
ADD BetaalStatus VARCHAR(30) NOT NULL 
    CONSTRAINT DF_Aanmelding_BetaalStatus DEFAULT 'Moet betalen'
    CONSTRAINT CHK_Aanmelding_BetaalStatus CHECK (
        BetaalStatus IN (
            'Moet betalen', 
            'Betaald', 
            'Moet terugbetaald worden', 
            'Terugbetaald', 
            'Gratis'
        )
    );
GO

UPDATE Aanmelding SET BetaalStatus = 'Gratis' WHERE Prijs = 0.00;
UPDATE Aanmelding SET BetaalStatus = 'Betaald' WHERE Prijs > 0.00 AND AanmeldStatus = 'Bevestigd';
UPDATE Aanmelding SET BetaalStatus = 'Moet betalen' WHERE Prijs > 0.00 AND AanmeldStatus = 'Wachtlijst';
UPDATE Aanmelding SET BetaalStatus = 'Terugbetaald' WHERE Prijs > 0.00 AND AanmeldStatus = 'Geannuleerd'; -- AAN009 is al terugbetaald
GO

-- EXTRA DEELNEMERS
INSERT INTO Deelnemer (Deelnemercode, Deelnemernaam, DeelnemerLeeftijd, Deelnemertype) VALUES
('D012', 'Tessa Vermeer', 24, 'Student'),       -- Geen contactkanaal
('D013', 'Niels Hendriks', 22, 'Student'),      -- Wel contactkanaal
('D014', 'Dr. Anouk Smit', 49, 'Docent'),       -- Wel contactkanaal
('D015', 'Prof. Jeroen Kuiper', 57, 'Docent'),  -- Geen contactkanaal
('D016', 'Sander Meijer', 33, 'Externe'),       -- Wel contactkanaal
('D017', 'Fatima El Idrissi', 29, 'Externe'),   -- Wel contactkanaal
('D018', 'Ruben van Leeuwen', 20, 'Student');   -- Geen contactkanaal
GO

INSERT INTO Student (Deelnemercode, Opleidingcode) VALUES
('D012', 'BI-HBO'),
('D013', 'CYB-MSC'),
('D018', 'INF-HBO');
GO

INSERT INTO Docent (Deelnemercode, Organisatiecode) VALUES
('D014', 'ORG-DATA'),
('D015', 'ORG-CYB');
GO

INSERT INTO Externe (Deelnemercode, Bedrijfscode) VALUES
('D016', 'CLOUD-NL'),
('D017', 'SEC-OPS');
GO

-- Alleen contactgegevens voor D013, D014, D016, D017 (D011, D012, D015, D018 blijven NULL bij LEFT JOIN)
INSERT INTO Deelnemers_ContactKanalen (Deelnemercode, contactwaarde) VALUES
('D013', 'niels.hendriks@campus3nf.nl'),
('D014', 'a.smit@campus3nf.nl'),
('D014', '+31687654321'),
('D016', 'sander@cloudnl.nl'),
('D017', 'fatima@secops.nl');
GO

-- EXTRA ACTIVITEITEN
INSERT INTO Activiteit (
    Activiteitcode, ActiviteitTitel, ActiviteitBeschrijving, 
    ActiviteitCapaciteit, ActiviteitType, VoorwaardeActiviteit, VervolgActiviteit, 
    SessieStartmoment, SessieEindmoment, Locatie
) VALUES
-- VOLZET #1 (Capaciteit = 2, straks 2 bevestigd) -> Ideaal voor ROLLBACK bij overboeken!
('ACT006', 'SQL Performance Tuning', NULL, 2, 'Workshop', NULL, NULL, '2026-11-05 13:00:00', '2026-11-05 16:00:00', 'Lab 3.0'),

-- VOLZET #2 (Capaciteit = 3, straks 3 bevestigd) -> Ideaal voor multi-row trigger test!
('ACT007', 'Ethical Hacking Bootcamp', 'Praktijkdag penetratietesten en netwerkbeveiliging', 3, 'Hackathon', 'ACT005', NULL, '2026-11-06 09:00:00', '2026-11-06 17:00:00', 'Cyber Lab'),

-- BIJNA VOL (Capaciteit = 3, straks 2 bevestigd = nog 1 plek vrij) -> Ideaal voor succesvolle aanmelding/switch!
('ACT008', 'Database Transacties & Locking', 'Diepgaande sessie over ACID en concurrency', 3, 'Workshop', 'ACT006', NULL, '2026-11-07 10:00:00', '2026-11-07 12:30:00', 'Lab 1.4'),

-- BIJNA LEEG #1 (Capaciteit = 40, straks 1 bevestigd)
('ACT009', 'Keynote: Toekomst van Data Engineering', NULL, 40, 'Lezing', NULL, NULL, '2026-11-08 14:00:00', '2026-11-08 15:30:00', 'Grote Aula'),

-- BIJNA LEEG #2 (Capaciteit = 25, straks 1 bevestigd)
('ACT010', 'NoSQL vs Relationeel in de Praktijk', 'Vergelijking van document stores en 3NF databases', 25, 'Lezing', NULL, NULL, '2026-11-09 11:00:00', '2026-11-09 12:30:00', 'Auditorium C');
GO

INSERT INTO ActiviteitTag (Activiteitcode, Tag) VALUES
('ACT006', 'SQL'),
('ACT006', 'Performance'),
('ACT007', 'Security'),
('ACT008', 'SQL'),
('ACT009', 'DataEngineering'),
('ACT010', 'Databases');
GO

INSERT INTO ActiviteitCategorie (Activiteitcode, Categorie) VALUES
('ACT006', 'Data Science'),
('ACT007', 'Cybersecurity'),
('ACT008', 'Software Development'),
('ACT009', 'Data Science'),
('ACT010', 'Software Development');
GO


-- EXTRA AANMELDINGEN
INSERT INTO Aanmelding (Aanmeldingcode, Deelnemercode, Activiteitcode, Deelnamevorm, Prijs, Aanmelddatum, AanmeldStatus, BetaalStatus) VALUES
-- ACT006 (Capaciteit = 2 -> VOLZET: 2 Bevestigd + 1 Wachtlijst)
('AAN012', 'D006', 'ACT006', 'Fysiek', 35.00, '2026-10-15 09:00:00', 'Bevestigd', 'Betaald'),
('AAN013', 'D007', 'ACT006', 'Fysiek', 35.00, '2026-10-15 09:15:00', 'Bevestigd', 'Betaald'),
('AAN014', 'D008', 'ACT006', 'Fysiek', 35.00, '2026-10-15 09:30:00', 'Wachtlijst', 'Moet betalen'),

-- ACT007 (Capaciteit = 3 -> VOLZET: 3 Bevestigd)
('AAN015', 'D013', 'ACT007', 'Fysiek', 60.00, '2026-10-16 10:00:00', 'Bevestigd', 'Betaald'),
('AAN016', 'D016', 'ACT007', 'Fysiek', 75.00, '2026-10-16 10:15:00', 'Bevestigd', 'Betaald'),
('AAN017', 'D017', 'ACT007', 'Fysiek', 75.00, '2026-10-16 10:30:00', 'Bevestigd', 'Betaald'),

-- ACT008 (Capaciteit = 3 -> BIJNA VOL: 2 Bevestigd = nog precies 1 plek vrij!)
('AAN018', 'D014', 'ACT008', 'Fysiek', 30.00, '2026-10-17 11:00:00', 'Bevestigd', 'Betaald'),
('AAN019', 'D015', 'ACT008', 'Online', 30.00, '2026-10-17 11:20:00', 'Bevestigd', 'Moet betalen'), -- Bevestigd maar moet nog betalen!

-- ACT009 (Capaciteit = 40 -> BIJNA LEEG: 1 Bevestigd, 2 Geannuleerd met verschillende terugbetaalstatussen)
('AAN020', 'D012', 'ACT009', 'Online', 0.00,  '2026-10-18 14:00:00', 'Bevestigd', 'Gratis'),
('AAN021', 'D016', 'ACT009', 'Fysiek', 20.00, '2026-10-18 14:30:00', 'Geannuleerd', 'Terugbetaald'),
('AAN022', 'D017', 'ACT009', 'Fysiek', 20.00, '2026-10-18 15:00:00', 'Geannuleerd', 'Moet terugbetaald worden'), -- Geannuleerd, wacht op terugbetaling!

-- ACT010 (Capaciteit = 25 -> BIJNA LEEG: 1 Bevestigd, 1 Wachtlijst)
('AAN023', 'D018', 'ACT010', 'Fysiek', 15.00, '2026-10-19 09:00:00', 'Bevestigd', 'Betaald'),
('AAN024', 'D011', 'ACT010', 'Online', 15.00, '2026-10-19 09:45:00', 'Wachtlijst', 'Moet betalen');
GO