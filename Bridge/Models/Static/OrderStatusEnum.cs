namespace Bridge.Models.Static
{
    public enum OrderStatusEnum
    {
        QuoteRequested = 1,
        QuoteConfirmed = 2,
        PurchaseOrderRequired = 3,
        UnitShipped = 4,
        ExternalCalibrationComplete = 5,
        UnitReceived = 6,
        CalibrationCertAwaitingApproval = 7,
        JobComplete = 8
    }
}
