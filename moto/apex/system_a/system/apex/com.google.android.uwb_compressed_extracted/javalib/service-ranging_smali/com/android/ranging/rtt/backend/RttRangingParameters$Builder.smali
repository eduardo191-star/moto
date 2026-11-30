.class public Lcom/android/ranging/rtt/backend/RttRangingParameters$Builder;
.super Ljava/lang/Object;
.source "RttRangingParameters.java"


# instance fields
.field protected mBssid:Ljava/lang/String;

.field protected mChannelWidth:I

.field protected mDeviceRole:I

.field private mEnablePeriodicRangingHwFeature:Z

.field protected mMatchFilter:[B

.field protected mMaxDistanceMm:I

.field protected mMinDistanceMm:I

.field private mRangeDataNtfDisabled:Z

.field private mRangingUpdateRate:I

.field protected mServiceId:B

.field protected mServiceName:Ljava/lang/String;


# direct methods
.method static bridge synthetic -$$Nest$fgetmEnablePeriodicRangingHwFeature(Lcom/android/ranging/rtt/backend/RttRangingParameters$Builder;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/ranging/rtt/backend/RttRangingParameters$Builder;->mEnablePeriodicRangingHwFeature:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmRangeDataNtfDisabled(Lcom/android/ranging/rtt/backend/RttRangingParameters$Builder;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/ranging/rtt/backend/RttRangingParameters$Builder;->mRangeDataNtfDisabled:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmRangingUpdateRate(Lcom/android/ranging/rtt/backend/RttRangingParameters$Builder;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/ranging/rtt/backend/RttRangingParameters$Builder;->mRangingUpdateRate:I

    return p0
.end method

.method public constructor <init>()V
    .registers 4

    .line 172
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 173
    iput v0, p0, Lcom/android/ranging/rtt/backend/RttRangingParameters$Builder;->mDeviceRole:I

    .line 174
    iput-byte v0, p0, Lcom/android/ranging/rtt/backend/RttRangingParameters$Builder;->mServiceId:B

    .line 175
    const-string v1, ""

    iput-object v1, p0, Lcom/android/ranging/rtt/backend/RttRangingParameters$Builder;->mServiceName:Ljava/lang/String;

    .line 176
    new-array v2, v0, [B

    iput-object v2, p0, Lcom/android/ranging/rtt/backend/RttRangingParameters$Builder;->mMatchFilter:[B

    const v2, 0x493e0

    .line 177
    iput v2, p0, Lcom/android/ranging/rtt/backend/RttRangingParameters$Builder;->mMaxDistanceMm:I

    .line 178
    iput v0, p0, Lcom/android/ranging/rtt/backend/RttRangingParameters$Builder;->mMinDistanceMm:I

    const/4 v2, 0x1

    .line 179
    iput v2, p0, Lcom/android/ranging/rtt/backend/RttRangingParameters$Builder;->mRangingUpdateRate:I

    .line 180
    iput-boolean v0, p0, Lcom/android/ranging/rtt/backend/RttRangingParameters$Builder;->mEnablePeriodicRangingHwFeature:Z

    .line 181
    iput-boolean v0, p0, Lcom/android/ranging/rtt/backend/RttRangingParameters$Builder;->mRangeDataNtfDisabled:Z

    .line 182
    iput-object v1, p0, Lcom/android/ranging/rtt/backend/RttRangingParameters$Builder;->mBssid:Ljava/lang/String;

    const/16 v0, 0xff

    .line 183
    iput v0, p0, Lcom/android/ranging/rtt/backend/RttRangingParameters$Builder;->mChannelWidth:I

    return-void
.end method


# virtual methods
.method public build()Lcom/android/ranging/rtt/backend/RttRangingParameters;
    .registers 2

    .line 243
    new-instance v0, Lcom/android/ranging/rtt/backend/RttRangingParameters;

    invoke-direct {v0, p0}, Lcom/android/ranging/rtt/backend/RttRangingParameters;-><init>(Lcom/android/ranging/rtt/backend/RttRangingParameters$Builder;)V

    return-object v0
.end method

.method public setBssid(Ljava/lang/String;)Lcom/android/ranging/rtt/backend/RttRangingParameters$Builder;
    .registers 2

    .line 232
    iput-object p1, p0, Lcom/android/ranging/rtt/backend/RttRangingParameters$Builder;->mBssid:Ljava/lang/String;

    const/4 p1, 0x2

    .line 233
    iput p1, p0, Lcom/android/ranging/rtt/backend/RttRangingParameters$Builder;->mDeviceRole:I

    return-object p0
.end method

.method public setChannelWidth(I)Lcom/android/ranging/rtt/backend/RttRangingParameters$Builder;
    .registers 2

    .line 238
    iput p1, p0, Lcom/android/ranging/rtt/backend/RttRangingParameters$Builder;->mChannelWidth:I

    return-object p0
.end method

.method public setDeviceRole(I)Lcom/android/ranging/rtt/backend/RttRangingParameters$Builder;
    .registers 2

    .line 186
    iput p1, p0, Lcom/android/ranging/rtt/backend/RttRangingParameters$Builder;->mDeviceRole:I

    return-object p0
.end method

.method public setMatchFilter([B)Lcom/android/ranging/rtt/backend/RttRangingParameters$Builder;
    .registers 2

    .line 212
    iput-object p1, p0, Lcom/android/ranging/rtt/backend/RttRangingParameters$Builder;->mMatchFilter:[B

    return-object p0
.end method

.method public setMaxDistanceMm(I)Lcom/android/ranging/rtt/backend/RttRangingParameters$Builder;
    .registers 2

    .line 202
    iput p1, p0, Lcom/android/ranging/rtt/backend/RttRangingParameters$Builder;->mMaxDistanceMm:I

    return-object p0
.end method

.method public setMinDistanceMm(I)Lcom/android/ranging/rtt/backend/RttRangingParameters$Builder;
    .registers 2

    .line 207
    iput p1, p0, Lcom/android/ranging/rtt/backend/RttRangingParameters$Builder;->mMinDistanceMm:I

    return-object p0
.end method

.method public setPeriodicRangingHwFeatureEnabled(Z)Lcom/android/ranging/rtt/backend/RttRangingParameters$Builder;
    .registers 2

    .line 222
    iput-boolean p1, p0, Lcom/android/ranging/rtt/backend/RttRangingParameters$Builder;->mEnablePeriodicRangingHwFeature:Z

    return-object p0
.end method

.method public setRangeDataNtfDisabled(Z)Lcom/android/ranging/rtt/backend/RttRangingParameters$Builder;
    .registers 2

    .line 227
    iput-boolean p1, p0, Lcom/android/ranging/rtt/backend/RttRangingParameters$Builder;->mRangeDataNtfDisabled:Z

    return-object p0
.end method

.method public setServiceName(Ljava/lang/String;)Lcom/android/ranging/rtt/backend/RttRangingParameters$Builder;
    .registers 2

    .line 197
    iput-object p1, p0, Lcom/android/ranging/rtt/backend/RttRangingParameters$Builder;->mServiceName:Ljava/lang/String;

    return-object p0
.end method

.method public setUpdateRate(I)Lcom/android/ranging/rtt/backend/RttRangingParameters$Builder;
    .registers 2

    .line 217
    iput p1, p0, Lcom/android/ranging/rtt/backend/RttRangingParameters$Builder;->mRangingUpdateRate:I

    return-object p0
.end method
