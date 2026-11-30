.class public final Landroid/net/wifi/rtt/ProximityDetectionConfig;
.super Ljava/lang/Object;
.source "ProximityDetectionConfig.java"

# interfaces
.implements Landroid/os/Parcelable;


# annotations
.annotation runtime Landroid/annotation/SystemApi;
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/wifi/rtt/ProximityDetectionConfig$Builder;,
        Landroid/net/wifi/rtt/ProximityDetectionConfig$RangingMeasurementRole;,
        Landroid/net/wifi/rtt/ProximityDetectionConfig$RangingServiceRole;
    }
.end annotation


# static fields
.field public static final blacklist CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Landroid/net/wifi/rtt/ProximityDetectionConfig;",
            ">;"
        }
    .end annotation
.end field

.field private static final blacklist DEFAULT_CONTINUOUS_RANGING_INTERVAL_MS:I = 0x3e8

.field public static final blacklist RANGING_MEASUREMENT_ROLE_ISTA:I = 0x1

.field public static final blacklist RANGING_MEASUREMENT_ROLE_RSTA:I = 0x2

.field public static final blacklist RANGING_SERVICE_ROLE_ADVERTISER:I = 0x2

.field public static final blacklist RANGING_SERVICE_ROLE_SEEKER:I = 0x1


# instance fields
.field private final blacklist mContinuousRangingIntervalMs:I

.field private final blacklist mDiscoveryChannelFrequencyMhz:I

.field private final blacklist mEgressDistanceMm:I

.field private final blacklist mEgressDistanceMmSet:Z

.field private final blacklist mIngressDistanceMm:I

.field private final blacklist mIngressDistanceMmSet:Z

.field private final blacklist mIsAdvertiserRequireRangeReport:Z

.field private final blacklist mPreferredRangingChannelFrequencyMhz:I

.field private final blacklist mPreferredRangingMeasurementRole:I

.field private final blacklist mRangingServiceRole:I


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 247
    new-instance v0, Landroid/net/wifi/rtt/ProximityDetectionConfig$1;

    invoke-direct {v0}, Landroid/net/wifi/rtt/ProximityDetectionConfig$1;-><init>()V

    sput-object v0, Landroid/net/wifi/rtt/ProximityDetectionConfig;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method private constructor blacklist <init>(IIIZIIZIZI)V
    .registers 11
    .param p1, "rangingServiceRole"    # I
    .param p2, "discoveryChannelFrequencyMhz"    # I
    .param p3, "preferredRangingChannelFrequencyMhz"    # I
    .param p4, "isAdvertiserRequireRangeReport"    # Z
    .param p5, "preferredRangingMeasurementRole"    # I
    .param p6, "continuousRangingIntervalMs"    # I
    .param p7, "egressDistanceMmSet"    # Z
    .param p8, "egressDistanceMm"    # I
    .param p9, "ingressDistanceMmSet"    # Z
    .param p10, "ingressDistanceMm"    # I

    .line 137
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 138
    iput p1, p0, Landroid/net/wifi/rtt/ProximityDetectionConfig;->mRangingServiceRole:I

    .line 139
    iput p2, p0, Landroid/net/wifi/rtt/ProximityDetectionConfig;->mDiscoveryChannelFrequencyMhz:I

    .line 140
    iput p3, p0, Landroid/net/wifi/rtt/ProximityDetectionConfig;->mPreferredRangingChannelFrequencyMhz:I

    .line 141
    iput-boolean p4, p0, Landroid/net/wifi/rtt/ProximityDetectionConfig;->mIsAdvertiserRequireRangeReport:Z

    .line 142
    iput p5, p0, Landroid/net/wifi/rtt/ProximityDetectionConfig;->mPreferredRangingMeasurementRole:I

    .line 143
    iput p6, p0, Landroid/net/wifi/rtt/ProximityDetectionConfig;->mContinuousRangingIntervalMs:I

    .line 144
    iput-boolean p7, p0, Landroid/net/wifi/rtt/ProximityDetectionConfig;->mEgressDistanceMmSet:Z

    .line 145
    iput p8, p0, Landroid/net/wifi/rtt/ProximityDetectionConfig;->mEgressDistanceMm:I

    .line 146
    iput-boolean p9, p0, Landroid/net/wifi/rtt/ProximityDetectionConfig;->mIngressDistanceMmSet:Z

    .line 147
    iput p10, p0, Landroid/net/wifi/rtt/ProximityDetectionConfig;->mIngressDistanceMm:I

    .line 148
    return-void
.end method

.method synthetic constructor blacklist <init>(IIIZIIZIZILandroid/net/wifi/rtt/ProximityDetectionConfig-IA;)V
    .registers 12

    invoke-direct/range {p0 .. p10}, Landroid/net/wifi/rtt/ProximityDetectionConfig;-><init>(IIIZIIZIZI)V

    return-void
.end method

.method private constructor blacklist <init>(Landroid/os/Parcel;)V
    .registers 3
    .param p1, "in"    # Landroid/os/Parcel;

    .line 260
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 261
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/net/wifi/rtt/ProximityDetectionConfig;->mRangingServiceRole:I

    .line 262
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/net/wifi/rtt/ProximityDetectionConfig;->mDiscoveryChannelFrequencyMhz:I

    .line 263
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/net/wifi/rtt/ProximityDetectionConfig;->mPreferredRangingChannelFrequencyMhz:I

    .line 264
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v0

    iput-boolean v0, p0, Landroid/net/wifi/rtt/ProximityDetectionConfig;->mIsAdvertiserRequireRangeReport:Z

    .line 265
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/net/wifi/rtt/ProximityDetectionConfig;->mPreferredRangingMeasurementRole:I

    .line 266
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/net/wifi/rtt/ProximityDetectionConfig;->mContinuousRangingIntervalMs:I

    .line 267
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v0

    iput-boolean v0, p0, Landroid/net/wifi/rtt/ProximityDetectionConfig;->mEgressDistanceMmSet:Z

    .line 268
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/net/wifi/rtt/ProximityDetectionConfig;->mEgressDistanceMm:I

    .line 269
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v0

    iput-boolean v0, p0, Landroid/net/wifi/rtt/ProximityDetectionConfig;->mIngressDistanceMmSet:Z

    .line 270
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/net/wifi/rtt/ProximityDetectionConfig;->mIngressDistanceMm:I

    .line 271
    return-void
.end method

.method synthetic constructor blacklist <init>(Landroid/os/Parcel;Landroid/net/wifi/rtt/ProximityDetectionConfig-IA;)V
    .registers 3

    invoke-direct {p0, p1}, Landroid/net/wifi/rtt/ProximityDetectionConfig;-><init>(Landroid/os/Parcel;)V

    return-void
.end method


# virtual methods
.method public whitelist describeContents()I
    .registers 2

    .line 230
    const/4 v0, 0x0

    return v0
.end method

.method public whitelist test-api equals(Ljava/lang/Object;)Z
    .registers 7
    .param p1, "o"    # Ljava/lang/Object;

    .line 275
    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    .line 276
    return v0

    .line 278
    :cond_4
    instance-of v1, p1, Landroid/net/wifi/rtt/ProximityDetectionConfig;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    .line 279
    return v2

    .line 281
    :cond_a
    move-object v1, p1

    check-cast v1, Landroid/net/wifi/rtt/ProximityDetectionConfig;

    .line 282
    .local v1, "that":Landroid/net/wifi/rtt/ProximityDetectionConfig;
    iget v3, p0, Landroid/net/wifi/rtt/ProximityDetectionConfig;->mRangingServiceRole:I

    iget v4, v1, Landroid/net/wifi/rtt/ProximityDetectionConfig;->mRangingServiceRole:I

    if-ne v3, v4, :cond_4a

    iget v3, p0, Landroid/net/wifi/rtt/ProximityDetectionConfig;->mDiscoveryChannelFrequencyMhz:I

    iget v4, v1, Landroid/net/wifi/rtt/ProximityDetectionConfig;->mDiscoveryChannelFrequencyMhz:I

    if-ne v3, v4, :cond_4a

    iget v3, p0, Landroid/net/wifi/rtt/ProximityDetectionConfig;->mPreferredRangingChannelFrequencyMhz:I

    iget v4, v1, Landroid/net/wifi/rtt/ProximityDetectionConfig;->mPreferredRangingChannelFrequencyMhz:I

    if-ne v3, v4, :cond_4a

    iget-boolean v3, p0, Landroid/net/wifi/rtt/ProximityDetectionConfig;->mIsAdvertiserRequireRangeReport:Z

    iget-boolean v4, v1, Landroid/net/wifi/rtt/ProximityDetectionConfig;->mIsAdvertiserRequireRangeReport:Z

    if-ne v3, v4, :cond_4a

    iget v3, p0, Landroid/net/wifi/rtt/ProximityDetectionConfig;->mPreferredRangingMeasurementRole:I

    iget v4, v1, Landroid/net/wifi/rtt/ProximityDetectionConfig;->mPreferredRangingMeasurementRole:I

    if-ne v3, v4, :cond_4a

    iget v3, p0, Landroid/net/wifi/rtt/ProximityDetectionConfig;->mContinuousRangingIntervalMs:I

    iget v4, v1, Landroid/net/wifi/rtt/ProximityDetectionConfig;->mContinuousRangingIntervalMs:I

    if-ne v3, v4, :cond_4a

    iget-boolean v3, p0, Landroid/net/wifi/rtt/ProximityDetectionConfig;->mEgressDistanceMmSet:Z

    iget-boolean v4, v1, Landroid/net/wifi/rtt/ProximityDetectionConfig;->mEgressDistanceMmSet:Z

    if-ne v3, v4, :cond_4a

    iget v3, p0, Landroid/net/wifi/rtt/ProximityDetectionConfig;->mEgressDistanceMm:I

    iget v4, v1, Landroid/net/wifi/rtt/ProximityDetectionConfig;->mEgressDistanceMm:I

    if-ne v3, v4, :cond_4a

    iget-boolean v3, p0, Landroid/net/wifi/rtt/ProximityDetectionConfig;->mIngressDistanceMmSet:Z

    iget-boolean v4, v1, Landroid/net/wifi/rtt/ProximityDetectionConfig;->mIngressDistanceMmSet:Z

    if-ne v3, v4, :cond_4a

    iget v3, p0, Landroid/net/wifi/rtt/ProximityDetectionConfig;->mIngressDistanceMm:I

    iget v4, v1, Landroid/net/wifi/rtt/ProximityDetectionConfig;->mIngressDistanceMm:I

    if-ne v3, v4, :cond_4a

    goto :goto_4b

    :cond_4a
    move v0, v2

    :goto_4b
    return v0
.end method

.method public blacklist getContinuousRangingIntervalMillis()I
    .registers 2

    .line 197
    iget v0, p0, Landroid/net/wifi/rtt/ProximityDetectionConfig;->mContinuousRangingIntervalMs:I

    return v0
.end method

.method public blacklist getDiscoveryChannelFrequencyMhz()I
    .registers 2

    .line 164
    iget v0, p0, Landroid/net/wifi/rtt/ProximityDetectionConfig;->mDiscoveryChannelFrequencyMhz:I

    return v0
.end method

.method public blacklist getEgressDistanceMm()I
    .registers 3

    .line 222
    iget-boolean v0, p0, Landroid/net/wifi/rtt/ProximityDetectionConfig;->mEgressDistanceMmSet:Z

    if-eqz v0, :cond_7

    .line 225
    iget v0, p0, Landroid/net/wifi/rtt/ProximityDetectionConfig;->mEgressDistanceMm:I

    return v0

    .line 223
    :cond_7
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Egress distance was not set."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public blacklist getIngressDistanceMm()I
    .registers 3

    .line 208
    iget-boolean v0, p0, Landroid/net/wifi/rtt/ProximityDetectionConfig;->mIngressDistanceMmSet:Z

    if-eqz v0, :cond_7

    .line 211
    iget v0, p0, Landroid/net/wifi/rtt/ProximityDetectionConfig;->mIngressDistanceMm:I

    return v0

    .line 209
    :cond_7
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Ingress distance was not set."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public blacklist getPreferredRangingChannelFrequencyMhz()I
    .registers 2

    .line 172
    iget v0, p0, Landroid/net/wifi/rtt/ProximityDetectionConfig;->mPreferredRangingChannelFrequencyMhz:I

    return v0
.end method

.method public blacklist getPreferredRangingMeasurementRole()I
    .registers 2

    .line 189
    iget v0, p0, Landroid/net/wifi/rtt/ProximityDetectionConfig;->mPreferredRangingMeasurementRole:I

    return v0
.end method

.method public blacklist getRangingServiceRole()I
    .registers 2

    .line 156
    iget v0, p0, Landroid/net/wifi/rtt/ProximityDetectionConfig;->mRangingServiceRole:I

    return v0
.end method

.method public whitelist test-api hashCode()I
    .registers 12

    .line 296
    iget v0, p0, Landroid/net/wifi/rtt/ProximityDetectionConfig;->mRangingServiceRole:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget v0, p0, Landroid/net/wifi/rtt/ProximityDetectionConfig;->mDiscoveryChannelFrequencyMhz:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget v0, p0, Landroid/net/wifi/rtt/ProximityDetectionConfig;->mPreferredRangingChannelFrequencyMhz:I

    .line 297
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    iget-boolean v0, p0, Landroid/net/wifi/rtt/ProximityDetectionConfig;->mIsAdvertiserRequireRangeReport:Z

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    iget v0, p0, Landroid/net/wifi/rtt/ProximityDetectionConfig;->mPreferredRangingMeasurementRole:I

    .line 298
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    iget v0, p0, Landroid/net/wifi/rtt/ProximityDetectionConfig;->mContinuousRangingIntervalMs:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    iget-boolean v0, p0, Landroid/net/wifi/rtt/ProximityDetectionConfig;->mEgressDistanceMmSet:Z

    .line 299
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v7

    iget v0, p0, Landroid/net/wifi/rtt/ProximityDetectionConfig;->mEgressDistanceMm:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    iget-boolean v0, p0, Landroid/net/wifi/rtt/ProximityDetectionConfig;->mIngressDistanceMmSet:Z

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v9

    iget v0, p0, Landroid/net/wifi/rtt/ProximityDetectionConfig;->mIngressDistanceMm:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    filled-new-array/range {v1 .. v10}, [Ljava/lang/Object;

    move-result-object v0

    .line 296
    invoke-static {v0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public blacklist isAdvertiserRequireRangeResult()Z
    .registers 2

    .line 180
    iget-boolean v0, p0, Landroid/net/wifi/rtt/ProximityDetectionConfig;->mIsAdvertiserRequireRangeReport:Z

    return v0
.end method

.method public whitelist test-api toString()Ljava/lang/String;
    .registers 3

    .line 304
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "ProximityDetectionConfig{mRangingServiceRole="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Landroid/net/wifi/rtt/ProximityDetectionConfig;->mRangingServiceRole:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mDiscoveryChannelFrequencyMhz="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Landroid/net/wifi/rtt/ProximityDetectionConfig;->mDiscoveryChannelFrequencyMhz:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mPreferredRangingChannelFrequencyMhz="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Landroid/net/wifi/rtt/ProximityDetectionConfig;->mPreferredRangingChannelFrequencyMhz:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mIsAdvertiserRequireRangeReport="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Landroid/net/wifi/rtt/ProximityDetectionConfig;->mIsAdvertiserRequireRangeReport:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mPreferredRangingMeasurementRole="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Landroid/net/wifi/rtt/ProximityDetectionConfig;->mPreferredRangingMeasurementRole:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mContinuousRangingIntervalMs="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Landroid/net/wifi/rtt/ProximityDetectionConfig;->mContinuousRangingIntervalMs:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mEgressDistanceMmSet="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Landroid/net/wifi/rtt/ProximityDetectionConfig;->mEgressDistanceMmSet:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mEgressDistanceMm="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Landroid/net/wifi/rtt/ProximityDetectionConfig;->mEgressDistanceMm:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mIngressDistanceMmSet="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Landroid/net/wifi/rtt/ProximityDetectionConfig;->mIngressDistanceMmSet:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mIngressDistanceMm="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Landroid/net/wifi/rtt/ProximityDetectionConfig;->mIngressDistanceMm:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public whitelist writeToParcel(Landroid/os/Parcel;I)V
    .registers 4
    .param p1, "dest"    # Landroid/os/Parcel;
    .param p2, "flags"    # I

    .line 235
    iget v0, p0, Landroid/net/wifi/rtt/ProximityDetectionConfig;->mRangingServiceRole:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 236
    iget v0, p0, Landroid/net/wifi/rtt/ProximityDetectionConfig;->mDiscoveryChannelFrequencyMhz:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 237
    iget v0, p0, Landroid/net/wifi/rtt/ProximityDetectionConfig;->mPreferredRangingChannelFrequencyMhz:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 238
    iget-boolean v0, p0, Landroid/net/wifi/rtt/ProximityDetectionConfig;->mIsAdvertiserRequireRangeReport:Z

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 239
    iget v0, p0, Landroid/net/wifi/rtt/ProximityDetectionConfig;->mPreferredRangingMeasurementRole:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 240
    iget v0, p0, Landroid/net/wifi/rtt/ProximityDetectionConfig;->mContinuousRangingIntervalMs:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 241
    iget-boolean v0, p0, Landroid/net/wifi/rtt/ProximityDetectionConfig;->mEgressDistanceMmSet:Z

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 242
    iget v0, p0, Landroid/net/wifi/rtt/ProximityDetectionConfig;->mEgressDistanceMm:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 243
    iget-boolean v0, p0, Landroid/net/wifi/rtt/ProximityDetectionConfig;->mIngressDistanceMmSet:Z

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 244
    iget v0, p0, Landroid/net/wifi/rtt/ProximityDetectionConfig;->mIngressDistanceMm:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 245
    return-void
.end method
