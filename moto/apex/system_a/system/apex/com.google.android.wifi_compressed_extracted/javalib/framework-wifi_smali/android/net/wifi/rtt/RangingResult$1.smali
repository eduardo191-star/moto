.class Landroid/net/wifi/rtt/RangingResult$1;
.super Ljava/lang/Object;
.source "RangingResult.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/wifi/rtt/RangingResult;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/os/Parcelable$Creator<",
        "Landroid/net/wifi/rtt/RangingResult;",
        ">;"
    }
.end annotation


# direct methods
.method constructor blacklist <init>()V
    .registers 1

    .line 1446
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public blacklist createFromParcel(Landroid/os/Parcel;)Landroid/net/wifi/rtt/RangingResult;
    .registers 6
    .param p1, "in"    # Landroid/os/Parcel;

    .line 1454
    new-instance v0, Landroid/net/wifi/rtt/RangingResult$Builder;

    invoke-direct {v0}, Landroid/net/wifi/rtt/RangingResult$Builder;-><init>()V

    .line 1455
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/net/wifi/rtt/RangingResult$Builder;->setStatus(I)Landroid/net/wifi/rtt/RangingResult$Builder;

    move-result-object v0

    .line 1457
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_1d

    sget-object v1, Landroid/net/MacAddress;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-interface {v1, p1}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/MacAddress;

    goto :goto_1e

    .line 1458
    :cond_1d
    move-object v1, v2

    .line 1456
    :goto_1e
    invoke-virtual {v0, v1}, Landroid/net/wifi/rtt/RangingResult$Builder;->setMacAddress(Landroid/net/MacAddress;)Landroid/net/wifi/rtt/RangingResult$Builder;

    move-result-object v0

    .line 1459
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v1

    if-eqz v1, :cond_31

    new-instance v2, Landroid/net/wifi/aware/PeerHandle;

    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    invoke-direct {v2, v1}, Landroid/net/wifi/aware/PeerHandle;-><init>(I)V

    :cond_31
    invoke-virtual {v0, v2}, Landroid/net/wifi/rtt/RangingResult$Builder;->setPeerHandle(Landroid/net/wifi/aware/PeerHandle;)Landroid/net/wifi/rtt/RangingResult$Builder;

    move-result-object v0

    .line 1460
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/net/wifi/rtt/RangingResult$Builder;->setDistanceMm(I)Landroid/net/wifi/rtt/RangingResult$Builder;

    move-result-object v0

    .line 1461
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/net/wifi/rtt/RangingResult$Builder;->setDistanceStdDevMm(I)Landroid/net/wifi/rtt/RangingResult$Builder;

    move-result-object v0

    .line 1462
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/net/wifi/rtt/RangingResult$Builder;->setRssi(I)Landroid/net/wifi/rtt/RangingResult$Builder;

    move-result-object v0

    .line 1463
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/net/wifi/rtt/RangingResult$Builder;->setNumAttemptedMeasurements(I)Landroid/net/wifi/rtt/RangingResult$Builder;

    move-result-object v0

    .line 1464
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/net/wifi/rtt/RangingResult$Builder;->setNumSuccessfulMeasurements(I)Landroid/net/wifi/rtt/RangingResult$Builder;

    move-result-object v0

    .line 1465
    invoke-virtual {p1}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/net/wifi/rtt/RangingResult$Builder;->setLci([B)Landroid/net/wifi/rtt/RangingResult$Builder;

    move-result-object v0

    .line 1466
    invoke-virtual {p1}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/net/wifi/rtt/RangingResult$Builder;->setLcr([B)Landroid/net/wifi/rtt/RangingResult$Builder;

    move-result-object v0

    .line 1468
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->readParcelable(Ljava/lang/ClassLoader;)Landroid/os/Parcelable;

    move-result-object v1

    check-cast v1, Landroid/net/wifi/rtt/ResponderLocation;

    .line 1467
    invoke-virtual {v0, v1}, Landroid/net/wifi/rtt/RangingResult$Builder;->setUnverifiedResponderLocation(Landroid/net/wifi/rtt/ResponderLocation;)Landroid/net/wifi/rtt/RangingResult$Builder;

    move-result-object v0

    .line 1469
    invoke-virtual {p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Landroid/net/wifi/rtt/RangingResult$Builder;->setRangingTimestampMillis(J)Landroid/net/wifi/rtt/RangingResult$Builder;

    move-result-object v0

    .line 1470
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/net/wifi/rtt/RangingResult$Builder;->setRetryAfterDurationMillis(I)Landroid/net/wifi/rtt/RangingResult$Builder;

    move-result-object v0

    .line 1471
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v1

    invoke-virtual {v0, v1}, Landroid/net/wifi/rtt/RangingResult$Builder;->set80211mcMeasurement(Z)Landroid/net/wifi/rtt/RangingResult$Builder;

    move-result-object v0

    .line 1472
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/net/wifi/rtt/RangingResult$Builder;->setMeasurementChannelFrequencyMHz(I)Landroid/net/wifi/rtt/RangingResult$Builder;

    move-result-object v0

    .line 1473
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/net/wifi/rtt/RangingResult$Builder;->setMeasurementBandwidth(I)Landroid/net/wifi/rtt/RangingResult$Builder;

    move-result-object v0

    .line 1474
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v1

    invoke-virtual {v0, v1}, Landroid/net/wifi/rtt/RangingResult$Builder;->set80211azNtbMeasurement(Z)Landroid/net/wifi/rtt/RangingResult$Builder;

    move-result-object v0

    .line 1475
    invoke-virtual {p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Landroid/net/wifi/rtt/RangingResult$Builder;->setMinTimeBetweenNtbMeasurementsMicros(J)Landroid/net/wifi/rtt/RangingResult$Builder;

    move-result-object v0

    .line 1476
    invoke-virtual {p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Landroid/net/wifi/rtt/RangingResult$Builder;->setMaxTimeBetweenNtbMeasurementsMicros(J)Landroid/net/wifi/rtt/RangingResult$Builder;

    move-result-object v0

    .line 1477
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/net/wifi/rtt/RangingResult$Builder;->set80211azInitiatorTxLtfRepetitionsCount(I)Landroid/net/wifi/rtt/RangingResult$Builder;

    move-result-object v0

    .line 1478
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/net/wifi/rtt/RangingResult$Builder;->set80211azResponderTxLtfRepetitionsCount(I)Landroid/net/wifi/rtt/RangingResult$Builder;

    move-result-object v0

    .line 1479
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/net/wifi/rtt/RangingResult$Builder;->set80211azNumberOfTxSpatialStreams(I)Landroid/net/wifi/rtt/RangingResult$Builder;

    move-result-object v0

    .line 1480
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/net/wifi/rtt/RangingResult$Builder;->set80211azNumberOfRxSpatialStreams(I)Landroid/net/wifi/rtt/RangingResult$Builder;

    move-result-object v0

    .line 1481
    .local v0, "builder":Landroid/net/wifi/rtt/RangingResult$Builder;
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastV()Z

    move-result v1

    if-eqz v1, :cond_ec

    .line 1482
    invoke-static {p1}, Landroid/net/wifi/ParcelUtil;->readOuiKeyedDataList(Landroid/os/Parcel;)Ljava/util/List;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/net/wifi/rtt/RangingResult$Builder;->setVendorData(Ljava/util/List;)Landroid/net/wifi/rtt/RangingResult$Builder;

    .line 1484
    :cond_ec
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v1

    invoke-virtual {v0, v1}, Landroid/net/wifi/rtt/RangingResult$Builder;->setRangingAuthenticated(Z)Landroid/net/wifi/rtt/RangingResult$Builder;

    move-result-object v1

    .line 1485
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v2

    invoke-virtual {v1, v2}, Landroid/net/wifi/rtt/RangingResult$Builder;->setRangingFrameProtected(Z)Landroid/net/wifi/rtt/RangingResult$Builder;

    move-result-object v1

    .line 1486
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v2

    invoke-virtual {v1, v2}, Landroid/net/wifi/rtt/RangingResult$Builder;->setSecureHeLtfEnabled(Z)Landroid/net/wifi/rtt/RangingResult$Builder;

    move-result-object v1

    .line 1487
    invoke-virtual {p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Landroid/net/wifi/rtt/RangingResult$Builder;->setPasnComebackAfterMillis(J)Landroid/net/wifi/rtt/RangingResult$Builder;

    move-result-object v1

    .line 1488
    invoke-virtual {p1}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/net/wifi/rtt/RangingResult$Builder;->setPasnComebackCookie([B)Landroid/net/wifi/rtt/RangingResult$Builder;

    move-result-object v1

    .line 1489
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/net/wifi/rtt/RangingResult$Builder;->setSecureHeLtfProtocolVersion(I)Landroid/net/wifi/rtt/RangingResult$Builder;

    .line 1490
    invoke-virtual {p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Landroid/net/wifi/rtt/RangingResult$Builder;->setAvailabilityWindowDurationMillis(J)Landroid/net/wifi/rtt/RangingResult$Builder;

    move-result-object v1

    .line 1491
    invoke-virtual {p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Landroid/net/wifi/rtt/RangingResult$Builder;->setNominalTimeMillis(J)Landroid/net/wifi/rtt/RangingResult$Builder;

    move-result-object v1

    .line 1492
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/net/wifi/rtt/RangingResult$Builder;->setNumNtbRepetitionsPerMeasurement(I)Landroid/net/wifi/rtt/RangingResult$Builder;

    move-result-object v1

    .line 1493
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v2

    invoke-virtual {v1, v2}, Landroid/net/wifi/rtt/RangingResult$Builder;->setLmrDelayed(Z)Landroid/net/wifi/rtt/RangingResult$Builder;

    move-result-object v1

    .line 1494
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/net/wifi/rtt/RangingResult$Builder;->setUsdPeerId(I)Landroid/net/wifi/rtt/RangingResult$Builder;

    .line 1495
    invoke-virtual {v0}, Landroid/net/wifi/rtt/RangingResult$Builder;->build()Landroid/net/wifi/rtt/RangingResult;

    move-result-object v1

    return-object v1
.end method

.method public bridge synthetic whitelist createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 1446
    invoke-virtual {p0, p1}, Landroid/net/wifi/rtt/RangingResult$1;->createFromParcel(Landroid/os/Parcel;)Landroid/net/wifi/rtt/RangingResult;

    move-result-object p1

    return-object p1
.end method

.method public blacklist newArray(I)[Landroid/net/wifi/rtt/RangingResult;
    .registers 3
    .param p1, "size"    # I

    .line 1449
    new-array v0, p1, [Landroid/net/wifi/rtt/RangingResult;

    return-object v0
.end method

.method public bridge synthetic whitelist newArray(I)[Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 1446
    invoke-virtual {p0, p1}, Landroid/net/wifi/rtt/RangingResult$1;->newArray(I)[Landroid/net/wifi/rtt/RangingResult;

    move-result-object p1

    return-object p1
.end method
