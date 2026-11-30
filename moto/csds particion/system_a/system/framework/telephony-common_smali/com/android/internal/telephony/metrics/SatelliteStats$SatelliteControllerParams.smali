.class public Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams;
.super Ljava/lang/Object;
.source "SatelliteStats.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/internal/telephony/metrics/SatelliteStats;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "SatelliteControllerParams"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams$Builder;
    }
.end annotation


# instance fields
.field private final blacklist mCountOfAllowedSatelliteAccess:I

.field private final blacklist mCountOfDatagramTypeKeepAliveFail:I

.field private final blacklist mCountOfDatagramTypeKeepAliveSuccess:I

.field private final blacklist mCountOfDatagramTypeLocationSharingFail:I

.field private final blacklist mCountOfDatagramTypeLocationSharingSuccess:I

.field private final blacklist mCountOfDatagramTypeSosSmsFail:I

.field private final blacklist mCountOfDatagramTypeSosSmsSuccess:I

.field private final blacklist mCountOfDemoModeIncomingDatagramFail:I

.field private final blacklist mCountOfDemoModeIncomingDatagramSuccess:I

.field private final blacklist mCountOfDemoModeOutgoingDatagramFail:I

.field private final blacklist mCountOfDemoModeOutgoingDatagramSuccess:I

.field private final blacklist mCountOfDemoModeSatelliteServiceEnablementsFail:I

.field private final blacklist mCountOfDemoModeSatelliteServiceEnablementsSuccess:I

.field private final blacklist mCountOfDeprovisionFail:I

.field private final blacklist mCountOfDeprovisionSuccess:I

.field private final blacklist mCountOfDisallowedSatelliteAccess:I

.field private final blacklist mCountOfIncomingDatagramFail:I

.field private final blacklist mCountOfIncomingDatagramSuccess:I

.field private final blacklist mCountOfOutgoingDatagramFail:I

.field private final blacklist mCountOfOutgoingDatagramSuccess:I

.field private final blacklist mCountOfProvisionFail:I

.field private final blacklist mCountOfProvisionSuccess:I

.field private final blacklist mCountOfSatelliteAccessCheckFail:I

.field private final blacklist mCountOfSatelliteServiceEnablementsFail:I

.field private final blacklist mCountOfSatelliteServiceEnablementsSuccess:I

.field private final blacklist mTotalBatteryChargedTimeSec:I

.field private final blacklist mTotalBatteryConsumptionPercent:I

.field private final blacklist mTotalServiceUptimeSec:I

.field final synthetic blacklist this$0:Lcom/android/internal/telephony/metrics/SatelliteStats;


# direct methods
.method private constructor blacklist <init>(Lcom/android/internal/telephony/metrics/SatelliteStats;Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams$Builder;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 95
    iput-object p1, p0, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams;->this$0:Lcom/android/internal/telephony/metrics/SatelliteStats;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 96
    invoke-static {p2}, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams$Builder;->-$$Nest$fgetmCountOfSatelliteServiceEnablementsSuccess(Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams$Builder;)I

    move-result p1

    iput p1, p0, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams;->mCountOfSatelliteServiceEnablementsSuccess:I

    .line 98
    invoke-static {p2}, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams$Builder;->-$$Nest$fgetmCountOfSatelliteServiceEnablementsFail(Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams$Builder;)I

    move-result p1

    iput p1, p0, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams;->mCountOfSatelliteServiceEnablementsFail:I

    .line 100
    invoke-static {p2}, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams$Builder;->-$$Nest$fgetmCountOfOutgoingDatagramSuccess(Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams$Builder;)I

    move-result p1

    iput p1, p0, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams;->mCountOfOutgoingDatagramSuccess:I

    .line 101
    invoke-static {p2}, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams$Builder;->-$$Nest$fgetmCountOfOutgoingDatagramFail(Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams$Builder;)I

    move-result p1

    iput p1, p0, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams;->mCountOfOutgoingDatagramFail:I

    .line 102
    invoke-static {p2}, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams$Builder;->-$$Nest$fgetmCountOfIncomingDatagramSuccess(Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams$Builder;)I

    move-result p1

    iput p1, p0, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams;->mCountOfIncomingDatagramSuccess:I

    .line 103
    invoke-static {p2}, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams$Builder;->-$$Nest$fgetmCountOfIncomingDatagramFail(Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams$Builder;)I

    move-result p1

    iput p1, p0, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams;->mCountOfIncomingDatagramFail:I

    .line 104
    invoke-static {p2}, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams$Builder;->-$$Nest$fgetmCountOfDatagramTypeSosSmsSuccess(Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams$Builder;)I

    move-result p1

    iput p1, p0, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams;->mCountOfDatagramTypeSosSmsSuccess:I

    .line 105
    invoke-static {p2}, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams$Builder;->-$$Nest$fgetmCountOfDatagramTypeSosSmsFail(Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams$Builder;)I

    move-result p1

    iput p1, p0, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams;->mCountOfDatagramTypeSosSmsFail:I

    .line 106
    invoke-static {p2}, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams$Builder;->-$$Nest$fgetmCountOfDatagramTypeLocationSharingSuccess(Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams$Builder;)I

    move-result p1

    iput p1, p0, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams;->mCountOfDatagramTypeLocationSharingSuccess:I

    .line 108
    invoke-static {p2}, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams$Builder;->-$$Nest$fgetmCountOfDatagramTypeLocationSharingFail(Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams$Builder;)I

    move-result p1

    iput p1, p0, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams;->mCountOfDatagramTypeLocationSharingFail:I

    .line 110
    invoke-static {p2}, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams$Builder;->-$$Nest$fgetmCountOfProvisionSuccess(Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams$Builder;)I

    move-result p1

    iput p1, p0, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams;->mCountOfProvisionSuccess:I

    .line 111
    invoke-static {p2}, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams$Builder;->-$$Nest$fgetmCountOfProvisionFail(Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams$Builder;)I

    move-result p1

    iput p1, p0, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams;->mCountOfProvisionFail:I

    .line 112
    invoke-static {p2}, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams$Builder;->-$$Nest$fgetmCountOfDeprovisionSuccess(Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams$Builder;)I

    move-result p1

    iput p1, p0, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams;->mCountOfDeprovisionSuccess:I

    .line 113
    invoke-static {p2}, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams$Builder;->-$$Nest$fgetmCountOfDeprovisionFail(Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams$Builder;)I

    move-result p1

    iput p1, p0, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams;->mCountOfDeprovisionFail:I

    .line 114
    invoke-static {p2}, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams$Builder;->-$$Nest$fgetmTotalServiceUptimeSec(Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams$Builder;)I

    move-result p1

    iput p1, p0, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams;->mTotalServiceUptimeSec:I

    .line 115
    invoke-static {p2}, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams$Builder;->-$$Nest$fgetmTotalBatteryConsumptionPercent(Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams$Builder;)I

    move-result p1

    iput p1, p0, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams;->mTotalBatteryConsumptionPercent:I

    .line 116
    invoke-static {p2}, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams$Builder;->-$$Nest$fgetmTotalBatteryChargedTimeSec(Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams$Builder;)I

    move-result p1

    iput p1, p0, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams;->mTotalBatteryChargedTimeSec:I

    .line 117
    invoke-static {p2}, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams$Builder;->-$$Nest$fgetmCountOfDemoModeSatelliteServiceEnablementsSuccess(Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams$Builder;)I

    move-result p1

    iput p1, p0, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams;->mCountOfDemoModeSatelliteServiceEnablementsSuccess:I

    .line 119
    invoke-static {p2}, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams$Builder;->-$$Nest$fgetmCountOfDemoModeSatelliteServiceEnablementsFail(Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams$Builder;)I

    move-result p1

    iput p1, p0, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams;->mCountOfDemoModeSatelliteServiceEnablementsFail:I

    .line 121
    invoke-static {p2}, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams$Builder;->-$$Nest$fgetmCountOfDemoModeOutgoingDatagramSuccess(Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams$Builder;)I

    move-result p1

    iput p1, p0, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams;->mCountOfDemoModeOutgoingDatagramSuccess:I

    .line 123
    invoke-static {p2}, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams$Builder;->-$$Nest$fgetmCountOfDemoModeOutgoingDatagramFail(Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams$Builder;)I

    move-result p1

    iput p1, p0, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams;->mCountOfDemoModeOutgoingDatagramFail:I

    .line 125
    invoke-static {p2}, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams$Builder;->-$$Nest$fgetmCountOfDemoModeIncomingDatagramSuccess(Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams$Builder;)I

    move-result p1

    iput p1, p0, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams;->mCountOfDemoModeIncomingDatagramSuccess:I

    .line 127
    invoke-static {p2}, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams$Builder;->-$$Nest$fgetmCountOfDemoModeIncomingDatagramFail(Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams$Builder;)I

    move-result p1

    iput p1, p0, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams;->mCountOfDemoModeIncomingDatagramFail:I

    .line 129
    invoke-static {p2}, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams$Builder;->-$$Nest$fgetmCountOfDatagramTypeKeepAliveSuccess(Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams$Builder;)I

    move-result p1

    iput p1, p0, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams;->mCountOfDatagramTypeKeepAliveSuccess:I

    .line 131
    invoke-static {p2}, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams$Builder;->-$$Nest$fgetmCountOfDatagramTypeKeepAliveFail(Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams$Builder;)I

    move-result p1

    iput p1, p0, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams;->mCountOfDatagramTypeKeepAliveFail:I

    .line 133
    invoke-static {p2}, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams$Builder;->-$$Nest$fgetmCountOfAllowedSatelliteAccess(Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams$Builder;)I

    move-result p1

    iput p1, p0, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams;->mCountOfAllowedSatelliteAccess:I

    .line 135
    invoke-static {p2}, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams$Builder;->-$$Nest$fgetmCountOfDisallowedSatelliteAccess(Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams$Builder;)I

    move-result p1

    iput p1, p0, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams;->mCountOfDisallowedSatelliteAccess:I

    .line 137
    invoke-static {p2}, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams$Builder;->-$$Nest$fgetmCountOfSatelliteAccessCheckFail(Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams$Builder;)I

    move-result p1

    iput p1, p0, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams;->mCountOfSatelliteAccessCheckFail:I

    return-void
.end method

.method synthetic constructor blacklist <init>(Lcom/android/internal/telephony/metrics/SatelliteStats;Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams$Builder;Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams-IA;)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams;-><init>(Lcom/android/internal/telephony/metrics/SatelliteStats;Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams$Builder;)V

    return-void
.end method


# virtual methods
.method public blacklist getCountOfAllowedSatelliteAccess()I
    .registers 1

    .line 242
    iget p0, p0, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams;->mCountOfAllowedSatelliteAccess:I

    return p0
.end method

.method public blacklist getCountOfDatagramTypeKeepAliveFail()I
    .registers 1

    .line 238
    iget p0, p0, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams;->mCountOfDatagramTypeKeepAliveFail:I

    return p0
.end method

.method public blacklist getCountOfDatagramTypeKeepAliveSuccess()I
    .registers 1

    .line 234
    iget p0, p0, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams;->mCountOfDatagramTypeKeepAliveSuccess:I

    return p0
.end method

.method public blacklist getCountOfDatagramTypeLocationSharingFail()I
    .registers 1

    .line 178
    iget p0, p0, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams;->mCountOfDatagramTypeLocationSharingFail:I

    return p0
.end method

.method public blacklist getCountOfDatagramTypeLocationSharingSuccess()I
    .registers 1

    .line 174
    iget p0, p0, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams;->mCountOfDatagramTypeLocationSharingSuccess:I

    return p0
.end method

.method public blacklist getCountOfDatagramTypeSosSmsFail()I
    .registers 1

    .line 170
    iget p0, p0, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams;->mCountOfDatagramTypeSosSmsFail:I

    return p0
.end method

.method public blacklist getCountOfDatagramTypeSosSmsSuccess()I
    .registers 1

    .line 166
    iget p0, p0, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams;->mCountOfDatagramTypeSosSmsSuccess:I

    return p0
.end method

.method public blacklist getCountOfDemoModeIncomingDatagramFail()I
    .registers 1

    .line 230
    iget p0, p0, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams;->mCountOfDemoModeIncomingDatagramFail:I

    return p0
.end method

.method public blacklist getCountOfDemoModeIncomingDatagramSuccess()I
    .registers 1

    .line 226
    iget p0, p0, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams;->mCountOfDemoModeIncomingDatagramSuccess:I

    return p0
.end method

.method public blacklist getCountOfDemoModeOutgoingDatagramFail()I
    .registers 1

    .line 222
    iget p0, p0, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams;->mCountOfDemoModeOutgoingDatagramFail:I

    return p0
.end method

.method public blacklist getCountOfDemoModeOutgoingDatagramSuccess()I
    .registers 1

    .line 218
    iget p0, p0, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams;->mCountOfDemoModeOutgoingDatagramSuccess:I

    return p0
.end method

.method public blacklist getCountOfDemoModeSatelliteServiceEnablementsFail()I
    .registers 1

    .line 214
    iget p0, p0, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams;->mCountOfDemoModeSatelliteServiceEnablementsFail:I

    return p0
.end method

.method public blacklist getCountOfDemoModeSatelliteServiceEnablementsSuccess()I
    .registers 1

    .line 210
    iget p0, p0, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams;->mCountOfDemoModeSatelliteServiceEnablementsSuccess:I

    return p0
.end method

.method public blacklist getCountOfDeprovisionFail()I
    .registers 1

    .line 194
    iget p0, p0, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams;->mCountOfDeprovisionFail:I

    return p0
.end method

.method public blacklist getCountOfDeprovisionSuccess()I
    .registers 1

    .line 190
    iget p0, p0, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams;->mCountOfDeprovisionSuccess:I

    return p0
.end method

.method public blacklist getCountOfDisallowedSatelliteAccess()I
    .registers 1

    .line 246
    iget p0, p0, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams;->mCountOfDisallowedSatelliteAccess:I

    return p0
.end method

.method public blacklist getCountOfIncomingDatagramFail()I
    .registers 1

    .line 162
    iget p0, p0, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams;->mCountOfIncomingDatagramFail:I

    return p0
.end method

.method public blacklist getCountOfIncomingDatagramSuccess()I
    .registers 1

    .line 158
    iget p0, p0, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams;->mCountOfIncomingDatagramSuccess:I

    return p0
.end method

.method public blacklist getCountOfOutgoingDatagramFail()I
    .registers 1

    .line 154
    iget p0, p0, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams;->mCountOfOutgoingDatagramFail:I

    return p0
.end method

.method public blacklist getCountOfOutgoingDatagramSuccess()I
    .registers 1

    .line 150
    iget p0, p0, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams;->mCountOfOutgoingDatagramSuccess:I

    return p0
.end method

.method public blacklist getCountOfProvisionFail()I
    .registers 1

    .line 186
    iget p0, p0, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams;->mCountOfProvisionFail:I

    return p0
.end method

.method public blacklist getCountOfProvisionSuccess()I
    .registers 1

    .line 182
    iget p0, p0, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams;->mCountOfProvisionSuccess:I

    return p0
.end method

.method public blacklist getCountOfSatelliteAccessCheckFail()I
    .registers 1

    .line 250
    iget p0, p0, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams;->mCountOfSatelliteAccessCheckFail:I

    return p0
.end method

.method public blacklist getCountOfSatelliteServiceEnablementsFail()I
    .registers 1

    .line 146
    iget p0, p0, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams;->mCountOfSatelliteServiceEnablementsFail:I

    return p0
.end method

.method public blacklist getCountOfSatelliteServiceEnablementsSuccess()I
    .registers 1

    .line 142
    iget p0, p0, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams;->mCountOfSatelliteServiceEnablementsSuccess:I

    return p0
.end method

.method public blacklist getTotalBatteryChargedTimeSec()I
    .registers 1

    .line 206
    iget p0, p0, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams;->mTotalBatteryChargedTimeSec:I

    return p0
.end method

.method public blacklist getTotalBatteryConsumptionPercent()I
    .registers 1

    .line 202
    iget p0, p0, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams;->mTotalBatteryConsumptionPercent:I

    return p0
.end method

.method public blacklist getTotalServiceUptimeSec()I
    .registers 1

    .line 198
    iget p0, p0, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams;->mTotalServiceUptimeSec:I

    return p0
.end method

.method public whitelist test-api toString()Ljava/lang/String;
    .registers 4

    .line 575
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "ControllerParams(, countOfSatelliteServiceEnablementsSuccess="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams;->mCountOfSatelliteServiceEnablementsSuccess:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", countOfSatelliteServiceEnablementsFail="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams;->mCountOfSatelliteServiceEnablementsFail:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", countOfOutgoingDatagramSuccess="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams;->mCountOfOutgoingDatagramSuccess:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", countOfOutgoingDatagramFail="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams;->mCountOfOutgoingDatagramFail:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", countOfIncomingDatagramSuccess="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams;->mCountOfIncomingDatagramSuccess:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", countOfIncomingDatagramFail="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams;->mCountOfIncomingDatagramFail:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", countOfDatagramTypeSosSms="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams;->mCountOfDatagramTypeSosSmsSuccess:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams;->mCountOfDatagramTypeSosSmsFail:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", countOfDatagramTypeLocationSharing="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams;->mCountOfDatagramTypeLocationSharingSuccess:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams;->mCountOfDatagramTypeLocationSharingFail:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", serviceUptimeSec="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams;->mTotalServiceUptimeSec:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", batteryConsumptionPercent="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams;->mTotalBatteryConsumptionPercent:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", batteryChargedTimeSec="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams;->mTotalBatteryChargedTimeSec:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", countOfDemoModeSatelliteServiceEnablementsSuccess="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams;->mCountOfDemoModeSatelliteServiceEnablementsSuccess:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", countOfDemoModeSatelliteServiceEnablementsFail="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams;->mCountOfDemoModeSatelliteServiceEnablementsFail:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", countOfDemoModeOutgoingDatagramSuccess="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams;->mCountOfDemoModeOutgoingDatagramSuccess:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", countOfDemoModeOutgoingDatagramFail="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams;->mCountOfDemoModeOutgoingDatagramFail:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", countOfDemoModeIncomingDatagramSuccess="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams;->mCountOfDemoModeIncomingDatagramSuccess:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", countOfDemoModeIncomingDatagramFail="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams;->mCountOfDemoModeIncomingDatagramFail:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", countOfDatagramTypeKeepAliveSuccess="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams;->mCountOfDatagramTypeKeepAliveSuccess:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", countOfDatagramTypeKeepAliveFail="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams;->mCountOfDatagramTypeKeepAliveFail:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", countOfAllowedSatelliteAccess="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams;->mCountOfAllowedSatelliteAccess:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", countOfDisallowedSatelliteAccess="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams;->mCountOfDisallowedSatelliteAccess:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", countOfSatelliteAccessCheckFail="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p0, p0, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams;->mCountOfSatelliteAccessCheckFail:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, ")"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
