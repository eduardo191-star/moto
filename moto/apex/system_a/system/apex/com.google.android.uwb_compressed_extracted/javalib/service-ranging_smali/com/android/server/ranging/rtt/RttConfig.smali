.class public Lcom/android/server/ranging/rtt/RttConfig;
.super Ljava/lang/Object;
.source "RttConfig.java"

# interfaces
.implements Lcom/android/server/ranging/session/ConfigurationManager$UnicastTechnologyConfig;


# instance fields
.field private final mDeviceRole:I

.field private final mPeerDevice:Landroid/ranging/RangingDevice;

.field private final mRangingParams:Landroid/ranging/wifi/rtt/RttRangingParams;

.field private final mSessionConfig:Landroid/ranging/SessionConfig;

.field private final mStationRangingParams:Landroid/ranging/wifi/rtt/RttStationRangingParams;

.field private final mTech:Lcom/android/server/ranging/RangingTechnology;


# direct methods
.method public constructor <init>(ILandroid/ranging/wifi/rtt/RttRangingParams;Landroid/ranging/SessionConfig;Landroid/ranging/RangingDevice;)V
    .registers 5

    .line 56
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 57
    iput p1, p0, Lcom/android/server/ranging/rtt/RttConfig;->mDeviceRole:I

    .line 58
    iput-object p2, p0, Lcom/android/server/ranging/rtt/RttConfig;->mRangingParams:Landroid/ranging/wifi/rtt/RttRangingParams;

    .line 59
    iput-object p3, p0, Lcom/android/server/ranging/rtt/RttConfig;->mSessionConfig:Landroid/ranging/SessionConfig;

    .line 60
    iput-object p4, p0, Lcom/android/server/ranging/rtt/RttConfig;->mPeerDevice:Landroid/ranging/RangingDevice;

    .line 61
    sget-object p1, Lcom/android/server/ranging/RangingTechnology;->RTT:Lcom/android/server/ranging/RangingTechnology;

    iput-object p1, p0, Lcom/android/server/ranging/rtt/RttConfig;->mTech:Lcom/android/server/ranging/RangingTechnology;

    const/4 p1, 0x0

    .line 62
    iput-object p1, p0, Lcom/android/server/ranging/rtt/RttConfig;->mStationRangingParams:Landroid/ranging/wifi/rtt/RttStationRangingParams;

    return-void
.end method

.method public constructor <init>(ILandroid/ranging/wifi/rtt/RttStationRangingParams;Landroid/ranging/SessionConfig;Landroid/ranging/RangingDevice;)V
    .registers 5

    .line 71
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 72
    iput p1, p0, Lcom/android/server/ranging/rtt/RttConfig;->mDeviceRole:I

    .line 73
    iput-object p2, p0, Lcom/android/server/ranging/rtt/RttConfig;->mStationRangingParams:Landroid/ranging/wifi/rtt/RttStationRangingParams;

    .line 74
    iput-object p3, p0, Lcom/android/server/ranging/rtt/RttConfig;->mSessionConfig:Landroid/ranging/SessionConfig;

    .line 75
    iput-object p4, p0, Lcom/android/server/ranging/rtt/RttConfig;->mPeerDevice:Landroid/ranging/RangingDevice;

    .line 76
    sget-object p1, Lcom/android/server/ranging/RangingTechnology;->RTT_STATION:Lcom/android/server/ranging/RangingTechnology;

    iput-object p1, p0, Lcom/android/server/ranging/rtt/RttConfig;->mTech:Lcom/android/server/ranging/RangingTechnology;

    const/4 p1, 0x0

    .line 77
    iput-object p1, p0, Lcom/android/server/ranging/rtt/RttConfig;->mRangingParams:Landroid/ranging/wifi/rtt/RttRangingParams;

    return-void
.end method


# virtual methods
.method public asBackendParameters()Lcom/android/ranging/rtt/backend/RttRangingParameters;
    .registers 4

    .line 133
    new-instance v0, Lcom/android/ranging/rtt/backend/RttRangingParameters$Builder;

    invoke-direct {v0}, Lcom/android/ranging/rtt/backend/RttRangingParameters$Builder;-><init>()V

    .line 134
    iget v1, p0, Lcom/android/server/ranging/rtt/RttConfig;->mDeviceRole:I

    invoke-virtual {v0, v1}, Lcom/android/ranging/rtt/backend/RttRangingParameters$Builder;->setDeviceRole(I)Lcom/android/ranging/rtt/backend/RttRangingParameters$Builder;

    .line 135
    iget-object v1, p0, Lcom/android/server/ranging/rtt/RttConfig;->mTech:Lcom/android/server/ranging/RangingTechnology;

    sget-object v2, Lcom/android/server/ranging/RangingTechnology;->RTT_STATION:Lcom/android/server/ranging/RangingTechnology;

    if-ne v1, v2, :cond_2c

    .line 136
    iget-object v1, p0, Lcom/android/server/ranging/rtt/RttConfig;->mStationRangingParams:Landroid/ranging/wifi/rtt/RttStationRangingParams;

    invoke-virtual {v1}, Landroid/ranging/wifi/rtt/RttStationRangingParams;->getBssid()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/ranging/rtt/backend/RttRangingParameters$Builder;->setBssid(Ljava/lang/String;)Lcom/android/ranging/rtt/backend/RttRangingParameters$Builder;

    .line 137
    iget-object v1, p0, Lcom/android/server/ranging/rtt/RttConfig;->mStationRangingParams:Landroid/ranging/wifi/rtt/RttStationRangingParams;

    invoke-virtual {v1}, Landroid/ranging/wifi/rtt/RttStationRangingParams;->getChannelWidth()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/ranging/rtt/backend/RttRangingParameters$Builder;->setChannelWidth(I)Lcom/android/ranging/rtt/backend/RttRangingParameters$Builder;

    .line 138
    iget-object v1, p0, Lcom/android/server/ranging/rtt/RttConfig;->mStationRangingParams:Landroid/ranging/wifi/rtt/RttStationRangingParams;

    invoke-virtual {v1}, Landroid/ranging/wifi/rtt/RttStationRangingParams;->getRangingUpdateRate()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/ranging/rtt/backend/RttRangingParameters$Builder;->setUpdateRate(I)Lcom/android/ranging/rtt/backend/RttRangingParameters$Builder;

    goto :goto_50

    .line 140
    :cond_2c
    iget-object v1, p0, Lcom/android/server/ranging/rtt/RttConfig;->mRangingParams:Landroid/ranging/wifi/rtt/RttRangingParams;

    invoke-virtual {v1}, Landroid/ranging/wifi/rtt/RttRangingParams;->getServiceName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/ranging/rtt/backend/RttRangingParameters$Builder;->setServiceName(Ljava/lang/String;)Lcom/android/ranging/rtt/backend/RttRangingParameters$Builder;

    .line 141
    iget-object v1, p0, Lcom/android/server/ranging/rtt/RttConfig;->mRangingParams:Landroid/ranging/wifi/rtt/RttRangingParams;

    invoke-virtual {v1}, Landroid/ranging/wifi/rtt/RttRangingParams;->getMatchFilter()[B

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/ranging/rtt/backend/RttRangingParameters$Builder;->setMatchFilter([B)Lcom/android/ranging/rtt/backend/RttRangingParameters$Builder;

    .line 142
    iget-object v1, p0, Lcom/android/server/ranging/rtt/RttConfig;->mRangingParams:Landroid/ranging/wifi/rtt/RttRangingParams;

    invoke-virtual {v1}, Landroid/ranging/wifi/rtt/RttRangingParams;->getRangingUpdateRate()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/ranging/rtt/backend/RttRangingParameters$Builder;->setUpdateRate(I)Lcom/android/ranging/rtt/backend/RttRangingParameters$Builder;

    .line 143
    iget-object v1, p0, Lcom/android/server/ranging/rtt/RttConfig;->mRangingParams:Landroid/ranging/wifi/rtt/RttRangingParams;

    .line 144
    invoke-virtual {v1}, Landroid/ranging/wifi/rtt/RttRangingParams;->isPeriodicRangingHwFeatureEnabled()Z

    move-result v1

    .line 143
    invoke-virtual {v0, v1}, Lcom/android/ranging/rtt/backend/RttRangingParameters$Builder;->setPeriodicRangingHwFeatureEnabled(Z)Lcom/android/ranging/rtt/backend/RttRangingParameters$Builder;

    .line 146
    :goto_50
    iget-object p0, p0, Lcom/android/server/ranging/rtt/RttConfig;->mSessionConfig:Landroid/ranging/SessionConfig;

    invoke-virtual {p0}, Landroid/ranging/SessionConfig;->getDataNotificationConfig()Landroid/ranging/DataNotificationConfig;

    move-result-object p0

    .line 147
    invoke-virtual {p0}, Landroid/ranging/DataNotificationConfig;->getNotificationConfigType()I

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_86

    if-eq v1, v2, :cond_7a

    const/4 v2, 0x2

    if-eq v1, v2, :cond_66

    const/4 p0, 0x3

    if-eq v1, p0, :cond_7a

    goto :goto_89

    .line 157
    :cond_66
    invoke-virtual {p0}, Landroid/ranging/DataNotificationConfig;->getProximityNearCm()I

    move-result v1

    mul-int/lit8 v1, v1, 0x64

    .line 156
    invoke-virtual {v0, v1}, Lcom/android/ranging/rtt/backend/RttRangingParameters$Builder;->setMinDistanceMm(I)Lcom/android/ranging/rtt/backend/RttRangingParameters$Builder;

    move-result-object v1

    .line 158
    invoke-virtual {p0}, Landroid/ranging/DataNotificationConfig;->getProximityFarCm()I

    move-result p0

    mul-int/lit8 p0, p0, 0x64

    invoke-virtual {v1, p0}, Lcom/android/ranging/rtt/backend/RttRangingParameters$Builder;->setMaxDistanceMm(I)Lcom/android/ranging/rtt/backend/RttRangingParameters$Builder;

    goto :goto_89

    :cond_7a
    const/4 p0, 0x0

    .line 151
    invoke-virtual {v0, p0}, Lcom/android/ranging/rtt/backend/RttRangingParameters$Builder;->setMinDistanceMm(I)Lcom/android/ranging/rtt/backend/RttRangingParameters$Builder;

    move-result-object p0

    const v1, 0x7a120

    .line 152
    invoke-virtual {p0, v1}, Lcom/android/ranging/rtt/backend/RttRangingParameters$Builder;->setMaxDistanceMm(I)Lcom/android/ranging/rtt/backend/RttRangingParameters$Builder;

    goto :goto_89

    .line 154
    :cond_86
    invoke-virtual {v0, v2}, Lcom/android/ranging/rtt/backend/RttRangingParameters$Builder;->setRangeDataNtfDisabled(Z)Lcom/android/ranging/rtt/backend/RttRangingParameters$Builder;

    .line 160
    :goto_89
    invoke-virtual {v0}, Lcom/android/ranging/rtt/backend/RttRangingParameters$Builder;->build()Lcom/android/ranging/rtt/backend/RttRangingParameters;

    move-result-object p0

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    .line 182
    :cond_4
    instance-of v1, p1, Lcom/android/server/ranging/rtt/RttConfig;

    const/4 v2, 0x0

    if-eqz v1, :cond_3a

    check-cast p1, Lcom/android/server/ranging/rtt/RttConfig;

    .line 183
    iget v1, p0, Lcom/android/server/ranging/rtt/RttConfig;->mDeviceRole:I

    iget v3, p1, Lcom/android/server/ranging/rtt/RttConfig;->mDeviceRole:I

    if-ne v1, v3, :cond_3a

    iget-object v1, p0, Lcom/android/server/ranging/rtt/RttConfig;->mSessionConfig:Landroid/ranging/SessionConfig;

    iget-object v3, p1, Lcom/android/server/ranging/rtt/RttConfig;->mSessionConfig:Landroid/ranging/SessionConfig;

    invoke-static {v1, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3a

    iget-object v1, p0, Lcom/android/server/ranging/rtt/RttConfig;->mRangingParams:Landroid/ranging/wifi/rtt/RttRangingParams;

    iget-object v3, p1, Lcom/android/server/ranging/rtt/RttConfig;->mRangingParams:Landroid/ranging/wifi/rtt/RttRangingParams;

    .line 184
    invoke-static {v1, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3a

    iget-object v1, p0, Lcom/android/server/ranging/rtt/RttConfig;->mPeerDevice:Landroid/ranging/RangingDevice;

    iget-object v3, p1, Lcom/android/server/ranging/rtt/RttConfig;->mPeerDevice:Landroid/ranging/RangingDevice;

    .line 185
    invoke-static {v1, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3a

    iget-object p0, p0, Lcom/android/server/ranging/rtt/RttConfig;->mStationRangingParams:Landroid/ranging/wifi/rtt/RttStationRangingParams;

    iget-object p1, p1, Lcom/android/server/ranging/rtt/RttConfig;->mStationRangingParams:Landroid/ranging/wifi/rtt/RttStationRangingParams;

    .line 186
    invoke-static {p0, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3a

    return v0

    :cond_3a
    return v2
.end method

.method public getDeviceRole()I
    .registers 1

    .line 124
    iget p0, p0, Lcom/android/server/ranging/rtt/RttConfig;->mDeviceRole:I

    return p0
.end method

.method public getPeerDevice()Landroid/ranging/RangingDevice;
    .registers 1

    .line 129
    iget-object p0, p0, Lcom/android/server/ranging/rtt/RttConfig;->mPeerDevice:Landroid/ranging/RangingDevice;

    return-object p0
.end method

.method public getRangingInterval()Ljava/time/Duration;
    .registers 5

    .line 102
    invoke-virtual {p0}, Lcom/android/server/ranging/rtt/RttConfig;->getRangingParams()Landroid/ranging/wifi/rtt/RttRangingParams;

    move-result-object v0

    invoke-virtual {v0}, Landroid/ranging/wifi/rtt/RttRangingParams;->getRangingUpdateRate()I

    move-result v0

    const/4 v1, 0x1

    const-wide/16 v2, 0x100

    if-eq v0, v1, :cond_38

    const/4 v1, 0x2

    if-eq v0, v1, :cond_31

    const/4 v1, 0x3

    if-ne v0, v1, :cond_29

    .line 112
    invoke-virtual {p0}, Lcom/android/server/ranging/rtt/RttConfig;->getRangingParams()Landroid/ranging/wifi/rtt/RttRangingParams;

    move-result-object p0

    invoke-virtual {p0}, Landroid/ranging/wifi/rtt/RttRangingParams;->isPeriodicRangingHwFeatureEnabled()Z

    move-result p0

    if-eqz p0, :cond_24

    const-wide/16 v0, 0x80

    .line 113
    invoke-static {v0, v1}, Ljava/time/Duration;->ofMillis(J)Ljava/time/Duration;

    move-result-object p0

    return-object p0

    .line 115
    :cond_24
    invoke-static {v2, v3}, Ljava/time/Duration;->ofMillis(J)Ljava/time/Duration;

    move-result-object p0

    return-object p0

    .line 118
    :cond_29
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "Unknown update rate"

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_31
    const-wide/16 v0, 0x2000

    .line 110
    invoke-static {v0, v1}, Ljava/time/Duration;->ofMillis(J)Ljava/time/Duration;

    move-result-object p0

    return-object p0

    .line 104
    :cond_38
    invoke-virtual {p0}, Lcom/android/server/ranging/rtt/RttConfig;->getRangingParams()Landroid/ranging/wifi/rtt/RttRangingParams;

    move-result-object p0

    invoke-virtual {p0}, Landroid/ranging/wifi/rtt/RttRangingParams;->isPeriodicRangingHwFeatureEnabled()Z

    move-result p0

    if-eqz p0, :cond_47

    .line 105
    invoke-static {v2, v3}, Ljava/time/Duration;->ofMillis(J)Ljava/time/Duration;

    move-result-object p0

    return-object p0

    :cond_47
    const-wide/16 v0, 0x200

    .line 107
    invoke-static {v0, v1}, Ljava/time/Duration;->ofMillis(J)Ljava/time/Duration;

    move-result-object p0

    return-object p0
.end method

.method public getRangingParams()Landroid/ranging/wifi/rtt/RttRangingParams;
    .registers 1

    .line 92
    iget-object p0, p0, Lcom/android/server/ranging/rtt/RttConfig;->mRangingParams:Landroid/ranging/wifi/rtt/RttRangingParams;

    return-object p0
.end method

.method public getSessionConfig()Landroid/ranging/SessionConfig;
    .registers 1

    .line 88
    iget-object p0, p0, Lcom/android/server/ranging/rtt/RttConfig;->mSessionConfig:Landroid/ranging/SessionConfig;

    return-object p0
.end method

.method public getTechnology()Lcom/android/server/ranging/RangingTechnology;
    .registers 1

    .line 84
    iget-object p0, p0, Lcom/android/server/ranging/rtt/RttConfig;->mTech:Lcom/android/server/ranging/RangingTechnology;

    return-object p0
.end method

.method public hashCode()I
    .registers 5

    .line 192
    iget-object v0, p0, Lcom/android/server/ranging/rtt/RttConfig;->mSessionConfig:Landroid/ranging/SessionConfig;

    iget-object v1, p0, Lcom/android/server/ranging/rtt/RttConfig;->mRangingParams:Landroid/ranging/wifi/rtt/RttRangingParams;

    iget-object v2, p0, Lcom/android/server/ranging/rtt/RttConfig;->mPeerDevice:Landroid/ranging/RangingDevice;

    iget v3, p0, Lcom/android/server/ranging/rtt/RttConfig;->mDeviceRole:I

    .line 193
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    iget-object p0, p0, Lcom/android/server/ranging/rtt/RttConfig;->mStationRangingParams:Landroid/ranging/wifi/rtt/RttStationRangingParams;

    filled-new-array {v0, v1, v2, v3, p0}, [Ljava/lang/Object;

    move-result-object p0

    .line 192
    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 165
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "RttConfig{ mSessionConfig="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/ranging/rtt/RttConfig;->mSessionConfig:Landroid/ranging/SessionConfig;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mRangingParams="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/ranging/rtt/RttConfig;->mRangingParams:Landroid/ranging/wifi/rtt/RttRangingParams;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mStationRangingParams="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/ranging/rtt/RttConfig;->mStationRangingParams:Landroid/ranging/wifi/rtt/RttStationRangingParams;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mPeerDevice="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/ranging/rtt/RttConfig;->mPeerDevice:Landroid/ranging/RangingDevice;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mDeviceRole="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p0, p0, Lcom/android/server/ranging/rtt/RttConfig;->mDeviceRole:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, " }"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
