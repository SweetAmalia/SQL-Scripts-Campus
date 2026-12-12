USE Campus_Eventdesk_RIM;
GO

-- Testgeval 1: Succesvolle annulering van een aanmelding en schuiving van een wachtlijstaanmelding
EXEC usp_AnnuleerEnBoekTerug 
    @TeAnnulerenAanmeldingcode = 'AAN012',
    @WachtlijstAanmeldingcode  = 'AAN014',
    @Activiteitcode            = 'ACT006';
GO