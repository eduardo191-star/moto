.class public final Landroid/net/wifi/rtt/ProximityDetectionConfig$Builder;
.super Ljava/lang/Object;
.source "ProximityDetectionConfig.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/wifi/rtt/ProximityDetectionConfig;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# instance fields
.field private blacklist mContinuousRangingIntervalMs:I

.field private blacklist mDiscoveryChannelFrequencyMhz:I

.field private blacklist mEgressDistanceMm:I

.field private blacklist mEgressDistanceMmSet:Z

.field private blacklist mIngressDistanceMm:I

.field private blacklist mIngressDistanceMmSet:Z

.field private blacklist mIsAdvertiserRequireRangeReport:Z

.field private blacklist mPreferredRangingChannelFrequencyMhz:I

.field private blacklist mPreferredRangingMeasurementRole:I

.field private final blacklist mRangingServiceRole:I


# direct methods
.method public constructor blacklist <init>(I)V
    .registers 4
    .param p1, "serviceRole"    # I

    .line 345
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 323
    const/4 v0, 0x0

    iput v0, p0, Landroid/net/wifi/rtt/ProximityDetectionConfig$Builder;->mDiscoveryChannelFrequencyMhz:I

    .line 324
    iput v0, p0, Landroid/net/wifi/rtt/ProximityDetectionConfig$Builder;->mPreferredRangingChannelFrequencyMhz:I

    .line 325
    iput-boolean v0, p0, Landroid/net/wifi/rtt/ProximityDetectionConfig$Builder;->mIsAdvertiserRequireRangeReport:Z

    .line 326
    iput v0, p0, Landroid/net/wifi/rtt/ProximityDetectionConfig$Builder;->mPreferredRangingMeasurementRole:I

    .line 327
    const/16 v1, 0x3e8

    iput v1, p0, Landroid/net/wifi/rtt/ProximityDetectionConfig$Builder;->mContinuousRangingIntervalMs:I

    .line 328
    iput-boolean v0, p0, Landroid/net/wifi/rtt/ProximityDetectionConfig$Builder;->mEgressDistanceMmSet:Z

    .line 329
    iput v0, p0, Landroid/net/wifi/rtt/ProximityDetectionConfig$Builder;->mEgressDistanceMm:I

    .line 330
    iput-boolean v0, p0, Landroid/net/wifi/rtt/ProximityDetectionConfig$Builder;->mIngressDistanceMmSet:Z

    .line 331
    iput v0, p0, Landroid/net/wifi/rtt/ProximityDetectionConfig$Builder;->mIngressDistanceMm:I

    .line 346
    iput p1, p0, Landroid/net/wifi/rtt/ProximityDetectionConfig$Builder;->mRangingServiceRole:I

    .line 347
    return-void
.end method


# virtual methods
.method public blacklist build()Landroid/net/wifi/rtt/ProximityDetectionConfig;
    .registers 13

    .line 491
    new-instance v0, Landroid/net/wifi/rtt/ProximityDetectionConfig;

    iget v1, p0, Landroid/net/wifi/rtt/ProximityDetectionConfig$Builder;->mRangingServiceRole:I

    iget v2, p0, Landroid/net/wifi/rtt/ProximityDetectionConfig$Builder;->mDiscoveryChannelFrequencyMhz:I

    iget v3, p0, Landroid/net/wifi/rtt/ProximityDetectionConfig$Builder;->mPreferredRangingChannelFrequencyMhz:I

    iget-boolean v4, p0, Landroid/net/wifi/rtt/ProximityDetectionConfig$Builder;->mIsAdvertiserRequireRangeReport:Z

    iget v5, p0, Landroid/net/wifi/rtt/ProximityDetectionConfig$Builder;->mPreferredRangingMeasurementRole:I

    iget v6, p0, Landroid/net/wifi/rtt/ProximityDetectionConfig$Builder;->mContinuousRangingIntervalMs:I

    iget-boolean v7, p0, Landroid/net/wifi/rtt/ProximityDetectionConfig$Builder;->mEgressDistanceMmSet:Z

    iget v8, p0, Landroid/net/wifi/rtt/ProximityDetectionConfig$Builder;->mEgressDistanceMm:I

    iget-boolean v9, p0, Landroid/net/wifi/rtt/ProximityDetectionConfig$Builder;->mIngressDistanceMmSet:Z

    iget v10, p0, Landroid/net/wifi/rtt/ProximityDetectionConfig$Builder;->mIngressDistanceMm:I

    const/4 v11, 0x0

    invoke-direct/range {v0 .. v11}, Landroid/net/wifi/rtt/ProximityDetectionConfig;-><init>(IIIZIIZIZILandroid/net/wifi/rtt/ProximityDetectionConfig-IA;)V

    return-object v0
.end method

.method public blacklist setAdvertiserRequireRangeResult(Z)Landroid/net/wifi/rtt/ProximityDetectionConfig$Builder;
    .registers 2
    .param p1, "enabled"    # Z

    .line 394
    iput-boolean p1, p0, Landroid/net/wifi/rtt/ProximityDetectionConfig$Builder;->mIsAdvertiserRequireRangeReport:Z

    .line 395
    return-object p0
.end method

.method public blacklist setContinuousRangingIntervalMillis(I)Landroid/net/wifi/rtt/ProximityDetectionConfig$Builder;
    .registers 2
    .param p1, "rangingIntervalMs"    # I

    .line 432
    iput p1, p0, Landroid/net/wifi/rtt/ProximityDetectionConfig$Builder;->mContinuousRangingIntervalMs:I

    .line 433
    return-object p0
.end method

.method public blacklist setDiscoveryChannelFrequencyMhz(I)Landroid/net/wifi/rtt/ProximityDetectionConfig$Builder;
    .registers 2
    .param p1, "frequencyMhz"    # I

    .line 365
    iput p1, p0, Landroid/net/wifi/rtt/ProximityDetectionConfig$Builder;->mDiscoveryChannelFrequencyMhz:I

    .line 366
    return-object p0
.end method

.method public blacklist setEgressDistanceMm(I)Landroid/net/wifi/rtt/ProximityDetectionConfig$Builder;
    .registers 3
    .param p1, "egressDistanceMm"    # I

    .line 479
    iput p1, p0, Landroid/net/wifi/rtt/ProximityDetectionConfig$Builder;->mEgressDistanceMm:I

    .line 480
    const/4 v0, 0x1

    iput-boolean v0, p0, Landroid/net/wifi/rtt/ProximityDetectionConfig$Builder;->mEgressDistanceMmSet:Z

    .line 481
    return-object p0
.end method

.method public blacklist setIngressDistanceMm(I)Landroid/net/wifi/rtt/ProximityDetectionConfig$Builder;
    .registers 3
    .param p1, "ingressDistanceMm"    # I

    .line 455
    iput p1, p0, Landroid/net/wifi/rtt/ProximityDetectionConfig$Builder;->mIngressDistanceMm:I

    .line 456
    const/4 v0, 0x1

    iput-boolean v0, p0, Landroid/net/wifi/rtt/ProximityDetectionConfig$Builder;->mIngressDistanceMmSet:Z

    .line 457
    return-object p0
.end method

.method public blacklist setPreferredRangingChannelFrequencyMhz(I)Landroid/net/wifi/rtt/ProximityDetectionConfig$Builder;
    .registers 2
    .param p1, "frequencyMhz"    # I

    .line 380
    iput p1, p0, Landroid/net/wifi/rtt/ProximityDetectionConfig$Builder;->mPreferredRangingChannelFrequencyMhz:I

    .line 381
    return-object p0
.end method

.method public blacklist setPreferredRangingMeasurementRole(I)Landroid/net/wifi/rtt/ProximityDetectionConfig$Builder;
    .registers 2
    .param p1, "measurementRole"    # I

    .line 409
    iput p1, p0, Landroid/net/wifi/rtt/ProximityDetectionConfig$Builder;->mPreferredRangingMeasurementRole:I

    .line 410
    return-object p0
.end method
