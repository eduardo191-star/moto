.class public Lcom/android/server/wifi/hal/WifiChipAidlImpl;
.super Ljava/lang/Object;
.source "WifiChipAidlImpl.java"

# interfaces
.implements Lcom/android/server/wifi/hal/IWifiChip;


# instance fields
.field private mContext:Landroid/content/Context;

.field private mFrameworkCallback:Lcom/android/server/wifi/hal/WifiChip$Callback;

.field private mHalCallback:Lcom/android/wifi/x/android/hardware/wifi/IWifiChipEventCallback;

.field private mHalFeatureSet:J

.field private final mLock:Ljava/lang/Object;

.field private mSsidTranslator:Lcom/android/server/wifi/SsidTranslator;

.field private mWifiChip:Lcom/android/wifi/x/android/hardware/wifi/IWifiChip;


# direct methods
.method static bridge synthetic -$$Nest$fgetmFrameworkCallback(Lcom/android/server/wifi/hal/WifiChipAidlImpl;)Lcom/android/server/wifi/hal/WifiChip$Callback;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->mFrameworkCallback:Lcom/android/server/wifi/hal/WifiChip$Callback;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mhandleIllegalArgumentException(Lcom/android/server/wifi/hal/WifiChipAidlImpl;Ljava/lang/IllegalArgumentException;Ljava/lang/String;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->handleIllegalArgumentException(Ljava/lang/IllegalArgumentException;Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smhalToFrameworkIfaceType(I)I
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->halToFrameworkIfaceType(I)I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$smhalToFrameworkRingBufferStatus(Lcom/android/wifi/x/android/hardware/wifi/WifiDebugRingBufferStatus;)Lcom/android/server/wifi/WifiNative$RingBufferStatus;
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->halToFrameworkRingBufferStatus(Lcom/android/wifi/x/android/hardware/wifi/WifiDebugRingBufferStatus;)Lcom/android/server/wifi/WifiNative$RingBufferStatus;

    move-result-object p0

    return-object p0
.end method

.method public constructor <init>(Lcom/android/wifi/x/android/hardware/wifi/IWifiChip;Landroid/content/Context;Lcom/android/server/wifi/SsidTranslator;)V
    .registers 5

    .line 99
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 93
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->mLock:Ljava/lang/Object;

    .line 100
    iput-object p1, p0, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->mWifiChip:Lcom/android/wifi/x/android/hardware/wifi/IWifiChip;

    .line 101
    iput-object p2, p0, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->mContext:Landroid/content/Context;

    .line 102
    iput-object p3, p0, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->mSsidTranslator:Lcom/android/server/wifi/SsidTranslator;

    return-void
.end method

.method private static bitmapContains(JJ)Z
    .registers 4

    .line 0
    and-long/2addr p0, p2

    const-wide/16 p2, 0x0

    cmp-long p0, p0, p2

    if-eqz p0, :cond_9

    const/4 p0, 0x1

    return p0

    :cond_9
    const/4 p0, 0x0

    return p0
.end method

.method private checkIfaceAndLogFailure(Ljava/lang/String;)Z
    .registers 3

    .line 1828
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->mWifiChip:Lcom/android/wifi/x/android/hardware/wifi/IWifiChip;

    if-nez p0, :cond_1e

    .line 1829
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "Unable to call "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " because iface is null."

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "WifiChipAidlImpl"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return p0

    :cond_1e
    const/4 p0, 0x1

    return p0
.end method

.method private frameworkToAidlMloMode(I)I
    .registers 2

    if-eqz p1, :cond_13

    const/4 p0, 0x1

    if-eq p1, p0, :cond_12

    const/4 p0, 0x2

    if-eq p1, p0, :cond_12

    const/4 p0, 0x3

    if-ne p1, p0, :cond_c

    return p0

    .line 1906
    :cond_c
    const-string p0, "frameworkToAidlMloMode: Invalid mode: "

    invoke-static {p0, p1}, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticBUOutline6;->m(Ljava/lang/String;I)V

    const/4 p0, 0x0

    :cond_12
    return p0

    :cond_13
    const/4 p0, 0x0

    return p0
.end method

.method private static frameworkToHalAfcChannelAllowance(Lcom/android/server/wifi/hal/WifiChip$AfcChannelAllowance;)Lcom/android/wifi/x/android/hardware/wifi/AfcChannelAllowance;
    .registers 6

    .line 1769
    new-instance v0, Lcom/android/wifi/x/android/hardware/wifi/AfcChannelAllowance;

    invoke-direct {v0}, Lcom/android/wifi/x/android/hardware/wifi/AfcChannelAllowance;-><init>()V

    .line 1772
    iget-object v1, p0, Lcom/android/server/wifi/hal/WifiChip$AfcChannelAllowance;->availableAfcFrequencyInfos:Ljava/util/List;

    const/4 v2, 0x0

    if-nez v1, :cond_f

    .line 1774
    new-array v1, v2, [Lcom/android/wifi/x/android/hardware/wifi/AvailableAfcFrequencyInfo;

    iput-object v1, v0, Lcom/android/wifi/x/android/hardware/wifi/AfcChannelAllowance;->availableAfcFrequencyInfos:[Lcom/android/wifi/x/android/hardware/wifi/AvailableAfcFrequencyInfo;

    goto :goto_33

    .line 1777
    :cond_f
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    new-array v1, v1, [Lcom/android/wifi/x/android/hardware/wifi/AvailableAfcFrequencyInfo;

    iput-object v1, v0, Lcom/android/wifi/x/android/hardware/wifi/AfcChannelAllowance;->availableAfcFrequencyInfos:[Lcom/android/wifi/x/android/hardware/wifi/AvailableAfcFrequencyInfo;

    move v1, v2

    .line 1779
    :goto_18
    iget-object v3, p0, Lcom/android/server/wifi/hal/WifiChip$AfcChannelAllowance;->availableAfcFrequencyInfos:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-ge v1, v3, :cond_33

    .line 1780
    iget-object v3, v0, Lcom/android/wifi/x/android/hardware/wifi/AfcChannelAllowance;->availableAfcFrequencyInfos:[Lcom/android/wifi/x/android/hardware/wifi/AvailableAfcFrequencyInfo;

    iget-object v4, p0, Lcom/android/server/wifi/hal/WifiChip$AfcChannelAllowance;->availableAfcFrequencyInfos:Ljava/util/List;

    .line 1782
    invoke-interface {v4, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/server/wifi/hal/WifiChip$AvailableAfcFrequencyInfo;

    .line 1781
    invoke-static {v4}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->frameworkToHalAvailableAfcFrequencyInfo(Lcom/android/server/wifi/hal/WifiChip$AvailableAfcFrequencyInfo;)Lcom/android/wifi/x/android/hardware/wifi/AvailableAfcFrequencyInfo;

    move-result-object v4

    aput-object v4, v3, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_18

    .line 1786
    :cond_33
    :goto_33
    iget-object v1, p0, Lcom/android/server/wifi/hal/WifiChip$AfcChannelAllowance;->availableAfcChannelInfos:Ljava/util/List;

    if-nez v1, :cond_3c

    .line 1788
    new-array v1, v2, [Lcom/android/wifi/x/android/hardware/wifi/AvailableAfcChannelInfo;

    iput-object v1, v0, Lcom/android/wifi/x/android/hardware/wifi/AfcChannelAllowance;->availableAfcChannelInfos:[Lcom/android/wifi/x/android/hardware/wifi/AvailableAfcChannelInfo;

    goto :goto_5f

    .line 1791
    :cond_3c
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    new-array v1, v1, [Lcom/android/wifi/x/android/hardware/wifi/AvailableAfcChannelInfo;

    iput-object v1, v0, Lcom/android/wifi/x/android/hardware/wifi/AfcChannelAllowance;->availableAfcChannelInfos:[Lcom/android/wifi/x/android/hardware/wifi/AvailableAfcChannelInfo;

    .line 1793
    :goto_44
    iget-object v1, p0, Lcom/android/server/wifi/hal/WifiChip$AfcChannelAllowance;->availableAfcChannelInfos:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v2, v1, :cond_5f

    .line 1794
    iget-object v1, v0, Lcom/android/wifi/x/android/hardware/wifi/AfcChannelAllowance;->availableAfcChannelInfos:[Lcom/android/wifi/x/android/hardware/wifi/AvailableAfcChannelInfo;

    iget-object v3, p0, Lcom/android/server/wifi/hal/WifiChip$AfcChannelAllowance;->availableAfcChannelInfos:Ljava/util/List;

    .line 1796
    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/wifi/hal/WifiChip$AvailableAfcChannelInfo;

    .line 1795
    invoke-static {v3}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->frameworkToHalAvailableAfcChannelInfo(Lcom/android/server/wifi/hal/WifiChip$AvailableAfcChannelInfo;)Lcom/android/wifi/x/android/hardware/wifi/AvailableAfcChannelInfo;

    move-result-object v3

    aput-object v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_44

    .line 1800
    :cond_5f
    :goto_5f
    iget-wide v1, p0, Lcom/android/server/wifi/hal/WifiChip$AfcChannelAllowance;->availabilityExpireTimeMs:J

    iput-wide v1, v0, Lcom/android/wifi/x/android/hardware/wifi/AfcChannelAllowance;->availabilityExpireTimeMs:J

    return-object v0
.end method

.method private static frameworkToHalAvailableAfcChannelInfo(Lcom/android/server/wifi/hal/WifiChip$AvailableAfcChannelInfo;)Lcom/android/wifi/x/android/hardware/wifi/AvailableAfcChannelInfo;
    .registers 3

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return-object p0

    .line 1759
    :cond_4
    new-instance v0, Lcom/android/wifi/x/android/hardware/wifi/AvailableAfcChannelInfo;

    invoke-direct {v0}, Lcom/android/wifi/x/android/hardware/wifi/AvailableAfcChannelInfo;-><init>()V

    .line 1760
    iget v1, p0, Lcom/android/server/wifi/hal/WifiChip$AvailableAfcChannelInfo;->globalOperatingClass:I

    iput v1, v0, Lcom/android/wifi/x/android/hardware/wifi/AvailableAfcChannelInfo;->globalOperatingClass:I

    .line 1761
    iget v1, p0, Lcom/android/server/wifi/hal/WifiChip$AvailableAfcChannelInfo;->channelCfi:I

    iput v1, v0, Lcom/android/wifi/x/android/hardware/wifi/AvailableAfcChannelInfo;->channelCfi:I

    .line 1762
    iget p0, p0, Lcom/android/server/wifi/hal/WifiChip$AvailableAfcChannelInfo;->maxEirpDbm:I

    iput p0, v0, Lcom/android/wifi/x/android/hardware/wifi/AvailableAfcChannelInfo;->maxEirpDbm:I

    return-object v0
.end method

.method private static frameworkToHalAvailableAfcFrequencyInfo(Lcom/android/server/wifi/hal/WifiChip$AvailableAfcFrequencyInfo;)Lcom/android/wifi/x/android/hardware/wifi/AvailableAfcFrequencyInfo;
    .registers 3

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return-object p0

    .line 1742
    :cond_4
    new-instance v0, Lcom/android/wifi/x/android/hardware/wifi/AvailableAfcFrequencyInfo;

    invoke-direct {v0}, Lcom/android/wifi/x/android/hardware/wifi/AvailableAfcFrequencyInfo;-><init>()V

    .line 1743
    iget v1, p0, Lcom/android/server/wifi/hal/WifiChip$AvailableAfcFrequencyInfo;->startFrequencyMhz:I

    iput v1, v0, Lcom/android/wifi/x/android/hardware/wifi/AvailableAfcFrequencyInfo;->startFrequencyMhz:I

    .line 1744
    iget v1, p0, Lcom/android/server/wifi/hal/WifiChip$AvailableAfcFrequencyInfo;->endFrequencyMhz:I

    iput v1, v0, Lcom/android/wifi/x/android/hardware/wifi/AvailableAfcFrequencyInfo;->endFrequencyMhz:I

    .line 1745
    iget p0, p0, Lcom/android/server/wifi/hal/WifiChip$AvailableAfcFrequencyInfo;->maxPsdDbmPerMhz:I

    iput p0, v0, Lcom/android/wifi/x/android/hardware/wifi/AvailableAfcFrequencyInfo;->maxPsd:I

    return-object v0
.end method

.method private static frameworkToHalCoexRestrictions(I)I
    .registers 3

    .line 1447
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return v1

    :cond_8
    and-int/lit8 v0, p0, 0x1

    if-eqz v0, :cond_d

    const/4 v1, 0x1

    :cond_d
    and-int/lit8 v0, p0, 0x2

    if-eqz v0, :cond_13

    or-int/lit8 v1, v1, 0x2

    :cond_13
    and-int/lit8 p0, p0, 0x4

    if-eqz p0, :cond_1a

    or-int/lit8 p0, v1, 0x4

    return p0

    :cond_1a
    return v1
.end method

.method private static frameworkToHalCoexUnsafeChannels(Ljava/util/List;)[Lcom/android/wifi/x/android/hardware/wifi/IWifiChip$CoexUnsafeChannel;
    .registers 7

    .line 1399
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1401
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_f

    .line 1402
    new-array p0, v2, [Lcom/android/wifi/x/android/hardware/wifi/IWifiChip$CoexUnsafeChannel;

    return-object p0

    .line 1404
    :cond_f
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_13
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_71

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/wifi/CoexUnsafeChannel;

    .line 1405
    new-instance v3, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip$CoexUnsafeChannel;

    invoke-direct {v3}, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip$CoexUnsafeChannel;-><init>()V

    .line 1407
    invoke-virtual {v1}, Landroid/net/wifi/CoexUnsafeChannel;->getBand()I

    move-result v4

    const/4 v5, 0x1

    if-eq v4, v5, :cond_57

    const/4 v5, 0x2

    if-eq v4, v5, :cond_54

    const/16 v5, 0x8

    if-eq v4, v5, :cond_51

    const/16 v5, 0x10

    if-eq v4, v5, :cond_4e

    .line 1421
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Tried to set unsafe channel with unknown band: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1422
    invoke-virtual {v1}, Landroid/net/wifi/CoexUnsafeChannel;->getBand()I

    move-result v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1421
    const-string v3, "WifiChipAidlImpl"

    invoke-static {v3, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_13

    .line 1418
    :cond_4e
    iput v5, v3, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip$CoexUnsafeChannel;->band:I

    goto :goto_59

    .line 1415
    :cond_51
    iput v5, v3, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip$CoexUnsafeChannel;->band:I

    goto :goto_59

    .line 1412
    :cond_54
    iput v5, v3, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip$CoexUnsafeChannel;->band:I

    goto :goto_59

    .line 1409
    :cond_57
    iput v5, v3, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip$CoexUnsafeChannel;->band:I

    .line 1425
    :goto_59
    invoke-virtual {v1}, Landroid/net/wifi/CoexUnsafeChannel;->getChannel()I

    move-result v4

    iput v4, v3, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip$CoexUnsafeChannel;->channel:I

    .line 1426
    invoke-virtual {v1}, Landroid/net/wifi/CoexUnsafeChannel;->getPowerCapDbm()I

    move-result v1

    const v4, 0x7fffffff

    if-eq v1, v4, :cond_6b

    .line 1428
    iput v1, v3, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip$CoexUnsafeChannel;->powerCapDbm:I

    goto :goto_6d

    .line 1430
    :cond_6b
    iput v4, v3, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip$CoexUnsafeChannel;->powerCapDbm:I

    .line 1433
    :goto_6d
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_13

    .line 1437
    :cond_71
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result p0

    new-array p0, p0, [Lcom/android/wifi/x/android/hardware/wifi/IWifiChip$CoexUnsafeChannel;

    .line 1438
    :goto_77
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v2, v1, :cond_88

    .line 1439
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip$CoexUnsafeChannel;

    aput-object v1, p0, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_77

    :cond_88
    return-object p0
.end method

.method private static frameworkToHalIfaceMode(I)I
    .registers 3

    .line 0
    and-int/lit8 v0, p0, 0x1

    if-eqz v0, :cond_6

    const/4 v0, 0x1

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    :goto_7
    and-int/lit8 v1, p0, 0x2

    if-eqz v1, :cond_d

    or-int/lit8 v0, v0, 0x2

    :cond_d
    and-int/lit8 v1, p0, 0x4

    if-eqz v1, :cond_13

    or-int/lit8 v0, v0, 0x8

    :cond_13
    and-int/lit8 v1, p0, 0x8

    if-eqz v1, :cond_19

    or-int/lit8 v0, v0, 0x10

    :cond_19
    and-int/lit8 v1, p0, 0x10

    if-eqz v1, :cond_1f

    or-int/lit8 v0, v0, 0x20

    :cond_1f
    and-int/lit8 p0, p0, 0x20

    if-eqz p0, :cond_26

    or-int/lit16 p0, v0, 0x80

    return p0

    :cond_26
    return v0
.end method

.method private static frameworkToHalMultiStaUseCase(I)B
    .registers 2

    if-eqz p0, :cond_d

    const/4 v0, 0x1

    if-ne p0, v0, :cond_6

    return v0

    .line 1392
    :cond_6
    const-string v0, "Invalid use case "

    invoke-static {v0, p0}, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticBUOutline6;->m(Ljava/lang/String;I)V

    const/4 p0, 0x0

    return p0

    :cond_d
    const/4 p0, 0x0

    return p0
.end method

.method private static frameworkToHalTxPowerScenario(Lcom/android/server/wifi/SarInfo;)I
    .registers 2

    .line 1484
    iget-boolean v0, p0, Lcom/android/server/wifi/SarInfo;->sarSapSupported:Z

    if-eqz v0, :cond_20

    iget-boolean v0, p0, Lcom/android/server/wifi/SarInfo;->sarVoiceCallSupported:Z

    if-eqz v0, :cond_20

    .line 1485
    iget-boolean v0, p0, Lcom/android/server/wifi/SarInfo;->isVoiceCall:Z

    if-nez v0, :cond_1e

    iget-boolean v0, p0, Lcom/android/server/wifi/SarInfo;->isEarPieceActive:Z

    if-eqz v0, :cond_11

    goto :goto_1e

    .line 1487
    :cond_11
    iget-boolean p0, p0, Lcom/android/server/wifi/SarInfo;->isWifiSapEnabled:Z

    if-eqz p0, :cond_17

    const/4 p0, 0x4

    return p0

    .line 1490
    :cond_17
    const-string p0, "bad scenario: no voice call/softAP active"

    invoke-static {p0}, Lcom/android/server/wifi/coex/RatType$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    :goto_1c
    const/4 p0, 0x0

    return p0

    :cond_1e
    :goto_1e
    const/4 p0, 0x2

    return p0

    .line 1492
    :cond_20
    iget-boolean v0, p0, Lcom/android/server/wifi/SarInfo;->sarVoiceCallSupported:Z

    if-eqz v0, :cond_35

    .line 1493
    iget-boolean v0, p0, Lcom/android/server/wifi/SarInfo;->isVoiceCall:Z

    if-nez v0, :cond_33

    iget-boolean p0, p0, Lcom/android/server/wifi/SarInfo;->isEarPieceActive:Z

    if-eqz p0, :cond_2d

    goto :goto_33

    .line 1496
    :cond_2d
    const-string p0, "bad scenario: voice call not active"

    invoke-static {p0}, Lcom/android/server/wifi/coex/RatType$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    goto :goto_1c

    :cond_33
    :goto_33
    const/4 p0, 0x0

    return p0

    .line 1499
    :cond_35
    const-string p0, "Invalid case: voice call not supported"

    invoke-static {p0}, Lcom/android/server/wifi/coex/RatType$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    goto :goto_1c
.end method

.method private static frameworkToHalUsableFilter(I)I
    .registers 3

    .line 0
    and-int/lit8 v0, p0, 0x2

    if-eqz v0, :cond_6

    const/4 v0, 0x2

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    :goto_7
    and-int/lit8 v1, p0, 0x1

    if-eqz v1, :cond_d

    or-int/lit8 v0, v0, 0x1

    :cond_d
    and-int/lit8 p0, p0, 0x4

    if-eqz p0, :cond_14

    or-int/lit8 p0, v0, 0x4

    return p0

    :cond_14
    return v0
.end method

.method private static frameworkToHalVoipMode(I)I
    .registers 2

    if-eqz p0, :cond_d

    const/4 v0, 0x1

    if-ne p0, v0, :cond_6

    return v0

    .line 1606
    :cond_6
    const-string v0, "bad voip mode "

    invoke-static {v0, p0}, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticBUOutline6;->m(Ljava/lang/String;I)V

    const/4 p0, 0x0

    return p0

    :cond_d
    const/4 p0, 0x0

    return p0
.end method

.method private static frameworkToHalWifiBand(I)I
    .registers 2

    if-eqz p0, :cond_35

    const/4 v0, 0x1

    if-eq p0, v0, :cond_34

    const/4 v0, 0x2

    if-eq p0, v0, :cond_34

    const/4 v0, 0x3

    if-eq p0, v0, :cond_34

    const/4 v0, 0x4

    if-eq p0, v0, :cond_34

    const/4 v0, 0x6

    if-eq p0, v0, :cond_34

    const/4 v0, 0x7

    if-eq p0, v0, :cond_34

    const/16 v0, 0x8

    if-eq p0, v0, :cond_34

    const/16 v0, 0xb

    if-eq p0, v0, :cond_34

    const/16 v0, 0x1b

    if-eq p0, v0, :cond_34

    const/16 v0, 0x1f

    if-eq p0, v0, :cond_34

    const/16 v0, 0xf

    if-eq p0, v0, :cond_34

    const/16 v0, 0x10

    if-ne p0, v0, :cond_2d

    return v0

    .line 1533
    :cond_2d
    const-string v0, "bad band "

    invoke-static {v0, p0}, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticBUOutline6;->m(Ljava/lang/String;I)V

    const/4 p0, 0x0

    return p0

    :cond_34
    return v0

    :cond_35
    const/4 p0, 0x0

    return p0
.end method

.method private getCapabilitiesInternal(Ljava/lang/String;)Lcom/android/server/wifi/hal/WifiChip$Response;
    .registers 6

    .line 431
    new-instance v0, Lcom/android/server/wifi/hal/WifiChip$Response;

    new-instance v1, Ljava/util/BitSet;

    invoke-direct {v1}, Ljava/util/BitSet;-><init>()V

    invoke-direct {v0, v1}, Lcom/android/server/wifi/hal/WifiChip$Response;-><init>(Ljava/lang/Object;)V

    .line 432
    iget-object v1, p0, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 434
    :try_start_d
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->checkIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v2
    :try_end_11
    .catch Landroid/os/RemoteException; {:try_start_d .. :try_end_11} :catch_2e
    .catch Landroid/os/ServiceSpecificException; {:try_start_d .. :try_end_11} :catch_2c
    .catchall {:try_start_d .. :try_end_11} :catchall_15

    if-nez v2, :cond_17

    :try_start_13
    monitor-exit v1
    :try_end_14
    .catchall {:try_start_13 .. :try_end_14} :catchall_15

    return-object v0

    :catchall_15
    move-exception p0

    goto :goto_43

    .line 435
    :cond_17
    :try_start_17
    iget-object v2, p0, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->mWifiChip:Lcom/android/wifi/x/android/hardware/wifi/IWifiChip;

    invoke-interface {v2}, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip;->getFeatureSet()I

    move-result v2

    int-to-long v2, v2

    iput-wide v2, p0, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->mHalFeatureSet:J

    .line 436
    invoke-static {v2, v3}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->halToFrameworkChipFeatureSet(J)Ljava/util/BitSet;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/android/server/wifi/hal/WifiChip$Response;->setValue(Ljava/lang/Object;)V

    const/4 v2, 0x0

    .line 437
    invoke-virtual {v0, v2}, Lcom/android/server/wifi/hal/WifiChip$Response;->setStatusCode(I)V
    :try_end_2b
    .catch Landroid/os/RemoteException; {:try_start_17 .. :try_end_2b} :catch_2e
    .catch Landroid/os/ServiceSpecificException; {:try_start_17 .. :try_end_2b} :catch_2c
    .catchall {:try_start_17 .. :try_end_2b} :catchall_15

    goto :goto_41

    :catch_2c
    move-exception v2

    goto :goto_30

    :catch_2e
    move-exception v2

    goto :goto_39

    .line 442
    :goto_30
    :try_start_30
    invoke-direct {p0, v2, p1}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    .line 444
    iget p0, v2, Landroid/os/ServiceSpecificException;->errorCode:I

    invoke-virtual {v0, p0}, Lcom/android/server/wifi/hal/WifiChip$Response;->setStatusCode(I)V

    goto :goto_41

    .line 439
    :goto_39
    invoke-direct {p0, v2, p1}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    const/16 p0, 0xa

    .line 440
    invoke-virtual {v0, p0}, Lcom/android/server/wifi/hal/WifiChip$Response;->setStatusCode(I)V

    .line 446
    :goto_41
    monitor-exit v1

    return-object v0

    .line 447
    :goto_43
    monitor-exit v1
    :try_end_44
    .catchall {:try_start_30 .. :try_end_44} :catchall_15

    throw p0
.end method

.method private static halToFrameworkAntennaMode(I)I
    .registers 4

    const/4 v0, 0x0

    if-eqz p0, :cond_24

    const/4 v1, 0x1

    if-eq p0, v1, :cond_23

    const/4 v1, 0x2

    if-eq p0, v1, :cond_23

    const/4 v1, 0x3

    if-eq p0, v1, :cond_23

    const/4 v1, 0x4

    if-eq p0, v1, :cond_23

    .line 1680
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Invalid WifiAntennaMode: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v1, "WifiChipAidlImpl"

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v0

    :cond_23
    return v1

    :cond_24
    return v0
.end method

.method private halToFrameworkChannelWidth(I)I
    .registers 2

    .line 0
    const/4 p0, 0x1

    if-eq p1, p0, :cond_12

    const/4 p0, 0x2

    if-eq p1, p0, :cond_12

    const/4 p0, 0x3

    if-eq p1, p0, :cond_12

    const/4 p0, 0x4

    if-eq p1, p0, :cond_12

    const/4 p0, 0x7

    if-eq p1, p0, :cond_11

    const/4 p0, 0x0

    return p0

    :cond_11
    const/4 p0, 0x5

    :cond_12
    return p0
.end method

.method private static halToFrameworkChipConcurrencyCombination(Lcom/android/wifi/x/android/hardware/wifi/IWifiChip$ChipConcurrencyCombination;)Lcom/android/server/wifi/hal/WifiChip$ChipConcurrencyCombination;
    .registers 5

    .line 1706
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1708
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip$ChipConcurrencyCombination;->limits:[Lcom/android/wifi/x/android/hardware/wifi/IWifiChip$ChipConcurrencyCombinationLimit;

    array-length v1, p0

    const/4 v2, 0x0

    :goto_9
    if-ge v2, v1, :cond_17

    aget-object v3, p0, v2

    .line 1709
    invoke-static {v3}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->halToFrameworkChipConcurrencyCombinationLimit(Lcom/android/wifi/x/android/hardware/wifi/IWifiChip$ChipConcurrencyCombinationLimit;)Lcom/android/server/wifi/hal/WifiChip$ChipConcurrencyCombinationLimit;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_9

    .line 1711
    :cond_17
    new-instance p0, Lcom/android/server/wifi/hal/WifiChip$ChipConcurrencyCombination;

    invoke-direct {p0, v0}, Lcom/android/server/wifi/hal/WifiChip$ChipConcurrencyCombination;-><init>(Ljava/util/List;)V

    return-object p0
.end method

.method private static halToFrameworkChipConcurrencyCombinationLimit(Lcom/android/wifi/x/android/hardware/wifi/IWifiChip$ChipConcurrencyCombinationLimit;)Lcom/android/server/wifi/hal/WifiChip$ChipConcurrencyCombinationLimit;
    .registers 6

    .line 1717
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1718
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip$ChipConcurrencyCombinationLimit;->types:[I

    array-length v2, v1

    const/4 v3, 0x0

    :goto_9
    if-ge v3, v2, :cond_1b

    aget v4, v1, v3

    .line 1719
    invoke-static {v4}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->halToFrameworkIfaceConcurrencyType(I)I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_9

    .line 1721
    :cond_1b
    new-instance v1, Lcom/android/server/wifi/hal/WifiChip$ChipConcurrencyCombinationLimit;

    iget p0, p0, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip$ChipConcurrencyCombinationLimit;->maxIfaces:I

    invoke-direct {v1, p0, v0}, Lcom/android/server/wifi/hal/WifiChip$ChipConcurrencyCombinationLimit;-><init>(ILjava/util/List;)V

    return-object v1
.end method

.method protected static halToFrameworkChipFeatureSet(J)Ljava/util/BitSet;
    .registers 5

    .line 1616
    new-instance v0, Ljava/util/BitSet;

    invoke-direct {v0}, Ljava/util/BitSet;-><init>()V

    const-wide/16 v1, 0x1

    .line 1617
    invoke-static {p0, p1, v1, v2}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->bitmapContains(JJ)Z

    move-result v1

    if-eqz v1, :cond_12

    const/16 v1, 0x1a

    .line 1618
    invoke-virtual {v0, v1}, Ljava/util/BitSet;->set(I)V

    :cond_12
    const-wide/16 v1, 0x2

    .line 1620
    invoke-static {p0, p1, v1, v2}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->bitmapContains(JJ)Z

    move-result v1

    if-eqz v1, :cond_1e

    const/4 v1, 0x7

    .line 1621
    invoke-virtual {v0, v1}, Ljava/util/BitSet;->set(I)V

    :cond_1e
    const-wide/16 v1, 0x4

    .line 1623
    invoke-static {p0, p1, v1, v2}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->bitmapContains(JJ)Z

    move-result v1

    if-eqz v1, :cond_2b

    const/16 v1, 0x8

    .line 1624
    invoke-virtual {v0, v1}, Ljava/util/BitSet;->set(I)V

    :cond_2b
    const-wide/16 v1, 0x10

    .line 1626
    invoke-static {p0, p1, v1, v2}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->bitmapContains(JJ)Z

    move-result v1

    if-eqz v1, :cond_38

    const/16 v1, 0x1e

    .line 1627
    invoke-virtual {v0, v1}, Ljava/util/BitSet;->set(I)V

    :cond_38
    const-wide/16 v1, 0x20

    .line 1629
    invoke-static {p0, p1, v1, v2}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->bitmapContains(JJ)Z

    move-result v1

    if-eqz v1, :cond_45

    const/16 v1, 0x20

    .line 1630
    invoke-virtual {v0, v1}, Ljava/util/BitSet;->set(I)V

    :cond_45
    const-wide/16 v1, 0x40

    .line 1632
    invoke-static {p0, p1, v1, v2}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->bitmapContains(JJ)Z

    move-result v1

    if-eqz v1, :cond_52

    const/16 v1, 0x2b

    .line 1633
    invoke-virtual {v0, v1}, Ljava/util/BitSet;->set(I)V

    :cond_52
    const-wide/16 v1, 0x100

    .line 1635
    invoke-static {p0, p1, v1, v2}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->bitmapContains(JJ)Z

    move-result v1

    if-eqz v1, :cond_5f

    const/16 v1, 0x3a

    .line 1636
    invoke-virtual {v0, v1}, Ljava/util/BitSet;->set(I)V

    :cond_5f
    const-wide/16 v1, 0x400

    .line 1638
    invoke-static {p0, p1, v1, v2}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->bitmapContains(JJ)Z

    move-result v1

    if-eqz v1, :cond_6c

    const/16 v1, 0x3f

    .line 1639
    invoke-virtual {v0, v1}, Ljava/util/BitSet;->set(I)V

    :cond_6c
    const-wide/16 v1, 0x800

    .line 1641
    invoke-static {p0, p1, v1, v2}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->bitmapContains(JJ)Z

    move-result p0

    if-eqz p0, :cond_79

    const/16 p0, 0x40

    .line 1642
    invoke-virtual {v0, p0}, Ljava/util/BitSet;->set(I)V

    :cond_79
    return-object v0
.end method

.method private static halToFrameworkChipMode(Lcom/android/wifi/x/android/hardware/wifi/IWifiChip$ChipMode;)Lcom/android/server/wifi/hal/WifiChip$ChipMode;
    .registers 6

    .line 1696
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1698
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip$ChipMode;->availableCombinations:[Lcom/android/wifi/x/android/hardware/wifi/IWifiChip$ChipConcurrencyCombination;

    array-length v2, v1

    const/4 v3, 0x0

    :goto_9
    if-ge v3, v2, :cond_17

    aget-object v4, v1, v3

    .line 1699
    invoke-static {v4}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->halToFrameworkChipConcurrencyCombination(Lcom/android/wifi/x/android/hardware/wifi/IWifiChip$ChipConcurrencyCombination;)Lcom/android/server/wifi/hal/WifiChip$ChipConcurrencyCombination;

    move-result-object v4

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_9

    .line 1701
    :cond_17
    new-instance v1, Lcom/android/server/wifi/hal/WifiChip$ChipMode;

    iget p0, p0, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip$ChipMode;->id:I

    invoke-direct {v1, p0, v0}, Lcom/android/server/wifi/hal/WifiChip$ChipMode;-><init>(ILjava/util/List;)V

    return-object v1
.end method

.method private static halToFrameworkChipModeList([Lcom/android/wifi/x/android/hardware/wifi/IWifiChip$ChipMode;)Ljava/util/List;
    .registers 5

    .line 1687
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1688
    array-length v1, p0

    const/4 v2, 0x0

    :goto_7
    if-ge v2, v1, :cond_15

    aget-object v3, p0, v2

    .line 1689
    invoke-static {v3}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->halToFrameworkChipMode(Lcom/android/wifi/x/android/hardware/wifi/IWifiChip$ChipMode;)Lcom/android/server/wifi/hal/WifiChip$ChipMode;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_7

    :cond_15
    return-object v0
.end method

.method private static halToFrameworkIfaceConcurrencyType(I)I
    .registers 3

    if-eqz p0, :cond_24

    const/4 v0, 0x1

    if-eq p0, v0, :cond_23

    const/4 v0, 0x2

    if-eq p0, v0, :cond_23

    const/4 v0, 0x3

    if-eq p0, v0, :cond_23

    const/4 v0, 0x4

    if-eq p0, v0, :cond_23

    .line 1296
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Invalid IfaceConcurrencyType received: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "WifiChipAidlImpl"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, -0x1

    return p0

    :cond_23
    return v0

    :cond_24
    const/4 p0, 0x0

    return p0
.end method

.method private static halToFrameworkIfaceMode(I)I
    .registers 3

    .line 0
    and-int/lit8 v0, p0, 0x1

    if-eqz v0, :cond_6

    const/4 v0, 0x1

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    :goto_7
    and-int/lit8 v1, p0, 0x2

    if-eqz v1, :cond_d

    or-int/lit8 v0, v0, 0x2

    :cond_d
    and-int/lit8 v1, p0, 0x8

    if-eqz v1, :cond_13

    or-int/lit8 v0, v0, 0x4

    :cond_13
    and-int/lit8 v1, p0, 0x10

    if-eqz v1, :cond_19

    or-int/lit8 v0, v0, 0x8

    :cond_19
    and-int/lit8 v1, p0, 0x20

    if-eqz v1, :cond_1f

    or-int/lit8 v0, v0, 0x10

    :cond_1f
    and-int/lit16 p0, p0, 0x80

    if-eqz p0, :cond_26

    or-int/lit8 p0, v0, 0x20

    return p0

    :cond_26
    return v0
.end method

.method private static halToFrameworkIfaceType(I)I
    .registers 3

    if-eqz p0, :cond_21

    const/4 v0, 0x1

    if-eq p0, v0, :cond_20

    const/4 v0, 0x2

    if-eq p0, v0, :cond_20

    const/4 v0, 0x3

    if-eq p0, v0, :cond_20

    .line 1312
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Invalid IfaceType received: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "WifiChipAidlImpl"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, -0x1

    return p0

    :cond_20
    return v0

    :cond_21
    const/4 p0, 0x0

    return p0
.end method

.method private static halToFrameworkRadioCombination(Lcom/android/wifi/x/android/hardware/wifi/WifiRadioCombination;)Lcom/android/server/wifi/hal/WifiChip$WifiRadioCombination;
    .registers 5

    .line 1814
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1815
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/WifiRadioCombination;->radioConfigurations:[Lcom/android/wifi/x/android/hardware/wifi/WifiRadioConfiguration;

    array-length v1, p0

    const/4 v2, 0x0

    :goto_9
    if-ge v2, v1, :cond_17

    aget-object v3, p0, v2

    .line 1816
    invoke-static {v3}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->halToFrameworkRadioConfiguration(Lcom/android/wifi/x/android/hardware/wifi/WifiRadioConfiguration;)Lcom/android/server/wifi/hal/WifiChip$WifiRadioConfiguration;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_9

    .line 1818
    :cond_17
    new-instance p0, Lcom/android/server/wifi/hal/WifiChip$WifiRadioCombination;

    invoke-direct {p0, v0}, Lcom/android/server/wifi/hal/WifiChip$WifiRadioCombination;-><init>(Ljava/util/List;)V

    return-object p0
.end method

.method private static halToFrameworkRadioCombinations([Lcom/android/wifi/x/android/hardware/wifi/WifiRadioCombination;)Ljava/util/List;
    .registers 5

    .line 1726
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1727
    array-length v1, p0

    const/4 v2, 0x0

    :goto_7
    if-ge v2, v1, :cond_15

    aget-object v3, p0, v2

    .line 1728
    invoke-static {v3}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->halToFrameworkRadioCombination(Lcom/android/wifi/x/android/hardware/wifi/WifiRadioCombination;)Lcom/android/server/wifi/hal/WifiChip$WifiRadioCombination;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_7

    :cond_15
    return-object v0
.end method

.method private static halToFrameworkRadioConfiguration(Lcom/android/wifi/x/android/hardware/wifi/WifiRadioConfiguration;)Lcom/android/server/wifi/hal/WifiChip$WifiRadioConfiguration;
    .registers 3

    .line 1823
    new-instance v0, Lcom/android/server/wifi/hal/WifiChip$WifiRadioConfiguration;

    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/WifiRadioConfiguration;->bandInfo:I

    invoke-static {v1}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->halToFrameworkWifiBand(I)I

    move-result v1

    iget p0, p0, Lcom/android/wifi/x/android/hardware/wifi/WifiRadioConfiguration;->antennaMode:I

    .line 1824
    invoke-static {p0}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->halToFrameworkAntennaMode(I)I

    move-result p0

    invoke-direct {v0, v1, p0}, Lcom/android/server/wifi/hal/WifiChip$WifiRadioConfiguration;-><init>(II)V

    return-object v0
.end method

.method private static halToFrameworkRingBufferFlags(I)I
    .registers 3

    .line 1344
    new-instance v0, Lcom/android/server/wifi/util/BitMask;

    invoke-direct {v0, p0}, Lcom/android/server/wifi/util/BitMask;-><init>(I)V

    const/4 p0, 0x1

    .line 1346
    invoke-virtual {v0, p0}, Lcom/android/server/wifi/util/BitMask;->testAndClear(I)Z

    move-result p0

    const/4 v1, 0x2

    .line 1349
    invoke-virtual {v0, v1}, Lcom/android/server/wifi/util/BitMask;->testAndClear(I)Z

    move-result v1

    if-eqz v1, :cond_13

    or-int/lit8 p0, p0, 0x2

    :cond_13
    const/4 v1, 0x4

    .line 1352
    invoke-virtual {v0, v1}, Lcom/android/server/wifi/util/BitMask;->testAndClear(I)Z

    move-result v1

    if-eqz v1, :cond_1c

    or-int/lit8 p0, p0, 0x4

    .line 1355
    :cond_1c
    iget v1, v0, Lcom/android/server/wifi/util/BitMask;->value:I

    if-nez v1, :cond_21

    return p0

    .line 1356
    :cond_21
    const-string p0, "Unknown WifiDebugRingBufferFlag "

    iget v0, v0, Lcom/android/server/wifi/util/BitMask;->value:I

    invoke-static {p0, v0}, Lcom/android/server/wifi/util/NativeUtil$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;I)V

    const/4 p0, 0x0

    return p0
.end method

.method private static halToFrameworkRingBufferStatus(Lcom/android/wifi/x/android/hardware/wifi/WifiDebugRingBufferStatus;)Lcom/android/server/wifi/WifiNative$RingBufferStatus;
    .registers 3

    .line 1329
    new-instance v0, Lcom/android/server/wifi/WifiNative$RingBufferStatus;

    invoke-direct {v0}, Lcom/android/server/wifi/WifiNative$RingBufferStatus;-><init>()V

    .line 1330
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/WifiDebugRingBufferStatus;->ringName:Ljava/lang/String;

    iput-object v1, v0, Lcom/android/server/wifi/WifiNative$RingBufferStatus;->name:Ljava/lang/String;

    .line 1331
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/WifiDebugRingBufferStatus;->flags:I

    invoke-static {v1}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->halToFrameworkRingBufferFlags(I)I

    move-result v1

    iput v1, v0, Lcom/android/server/wifi/WifiNative$RingBufferStatus;->flag:I

    .line 1332
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/WifiDebugRingBufferStatus;->ringId:I

    iput v1, v0, Lcom/android/server/wifi/WifiNative$RingBufferStatus;->ringBufferId:I

    .line 1333
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/WifiDebugRingBufferStatus;->sizeInBytes:I

    iput v1, v0, Lcom/android/server/wifi/WifiNative$RingBufferStatus;->ringBufferByteSize:I

    .line 1334
    iget p0, p0, Lcom/android/wifi/x/android/hardware/wifi/WifiDebugRingBufferStatus;->verboseLevel:I

    iput p0, v0, Lcom/android/server/wifi/WifiNative$RingBufferStatus;->verboseLevel:I

    return-object v0
.end method

.method private static halToFrameworkRingBufferStatusList([Lcom/android/wifi/x/android/hardware/wifi/WifiDebugRingBufferStatus;)Ljava/util/List;
    .registers 5

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return-object p0

    .line 1320
    :cond_4
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1321
    array-length v1, p0

    const/4 v2, 0x0

    :goto_b
    if-ge v2, v1, :cond_19

    aget-object v3, p0, v2

    .line 1322
    invoke-static {v3}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->halToFrameworkRingBufferStatus(Lcom/android/wifi/x/android/hardware/wifi/WifiDebugRingBufferStatus;)Lcom/android/server/wifi/WifiNative$RingBufferStatus;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_b

    :cond_19
    return-object v0
.end method

.method private static halToFrameworkWakeReasons(Lcom/android/wifi/x/android/hardware/wifi/WifiDebugHostWakeReasonStats;)Lcom/android/server/wifi/WlanWakeReasonAndCounts;
    .registers 4

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return-object p0

    .line 1364
    :cond_4
    new-instance v0, Lcom/android/server/wifi/WlanWakeReasonAndCounts;

    invoke-direct {v0}, Lcom/android/server/wifi/WlanWakeReasonAndCounts;-><init>()V

    .line 1365
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/WifiDebugHostWakeReasonStats;->totalCmdEventWakeCnt:I

    iput v1, v0, Lcom/android/server/wifi/WlanWakeReasonAndCounts;->totalCmdEventWake:I

    .line 1366
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/WifiDebugHostWakeReasonStats;->totalDriverFwLocalWakeCnt:I

    iput v1, v0, Lcom/android/server/wifi/WlanWakeReasonAndCounts;->totalDriverFwLocalWake:I

    .line 1367
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/WifiDebugHostWakeReasonStats;->totalRxPacketWakeCnt:I

    iput v1, v0, Lcom/android/server/wifi/WlanWakeReasonAndCounts;->totalRxDataWake:I

    .line 1368
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/WifiDebugHostWakeReasonStats;->rxPktWakeDetails:Lcom/android/wifi/x/android/hardware/wifi/WifiDebugHostWakeReasonRxPacketDetails;

    iget v2, v1, Lcom/android/wifi/x/android/hardware/wifi/WifiDebugHostWakeReasonRxPacketDetails;->rxUnicastCnt:I

    iput v2, v0, Lcom/android/server/wifi/WlanWakeReasonAndCounts;->rxUnicast:I

    .line 1369
    iget v2, v1, Lcom/android/wifi/x/android/hardware/wifi/WifiDebugHostWakeReasonRxPacketDetails;->rxMulticastCnt:I

    iput v2, v0, Lcom/android/server/wifi/WlanWakeReasonAndCounts;->rxMulticast:I

    .line 1370
    iget v1, v1, Lcom/android/wifi/x/android/hardware/wifi/WifiDebugHostWakeReasonRxPacketDetails;->rxBroadcastCnt:I

    iput v1, v0, Lcom/android/server/wifi/WlanWakeReasonAndCounts;->rxBroadcast:I

    .line 1371
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/WifiDebugHostWakeReasonStats;->rxIcmpPkWakeDetails:Lcom/android/wifi/x/android/hardware/wifi/WifiDebugHostWakeReasonRxIcmpPacketDetails;

    iget v2, v1, Lcom/android/wifi/x/android/hardware/wifi/WifiDebugHostWakeReasonRxIcmpPacketDetails;->icmpPkt:I

    iput v2, v0, Lcom/android/server/wifi/WlanWakeReasonAndCounts;->icmp:I

    .line 1372
    iget v2, v1, Lcom/android/wifi/x/android/hardware/wifi/WifiDebugHostWakeReasonRxIcmpPacketDetails;->icmp6Pkt:I

    iput v2, v0, Lcom/android/server/wifi/WlanWakeReasonAndCounts;->icmp6:I

    .line 1373
    iget v2, v1, Lcom/android/wifi/x/android/hardware/wifi/WifiDebugHostWakeReasonRxIcmpPacketDetails;->icmp6Ra:I

    iput v2, v0, Lcom/android/server/wifi/WlanWakeReasonAndCounts;->icmp6Ra:I

    .line 1374
    iget v2, v1, Lcom/android/wifi/x/android/hardware/wifi/WifiDebugHostWakeReasonRxIcmpPacketDetails;->icmp6Na:I

    iput v2, v0, Lcom/android/server/wifi/WlanWakeReasonAndCounts;->icmp6Na:I

    .line 1375
    iget v1, v1, Lcom/android/wifi/x/android/hardware/wifi/WifiDebugHostWakeReasonRxIcmpPacketDetails;->icmp6Ns:I

    iput v1, v0, Lcom/android/server/wifi/WlanWakeReasonAndCounts;->icmp6Ns:I

    .line 1376
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/WifiDebugHostWakeReasonStats;->rxMulticastPkWakeDetails:Lcom/android/wifi/x/android/hardware/wifi/WifiDebugHostWakeReasonRxMulticastPacketDetails;

    iget v2, v1, Lcom/android/wifi/x/android/hardware/wifi/WifiDebugHostWakeReasonRxMulticastPacketDetails;->ipv4RxMulticastAddrCnt:I

    iput v2, v0, Lcom/android/server/wifi/WlanWakeReasonAndCounts;->ipv4RxMulticast:I

    .line 1377
    iget v2, v1, Lcom/android/wifi/x/android/hardware/wifi/WifiDebugHostWakeReasonRxMulticastPacketDetails;->ipv6RxMulticastAddrCnt:I

    iput v2, v0, Lcom/android/server/wifi/WlanWakeReasonAndCounts;->ipv6Multicast:I

    .line 1378
    iget v1, v1, Lcom/android/wifi/x/android/hardware/wifi/WifiDebugHostWakeReasonRxMulticastPacketDetails;->otherRxMulticastAddrCnt:I

    iput v1, v0, Lcom/android/server/wifi/WlanWakeReasonAndCounts;->otherRxMulticast:I

    .line 1379
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/WifiDebugHostWakeReasonStats;->cmdEventWakeCntPerType:[I

    iput-object v1, v0, Lcom/android/server/wifi/WlanWakeReasonAndCounts;->cmdEventWakeCntArray:[I

    .line 1380
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/WifiDebugHostWakeReasonStats;->driverFwLocalWakeCntPerType:[I

    iput-object p0, v0, Lcom/android/server/wifi/WlanWakeReasonAndCounts;->driverFWLocalWakeCntArray:[I

    return-object v0
.end method

.method private static halToFrameworkWifiBand(I)I
    .registers 5

    int-to-long v0, p0

    const-wide/16 v2, 0x1

    .line 1649
    invoke-static {v0, v1, v2, v3}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->bitmapContains(JJ)Z

    move-result p0

    const-wide/16 v2, 0x2

    .line 1652
    invoke-static {v0, v1, v2, v3}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->bitmapContains(JJ)Z

    move-result v2

    if-eqz v2, :cond_11

    or-int/lit8 p0, p0, 0x2

    :cond_11
    const-wide/16 v2, 0x4

    .line 1655
    invoke-static {v0, v1, v2, v3}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->bitmapContains(JJ)Z

    move-result v2

    if-eqz v2, :cond_1b

    or-int/lit8 p0, p0, 0x4

    :cond_1b
    const-wide/16 v2, 0x8

    .line 1658
    invoke-static {v0, v1, v2, v3}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->bitmapContains(JJ)Z

    move-result v2

    if-eqz v2, :cond_25

    or-int/lit8 p0, p0, 0x8

    :cond_25
    const-wide/16 v2, 0x10

    .line 1661
    invoke-static {v0, v1, v2, v3}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->bitmapContains(JJ)Z

    move-result v0

    if-eqz v0, :cond_2f

    or-int/lit8 p0, p0, 0x10

    :cond_2f
    return p0
.end method

.method private static halToFrameworkWifiChipCapabilities(Lcom/android/wifi/x/android/hardware/wifi/WifiChipCapabilities;)Lcom/android/server/wifi/hal/WifiChip$WifiChipCapabilities;
    .registers 4

    .line 1808
    new-instance v0, Lcom/android/server/wifi/hal/WifiChip$WifiChipCapabilities;

    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/WifiChipCapabilities;->maxMloAssociationLinkCount:I

    iget v2, p0, Lcom/android/wifi/x/android/hardware/wifi/WifiChipCapabilities;->maxMloStrLinkCount:I

    iget p0, p0, Lcom/android/wifi/x/android/hardware/wifi/WifiChipCapabilities;->maxConcurrentTdlsSessionCount:I

    invoke-direct {v0, v1, v2, p0}, Lcom/android/server/wifi/hal/WifiChip$WifiChipCapabilities;-><init>(III)V

    return-object v0
.end method

.method private handleIllegalArgumentException(Ljava/lang/IllegalArgumentException;Ljava/lang/String;)V
    .registers 3

    .line 1845
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " failed with illegal argument exception: "

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "WifiChipAidlImpl"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V
    .registers 4

    const/4 v0, 0x0

    .line 1836
    iput-object v0, p0, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->mWifiChip:Lcom/android/wifi/x/android/hardware/wifi/IWifiChip;

    .line 1837
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " failed with remote exception: "

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "WifiChipAidlImpl"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V
    .registers 3

    .line 1841
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " failed with service-specific exception: "

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "WifiChipAidlImpl"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private prepareApIfaceParams(ILjava/util/List;Z)Lcom/android/wifi/x/android/hardware/wifi/IWifiChip$ApIfaceParams;
    .registers 4

    .line 161
    new-instance p0, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip$ApIfaceParams;

    invoke-direct {p0}, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip$ApIfaceParams;-><init>()V

    .line 162
    iput p1, p0, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip$ApIfaceParams;->ifaceType:I

    .line 164
    invoke-static {p2}, Lcom/android/server/wifi/util/HalAidlUtil;->frameworkToHalOuiKeyedDataList(Ljava/util/List;)[Lcom/android/wifi/x/android/hardware/wifi/common/OuiKeyedData;

    move-result-object p1

    iput-object p1, p0, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip$ApIfaceParams;->vendorData:[Lcom/android/wifi/x/android/hardware/wifi/common/OuiKeyedData;

    .line 165
    iput-boolean p3, p0, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip$ApIfaceParams;->usesMlo:Z

    return-object p0
.end method

.method private static sarPowerBackoffRequired(Lcom/android/server/wifi/SarInfo;)Z
    .registers 3

    .line 1466
    iget-boolean v0, p0, Lcom/android/server/wifi/SarInfo;->sarSapSupported:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_a

    iget-boolean v0, p0, Lcom/android/server/wifi/SarInfo;->isWifiSapEnabled:Z

    if-eqz v0, :cond_a

    return v1

    .line 1469
    :cond_a
    iget-boolean v0, p0, Lcom/android/server/wifi/SarInfo;->sarVoiceCallSupported:Z

    if-eqz v0, :cond_17

    iget-boolean v0, p0, Lcom/android/server/wifi/SarInfo;->isVoiceCall:Z

    if-nez v0, :cond_16

    iget-boolean p0, p0, Lcom/android/server/wifi/SarInfo;->isEarPieceActive:Z

    if-eqz p0, :cond_17

    :cond_16
    return v1

    :cond_17
    const/4 p0, 0x0

    return p0
.end method


# virtual methods
.method public configureChip(I)Z
    .registers 5

    .line 111
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x0

    .line 113
    :try_start_4
    const-string v2, "configureChip"

    invoke-direct {p0, v2}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->checkIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v2
    :try_end_a
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_a} :catch_1a
    .catch Landroid/os/ServiceSpecificException; {:try_start_4 .. :try_end_a} :catch_18
    .catchall {:try_start_4 .. :try_end_a} :catchall_e

    if-nez v2, :cond_10

    :try_start_c
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_c .. :try_end_d} :catchall_e

    return v1

    :catchall_e
    move-exception p0

    goto :goto_29

    .line 114
    :cond_10
    :try_start_10
    iget-object v2, p0, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->mWifiChip:Lcom/android/wifi/x/android/hardware/wifi/IWifiChip;

    invoke-interface {v2, p1}, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip;->configureChip(I)V
    :try_end_15
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_15} :catch_1a
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_15} :catch_18
    .catchall {:try_start_10 .. :try_end_15} :catchall_e

    const/4 p0, 0x1

    .line 115
    :try_start_16
    monitor-exit v0

    return p0

    :catch_18
    move-exception p1

    goto :goto_1c

    :catch_1a
    move-exception p1

    goto :goto_22

    .line 119
    :goto_1c
    const-string v2, "configureChip"

    invoke-direct {p0, p1, v2}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_27

    .line 117
    :goto_22
    const-string v2, "configureChip"

    invoke-direct {p0, p1, v2}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 121
    :goto_27
    monitor-exit v0

    return v1

    .line 122
    :goto_29
    monitor-exit v0
    :try_end_2a
    .catchall {:try_start_16 .. :try_end_2a} :catchall_e

    throw p0
.end method

.method public createApIface(Ljava/util/List;)Lcom/android/server/wifi/hal/WifiApIface;
    .registers 7

    .line 132
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x0

    .line 134
    :try_start_4
    const-string v2, "createApIface"

    invoke-direct {p0, v2}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->checkIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v2
    :try_end_a
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_a} :catch_26
    .catch Landroid/os/ServiceSpecificException; {:try_start_4 .. :try_end_a} :catch_24
    .catchall {:try_start_4 .. :try_end_a} :catchall_e

    if-nez v2, :cond_10

    :try_start_c
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_c .. :try_end_d} :catchall_e

    return-object v1

    :catchall_e
    move-exception p0

    goto :goto_5a

    :cond_10
    const/4 v2, 0x3

    .line 136
    :try_start_11
    invoke-static {v2}, Lcom/android/server/wifi/hal/WifiHalAidlImpl;->isServiceVersionAtLeast(I)Z

    move-result v2

    const/4 v3, 0x1

    if-eqz v2, :cond_28

    .line 137
    iget-object v2, p0, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->mWifiChip:Lcom/android/wifi/x/android/hardware/wifi/IWifiChip;

    const/4 v4, 0x0

    invoke-direct {p0, v3, p1, v4}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->prepareApIfaceParams(ILjava/util/List;Z)Lcom/android/wifi/x/android/hardware/wifi/IWifiChip$ApIfaceParams;

    move-result-object p1

    invoke-interface {v2, p1}, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip;->createApOrBridgedApIfaceWithParams(Lcom/android/wifi/x/android/hardware/wifi/IWifiChip$ApIfaceParams;)Lcom/android/wifi/x/android/hardware/wifi/IWifiApIface;

    move-result-object p1

    goto :goto_46

    :catch_24
    move-exception p1

    goto :goto_4d

    :catch_26
    move-exception p1

    goto :goto_53

    :cond_28
    const/4 v2, 0x2

    .line 140
    invoke-static {v2}, Lcom/android/server/wifi/hal/WifiHalAidlImpl;->isServiceVersionAtLeast(I)Z

    move-result v2

    if-eqz v2, :cond_40

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_40

    .line 142
    invoke-static {p1}, Lcom/android/server/wifi/util/HalAidlUtil;->frameworkToHalOuiKeyedDataList(Ljava/util/List;)[Lcom/android/wifi/x/android/hardware/wifi/common/OuiKeyedData;

    move-result-object p1

    .line 143
    iget-object v2, p0, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->mWifiChip:Lcom/android/wifi/x/android/hardware/wifi/IWifiChip;

    invoke-interface {v2, v3, p1}, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip;->createApOrBridgedApIface(I[Lcom/android/wifi/x/android/hardware/wifi/common/OuiKeyedData;)Lcom/android/wifi/x/android/hardware/wifi/IWifiApIface;

    move-result-object p1

    goto :goto_46

    .line 146
    :cond_40
    iget-object p1, p0, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->mWifiChip:Lcom/android/wifi/x/android/hardware/wifi/IWifiChip;

    invoke-interface {p1}, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip;->createApIface()Lcom/android/wifi/x/android/hardware/wifi/IWifiApIface;

    move-result-object p1

    .line 148
    :goto_46
    new-instance v2, Lcom/android/server/wifi/hal/WifiApIface;

    invoke-direct {v2, p1}, Lcom/android/server/wifi/hal/WifiApIface;-><init>(Lcom/android/wifi/x/android/hardware/wifi/IWifiApIface;)V
    :try_end_4b
    .catch Landroid/os/RemoteException; {:try_start_11 .. :try_end_4b} :catch_26
    .catch Landroid/os/ServiceSpecificException; {:try_start_11 .. :try_end_4b} :catch_24
    .catchall {:try_start_11 .. :try_end_4b} :catchall_e

    :try_start_4b
    monitor-exit v0

    return-object v2

    .line 152
    :goto_4d
    const-string v2, "createApIface"

    invoke-direct {p0, p1, v2}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_58

    .line 150
    :goto_53
    const-string v2, "createApIface"

    invoke-direct {p0, p1, v2}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 154
    :goto_58
    monitor-exit v0

    return-object v1

    .line 155
    :goto_5a
    monitor-exit v0
    :try_end_5b
    .catchall {:try_start_4b .. :try_end_5b} :catchall_e

    throw p0
.end method

.method public createBridgedApIface(Ljava/util/List;Z)Lcom/android/server/wifi/hal/WifiApIface;
    .registers 7

    .line 177
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x0

    .line 179
    :try_start_4
    const-string v2, "createBridgedApIface"

    invoke-direct {p0, v2}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->checkIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v2
    :try_end_a
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_a} :catch_25
    .catch Landroid/os/ServiceSpecificException; {:try_start_4 .. :try_end_a} :catch_23
    .catchall {:try_start_4 .. :try_end_a} :catchall_e

    if-nez v2, :cond_10

    :try_start_c
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_c .. :try_end_d} :catchall_e

    return-object v1

    :catchall_e
    move-exception p0

    goto :goto_58

    :cond_10
    const/4 v2, 0x3

    .line 181
    :try_start_11
    invoke-static {v2}, Lcom/android/server/wifi/hal/WifiHalAidlImpl;->isServiceVersionAtLeast(I)Z

    move-result v2

    const/4 v3, 0x2

    if-eqz v2, :cond_27

    .line 182
    iget-object v2, p0, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->mWifiChip:Lcom/android/wifi/x/android/hardware/wifi/IWifiChip;

    invoke-direct {p0, v3, p1, p2}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->prepareApIfaceParams(ILjava/util/List;Z)Lcom/android/wifi/x/android/hardware/wifi/IWifiChip$ApIfaceParams;

    move-result-object p1

    invoke-interface {v2, p1}, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip;->createApOrBridgedApIfaceWithParams(Lcom/android/wifi/x/android/hardware/wifi/IWifiChip$ApIfaceParams;)Lcom/android/wifi/x/android/hardware/wifi/IWifiApIface;

    move-result-object p1

    goto :goto_44

    :catch_23
    move-exception p1

    goto :goto_4b

    :catch_25
    move-exception p1

    goto :goto_51

    .line 185
    :cond_27
    invoke-static {v3}, Lcom/android/server/wifi/hal/WifiHalAidlImpl;->isServiceVersionAtLeast(I)Z

    move-result p2

    if-eqz p2, :cond_3e

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_3e

    .line 187
    invoke-static {p1}, Lcom/android/server/wifi/util/HalAidlUtil;->frameworkToHalOuiKeyedDataList(Ljava/util/List;)[Lcom/android/wifi/x/android/hardware/wifi/common/OuiKeyedData;

    move-result-object p1

    .line 188
    iget-object p2, p0, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->mWifiChip:Lcom/android/wifi/x/android/hardware/wifi/IWifiChip;

    invoke-interface {p2, v3, p1}, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip;->createApOrBridgedApIface(I[Lcom/android/wifi/x/android/hardware/wifi/common/OuiKeyedData;)Lcom/android/wifi/x/android/hardware/wifi/IWifiApIface;

    move-result-object p1

    goto :goto_44

    .line 191
    :cond_3e
    iget-object p1, p0, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->mWifiChip:Lcom/android/wifi/x/android/hardware/wifi/IWifiChip;

    invoke-interface {p1}, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip;->createBridgedApIface()Lcom/android/wifi/x/android/hardware/wifi/IWifiApIface;

    move-result-object p1

    .line 193
    :goto_44
    new-instance p2, Lcom/android/server/wifi/hal/WifiApIface;

    invoke-direct {p2, p1}, Lcom/android/server/wifi/hal/WifiApIface;-><init>(Lcom/android/wifi/x/android/hardware/wifi/IWifiApIface;)V
    :try_end_49
    .catch Landroid/os/RemoteException; {:try_start_11 .. :try_end_49} :catch_25
    .catch Landroid/os/ServiceSpecificException; {:try_start_11 .. :try_end_49} :catch_23
    .catchall {:try_start_11 .. :try_end_49} :catchall_e

    :try_start_49
    monitor-exit v0

    return-object p2

    .line 197
    :goto_4b
    const-string p2, "createBridgedApIface"

    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_56

    .line 195
    :goto_51
    const-string p2, "createBridgedApIface"

    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 199
    :goto_56
    monitor-exit v0

    return-object v1

    .line 200
    :goto_58
    monitor-exit v0
    :try_end_59
    .catchall {:try_start_49 .. :try_end_59} :catchall_e

    throw p0
.end method

.method public createNanIface()Lcom/android/server/wifi/hal/WifiNanIface;
    .registers 5

    .line 210
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x0

    .line 212
    :try_start_4
    const-string v2, "createNanIface"

    invoke-direct {p0, v2}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->checkIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v2
    :try_end_a
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_a} :catch_1f
    .catch Landroid/os/ServiceSpecificException; {:try_start_4 .. :try_end_a} :catch_1d
    .catchall {:try_start_4 .. :try_end_a} :catchall_e

    if-nez v2, :cond_10

    :try_start_c
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_c .. :try_end_d} :catchall_e

    return-object v1

    :catchall_e
    move-exception p0

    goto :goto_2e

    .line 213
    :cond_10
    :try_start_10
    iget-object v2, p0, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->mWifiChip:Lcom/android/wifi/x/android/hardware/wifi/IWifiChip;

    invoke-interface {v2}, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip;->createNanIface()Lcom/android/wifi/x/android/hardware/wifi/IWifiNanIface;

    move-result-object v2

    .line 214
    new-instance v3, Lcom/android/server/wifi/hal/WifiNanIface;

    invoke-direct {v3, v2}, Lcom/android/server/wifi/hal/WifiNanIface;-><init>(Lcom/android/wifi/x/android/hardware/wifi/IWifiNanIface;)V
    :try_end_1b
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_1b} :catch_1f
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_1b} :catch_1d
    .catchall {:try_start_10 .. :try_end_1b} :catchall_e

    :try_start_1b
    monitor-exit v0

    return-object v3

    :catch_1d
    move-exception v2

    goto :goto_21

    :catch_1f
    move-exception v2

    goto :goto_27

    .line 218
    :goto_21
    const-string v3, "createNanIface"

    invoke-direct {p0, v2, v3}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_2c

    .line 216
    :goto_27
    const-string v3, "createNanIface"

    invoke-direct {p0, v2, v3}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 220
    :goto_2c
    monitor-exit v0

    return-object v1

    .line 221
    :goto_2e
    monitor-exit v0
    :try_end_2f
    .catchall {:try_start_1b .. :try_end_2f} :catchall_e

    throw p0
.end method

.method public createP2pIface()Lcom/android/server/wifi/hal/WifiP2pIface;
    .registers 5

    .line 231
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x0

    .line 233
    :try_start_4
    const-string v2, "createP2pIface"

    invoke-direct {p0, v2}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->checkIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v2
    :try_end_a
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_a} :catch_1f
    .catch Landroid/os/ServiceSpecificException; {:try_start_4 .. :try_end_a} :catch_1d
    .catchall {:try_start_4 .. :try_end_a} :catchall_e

    if-nez v2, :cond_10

    :try_start_c
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_c .. :try_end_d} :catchall_e

    return-object v1

    :catchall_e
    move-exception p0

    goto :goto_2e

    .line 234
    :cond_10
    :try_start_10
    iget-object v2, p0, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->mWifiChip:Lcom/android/wifi/x/android/hardware/wifi/IWifiChip;

    invoke-interface {v2}, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip;->createP2pIface()Lcom/android/wifi/x/android/hardware/wifi/IWifiP2pIface;

    move-result-object v2

    .line 235
    new-instance v3, Lcom/android/server/wifi/hal/WifiP2pIface;

    invoke-direct {v3, v2}, Lcom/android/server/wifi/hal/WifiP2pIface;-><init>(Lcom/android/wifi/x/android/hardware/wifi/IWifiP2pIface;)V
    :try_end_1b
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_1b} :catch_1f
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_1b} :catch_1d
    .catchall {:try_start_10 .. :try_end_1b} :catchall_e

    :try_start_1b
    monitor-exit v0

    return-object v3

    :catch_1d
    move-exception v2

    goto :goto_21

    :catch_1f
    move-exception v2

    goto :goto_27

    .line 239
    :goto_21
    const-string v3, "createP2pIface"

    invoke-direct {p0, v2, v3}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_2c

    .line 237
    :goto_27
    const-string v3, "createP2pIface"

    invoke-direct {p0, v2, v3}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 241
    :goto_2c
    monitor-exit v0

    return-object v1

    .line 242
    :goto_2e
    monitor-exit v0
    :try_end_2f
    .catchall {:try_start_1b .. :try_end_2f} :catchall_e

    throw p0
.end method

.method public createRttController()Lcom/android/server/wifi/hal/WifiRttController;
    .registers 5

    .line 252
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x0

    .line 254
    :try_start_4
    const-string v2, "createRttController"

    invoke-direct {p0, v2}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->checkIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v2
    :try_end_a
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_a} :catch_1f
    .catch Landroid/os/ServiceSpecificException; {:try_start_4 .. :try_end_a} :catch_1d
    .catchall {:try_start_4 .. :try_end_a} :catchall_e

    if-nez v2, :cond_10

    :try_start_c
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_c .. :try_end_d} :catchall_e

    return-object v1

    :catchall_e
    move-exception p0

    goto :goto_2e

    .line 255
    :cond_10
    :try_start_10
    iget-object v2, p0, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->mWifiChip:Lcom/android/wifi/x/android/hardware/wifi/IWifiChip;

    invoke-interface {v2, v1}, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip;->createRttController(Lcom/android/wifi/x/android/hardware/wifi/IWifiStaIface;)Lcom/android/wifi/x/android/hardware/wifi/IWifiRttController;

    move-result-object v2

    .line 256
    new-instance v3, Lcom/android/server/wifi/hal/WifiRttController;

    invoke-direct {v3, v2}, Lcom/android/server/wifi/hal/WifiRttController;-><init>(Lcom/android/wifi/x/android/hardware/wifi/IWifiRttController;)V
    :try_end_1b
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_1b} :catch_1f
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_1b} :catch_1d
    .catchall {:try_start_10 .. :try_end_1b} :catchall_e

    :try_start_1b
    monitor-exit v0

    return-object v3

    :catch_1d
    move-exception v2

    goto :goto_21

    :catch_1f
    move-exception v2

    goto :goto_27

    .line 260
    :goto_21
    const-string v3, "createRttController"

    invoke-direct {p0, v2, v3}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_2c

    .line 258
    :goto_27
    const-string v3, "createRttController"

    invoke-direct {p0, v2, v3}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 262
    :goto_2c
    monitor-exit v0

    return-object v1

    .line 263
    :goto_2e
    monitor-exit v0
    :try_end_2f
    .catchall {:try_start_1b .. :try_end_2f} :catchall_e

    throw p0
.end method

.method public createStaIface()Lcom/android/server/wifi/hal/WifiStaIface;
    .registers 7

    .line 273
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x0

    .line 275
    :try_start_4
    const-string v2, "createStaIface"

    invoke-direct {p0, v2}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->checkIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v2
    :try_end_a
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_a} :catch_23
    .catch Landroid/os/ServiceSpecificException; {:try_start_4 .. :try_end_a} :catch_21
    .catchall {:try_start_4 .. :try_end_a} :catchall_e

    if-nez v2, :cond_10

    :try_start_c
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_c .. :try_end_d} :catchall_e

    return-object v1

    :catchall_e
    move-exception p0

    goto :goto_32

    .line 276
    :cond_10
    :try_start_10
    iget-object v2, p0, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->mWifiChip:Lcom/android/wifi/x/android/hardware/wifi/IWifiChip;

    invoke-interface {v2}, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip;->createStaIface()Lcom/android/wifi/x/android/hardware/wifi/IWifiStaIface;

    move-result-object v2

    .line 277
    new-instance v3, Lcom/android/server/wifi/hal/WifiStaIface;

    iget-object v4, p0, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->mContext:Landroid/content/Context;

    iget-object v5, p0, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->mSsidTranslator:Lcom/android/server/wifi/SsidTranslator;

    invoke-direct {v3, v2, v4, v5}, Lcom/android/server/wifi/hal/WifiStaIface;-><init>(Lcom/android/wifi/x/android/hardware/wifi/IWifiStaIface;Landroid/content/Context;Lcom/android/server/wifi/SsidTranslator;)V
    :try_end_1f
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_1f} :catch_23
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_1f} :catch_21
    .catchall {:try_start_10 .. :try_end_1f} :catchall_e

    :try_start_1f
    monitor-exit v0

    return-object v3

    :catch_21
    move-exception v2

    goto :goto_25

    :catch_23
    move-exception v2

    goto :goto_2b

    .line 281
    :goto_25
    const-string v3, "createStaIface"

    invoke-direct {p0, v2, v3}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_30

    .line 279
    :goto_2b
    const-string v3, "createStaIface"

    invoke-direct {p0, v2, v3}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 283
    :goto_30
    monitor-exit v0

    return-object v1

    .line 284
    :goto_32
    monitor-exit v0
    :try_end_33
    .catchall {:try_start_1f .. :try_end_33} :catchall_e

    throw p0
.end method

.method public enableDebugErrorAlerts(Z)Z
    .registers 5

    .line 293
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x0

    .line 295
    :try_start_4
    const-string v2, "enableDebugErrorAlerts"

    invoke-direct {p0, v2}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->checkIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v2
    :try_end_a
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_a} :catch_1a
    .catch Landroid/os/ServiceSpecificException; {:try_start_4 .. :try_end_a} :catch_18
    .catchall {:try_start_4 .. :try_end_a} :catchall_e

    if-nez v2, :cond_10

    :try_start_c
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_c .. :try_end_d} :catchall_e

    return v1

    :catchall_e
    move-exception p0

    goto :goto_29

    .line 296
    :cond_10
    :try_start_10
    iget-object v2, p0, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->mWifiChip:Lcom/android/wifi/x/android/hardware/wifi/IWifiChip;

    invoke-interface {v2, p1}, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip;->enableDebugErrorAlerts(Z)V
    :try_end_15
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_15} :catch_1a
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_15} :catch_18
    .catchall {:try_start_10 .. :try_end_15} :catchall_e

    const/4 p0, 0x1

    .line 297
    :try_start_16
    monitor-exit v0

    return p0

    :catch_18
    move-exception p1

    goto :goto_1c

    :catch_1a
    move-exception p1

    goto :goto_22

    .line 301
    :goto_1c
    const-string v2, "enableDebugErrorAlerts"

    invoke-direct {p0, p1, v2}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_27

    .line 299
    :goto_22
    const-string v2, "enableDebugErrorAlerts"

    invoke-direct {p0, p1, v2}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 303
    :goto_27
    monitor-exit v0

    return v1

    .line 304
    :goto_29
    monitor-exit v0
    :try_end_2a
    .catchall {:try_start_16 .. :try_end_2a} :catchall_e

    throw p0
.end method

.method public enableStaChannelForPeerNetwork(ZZ)Z
    .registers 6

    .line 1162
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x0

    .line 1164
    :try_start_4
    const-string v2, "enableStaChannelForPeerNetwork"

    invoke-direct {p0, v2}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->checkIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v2
    :try_end_a
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_a} :catch_1e
    .catch Landroid/os/ServiceSpecificException; {:try_start_4 .. :try_end_a} :catch_1c
    .catchall {:try_start_4 .. :try_end_a} :catchall_e

    if-nez v2, :cond_10

    :try_start_c
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_c .. :try_end_d} :catchall_e

    return v1

    :catchall_e
    move-exception p0

    goto :goto_2d

    :cond_10
    if-eqz p2, :cond_14

    or-int/lit8 p1, p1, 0x2

    .line 1172
    :cond_14
    :try_start_14
    iget-object p2, p0, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->mWifiChip:Lcom/android/wifi/x/android/hardware/wifi/IWifiChip;

    invoke-interface {p2, p1}, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip;->enableStaChannelForPeerNetwork(I)V
    :try_end_19
    .catch Landroid/os/RemoteException; {:try_start_14 .. :try_end_19} :catch_1e
    .catch Landroid/os/ServiceSpecificException; {:try_start_14 .. :try_end_19} :catch_1c
    .catchall {:try_start_14 .. :try_end_19} :catchall_e

    const/4 p0, 0x1

    .line 1173
    :try_start_1a
    monitor-exit v0

    return p0

    :catch_1c
    move-exception p1

    goto :goto_20

    :catch_1e
    move-exception p1

    goto :goto_26

    .line 1177
    :goto_20
    const-string p2, "enableStaChannelForPeerNetwork"

    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_2b

    .line 1175
    :goto_26
    const-string p2, "enableStaChannelForPeerNetwork"

    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 1179
    :goto_2b
    monitor-exit v0

    return v1

    .line 1180
    :goto_2d
    monitor-exit v0
    :try_end_2e
    .catchall {:try_start_1a .. :try_end_2e} :catchall_e

    throw p0
.end method

.method public flushRingBufferToFile()Z
    .registers 5

    .line 313
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x0

    .line 315
    :try_start_4
    const-string v2, "flushRingBufferToFile"

    invoke-direct {p0, v2}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->checkIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v2
    :try_end_a
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_a} :catch_1a
    .catch Landroid/os/ServiceSpecificException; {:try_start_4 .. :try_end_a} :catch_18
    .catchall {:try_start_4 .. :try_end_a} :catchall_e

    if-nez v2, :cond_10

    :try_start_c
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_c .. :try_end_d} :catchall_e

    return v1

    :catchall_e
    move-exception p0

    goto :goto_29

    .line 316
    :cond_10
    :try_start_10
    iget-object v2, p0, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->mWifiChip:Lcom/android/wifi/x/android/hardware/wifi/IWifiChip;

    invoke-interface {v2}, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip;->flushRingBufferToFile()V
    :try_end_15
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_15} :catch_1a
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_15} :catch_18
    .catchall {:try_start_10 .. :try_end_15} :catchall_e

    const/4 p0, 0x1

    .line 317
    :try_start_16
    monitor-exit v0

    return p0

    :catch_18
    move-exception v2

    goto :goto_1c

    :catch_1a
    move-exception v2

    goto :goto_22

    .line 321
    :goto_1c
    const-string v3, "flushRingBufferToFile"

    invoke-direct {p0, v2, v3}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_27

    .line 319
    :goto_22
    const-string v3, "flushRingBufferToFile"

    invoke-direct {p0, v2, v3}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 323
    :goto_27
    monitor-exit v0

    return v1

    .line 324
    :goto_29
    monitor-exit v0
    :try_end_2a
    .catchall {:try_start_16 .. :try_end_2a} :catchall_e

    throw p0
.end method

.method public forceDumpToDebugRingBuffer(Ljava/lang/String;)Z
    .registers 5

    .line 333
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x0

    .line 335
    :try_start_4
    const-string v2, "forceDumpToDebugRingBuffer"

    invoke-direct {p0, v2}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->checkIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v2
    :try_end_a
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_a} :catch_1a
    .catch Landroid/os/ServiceSpecificException; {:try_start_4 .. :try_end_a} :catch_18
    .catchall {:try_start_4 .. :try_end_a} :catchall_e

    if-nez v2, :cond_10

    :try_start_c
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_c .. :try_end_d} :catchall_e

    return v1

    :catchall_e
    move-exception p0

    goto :goto_29

    .line 336
    :cond_10
    :try_start_10
    iget-object v2, p0, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->mWifiChip:Lcom/android/wifi/x/android/hardware/wifi/IWifiChip;

    invoke-interface {v2, p1}, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip;->forceDumpToDebugRingBuffer(Ljava/lang/String;)V
    :try_end_15
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_15} :catch_1a
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_15} :catch_18
    .catchall {:try_start_10 .. :try_end_15} :catchall_e

    const/4 p0, 0x1

    .line 337
    :try_start_16
    monitor-exit v0

    return p0

    :catch_18
    move-exception p1

    goto :goto_1c

    :catch_1a
    move-exception p1

    goto :goto_22

    .line 341
    :goto_1c
    const-string v2, "forceDumpToDebugRingBuffer"

    invoke-direct {p0, p1, v2}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_27

    .line 339
    :goto_22
    const-string v2, "forceDumpToDebugRingBuffer"

    invoke-direct {p0, p1, v2}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 343
    :goto_27
    monitor-exit v0

    return v1

    .line 344
    :goto_29
    monitor-exit v0
    :try_end_2a
    .catchall {:try_start_16 .. :try_end_2a} :catchall_e

    throw p0
.end method

.method public getApIface(Ljava/lang/String;)Lcom/android/server/wifi/hal/WifiApIface;
    .registers 5

    .line 354
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x0

    .line 356
    :try_start_4
    const-string v2, "getApIface"

    invoke-direct {p0, v2}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->checkIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v2
    :try_end_a
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_a} :catch_1f
    .catch Landroid/os/ServiceSpecificException; {:try_start_4 .. :try_end_a} :catch_1d
    .catchall {:try_start_4 .. :try_end_a} :catchall_e

    if-nez v2, :cond_10

    :try_start_c
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_c .. :try_end_d} :catchall_e

    return-object v1

    :catchall_e
    move-exception p0

    goto :goto_2e

    .line 357
    :cond_10
    :try_start_10
    iget-object v2, p0, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->mWifiChip:Lcom/android/wifi/x/android/hardware/wifi/IWifiChip;

    invoke-interface {v2, p1}, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip;->getApIface(Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/IWifiApIface;

    move-result-object p1

    .line 358
    new-instance v2, Lcom/android/server/wifi/hal/WifiApIface;

    invoke-direct {v2, p1}, Lcom/android/server/wifi/hal/WifiApIface;-><init>(Lcom/android/wifi/x/android/hardware/wifi/IWifiApIface;)V
    :try_end_1b
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_1b} :catch_1f
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_1b} :catch_1d
    .catchall {:try_start_10 .. :try_end_1b} :catchall_e

    :try_start_1b
    monitor-exit v0

    return-object v2

    :catch_1d
    move-exception p1

    goto :goto_21

    :catch_1f
    move-exception p1

    goto :goto_27

    .line 362
    :goto_21
    const-string v2, "getApIface"

    invoke-direct {p0, p1, v2}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_2c

    .line 360
    :goto_27
    const-string v2, "getApIface"

    invoke-direct {p0, p1, v2}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 364
    :goto_2c
    monitor-exit v0

    return-object v1

    .line 365
    :goto_2e
    monitor-exit v0
    :try_end_2f
    .catchall {:try_start_1b .. :try_end_2f} :catchall_e

    throw p0
.end method

.method public getApIfaceNames()Ljava/util/List;
    .registers 5

    .line 375
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x0

    .line 377
    :try_start_4
    const-string v2, "getApIfaceNames"

    invoke-direct {p0, v2}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->checkIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v2
    :try_end_a
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_a} :catch_1e
    .catch Landroid/os/ServiceSpecificException; {:try_start_4 .. :try_end_a} :catch_1c
    .catchall {:try_start_4 .. :try_end_a} :catchall_e

    if-nez v2, :cond_10

    :try_start_c
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_c .. :try_end_d} :catchall_e

    return-object v1

    :catchall_e
    move-exception p0

    goto :goto_2d

    .line 378
    :cond_10
    :try_start_10
    iget-object v2, p0, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->mWifiChip:Lcom/android/wifi/x/android/hardware/wifi/IWifiChip;

    invoke-interface {v2}, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip;->getApIfaceNames()[Ljava/lang/String;

    move-result-object v2

    .line 379
    invoke-static {v2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0
    :try_end_1a
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_1a} :catch_1e
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_1a} :catch_1c
    .catchall {:try_start_10 .. :try_end_1a} :catchall_e

    :try_start_1a
    monitor-exit v0

    return-object p0

    :catch_1c
    move-exception v2

    goto :goto_20

    :catch_1e
    move-exception v2

    goto :goto_26

    .line 383
    :goto_20
    const-string v3, "getApIfaceNames"

    invoke-direct {p0, v2, v3}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_2b

    .line 381
    :goto_26
    const-string v3, "getApIfaceNames"

    invoke-direct {p0, v2, v3}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 385
    :goto_2b
    monitor-exit v0

    return-object v1

    .line 386
    :goto_2d
    monitor-exit v0
    :try_end_2e
    .catchall {:try_start_1a .. :try_end_2e} :catchall_e

    throw p0
.end method

.method public getAvailableModes()Ljava/util/List;
    .registers 5

    .line 396
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x0

    .line 398
    :try_start_4
    const-string v2, "getAvailableModes"

    invoke-direct {p0, v2}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->checkIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v2
    :try_end_a
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_a} :catch_1e
    .catch Landroid/os/ServiceSpecificException; {:try_start_4 .. :try_end_a} :catch_1c
    .catchall {:try_start_4 .. :try_end_a} :catchall_e

    if-nez v2, :cond_10

    :try_start_c
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_c .. :try_end_d} :catchall_e

    return-object v1

    :catchall_e
    move-exception p0

    goto :goto_2d

    .line 399
    :cond_10
    :try_start_10
    iget-object v2, p0, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->mWifiChip:Lcom/android/wifi/x/android/hardware/wifi/IWifiChip;

    invoke-interface {v2}, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip;->getAvailableModes()[Lcom/android/wifi/x/android/hardware/wifi/IWifiChip$ChipMode;

    move-result-object v2

    .line 400
    invoke-static {v2}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->halToFrameworkChipModeList([Lcom/android/wifi/x/android/hardware/wifi/IWifiChip$ChipMode;)Ljava/util/List;

    move-result-object p0
    :try_end_1a
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_1a} :catch_1e
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_1a} :catch_1c
    .catchall {:try_start_10 .. :try_end_1a} :catchall_e

    :try_start_1a
    monitor-exit v0

    return-object p0

    :catch_1c
    move-exception v2

    goto :goto_20

    :catch_1e
    move-exception v2

    goto :goto_26

    .line 404
    :goto_20
    const-string v3, "getAvailableModes"

    invoke-direct {p0, v2, v3}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_2b

    .line 402
    :goto_26
    const-string v3, "getAvailableModes"

    invoke-direct {p0, v2, v3}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 406
    :goto_2b
    monitor-exit v0

    return-object v1

    .line 407
    :goto_2d
    monitor-exit v0
    :try_end_2e
    .catchall {:try_start_1a .. :try_end_2e} :catchall_e

    throw p0
.end method

.method public getCapabilitiesAfterIfacesExist()Lcom/android/server/wifi/hal/WifiChip$Response;
    .registers 2

    .line 425
    const-string v0, "getCapabilitiesAfterIfacesExist"

    invoke-direct {p0, v0}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->getCapabilitiesInternal(Ljava/lang/String;)Lcom/android/server/wifi/hal/WifiChip$Response;

    move-result-object p0

    return-object p0
.end method

.method public getCapabilitiesBeforeIfacesExist()Lcom/android/server/wifi/hal/WifiChip$Response;
    .registers 2

    .line 416
    const-string v0, "getCapabilitiesBeforeIfacesExist"

    invoke-direct {p0, v0}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->getCapabilitiesInternal(Ljava/lang/String;)Lcom/android/server/wifi/hal/WifiChip$Response;

    move-result-object p0

    return-object p0
.end method

.method public getDebugHostWakeReasonStats()Lcom/android/server/wifi/WlanWakeReasonAndCounts;
    .registers 5

    .line 457
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x0

    .line 459
    :try_start_4
    const-string v2, "getDebugHostWakeReasonStats"

    invoke-direct {p0, v2}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->checkIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v2
    :try_end_a
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_a} :catch_1e
    .catch Landroid/os/ServiceSpecificException; {:try_start_4 .. :try_end_a} :catch_1c
    .catchall {:try_start_4 .. :try_end_a} :catchall_e

    if-nez v2, :cond_10

    :try_start_c
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_c .. :try_end_d} :catchall_e

    return-object v1

    :catchall_e
    move-exception p0

    goto :goto_2d

    .line 460
    :cond_10
    :try_start_10
    iget-object v2, p0, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->mWifiChip:Lcom/android/wifi/x/android/hardware/wifi/IWifiChip;

    invoke-interface {v2}, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip;->getDebugHostWakeReasonStats()Lcom/android/wifi/x/android/hardware/wifi/WifiDebugHostWakeReasonStats;

    move-result-object v2

    .line 461
    invoke-static {v2}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->halToFrameworkWakeReasons(Lcom/android/wifi/x/android/hardware/wifi/WifiDebugHostWakeReasonStats;)Lcom/android/server/wifi/WlanWakeReasonAndCounts;

    move-result-object p0
    :try_end_1a
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_1a} :catch_1e
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_1a} :catch_1c
    .catchall {:try_start_10 .. :try_end_1a} :catchall_e

    :try_start_1a
    monitor-exit v0

    return-object p0

    :catch_1c
    move-exception v2

    goto :goto_20

    :catch_1e
    move-exception v2

    goto :goto_26

    .line 465
    :goto_20
    const-string v3, "getDebugHostWakeReasonStats"

    invoke-direct {p0, v2, v3}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_2b

    .line 463
    :goto_26
    const-string v3, "getDebugHostWakeReasonStats"

    invoke-direct {p0, v2, v3}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 467
    :goto_2b
    monitor-exit v0

    return-object v1

    .line 468
    :goto_2d
    monitor-exit v0
    :try_end_2e
    .catchall {:try_start_1a .. :try_end_2e} :catchall_e

    throw p0
.end method

.method public getDebugRingBuffersStatus()Ljava/util/List;
    .registers 5

    .line 478
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x0

    .line 480
    :try_start_4
    const-string v2, "getDebugRingBuffersStatus"

    invoke-direct {p0, v2}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->checkIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v2
    :try_end_a
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_a} :catch_20
    .catch Landroid/os/ServiceSpecificException; {:try_start_4 .. :try_end_a} :catch_1e
    .catch Ljava/lang/IllegalArgumentException; {:try_start_4 .. :try_end_a} :catch_1c
    .catchall {:try_start_4 .. :try_end_a} :catchall_e

    if-nez v2, :cond_10

    :try_start_c
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_c .. :try_end_d} :catchall_e

    return-object v1

    :catchall_e
    move-exception p0

    goto :goto_35

    .line 481
    :cond_10
    :try_start_10
    iget-object v2, p0, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->mWifiChip:Lcom/android/wifi/x/android/hardware/wifi/IWifiChip;

    invoke-interface {v2}, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip;->getDebugRingBuffersStatus()[Lcom/android/wifi/x/android/hardware/wifi/WifiDebugRingBufferStatus;

    move-result-object v2

    .line 482
    invoke-static {v2}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->halToFrameworkRingBufferStatusList([Lcom/android/wifi/x/android/hardware/wifi/WifiDebugRingBufferStatus;)Ljava/util/List;

    move-result-object p0
    :try_end_1a
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_1a} :catch_20
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_1a} :catch_1e
    .catch Ljava/lang/IllegalArgumentException; {:try_start_10 .. :try_end_1a} :catch_1c
    .catchall {:try_start_10 .. :try_end_1a} :catchall_e

    :try_start_1a
    monitor-exit v0

    return-object p0

    :catch_1c
    move-exception v2

    goto :goto_22

    :catch_1e
    move-exception v2

    goto :goto_28

    :catch_20
    move-exception v2

    goto :goto_2e

    .line 488
    :goto_22
    const-string v3, "getDebugRingBuffersStatus"

    invoke-direct {p0, v2, v3}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->handleIllegalArgumentException(Ljava/lang/IllegalArgumentException;Ljava/lang/String;)V

    goto :goto_33

    .line 486
    :goto_28
    const-string v3, "getDebugRingBuffersStatus"

    invoke-direct {p0, v2, v3}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_33

    .line 484
    :goto_2e
    const-string v3, "getDebugRingBuffersStatus"

    invoke-direct {p0, v2, v3}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 490
    :goto_33
    monitor-exit v0

    return-object v1

    .line 491
    :goto_35
    monitor-exit v0
    :try_end_36
    .catchall {:try_start_1a .. :try_end_36} :catchall_e

    throw p0
.end method

.method public getId()I
    .registers 5

    .line 500
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, -0x1

    .line 502
    :try_start_4
    const-string v2, "getId"

    invoke-direct {p0, v2}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->checkIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v2
    :try_end_a
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_a} :catch_1a
    .catch Landroid/os/ServiceSpecificException; {:try_start_4 .. :try_end_a} :catch_18
    .catchall {:try_start_4 .. :try_end_a} :catchall_e

    if-nez v2, :cond_10

    :try_start_c
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_c .. :try_end_d} :catchall_e

    return v1

    :catchall_e
    move-exception p0

    goto :goto_29

    .line 503
    :cond_10
    :try_start_10
    iget-object v2, p0, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->mWifiChip:Lcom/android/wifi/x/android/hardware/wifi/IWifiChip;

    invoke-interface {v2}, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip;->getId()I

    move-result p0
    :try_end_16
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_16} :catch_1a
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_16} :catch_18
    .catchall {:try_start_10 .. :try_end_16} :catchall_e

    :try_start_16
    monitor-exit v0

    return p0

    :catch_18
    move-exception v2

    goto :goto_1c

    :catch_1a
    move-exception v2

    goto :goto_22

    .line 507
    :goto_1c
    const-string v3, "getId"

    invoke-direct {p0, v2, v3}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_27

    .line 505
    :goto_22
    const-string v3, "getId"

    invoke-direct {p0, v2, v3}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 509
    :goto_27
    monitor-exit v0

    return v1

    .line 510
    :goto_29
    monitor-exit v0
    :try_end_2a
    .catchall {:try_start_16 .. :try_end_2a} :catchall_e

    throw p0
.end method

.method public getMode()Lcom/android/server/wifi/hal/WifiChip$Response;
    .registers 5

    .line 519
    new-instance v0, Lcom/android/server/wifi/hal/WifiChip$Response;

    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-direct {v0, v2}, Lcom/android/server/wifi/hal/WifiChip$Response;-><init>(Ljava/lang/Object;)V

    .line 520
    iget-object v2, p0, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v2

    .line 522
    :try_start_d
    const-string v3, "getMode"

    invoke-direct {p0, v3}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->checkIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v3
    :try_end_13
    .catch Landroid/os/RemoteException; {:try_start_d .. :try_end_13} :catch_2c
    .catch Landroid/os/ServiceSpecificException; {:try_start_d .. :try_end_13} :catch_2a
    .catchall {:try_start_d .. :try_end_13} :catchall_17

    if-nez v3, :cond_19

    :try_start_15
    monitor-exit v2
    :try_end_16
    .catchall {:try_start_15 .. :try_end_16} :catchall_17

    return-object v0

    :catchall_17
    move-exception p0

    goto :goto_45

    .line 523
    :cond_19
    :try_start_19
    iget-object v3, p0, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->mWifiChip:Lcom/android/wifi/x/android/hardware/wifi/IWifiChip;

    invoke-interface {v3}, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip;->getMode()I

    move-result v3

    .line 524
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v0, v3}, Lcom/android/server/wifi/hal/WifiChip$Response;->setValue(Ljava/lang/Object;)V

    .line 525
    invoke-virtual {v0, v1}, Lcom/android/server/wifi/hal/WifiChip$Response;->setStatusCode(I)V
    :try_end_29
    .catch Landroid/os/RemoteException; {:try_start_19 .. :try_end_29} :catch_2c
    .catch Landroid/os/ServiceSpecificException; {:try_start_19 .. :try_end_29} :catch_2a
    .catchall {:try_start_19 .. :try_end_29} :catchall_17

    goto :goto_43

    :catch_2a
    move-exception v1

    goto :goto_2e

    :catch_2c
    move-exception v1

    goto :goto_39

    .line 530
    :goto_2e
    :try_start_2e
    const-string v3, "getMode"

    invoke-direct {p0, v1, v3}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    .line 532
    iget p0, v1, Landroid/os/ServiceSpecificException;->errorCode:I

    invoke-virtual {v0, p0}, Lcom/android/server/wifi/hal/WifiChip$Response;->setStatusCode(I)V

    goto :goto_43

    .line 527
    :goto_39
    const-string v3, "getMode"

    invoke-direct {p0, v1, v3}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    const/16 p0, 0xa

    .line 528
    invoke-virtual {v0, p0}, Lcom/android/server/wifi/hal/WifiChip$Response;->setStatusCode(I)V

    .line 534
    :goto_43
    monitor-exit v2

    return-object v0

    .line 535
    :goto_45
    monitor-exit v2
    :try_end_46
    .catchall {:try_start_2e .. :try_end_46} :catchall_17

    throw p0
.end method

.method public getNanIface(Ljava/lang/String;)Lcom/android/server/wifi/hal/WifiNanIface;
    .registers 5

    .line 545
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x0

    .line 547
    :try_start_4
    const-string v2, "getNanIface"

    invoke-direct {p0, v2}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->checkIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v2
    :try_end_a
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_a} :catch_1f
    .catch Landroid/os/ServiceSpecificException; {:try_start_4 .. :try_end_a} :catch_1d
    .catchall {:try_start_4 .. :try_end_a} :catchall_e

    if-nez v2, :cond_10

    :try_start_c
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_c .. :try_end_d} :catchall_e

    return-object v1

    :catchall_e
    move-exception p0

    goto :goto_2e

    .line 548
    :cond_10
    :try_start_10
    iget-object v2, p0, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->mWifiChip:Lcom/android/wifi/x/android/hardware/wifi/IWifiChip;

    invoke-interface {v2, p1}, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip;->getNanIface(Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/IWifiNanIface;

    move-result-object p1

    .line 549
    new-instance v2, Lcom/android/server/wifi/hal/WifiNanIface;

    invoke-direct {v2, p1}, Lcom/android/server/wifi/hal/WifiNanIface;-><init>(Lcom/android/wifi/x/android/hardware/wifi/IWifiNanIface;)V
    :try_end_1b
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_1b} :catch_1f
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_1b} :catch_1d
    .catchall {:try_start_10 .. :try_end_1b} :catchall_e

    :try_start_1b
    monitor-exit v0

    return-object v2

    :catch_1d
    move-exception p1

    goto :goto_21

    :catch_1f
    move-exception p1

    goto :goto_27

    .line 553
    :goto_21
    const-string v2, "getNanIface"

    invoke-direct {p0, p1, v2}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_2c

    .line 551
    :goto_27
    const-string v2, "getNanIface"

    invoke-direct {p0, p1, v2}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 555
    :goto_2c
    monitor-exit v0

    return-object v1

    .line 556
    :goto_2e
    monitor-exit v0
    :try_end_2f
    .catchall {:try_start_1b .. :try_end_2f} :catchall_e

    throw p0
.end method

.method public getNanIfaceNames()Ljava/util/List;
    .registers 5

    .line 566
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x0

    .line 568
    :try_start_4
    const-string v2, "getNanIfaceNames"

    invoke-direct {p0, v2}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->checkIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v2
    :try_end_a
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_a} :catch_1e
    .catch Landroid/os/ServiceSpecificException; {:try_start_4 .. :try_end_a} :catch_1c
    .catchall {:try_start_4 .. :try_end_a} :catchall_e

    if-nez v2, :cond_10

    :try_start_c
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_c .. :try_end_d} :catchall_e

    return-object v1

    :catchall_e
    move-exception p0

    goto :goto_2d

    .line 569
    :cond_10
    :try_start_10
    iget-object v2, p0, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->mWifiChip:Lcom/android/wifi/x/android/hardware/wifi/IWifiChip;

    invoke-interface {v2}, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip;->getNanIfaceNames()[Ljava/lang/String;

    move-result-object v2

    .line 570
    invoke-static {v2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0
    :try_end_1a
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_1a} :catch_1e
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_1a} :catch_1c
    .catchall {:try_start_10 .. :try_end_1a} :catchall_e

    :try_start_1a
    monitor-exit v0

    return-object p0

    :catch_1c
    move-exception v2

    goto :goto_20

    :catch_1e
    move-exception v2

    goto :goto_26

    .line 574
    :goto_20
    const-string v3, "getNanIfaceNames"

    invoke-direct {p0, v2, v3}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_2b

    .line 572
    :goto_26
    const-string v3, "getNanIfaceNames"

    invoke-direct {p0, v2, v3}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 576
    :goto_2b
    monitor-exit v0

    return-object v1

    .line 577
    :goto_2d
    monitor-exit v0
    :try_end_2e
    .catchall {:try_start_1a .. :try_end_2e} :catchall_e

    throw p0
.end method

.method public getP2pIface(Ljava/lang/String;)Lcom/android/server/wifi/hal/WifiP2pIface;
    .registers 5

    .line 587
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x0

    .line 589
    :try_start_4
    const-string v2, "getP2pIface"

    invoke-direct {p0, v2}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->checkIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v2
    :try_end_a
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_a} :catch_1f
    .catch Landroid/os/ServiceSpecificException; {:try_start_4 .. :try_end_a} :catch_1d
    .catchall {:try_start_4 .. :try_end_a} :catchall_e

    if-nez v2, :cond_10

    :try_start_c
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_c .. :try_end_d} :catchall_e

    return-object v1

    :catchall_e
    move-exception p0

    goto :goto_2e

    .line 590
    :cond_10
    :try_start_10
    iget-object v2, p0, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->mWifiChip:Lcom/android/wifi/x/android/hardware/wifi/IWifiChip;

    invoke-interface {v2, p1}, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip;->getP2pIface(Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/IWifiP2pIface;

    move-result-object p1

    .line 591
    new-instance v2, Lcom/android/server/wifi/hal/WifiP2pIface;

    invoke-direct {v2, p1}, Lcom/android/server/wifi/hal/WifiP2pIface;-><init>(Lcom/android/wifi/x/android/hardware/wifi/IWifiP2pIface;)V
    :try_end_1b
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_1b} :catch_1f
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_1b} :catch_1d
    .catchall {:try_start_10 .. :try_end_1b} :catchall_e

    :try_start_1b
    monitor-exit v0

    return-object v2

    :catch_1d
    move-exception p1

    goto :goto_21

    :catch_1f
    move-exception p1

    goto :goto_27

    .line 595
    :goto_21
    const-string v2, "getP2pIface"

    invoke-direct {p0, p1, v2}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_2c

    .line 593
    :goto_27
    const-string v2, "getP2pIface"

    invoke-direct {p0, p1, v2}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 597
    :goto_2c
    monitor-exit v0

    return-object v1

    .line 598
    :goto_2e
    monitor-exit v0
    :try_end_2f
    .catchall {:try_start_1b .. :try_end_2f} :catchall_e

    throw p0
.end method

.method public getP2pIfaceNames()Ljava/util/List;
    .registers 5

    .line 608
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x0

    .line 610
    :try_start_4
    const-string v2, "getP2pIfaceNames"

    invoke-direct {p0, v2}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->checkIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v2
    :try_end_a
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_a} :catch_1e
    .catch Landroid/os/ServiceSpecificException; {:try_start_4 .. :try_end_a} :catch_1c
    .catchall {:try_start_4 .. :try_end_a} :catchall_e

    if-nez v2, :cond_10

    :try_start_c
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_c .. :try_end_d} :catchall_e

    return-object v1

    :catchall_e
    move-exception p0

    goto :goto_2d

    .line 611
    :cond_10
    :try_start_10
    iget-object v2, p0, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->mWifiChip:Lcom/android/wifi/x/android/hardware/wifi/IWifiChip;

    invoke-interface {v2}, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip;->getP2pIfaceNames()[Ljava/lang/String;

    move-result-object v2

    .line 612
    invoke-static {v2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0
    :try_end_1a
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_1a} :catch_1e
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_1a} :catch_1c
    .catchall {:try_start_10 .. :try_end_1a} :catchall_e

    :try_start_1a
    monitor-exit v0

    return-object p0

    :catch_1c
    move-exception v2

    goto :goto_20

    :catch_1e
    move-exception v2

    goto :goto_26

    .line 616
    :goto_20
    const-string v3, "getP2pIfaceNames"

    invoke-direct {p0, v2, v3}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_2b

    .line 614
    :goto_26
    const-string v3, "getP2pIfaceNames"

    invoke-direct {p0, v2, v3}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 618
    :goto_2b
    monitor-exit v0

    return-object v1

    .line 619
    :goto_2d
    monitor-exit v0
    :try_end_2e
    .catchall {:try_start_1a .. :try_end_2e} :catchall_e

    throw p0
.end method

.method public getStaIface(Ljava/lang/String;)Lcom/android/server/wifi/hal/WifiStaIface;
    .registers 7

    .line 629
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x0

    .line 631
    :try_start_4
    const-string v2, "getStaIface"

    invoke-direct {p0, v2}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->checkIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v2
    :try_end_a
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_a} :catch_23
    .catch Landroid/os/ServiceSpecificException; {:try_start_4 .. :try_end_a} :catch_21
    .catchall {:try_start_4 .. :try_end_a} :catchall_e

    if-nez v2, :cond_10

    :try_start_c
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_c .. :try_end_d} :catchall_e

    return-object v1

    :catchall_e
    move-exception p0

    goto :goto_32

    .line 632
    :cond_10
    :try_start_10
    iget-object v2, p0, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->mWifiChip:Lcom/android/wifi/x/android/hardware/wifi/IWifiChip;

    invoke-interface {v2, p1}, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip;->getStaIface(Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/IWifiStaIface;

    move-result-object p1

    .line 633
    new-instance v2, Lcom/android/server/wifi/hal/WifiStaIface;

    iget-object v3, p0, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->mContext:Landroid/content/Context;

    iget-object v4, p0, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->mSsidTranslator:Lcom/android/server/wifi/SsidTranslator;

    invoke-direct {v2, p1, v3, v4}, Lcom/android/server/wifi/hal/WifiStaIface;-><init>(Lcom/android/wifi/x/android/hardware/wifi/IWifiStaIface;Landroid/content/Context;Lcom/android/server/wifi/SsidTranslator;)V
    :try_end_1f
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_1f} :catch_23
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_1f} :catch_21
    .catchall {:try_start_10 .. :try_end_1f} :catchall_e

    :try_start_1f
    monitor-exit v0

    return-object v2

    :catch_21
    move-exception p1

    goto :goto_25

    :catch_23
    move-exception p1

    goto :goto_2b

    .line 637
    :goto_25
    const-string v2, "getStaIface"

    invoke-direct {p0, p1, v2}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_30

    .line 635
    :goto_2b
    const-string v2, "getStaIface"

    invoke-direct {p0, p1, v2}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 639
    :goto_30
    monitor-exit v0

    return-object v1

    .line 640
    :goto_32
    monitor-exit v0
    :try_end_33
    .catchall {:try_start_1f .. :try_end_33} :catchall_e

    throw p0
.end method

.method public getStaIfaceNames()Ljava/util/List;
    .registers 5

    .line 650
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x0

    .line 652
    :try_start_4
    const-string v2, "getStaIfaceNames"

    invoke-direct {p0, v2}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->checkIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v2
    :try_end_a
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_a} :catch_1e
    .catch Landroid/os/ServiceSpecificException; {:try_start_4 .. :try_end_a} :catch_1c
    .catchall {:try_start_4 .. :try_end_a} :catchall_e

    if-nez v2, :cond_10

    :try_start_c
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_c .. :try_end_d} :catchall_e

    return-object v1

    :catchall_e
    move-exception p0

    goto :goto_2d

    .line 653
    :cond_10
    :try_start_10
    iget-object v2, p0, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->mWifiChip:Lcom/android/wifi/x/android/hardware/wifi/IWifiChip;

    invoke-interface {v2}, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip;->getStaIfaceNames()[Ljava/lang/String;

    move-result-object v2

    .line 654
    invoke-static {v2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0
    :try_end_1a
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_1a} :catch_1e
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_1a} :catch_1c
    .catchall {:try_start_10 .. :try_end_1a} :catchall_e

    :try_start_1a
    monitor-exit v0

    return-object p0

    :catch_1c
    move-exception v2

    goto :goto_20

    :catch_1e
    move-exception v2

    goto :goto_26

    .line 658
    :goto_20
    const-string v3, "getStaIfaceNames"

    invoke-direct {p0, v2, v3}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_2b

    .line 656
    :goto_26
    const-string v3, "getStaIfaceNames"

    invoke-direct {p0, v2, v3}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 660
    :goto_2b
    monitor-exit v0

    return-object v1

    .line 661
    :goto_2d
    monitor-exit v0
    :try_end_2e
    .catchall {:try_start_1a .. :try_end_2e} :catchall_e

    throw p0
.end method

.method public getSupportedRadioCombinations()Ljava/util/List;
    .registers 5

    .line 671
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x0

    .line 673
    :try_start_4
    const-string v2, "getSupportedRadioCombinations"

    invoke-direct {p0, v2}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->checkIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v2
    :try_end_a
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_a} :catch_1e
    .catch Landroid/os/ServiceSpecificException; {:try_start_4 .. :try_end_a} :catch_1c
    .catchall {:try_start_4 .. :try_end_a} :catchall_e

    if-nez v2, :cond_10

    :try_start_c
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_c .. :try_end_d} :catchall_e

    return-object v1

    :catchall_e
    move-exception p0

    goto :goto_2d

    .line 674
    :cond_10
    :try_start_10
    iget-object v2, p0, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->mWifiChip:Lcom/android/wifi/x/android/hardware/wifi/IWifiChip;

    invoke-interface {v2}, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip;->getSupportedRadioCombinations()[Lcom/android/wifi/x/android/hardware/wifi/WifiRadioCombination;

    move-result-object v2

    .line 675
    invoke-static {v2}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->halToFrameworkRadioCombinations([Lcom/android/wifi/x/android/hardware/wifi/WifiRadioCombination;)Ljava/util/List;

    move-result-object p0
    :try_end_1a
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_1a} :catch_1e
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_1a} :catch_1c
    .catchall {:try_start_10 .. :try_end_1a} :catchall_e

    :try_start_1a
    monitor-exit v0

    return-object p0

    :catch_1c
    move-exception v2

    goto :goto_20

    :catch_1e
    move-exception v2

    goto :goto_26

    .line 679
    :goto_20
    const-string v3, "getSupportedRadioCombinations"

    invoke-direct {p0, v2, v3}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_2b

    .line 677
    :goto_26
    const-string v3, "getSupportedRadioCombinations"

    invoke-direct {p0, v2, v3}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 681
    :goto_2b
    monitor-exit v0

    return-object v1

    .line 682
    :goto_2d
    monitor-exit v0
    :try_end_2e
    .catchall {:try_start_1a .. :try_end_2e} :catchall_e

    throw p0
.end method

.method public getUsableChannels(III)Ljava/util/List;
    .registers 11

    .line 712
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x0

    .line 714
    :try_start_4
    const-string v2, "getUsableChannels"

    invoke-direct {p0, v2}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->checkIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v2
    :try_end_a
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_a} :catch_4a
    .catch Landroid/os/ServiceSpecificException; {:try_start_4 .. :try_end_a} :catch_48
    .catch Ljava/lang/IllegalArgumentException; {:try_start_4 .. :try_end_a} :catch_46
    .catchall {:try_start_4 .. :try_end_a} :catchall_e

    if-nez v2, :cond_10

    :try_start_c
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_c .. :try_end_d} :catchall_e

    return-object v1

    :catchall_e
    move-exception p0

    goto :goto_61

    .line 715
    :cond_10
    :try_start_10
    iget-object v2, p0, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->mWifiChip:Lcom/android/wifi/x/android/hardware/wifi/IWifiChip;

    .line 716
    invoke-static {p1}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->frameworkToHalWifiBand(I)I

    move-result p1

    .line 717
    invoke-static {p2}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->frameworkToHalIfaceMode(I)I

    move-result p2

    .line 718
    invoke-static {p3}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->frameworkToHalUsableFilter(I)I

    move-result p3

    .line 715
    invoke-interface {v2, p1, p2, p3}, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip;->getUsableChannels(III)[Lcom/android/wifi/x/android/hardware/wifi/WifiUsableChannel;

    move-result-object p1

    .line 719
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    .line 720
    array-length p3, p1

    const/4 v2, 0x0

    :goto_29
    if-ge v2, p3, :cond_4c

    aget-object v3, p1, v2

    .line 721
    new-instance v4, Landroid/net/wifi/WifiAvailableChannel;

    iget v5, v3, Lcom/android/wifi/x/android/hardware/wifi/WifiUsableChannel;->channel:I

    iget v6, v3, Lcom/android/wifi/x/android/hardware/wifi/WifiUsableChannel;->ifaceModeMask:I

    .line 722
    invoke-static {v6}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->halToFrameworkIfaceMode(I)I

    move-result v6

    iget v3, v3, Lcom/android/wifi/x/android/hardware/wifi/WifiUsableChannel;->channelBandwidth:I

    .line 723
    invoke-direct {p0, v3}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->halToFrameworkChannelWidth(I)I

    move-result v3

    invoke-direct {v4, v5, v6, v3}, Landroid/net/wifi/WifiAvailableChannel;-><init>(III)V

    .line 721
    invoke-interface {p2, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_43
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_43} :catch_4a
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_43} :catch_48
    .catch Ljava/lang/IllegalArgumentException; {:try_start_10 .. :try_end_43} :catch_46
    .catchall {:try_start_10 .. :try_end_43} :catchall_e

    add-int/lit8 v2, v2, 0x1

    goto :goto_29

    :catch_46
    move-exception p1

    goto :goto_4e

    :catch_48
    move-exception p1

    goto :goto_54

    :catch_4a
    move-exception p1

    goto :goto_5a

    .line 725
    :cond_4c
    :try_start_4c
    monitor-exit v0

    return-object p2

    .line 731
    :goto_4e
    const-string p2, "getUsableChannels"

    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->handleIllegalArgumentException(Ljava/lang/IllegalArgumentException;Ljava/lang/String;)V

    goto :goto_5f

    .line 729
    :goto_54
    const-string p2, "getUsableChannels"

    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_5f

    .line 727
    :goto_5a
    const-string p2, "getUsableChannels"

    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 733
    :goto_5f
    monitor-exit v0

    return-object v1

    .line 734
    :goto_61
    monitor-exit v0
    :try_end_62
    .catchall {:try_start_4c .. :try_end_62} :catchall_e

    throw p0
.end method

.method public getWifiChipCapabilities()Lcom/android/server/wifi/hal/WifiChip$WifiChipCapabilities;
    .registers 5

    .line 690
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x0

    .line 692
    :try_start_4
    const-string v2, "getWifiChipCapabilities"

    invoke-direct {p0, v2}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->checkIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v2
    :try_end_a
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_a} :catch_1e
    .catch Landroid/os/ServiceSpecificException; {:try_start_4 .. :try_end_a} :catch_1c
    .catchall {:try_start_4 .. :try_end_a} :catchall_e

    if-nez v2, :cond_10

    :try_start_c
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_c .. :try_end_d} :catchall_e

    return-object v1

    :catchall_e
    move-exception p0

    goto :goto_2d

    .line 693
    :cond_10
    :try_start_10
    iget-object v2, p0, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->mWifiChip:Lcom/android/wifi/x/android/hardware/wifi/IWifiChip;

    invoke-interface {v2}, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip;->getWifiChipCapabilities()Lcom/android/wifi/x/android/hardware/wifi/WifiChipCapabilities;

    move-result-object v2

    .line 694
    invoke-static {v2}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->halToFrameworkWifiChipCapabilities(Lcom/android/wifi/x/android/hardware/wifi/WifiChipCapabilities;)Lcom/android/server/wifi/hal/WifiChip$WifiChipCapabilities;

    move-result-object p0
    :try_end_1a
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_1a} :catch_1e
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_1a} :catch_1c
    .catchall {:try_start_10 .. :try_end_1a} :catchall_e

    :try_start_1a
    monitor-exit v0

    return-object p0

    :catch_1c
    move-exception v2

    goto :goto_20

    :catch_1e
    move-exception v2

    goto :goto_26

    .line 698
    :goto_20
    const-string v3, "getWifiChipCapabilities"

    invoke-direct {p0, v2, v3}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_2b

    .line 696
    :goto_26
    const-string v3, "getWifiChipCapabilities"

    invoke-direct {p0, v2, v3}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 700
    :goto_2b
    monitor-exit v0

    return-object v1

    .line 701
    :goto_2d
    monitor-exit v0
    :try_end_2e
    .catchall {:try_start_1a .. :try_end_2e} :catchall_e

    throw p0
.end method

.method public registerCallback(Lcom/android/server/wifi/hal/WifiChip$Callback;)Z
    .registers 6

    .line 760
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 761
    :try_start_3
    const-string v1, "registerCallback"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->checkIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    monitor-exit v0

    return v2

    :catchall_e
    move-exception p0

    goto :goto_4b

    .line 762
    :cond_10
    iget-object v1, p0, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->mFrameworkCallback:Lcom/android/server/wifi/hal/WifiChip$Callback;

    if-eqz v1, :cond_1d

    .line 763
    const-string p0, "WifiChipAidlImpl"

    const-string p1, "Framework callback is already registered"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 764
    monitor-exit v0

    return v2

    :cond_1d
    if-nez p1, :cond_28

    .line 766
    const-string p0, "WifiChipAidlImpl"

    const-string p1, "Cannot register a null callback"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 767
    monitor-exit v0
    :try_end_27
    .catchall {:try_start_3 .. :try_end_27} :catchall_e

    return v2

    .line 771
    :cond_28
    :try_start_28
    new-instance v1, Lcom/android/server/wifi/hal/WifiChipAidlImpl$ChipEventCallback;

    const/4 v3, 0x0

    invoke-direct {v1, p0, v3}, Lcom/android/server/wifi/hal/WifiChipAidlImpl$ChipEventCallback;-><init>(Lcom/android/server/wifi/hal/WifiChipAidlImpl;Lcom/android/server/wifi/hal/WifiChipAidlImpl-IA;)V

    iput-object v1, p0, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->mHalCallback:Lcom/android/wifi/x/android/hardware/wifi/IWifiChipEventCallback;

    .line 772
    iget-object v3, p0, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->mWifiChip:Lcom/android/wifi/x/android/hardware/wifi/IWifiChip;

    invoke-interface {v3, v1}, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip;->registerEventCallback(Lcom/android/wifi/x/android/hardware/wifi/IWifiChipEventCallback;)V

    .line 773
    iput-object p1, p0, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->mFrameworkCallback:Lcom/android/server/wifi/hal/WifiChip$Callback;
    :try_end_37
    .catch Landroid/os/RemoteException; {:try_start_28 .. :try_end_37} :catch_3c
    .catch Landroid/os/ServiceSpecificException; {:try_start_28 .. :try_end_37} :catch_3a
    .catchall {:try_start_28 .. :try_end_37} :catchall_e

    const/4 p0, 0x1

    .line 774
    :try_start_38
    monitor-exit v0

    return p0

    :catch_3a
    move-exception p1

    goto :goto_3e

    :catch_3c
    move-exception p1

    goto :goto_44

    .line 778
    :goto_3e
    const-string v1, "registerCallback"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_49

    .line 776
    :goto_44
    const-string v1, "registerCallback"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 780
    :goto_49
    monitor-exit v0

    return v2

    .line 781
    :goto_4b
    monitor-exit v0
    :try_end_4c
    .catchall {:try_start_38 .. :try_end_4c} :catchall_e

    throw p0
.end method

.method public removeApIface(Ljava/lang/String;)Z
    .registers 5

    .line 790
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x0

    .line 792
    :try_start_4
    const-string v2, "removeApIface"

    invoke-direct {p0, v2}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->checkIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v2
    :try_end_a
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_a} :catch_1a
    .catch Landroid/os/ServiceSpecificException; {:try_start_4 .. :try_end_a} :catch_18
    .catchall {:try_start_4 .. :try_end_a} :catchall_e

    if-nez v2, :cond_10

    :try_start_c
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_c .. :try_end_d} :catchall_e

    return v1

    :catchall_e
    move-exception p0

    goto :goto_29

    .line 793
    :cond_10
    :try_start_10
    iget-object v2, p0, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->mWifiChip:Lcom/android/wifi/x/android/hardware/wifi/IWifiChip;

    invoke-interface {v2, p1}, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip;->removeApIface(Ljava/lang/String;)V
    :try_end_15
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_15} :catch_1a
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_15} :catch_18
    .catchall {:try_start_10 .. :try_end_15} :catchall_e

    const/4 p0, 0x1

    .line 794
    :try_start_16
    monitor-exit v0

    return p0

    :catch_18
    move-exception p1

    goto :goto_1c

    :catch_1a
    move-exception p1

    goto :goto_22

    .line 798
    :goto_1c
    const-string v2, "removeApIface"

    invoke-direct {p0, p1, v2}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_27

    .line 796
    :goto_22
    const-string v2, "removeApIface"

    invoke-direct {p0, p1, v2}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 800
    :goto_27
    monitor-exit v0

    return v1

    .line 801
    :goto_29
    monitor-exit v0
    :try_end_2a
    .catchall {:try_start_16 .. :try_end_2a} :catchall_e

    throw p0
.end method

.method public removeIfaceInstanceFromBridgedApIface(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 6

    .line 810
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x0

    .line 812
    :try_start_4
    const-string v2, "removeIfaceInstanceFromBridgedApIface"

    invoke-direct {p0, v2}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->checkIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v2
    :try_end_a
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_a} :catch_1a
    .catch Landroid/os/ServiceSpecificException; {:try_start_4 .. :try_end_a} :catch_18
    .catchall {:try_start_4 .. :try_end_a} :catchall_e

    if-nez v2, :cond_10

    :try_start_c
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_c .. :try_end_d} :catchall_e

    return v1

    :catchall_e
    move-exception p0

    goto :goto_29

    .line 813
    :cond_10
    :try_start_10
    iget-object v2, p0, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->mWifiChip:Lcom/android/wifi/x/android/hardware/wifi/IWifiChip;

    invoke-interface {v2, p1, p2}, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip;->removeIfaceInstanceFromBridgedApIface(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_15
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_15} :catch_1a
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_15} :catch_18
    .catchall {:try_start_10 .. :try_end_15} :catchall_e

    const/4 p0, 0x1

    .line 814
    :try_start_16
    monitor-exit v0

    return p0

    :catch_18
    move-exception p1

    goto :goto_1c

    :catch_1a
    move-exception p1

    goto :goto_22

    .line 818
    :goto_1c
    const-string p2, "removeIfaceInstanceFromBridgedApIface"

    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_27

    .line 816
    :goto_22
    const-string p2, "removeIfaceInstanceFromBridgedApIface"

    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 820
    :goto_27
    monitor-exit v0

    return v1

    .line 821
    :goto_29
    monitor-exit v0
    :try_end_2a
    .catchall {:try_start_16 .. :try_end_2a} :catchall_e

    throw p0
.end method

.method public removeNanIface(Ljava/lang/String;)Z
    .registers 5

    .line 830
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x0

    .line 832
    :try_start_4
    const-string v2, "removeNanIface"

    invoke-direct {p0, v2}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->checkIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v2
    :try_end_a
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_a} :catch_1a
    .catch Landroid/os/ServiceSpecificException; {:try_start_4 .. :try_end_a} :catch_18
    .catchall {:try_start_4 .. :try_end_a} :catchall_e

    if-nez v2, :cond_10

    :try_start_c
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_c .. :try_end_d} :catchall_e

    return v1

    :catchall_e
    move-exception p0

    goto :goto_29

    .line 833
    :cond_10
    :try_start_10
    iget-object v2, p0, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->mWifiChip:Lcom/android/wifi/x/android/hardware/wifi/IWifiChip;

    invoke-interface {v2, p1}, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip;->removeNanIface(Ljava/lang/String;)V
    :try_end_15
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_15} :catch_1a
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_15} :catch_18
    .catchall {:try_start_10 .. :try_end_15} :catchall_e

    const/4 p0, 0x1

    .line 834
    :try_start_16
    monitor-exit v0

    return p0

    :catch_18
    move-exception p1

    goto :goto_1c

    :catch_1a
    move-exception p1

    goto :goto_22

    .line 838
    :goto_1c
    const-string v2, "removeNanIface"

    invoke-direct {p0, p1, v2}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_27

    .line 836
    :goto_22
    const-string v2, "removeNanIface"

    invoke-direct {p0, p1, v2}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 840
    :goto_27
    monitor-exit v0

    return v1

    .line 841
    :goto_29
    monitor-exit v0
    :try_end_2a
    .catchall {:try_start_16 .. :try_end_2a} :catchall_e

    throw p0
.end method

.method public removeP2pIface(Ljava/lang/String;)Z
    .registers 5

    .line 850
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x0

    .line 852
    :try_start_4
    const-string v2, "removeP2pIface"

    invoke-direct {p0, v2}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->checkIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v2
    :try_end_a
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_a} :catch_1a
    .catch Landroid/os/ServiceSpecificException; {:try_start_4 .. :try_end_a} :catch_18
    .catchall {:try_start_4 .. :try_end_a} :catchall_e

    if-nez v2, :cond_10

    :try_start_c
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_c .. :try_end_d} :catchall_e

    return v1

    :catchall_e
    move-exception p0

    goto :goto_29

    .line 853
    :cond_10
    :try_start_10
    iget-object v2, p0, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->mWifiChip:Lcom/android/wifi/x/android/hardware/wifi/IWifiChip;

    invoke-interface {v2, p1}, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip;->removeP2pIface(Ljava/lang/String;)V
    :try_end_15
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_15} :catch_1a
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_15} :catch_18
    .catchall {:try_start_10 .. :try_end_15} :catchall_e

    const/4 p0, 0x1

    .line 854
    :try_start_16
    monitor-exit v0

    return p0

    :catch_18
    move-exception p1

    goto :goto_1c

    :catch_1a
    move-exception p1

    goto :goto_22

    .line 858
    :goto_1c
    const-string v2, "removeP2pIface"

    invoke-direct {p0, p1, v2}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_27

    .line 856
    :goto_22
    const-string v2, "removeP2pIface"

    invoke-direct {p0, p1, v2}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 860
    :goto_27
    monitor-exit v0

    return v1

    .line 861
    :goto_29
    monitor-exit v0
    :try_end_2a
    .catchall {:try_start_16 .. :try_end_2a} :catchall_e

    throw p0
.end method

.method public removeStaIface(Ljava/lang/String;)Z
    .registers 5

    .line 870
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x0

    .line 872
    :try_start_4
    const-string v2, "removeStaIface"

    invoke-direct {p0, v2}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->checkIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v2
    :try_end_a
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_a} :catch_1a
    .catch Landroid/os/ServiceSpecificException; {:try_start_4 .. :try_end_a} :catch_18
    .catchall {:try_start_4 .. :try_end_a} :catchall_e

    if-nez v2, :cond_10

    :try_start_c
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_c .. :try_end_d} :catchall_e

    return v1

    :catchall_e
    move-exception p0

    goto :goto_29

    .line 873
    :cond_10
    :try_start_10
    iget-object v2, p0, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->mWifiChip:Lcom/android/wifi/x/android/hardware/wifi/IWifiChip;

    invoke-interface {v2, p1}, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip;->removeStaIface(Ljava/lang/String;)V
    :try_end_15
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_15} :catch_1a
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_15} :catch_18
    .catchall {:try_start_10 .. :try_end_15} :catchall_e

    const/4 p0, 0x1

    .line 874
    :try_start_16
    monitor-exit v0

    return p0

    :catch_18
    move-exception p1

    goto :goto_1c

    :catch_1a
    move-exception p1

    goto :goto_22

    .line 878
    :goto_1c
    const-string v2, "removeStaIface"

    invoke-direct {p0, p1, v2}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_27

    .line 876
    :goto_22
    const-string v2, "removeStaIface"

    invoke-direct {p0, p1, v2}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 880
    :goto_27
    monitor-exit v0

    return v1

    .line 881
    :goto_29
    monitor-exit v0
    :try_end_2a
    .catchall {:try_start_16 .. :try_end_2a} :catchall_e

    throw p0
.end method

.method public requestChipDebugInfo()Lcom/android/server/wifi/hal/WifiChip$ChipDebugInfo;
    .registers 6

    .line 891
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x0

    .line 893
    :try_start_4
    const-string v2, "requestChipDebugInfo"

    invoke-direct {p0, v2}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->checkIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v2
    :try_end_a
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_a} :catch_23
    .catch Landroid/os/ServiceSpecificException; {:try_start_4 .. :try_end_a} :catch_21
    .catchall {:try_start_4 .. :try_end_a} :catchall_e

    if-nez v2, :cond_10

    :try_start_c
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_c .. :try_end_d} :catchall_e

    return-object v1

    :catchall_e
    move-exception p0

    goto :goto_32

    .line 894
    :cond_10
    :try_start_10
    iget-object v2, p0, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->mWifiChip:Lcom/android/wifi/x/android/hardware/wifi/IWifiChip;

    .line 895
    invoke-interface {v2}, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip;->requestChipDebugInfo()Lcom/android/wifi/x/android/hardware/wifi/IWifiChip$ChipDebugInfo;

    move-result-object v2

    .line 896
    new-instance v3, Lcom/android/server/wifi/hal/WifiChip$ChipDebugInfo;

    iget-object v4, v2, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip$ChipDebugInfo;->driverDescription:Ljava/lang/String;

    iget-object v2, v2, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip$ChipDebugInfo;->firmwareDescription:Ljava/lang/String;

    invoke-direct {v3, v4, v2}, Lcom/android/server/wifi/hal/WifiChip$ChipDebugInfo;-><init>(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1f
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_1f} :catch_23
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_1f} :catch_21
    .catchall {:try_start_10 .. :try_end_1f} :catchall_e

    :try_start_1f
    monitor-exit v0

    return-object v3

    :catch_21
    move-exception v2

    goto :goto_25

    :catch_23
    move-exception v2

    goto :goto_2b

    .line 900
    :goto_25
    const-string v3, "requestChipDebugInfo"

    invoke-direct {p0, v2, v3}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_30

    .line 898
    :goto_2b
    const-string v3, "requestChipDebugInfo"

    invoke-direct {p0, v2, v3}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 902
    :goto_30
    monitor-exit v0

    return-object v1

    .line 903
    :goto_32
    monitor-exit v0
    :try_end_33
    .catchall {:try_start_1f .. :try_end_33} :catchall_e

    throw p0
.end method

.method public requestDriverDebugDump()[B
    .registers 5

    .line 913
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x0

    .line 915
    :try_start_4
    const-string v2, "requestDriverDebugDump"

    invoke-direct {p0, v2}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->checkIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v2
    :try_end_a
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_a} :catch_1a
    .catch Landroid/os/ServiceSpecificException; {:try_start_4 .. :try_end_a} :catch_18
    .catchall {:try_start_4 .. :try_end_a} :catchall_e

    if-nez v2, :cond_10

    :try_start_c
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_c .. :try_end_d} :catchall_e

    return-object v1

    :catchall_e
    move-exception p0

    goto :goto_29

    .line 916
    :cond_10
    :try_start_10
    iget-object v2, p0, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->mWifiChip:Lcom/android/wifi/x/android/hardware/wifi/IWifiChip;

    invoke-interface {v2}, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip;->requestDriverDebugDump()[B

    move-result-object p0
    :try_end_16
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_16} :catch_1a
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_16} :catch_18
    .catchall {:try_start_10 .. :try_end_16} :catchall_e

    :try_start_16
    monitor-exit v0

    return-object p0

    :catch_18
    move-exception v2

    goto :goto_1c

    :catch_1a
    move-exception v2

    goto :goto_22

    .line 920
    :goto_1c
    const-string v3, "requestDriverDebugDump"

    invoke-direct {p0, v2, v3}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_27

    .line 918
    :goto_22
    const-string v3, "requestDriverDebugDump"

    invoke-direct {p0, v2, v3}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 922
    :goto_27
    monitor-exit v0

    return-object v1

    .line 923
    :goto_29
    monitor-exit v0
    :try_end_2a
    .catchall {:try_start_16 .. :try_end_2a} :catchall_e

    throw p0
.end method

.method public requestFirmwareDebugDump()[B
    .registers 5

    .line 933
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x0

    .line 935
    :try_start_4
    const-string v2, "requestFirmwareDebugDump"

    invoke-direct {p0, v2}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->checkIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v2
    :try_end_a
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_a} :catch_1a
    .catch Landroid/os/ServiceSpecificException; {:try_start_4 .. :try_end_a} :catch_18
    .catchall {:try_start_4 .. :try_end_a} :catchall_e

    if-nez v2, :cond_10

    :try_start_c
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_c .. :try_end_d} :catchall_e

    return-object v1

    :catchall_e
    move-exception p0

    goto :goto_29

    .line 936
    :cond_10
    :try_start_10
    iget-object v2, p0, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->mWifiChip:Lcom/android/wifi/x/android/hardware/wifi/IWifiChip;

    invoke-interface {v2}, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip;->requestFirmwareDebugDump()[B

    move-result-object p0
    :try_end_16
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_16} :catch_1a
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_16} :catch_18
    .catchall {:try_start_10 .. :try_end_16} :catchall_e

    :try_start_16
    monitor-exit v0

    return-object p0

    :catch_18
    move-exception v2

    goto :goto_1c

    :catch_1a
    move-exception v2

    goto :goto_22

    .line 940
    :goto_1c
    const-string v3, "requestFirmwareDebugDump"

    invoke-direct {p0, v2, v3}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_27

    .line 938
    :goto_22
    const-string v3, "requestFirmwareDebugDump"

    invoke-direct {p0, v2, v3}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 942
    :goto_27
    monitor-exit v0

    return-object v1

    .line 943
    :goto_29
    monitor-exit v0
    :try_end_2a
    .catchall {:try_start_16 .. :try_end_2a} :catchall_e

    throw p0
.end method

.method public selectTxPowerScenario(Lcom/android/server/wifi/SarInfo;)Z
    .registers 8

    .line 951
    const-string v0, "Attempting to set SAR scenario to "

    .line 952
    iget-object v1, p0, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v1

    const/4 v2, 0x0

    .line 954
    :try_start_6
    const-string v3, "selectTxPowerScenario"

    invoke-direct {p0, v3}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->checkIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v3
    :try_end_c
    .catch Landroid/os/RemoteException; {:try_start_6 .. :try_end_c} :catch_3e
    .catch Landroid/os/ServiceSpecificException; {:try_start_6 .. :try_end_c} :catch_3c
    .catch Ljava/lang/IllegalArgumentException; {:try_start_6 .. :try_end_c} :catch_3a
    .catchall {:try_start_6 .. :try_end_c} :catchall_10

    if-nez v3, :cond_12

    :try_start_e
    monitor-exit v1
    :try_end_f
    .catchall {:try_start_e .. :try_end_f} :catchall_10

    return v2

    :catchall_10
    move-exception p0

    goto :goto_69

    .line 955
    :cond_12
    :try_start_12
    invoke-static {p1}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->sarPowerBackoffRequired(Lcom/android/server/wifi/SarInfo;)Z

    move-result v3

    const/4 v4, 0x1

    if-eqz v3, :cond_42

    .line 957
    invoke-static {p1}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->frameworkToHalTxPowerScenario(Lcom/android/server/wifi/SarInfo;)I

    move-result v3

    .line 958
    invoke-virtual {p1, v3}, Lcom/android/server/wifi/SarInfo;->setSarScenarioNeeded(I)Z

    move-result p1

    if-eqz p1, :cond_40

    .line 959
    const-string p1, "WifiChipAidlImpl"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 960
    iget-object p1, p0, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->mWifiChip:Lcom/android/wifi/x/android/hardware/wifi/IWifiChip;

    invoke-interface {p1, v3}, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip;->selectTxPowerScenario(I)V
    :try_end_39
    .catch Landroid/os/RemoteException; {:try_start_12 .. :try_end_39} :catch_3e
    .catch Landroid/os/ServiceSpecificException; {:try_start_12 .. :try_end_39} :catch_3c
    .catch Ljava/lang/IllegalArgumentException; {:try_start_12 .. :try_end_39} :catch_3a
    .catchall {:try_start_12 .. :try_end_39} :catchall_10

    goto :goto_40

    :catch_3a
    move-exception p1

    goto :goto_56

    :catch_3c
    move-exception p1

    goto :goto_5c

    :catch_3e
    move-exception p1

    goto :goto_62

    .line 964
    :cond_40
    :goto_40
    :try_start_40
    monitor-exit v1
    :try_end_41
    .catchall {:try_start_40 .. :try_end_41} :catchall_10

    return v4

    .line 968
    :cond_42
    :try_start_42
    invoke-virtual {p1}, Lcom/android/server/wifi/SarInfo;->resetSarScenarioNeeded()Z

    move-result p1

    if-eqz p1, :cond_54

    .line 969
    const-string p1, "WifiChipAidlImpl"

    const-string v0, "Attempting to reset the SAR scenario"

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 970
    iget-object p1, p0, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->mWifiChip:Lcom/android/wifi/x/android/hardware/wifi/IWifiChip;

    invoke-interface {p1}, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip;->resetTxPowerScenario()V
    :try_end_54
    .catch Landroid/os/RemoteException; {:try_start_42 .. :try_end_54} :catch_3e
    .catch Landroid/os/ServiceSpecificException; {:try_start_42 .. :try_end_54} :catch_3c
    .catch Ljava/lang/IllegalArgumentException; {:try_start_42 .. :try_end_54} :catch_3a
    .catchall {:try_start_42 .. :try_end_54} :catchall_10

    .line 975
    :cond_54
    :try_start_54
    monitor-exit v1

    return v4

    .line 981
    :goto_56
    const-string v0, "selectTxPowerScenario"

    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->handleIllegalArgumentException(Ljava/lang/IllegalArgumentException;Ljava/lang/String;)V

    goto :goto_67

    .line 979
    :goto_5c
    const-string v0, "selectTxPowerScenario"

    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_67

    .line 977
    :goto_62
    const-string v0, "selectTxPowerScenario"

    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 983
    :goto_67
    monitor-exit v1

    return v2

    .line 984
    :goto_69
    monitor-exit v1
    :try_end_6a
    .catchall {:try_start_54 .. :try_end_6a} :catchall_10

    throw p0
.end method

.method public setAfcChannelAllowance(Lcom/android/server/wifi/hal/WifiChip$AfcChannelAllowance;)Z
    .registers 4

    .line 1879
    const-string v0, "setAfcChannelAllowance"

    .line 1883
    :try_start_2
    invoke-static {p1}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->frameworkToHalAfcChannelAllowance(Lcom/android/server/wifi/hal/WifiChip$AfcChannelAllowance;)Lcom/android/wifi/x/android/hardware/wifi/AfcChannelAllowance;

    move-result-object p1

    .line 1884
    iget-object v1, p0, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->mWifiChip:Lcom/android/wifi/x/android/hardware/wifi/IWifiChip;

    invoke-interface {v1, p1}, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip;->setAfcChannelAllowance(Lcom/android/wifi/x/android/hardware/wifi/AfcChannelAllowance;)V
    :try_end_b
    .catch Landroid/os/RemoteException; {:try_start_2 .. :try_end_b} :catch_f
    .catch Landroid/os/ServiceSpecificException; {:try_start_2 .. :try_end_b} :catch_d

    const/4 p0, 0x1

    return p0

    :catch_d
    move-exception p1

    goto :goto_11

    :catch_f
    move-exception p1

    goto :goto_15

    .line 1889
    :goto_11
    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_18

    .line 1887
    :goto_15
    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    :goto_18
    const/4 p0, 0x0

    return p0
.end method

.method public setCoexUnsafeChannels(Ljava/util/List;I)Z
    .registers 6

    .line 993
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x0

    .line 995
    :try_start_4
    const-string v2, "setCoexUnsafeChannels"

    invoke-direct {p0, v2}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->checkIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v2
    :try_end_a
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_a} :catch_22
    .catch Landroid/os/ServiceSpecificException; {:try_start_4 .. :try_end_a} :catch_20
    .catchall {:try_start_4 .. :try_end_a} :catchall_e

    if-nez v2, :cond_10

    :try_start_c
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_c .. :try_end_d} :catchall_e

    return v1

    :catchall_e
    move-exception p0

    goto :goto_31

    .line 997
    :cond_10
    :try_start_10
    invoke-static {p1}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->frameworkToHalCoexUnsafeChannels(Ljava/util/List;)[Lcom/android/wifi/x/android/hardware/wifi/IWifiChip$CoexUnsafeChannel;

    move-result-object p1

    .line 998
    invoke-static {p2}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->frameworkToHalCoexRestrictions(I)I

    move-result p2

    .line 999
    iget-object v2, p0, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->mWifiChip:Lcom/android/wifi/x/android/hardware/wifi/IWifiChip;

    invoke-interface {v2, p1, p2}, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip;->setCoexUnsafeChannels([Lcom/android/wifi/x/android/hardware/wifi/IWifiChip$CoexUnsafeChannel;I)V
    :try_end_1d
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_1d} :catch_22
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_1d} :catch_20
    .catchall {:try_start_10 .. :try_end_1d} :catchall_e

    const/4 p0, 0x1

    .line 1000
    :try_start_1e
    monitor-exit v0

    return p0

    :catch_20
    move-exception p1

    goto :goto_24

    :catch_22
    move-exception p1

    goto :goto_2a

    .line 1004
    :goto_24
    const-string p2, "setCoexUnsafeChannels"

    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_2f

    .line 1002
    :goto_2a
    const-string p2, "setCoexUnsafeChannels"

    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 1006
    :goto_2f
    monitor-exit v0

    return v1

    .line 1007
    :goto_31
    monitor-exit v0
    :try_end_32
    .catchall {:try_start_1e .. :try_end_32} :catchall_e

    throw p0
.end method

.method public setCountryCode([B)Z
    .registers 5

    .line 1016
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x0

    .line 1018
    :try_start_4
    const-string v2, "setCountryCode"

    invoke-direct {p0, v2}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->checkIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v2
    :try_end_a
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_a} :catch_1a
    .catch Landroid/os/ServiceSpecificException; {:try_start_4 .. :try_end_a} :catch_18
    .catchall {:try_start_4 .. :try_end_a} :catchall_e

    if-nez v2, :cond_10

    :try_start_c
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_c .. :try_end_d} :catchall_e

    return v1

    :catchall_e
    move-exception p0

    goto :goto_29

    .line 1019
    :cond_10
    :try_start_10
    iget-object v2, p0, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->mWifiChip:Lcom/android/wifi/x/android/hardware/wifi/IWifiChip;

    invoke-interface {v2, p1}, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip;->setCountryCode([B)V
    :try_end_15
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_15} :catch_1a
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_15} :catch_18
    .catchall {:try_start_10 .. :try_end_15} :catchall_e

    const/4 p0, 0x1

    .line 1020
    :try_start_16
    monitor-exit v0

    return p0

    :catch_18
    move-exception p1

    goto :goto_1c

    :catch_1a
    move-exception p1

    goto :goto_22

    .line 1024
    :goto_1c
    const-string v2, "setCountryCode"

    invoke-direct {p0, p1, v2}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_27

    .line 1022
    :goto_22
    const-string v2, "setCountryCode"

    invoke-direct {p0, p1, v2}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 1026
    :goto_27
    monitor-exit v0

    return v1

    .line 1027
    :goto_29
    monitor-exit v0
    :try_end_2a
    .catchall {:try_start_16 .. :try_end_2a} :catchall_e

    throw p0
.end method

.method public setLowLatencyMode(Z)Z
    .registers 5

    .line 1036
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x0

    .line 1038
    :try_start_4
    const-string v2, "setLowLatencyMode"

    invoke-direct {p0, v2}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->checkIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v2
    :try_end_a
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_a} :catch_1a
    .catch Landroid/os/ServiceSpecificException; {:try_start_4 .. :try_end_a} :catch_18
    .catchall {:try_start_4 .. :try_end_a} :catchall_e

    if-nez v2, :cond_10

    :try_start_c
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_c .. :try_end_d} :catchall_e

    return v1

    :catchall_e
    move-exception p0

    goto :goto_29

    .line 1040
    :cond_10
    :try_start_10
    iget-object v2, p0, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->mWifiChip:Lcom/android/wifi/x/android/hardware/wifi/IWifiChip;

    invoke-interface {v2, p1}, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip;->setLatencyMode(I)V
    :try_end_15
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_15} :catch_1a
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_15} :catch_18
    .catchall {:try_start_10 .. :try_end_15} :catchall_e

    const/4 p0, 0x1

    .line 1041
    :try_start_16
    monitor-exit v0

    return p0

    :catch_18
    move-exception p1

    goto :goto_1c

    :catch_1a
    move-exception p1

    goto :goto_22

    .line 1045
    :goto_1c
    const-string v2, "setLowLatencyMode"

    invoke-direct {p0, p1, v2}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_27

    .line 1043
    :goto_22
    const-string v2, "setLowLatencyMode"

    invoke-direct {p0, p1, v2}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 1047
    :goto_27
    monitor-exit v0

    return v1

    .line 1048
    :goto_29
    monitor-exit v0
    :try_end_2a
    .catchall {:try_start_16 .. :try_end_2a} :catchall_e

    throw p0
.end method

.method public setMloMode(I)I
    .registers 5

    .line 1855
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    const/16 v1, 0x9

    .line 1857
    :try_start_5
    const-string v2, "setMloMode"

    invoke-direct {p0, v2}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->checkIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_34

    .line 1858
    iget-object v2, p0, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->mWifiChip:Lcom/android/wifi/x/android/hardware/wifi/IWifiChip;

    invoke-direct {p0, p1}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->frameworkToAidlMloMode(I)I

    move-result p1

    invoke-interface {v2, p1}, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip;->setMloMode(I)V
    :try_end_16
    .catch Landroid/os/RemoteException; {:try_start_5 .. :try_end_16} :catch_1e
    .catch Landroid/os/ServiceSpecificException; {:try_start_5 .. :try_end_16} :catch_1c
    .catch Ljava/lang/IllegalArgumentException; {:try_start_5 .. :try_end_16} :catch_1a
    .catchall {:try_start_5 .. :try_end_16} :catchall_18

    const/4 v1, 0x0

    goto :goto_34

    :catchall_18
    move-exception p0

    goto :goto_36

    :catch_1a
    move-exception p1

    goto :goto_20

    :catch_1c
    move-exception p1

    goto :goto_27

    :catch_1e
    move-exception p1

    goto :goto_2f

    .line 1867
    :goto_20
    :try_start_20
    const-string v1, "setMloMode"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->handleIllegalArgumentException(Ljava/lang/IllegalArgumentException;Ljava/lang/String;)V

    const/4 v1, 0x7

    goto :goto_34

    .line 1864
    :goto_27
    const-string v1, "setMloMode"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    .line 1865
    iget v1, p1, Landroid/os/ServiceSpecificException;->errorCode:I

    goto :goto_34

    .line 1862
    :goto_2f
    const-string v2, "setMloMode"

    invoke-direct {p0, p1, v2}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 1870
    :cond_34
    :goto_34
    monitor-exit v0

    return v1

    .line 1871
    :goto_36
    monitor-exit v0
    :try_end_37
    .catchall {:try_start_20 .. :try_end_37} :catchall_18

    throw p0
.end method

.method public setMultiStaPrimaryConnection(Ljava/lang/String;)Z
    .registers 5

    .line 1057
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x0

    .line 1059
    :try_start_4
    const-string v2, "setMultiStaPrimaryConnection"

    invoke-direct {p0, v2}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->checkIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v2
    :try_end_a
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_a} :catch_1a
    .catch Landroid/os/ServiceSpecificException; {:try_start_4 .. :try_end_a} :catch_18
    .catchall {:try_start_4 .. :try_end_a} :catchall_e

    if-nez v2, :cond_10

    :try_start_c
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_c .. :try_end_d} :catchall_e

    return v1

    :catchall_e
    move-exception p0

    goto :goto_29

    .line 1060
    :cond_10
    :try_start_10
    iget-object v2, p0, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->mWifiChip:Lcom/android/wifi/x/android/hardware/wifi/IWifiChip;

    invoke-interface {v2, p1}, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip;->setMultiStaPrimaryConnection(Ljava/lang/String;)V
    :try_end_15
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_15} :catch_1a
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_15} :catch_18
    .catchall {:try_start_10 .. :try_end_15} :catchall_e

    const/4 p0, 0x1

    .line 1061
    :try_start_16
    monitor-exit v0

    return p0

    :catch_18
    move-exception p1

    goto :goto_1c

    :catch_1a
    move-exception p1

    goto :goto_22

    .line 1065
    :goto_1c
    const-string v2, "setMultiStaPrimaryConnection"

    invoke-direct {p0, p1, v2}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_27

    .line 1063
    :goto_22
    const-string v2, "setMultiStaPrimaryConnection"

    invoke-direct {p0, p1, v2}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 1067
    :goto_27
    monitor-exit v0

    return v1

    .line 1068
    :goto_29
    monitor-exit v0
    :try_end_2a
    .catchall {:try_start_16 .. :try_end_2a} :catchall_e

    throw p0
.end method

.method public setMultiStaUseCase(I)Z
    .registers 5

    .line 1077
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x0

    .line 1079
    :try_start_4
    const-string v2, "setMultiStaUseCase"

    invoke-direct {p0, v2}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->checkIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v2
    :try_end_a
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_a} :catch_20
    .catch Landroid/os/ServiceSpecificException; {:try_start_4 .. :try_end_a} :catch_1e
    .catch Ljava/lang/IllegalArgumentException; {:try_start_4 .. :try_end_a} :catch_1c
    .catchall {:try_start_4 .. :try_end_a} :catchall_e

    if-nez v2, :cond_10

    :try_start_c
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_c .. :try_end_d} :catchall_e

    return v1

    :catchall_e
    move-exception p0

    goto :goto_35

    .line 1080
    :cond_10
    :try_start_10
    iget-object v2, p0, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->mWifiChip:Lcom/android/wifi/x/android/hardware/wifi/IWifiChip;

    invoke-static {p1}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->frameworkToHalMultiStaUseCase(I)B

    move-result p1

    invoke-interface {v2, p1}, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip;->setMultiStaUseCase(B)V
    :try_end_19
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_19} :catch_20
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_19} :catch_1e
    .catch Ljava/lang/IllegalArgumentException; {:try_start_10 .. :try_end_19} :catch_1c
    .catchall {:try_start_10 .. :try_end_19} :catchall_e

    const/4 p0, 0x1

    .line 1081
    :try_start_1a
    monitor-exit v0

    return p0

    :catch_1c
    move-exception p1

    goto :goto_22

    :catch_1e
    move-exception p1

    goto :goto_28

    :catch_20
    move-exception p1

    goto :goto_2e

    .line 1087
    :goto_22
    const-string v2, "setMultiStaUseCase"

    invoke-direct {p0, p1, v2}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->handleIllegalArgumentException(Ljava/lang/IllegalArgumentException;Ljava/lang/String;)V

    goto :goto_33

    .line 1085
    :goto_28
    const-string v2, "setMultiStaUseCase"

    invoke-direct {p0, p1, v2}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_33

    .line 1083
    :goto_2e
    const-string v2, "setMultiStaUseCase"

    invoke-direct {p0, p1, v2}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 1089
    :goto_33
    monitor-exit v0

    return v1

    .line 1090
    :goto_35
    monitor-exit v0
    :try_end_36
    .catchall {:try_start_1a .. :try_end_36} :catchall_e

    throw p0
.end method

.method public setVoipMode(I)Z
    .registers 8

    .line 1189
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x0

    .line 1191
    :try_start_4
    const-string v2, "setVoipMode"

    invoke-direct {p0, v2}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->checkIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_32

    const/4 v2, 0x2

    .line 1192
    invoke-static {v2}, Lcom/android/server/wifi/hal/WifiHalAidlImpl;->isServiceVersionAtLeast(I)Z

    move-result v2

    if-eqz v2, :cond_32

    iget-wide v2, p0, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->mHalFeatureSet:J

    const-wide/16 v4, 0x200

    .line 1193
    invoke-static {v2, v3, v4, v5}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->bitmapContains(JJ)Z

    move-result v2

    if-nez v2, :cond_1e

    goto :goto_32

    .line 1196
    :cond_1e
    iget-object v2, p0, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->mWifiChip:Lcom/android/wifi/x/android/hardware/wifi/IWifiChip;

    invoke-static {p1}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->frameworkToHalVoipMode(I)I

    move-result p1

    invoke-interface {v2, p1}, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip;->setVoipMode(I)V
    :try_end_27
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_27} :catch_30
    .catch Landroid/os/ServiceSpecificException; {:try_start_4 .. :try_end_27} :catch_2e
    .catch Ljava/lang/IllegalArgumentException; {:try_start_4 .. :try_end_27} :catch_2c
    .catchall {:try_start_4 .. :try_end_27} :catchall_2a

    const/4 p0, 0x1

    .line 1197
    :try_start_28
    monitor-exit v0

    return p0

    :catchall_2a
    move-exception p0

    goto :goto_47

    :catch_2c
    move-exception p1

    goto :goto_34

    :catch_2e
    move-exception p1

    goto :goto_3a

    :catch_30
    move-exception p1

    goto :goto_40

    .line 1194
    :cond_32
    :goto_32
    monitor-exit v0

    return v1

    .line 1203
    :goto_34
    const-string v2, "setVoipMode"

    invoke-direct {p0, p1, v2}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->handleIllegalArgumentException(Ljava/lang/IllegalArgumentException;Ljava/lang/String;)V

    goto :goto_45

    .line 1201
    :goto_3a
    const-string v2, "setVoipMode"

    invoke-direct {p0, p1, v2}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_45

    .line 1199
    :goto_40
    const-string v2, "setVoipMode"

    invoke-direct {p0, p1, v2}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 1205
    :goto_45
    monitor-exit v0

    return v1

    .line 1206
    :goto_47
    monitor-exit v0
    :try_end_48
    .catchall {:try_start_28 .. :try_end_48} :catchall_2a

    throw p0
.end method

.method public startLoggingToDebugRingBuffer(Ljava/lang/String;III)Z
    .registers 8

    .line 1100
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x0

    .line 1102
    :try_start_4
    const-string v2, "startLoggingToDebugRingBuffer"

    invoke-direct {p0, v2}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->checkIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v2
    :try_end_a
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_a} :catch_1a
    .catch Landroid/os/ServiceSpecificException; {:try_start_4 .. :try_end_a} :catch_18
    .catchall {:try_start_4 .. :try_end_a} :catchall_e

    if-nez v2, :cond_10

    :try_start_c
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_c .. :try_end_d} :catchall_e

    return v1

    :catchall_e
    move-exception p0

    goto :goto_29

    .line 1103
    :cond_10
    :try_start_10
    iget-object v2, p0, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->mWifiChip:Lcom/android/wifi/x/android/hardware/wifi/IWifiChip;

    invoke-interface {v2, p1, p2, p3, p4}, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip;->startLoggingToDebugRingBuffer(Ljava/lang/String;III)V
    :try_end_15
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_15} :catch_1a
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_15} :catch_18
    .catchall {:try_start_10 .. :try_end_15} :catchall_e

    const/4 p0, 0x1

    .line 1105
    :try_start_16
    monitor-exit v0

    return p0

    :catch_18
    move-exception p1

    goto :goto_1c

    :catch_1a
    move-exception p1

    goto :goto_22

    .line 1109
    :goto_1c
    const-string p2, "startLoggingToDebugRingBuffer"

    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_27

    .line 1107
    :goto_22
    const-string p2, "startLoggingToDebugRingBuffer"

    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 1111
    :goto_27
    monitor-exit v0

    return v1

    .line 1112
    :goto_29
    monitor-exit v0
    :try_end_2a
    .catchall {:try_start_16 .. :try_end_2a} :catchall_e

    throw p0
.end method

.method public stopLoggingToDebugRingBuffer()Z
    .registers 5

    .line 1121
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x0

    .line 1123
    :try_start_4
    const-string v2, "stopLoggingToDebugRingBuffer"

    invoke-direct {p0, v2}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->checkIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v2
    :try_end_a
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_a} :catch_1a
    .catch Landroid/os/ServiceSpecificException; {:try_start_4 .. :try_end_a} :catch_18
    .catchall {:try_start_4 .. :try_end_a} :catchall_e

    if-nez v2, :cond_10

    :try_start_c
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_c .. :try_end_d} :catchall_e

    return v1

    :catchall_e
    move-exception p0

    goto :goto_29

    .line 1124
    :cond_10
    :try_start_10
    iget-object v2, p0, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->mWifiChip:Lcom/android/wifi/x/android/hardware/wifi/IWifiChip;

    invoke-interface {v2}, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip;->stopLoggingToDebugRingBuffer()V
    :try_end_15
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_15} :catch_1a
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_15} :catch_18
    .catchall {:try_start_10 .. :try_end_15} :catchall_e

    const/4 p0, 0x1

    .line 1125
    :try_start_16
    monitor-exit v0

    return p0

    :catch_18
    move-exception v2

    goto :goto_1c

    :catch_1a
    move-exception v2

    goto :goto_22

    .line 1129
    :goto_1c
    const-string v3, "stopLoggingToDebugRingBuffer"

    invoke-direct {p0, v2, v3}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_27

    .line 1127
    :goto_22
    const-string v3, "stopLoggingToDebugRingBuffer"

    invoke-direct {p0, v2, v3}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 1131
    :goto_27
    monitor-exit v0

    return v1

    .line 1132
    :goto_29
    monitor-exit v0
    :try_end_2a
    .catchall {:try_start_16 .. :try_end_2a} :catchall_e

    throw p0
.end method

.method public triggerSubsystemRestart()Z
    .registers 5

    .line 1141
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x0

    .line 1143
    :try_start_4
    const-string v2, "triggerSubsystemRestart"

    invoke-direct {p0, v2}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->checkIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v2
    :try_end_a
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_a} :catch_1a
    .catch Landroid/os/ServiceSpecificException; {:try_start_4 .. :try_end_a} :catch_18
    .catchall {:try_start_4 .. :try_end_a} :catchall_e

    if-nez v2, :cond_10

    :try_start_c
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_c .. :try_end_d} :catchall_e

    return v1

    :catchall_e
    move-exception p0

    goto :goto_29

    .line 1144
    :cond_10
    :try_start_10
    iget-object v2, p0, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->mWifiChip:Lcom/android/wifi/x/android/hardware/wifi/IWifiChip;

    invoke-interface {v2}, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip;->triggerSubsystemRestart()V
    :try_end_15
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_15} :catch_1a
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_15} :catch_18
    .catchall {:try_start_10 .. :try_end_15} :catchall_e

    const/4 p0, 0x1

    .line 1145
    :try_start_16
    monitor-exit v0

    return p0

    :catch_18
    move-exception v2

    goto :goto_1c

    :catch_1a
    move-exception v2

    goto :goto_22

    .line 1149
    :goto_1c
    const-string v3, "triggerSubsystemRestart"

    invoke-direct {p0, v2, v3}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_27

    .line 1147
    :goto_22
    const-string v3, "triggerSubsystemRestart"

    invoke-direct {p0, v2, v3}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 1151
    :goto_27
    monitor-exit v0

    return v1

    .line 1152
    :goto_29
    monitor-exit v0
    :try_end_2a
    .catchall {:try_start_16 .. :try_end_2a} :catchall_e

    throw p0
.end method
