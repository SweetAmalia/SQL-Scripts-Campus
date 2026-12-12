USE Campus_Eventdesk_RIM;
GO

-- Testgeval 2: Ongeldige wachtlijstaanmelding terugdraaien
EXEC usp_AnnuleerEnBoekTerug 
    @TeAnnulerenAanmeldingcode = 'AAN012',
    @WachtlijstAanmeldingcode  = 'AAN013', 
    @Activiteitcode            = 'ACT006';
GO