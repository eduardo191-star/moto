.class public Lcom/android/ranging/rtt/backend/RttRangingParameters;
.super Ljava/lang/Object;
.source "RttRangingParameters.java"


# instance fields
.field protected final mBssid:Ljava/lang/String;

.field protected final mChannelWidth:I

.field private final mDeviceRole:I

.field private final mEnablePeriodicRangingHwFeature:Z

.field protected final mMatchFilter:[B

.field protected final mMaxDistanceMm:I

.field protected final mMinDistanceMm:I

.field private final mRangeDataNtfDisabled:Z

.field protected final mServiceId:B

.field protected final mServiceName:Ljava/lang/String;

.field private final mUpdateRate:I


# direct methods
.method public constructor <init>(Lcom/android/ranging/rtt/backend/RttRangingParameters$Builder;)V
    .registers 3

    .line 154
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 155
    iget v0, p1, Lcom/android/ranging/rtt/backend/RttRangingParameters$Builder;->mDeviceRole:I

    iput v0, p0, Lcom/android/ranging/rtt/backend/RttRangingParameters;->mDeviceRole:I

    .line 156
    iget-byte v0, p1, Lcom/android/ranging/rtt/backend/RttRangingParameters$Builder;->mServiceId:B

    iput-byte v0, p0, Lcom/android/ranging/rtt/backend/RttRangingParameters;->mServiceId:B

    .line 157
    iget-object v0, p1, Lcom/android/ranging/rtt/backend/RttRangingParameters$Builder;->mServiceName:Ljava/lang/String;

    iput-object v0, p0, Lcom/android/ranging/rtt/backend/RttRangingParameters;->mServiceName:Ljava/lang/String;

    .line 158
    iget-object v0, p1, Lcom/android/ranging/rtt/backend/RttRangingParameters$Builder;->mMatchFilter:[B

    iput-object v0, p0, Lcom/android/ranging/rtt/backend/RttRangingParameters;->mMatchFilter:[B

    .line 159
    iget v0, p1, Lcom/android/ranging/rtt/backend/RttRangingParameters$Builder;->mMaxDistanceMm:I

    iput v0, p0, Lcom/android/ranging/rtt/backend/RttRangingParameters;->mMaxDistanceMm:I

    .line 160
    iget v0, p1, Lcom/android/ranging/rtt/backend/RttRangingParameters$Builder;->mMinDistanceMm:I

    iput v0, p0, Lcom/android/ranging/rtt/backend/RttRangingParameters;->mMinDistanceMm:I

    .line 161
    invoke-static {p1}, Lcom/android/ranging/rtt/backend/RttRangingParameters$Builder;->-$$Nest$fgetmRangingUpdateRate(Lcom/android/ranging/rtt/backend/RttRangingParameters$Builder;)I

    move-result v0

    iput v0, p0, Lcom/android/ranging/rtt/backend/RttRangingParameters;->mUpdateRate:I

    .line 162
    invoke-static {p1}, Lcom/android/ranging/rtt/backend/RttRangingParameters$Builder;->-$$Nest$fgetmEnablePeriodicRangingHwFeature(Lcom/android/ranging/rtt/backend/RttRangingParameters$Builder;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/ranging/rtt/backend/RttRangingParameters;->mEnablePeriodicRangingHwFeature:Z

    .line 163
    invoke-static {p1}, Lcom/android/ranging/rtt/backend/RttRangingParameters$Builder;->-$$Nest$fgetmRangeDataNtfDisabled(Lcom/android/ranging/rtt/backend/RttRangingParameters$Builder;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/ranging/rtt/backend/RttRangingParameters;->mRangeDataNtfDisabled:Z

    .line 164
    iget-object v0, p1, Lcom/android/ranging/rtt/backend/RttRangingParameters$Builder;->mBssid:Ljava/lang/String;

    iput-object v0, p0, Lcom/android/ranging/rtt/backend/RttRangingParameters;->mBssid:Ljava/lang/String;

    .line 165
    iget p1, p1, Lcom/android/ranging/rtt/backend/RttRangingParameters$Builder;->mChannelWidth:I

    iput p1, p0, Lcom/android/ranging/rtt/backend/RttRangingParameters;->mChannelWidth:I

    return-void
.end method

.method public static getIntervalMs(Lcom/android/ranging/rtt/backend/RttRangingParameters;)I
    .registers 7

    .line 248
    invoke-virtual {p0}, Lcom/android/ranging/rtt/backend/RttRangingParameters;->getDeviceRole()I

    move-result v0

    const/16 v1, 0x200

    const/16 v2, 0x80

    const/4 v3, 0x3

    const/16 v4, 0x100

    const/4 v5, 0x2

    if-ne v0, v5, :cond_19

    .line 249
    invoke-virtual {p0}, Lcom/android/ranging/rtt/backend/RttRangingParameters;->getUpdateRate()I

    move-result p0

    if-eq p0, v5, :cond_18

    if-eq p0, v3, :cond_17

    return v4

    :cond_17
    return v2

    :cond_18
    return v1

    .line 262
    :cond_19
    invoke-virtual {p0}, Lcom/android/ranging/rtt/backend/RttRangingParameters;->getUpdateRate()I

    move-result v0

    if-eq v0, v5, :cond_31

    if-eq v0, v3, :cond_29

    .line 270
    invoke-virtual {p0}, Lcom/android/ranging/rtt/backend/RttRangingParameters;->isPeriodicRangingHwFeatureEnabled()Z

    move-result p0

    if-eqz p0, :cond_28

    return v4

    :cond_28
    return v1

    .line 264
    :cond_29
    invoke-virtual {p0}, Lcom/android/ranging/rtt/backend/RttRangingParameters;->isPeriodicRangingHwFeatureEnabled()Z

    move-result p0

    if-eqz p0, :cond_30

    return v2

    :cond_30
    return v4

    :cond_31
    const/16 p0, 0x2000

    return p0
.end method


# virtual methods
.method public getBssid()Ljava/lang/String;
    .registers 1

    .line 147
    iget-object p0, p0, Lcom/android/ranging/rtt/backend/RttRangingParameters;->mBssid:Ljava/lang/String;

    return-object p0
.end method

.method public getChannelWidth()I
    .registers 1

    .line 151
    iget p0, p0, Lcom/android/ranging/rtt/backend/RttRangingParameters;->mChannelWidth:I

    return p0
.end method

.method public getDeviceRole()I
    .registers 1

    .line 86
    iget p0, p0, Lcom/android/ranging/rtt/backend/RttRangingParameters;->mDeviceRole:I

    return p0
.end method

.method public getMatchFilter()[B
    .registers 1

    .line 113
    iget-object p0, p0, Lcom/android/ranging/rtt/backend/RttRangingParameters;->mMatchFilter:[B

    return-object p0
.end method

.method public getMaxDistanceMm()I
    .registers 1

    .line 122
    iget p0, p0, Lcom/android/ranging/rtt/backend/RttRangingParameters;->mMaxDistanceMm:I

    return p0
.end method

.method public getMinDistanceMm()I
    .registers 1

    .line 131
    iget p0, p0, Lcom/android/ranging/rtt/backend/RttRangingParameters;->mMinDistanceMm:I

    return p0
.end method

.method public getServiceName()Ljava/lang/String;
    .registers 1

    .line 104
    iget-object p0, p0, Lcom/android/ranging/rtt/backend/RttRangingParameters;->mServiceName:Ljava/lang/String;

    return-object p0
.end method

.method public getUpdateRate()I
    .registers 1

    .line 135
    iget p0, p0, Lcom/android/ranging/rtt/backend/RttRangingParameters;->mUpdateRate:I

    return p0
.end method

.method public isPeriodicRangingHwFeatureEnabled()Z
    .registers 1

    .line 139
    iget-boolean p0, p0, Lcom/android/ranging/rtt/backend/RttRangingParameters;->mEnablePeriodicRangingHwFeature:Z

    return p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 278
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "RttRangingParameters{ deviceRole: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/android/ranging/rtt/backend/RttRangingParameters;->mDeviceRole:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", serviceId: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-byte v1, p0, Lcom/android/ranging/rtt/backend/RttRangingParameters;->mServiceId:B

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", serviceName: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/ranging/rtt/backend/RttRangingParameters;->mServiceName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", matchFilter: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/ranging/rtt/backend/RttRangingParameters;->mMatchFilter:[B

    .line 286
    invoke-static {v1}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", maxDistanceMm: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/ranging/rtt/backend/RttRangingParameters;->mMaxDistanceMm:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", minDistanceMm: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/ranging/rtt/backend/RttRangingParameters;->mMinDistanceMm:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", enablePeriodicRangingHwFeature: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/android/ranging/rtt/backend/RttRangingParameters;->mEnablePeriodicRangingHwFeature:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", rangeDataNtfDisabled: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean p0, p0, Lcom/android/ranging/rtt/backend/RttRangingParameters;->mRangeDataNtfDisabled:Z

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p0, " }"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
