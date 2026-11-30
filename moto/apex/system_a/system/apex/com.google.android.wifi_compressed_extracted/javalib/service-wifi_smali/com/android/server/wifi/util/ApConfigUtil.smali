.class public Lcom/android/server/wifi/util/ApConfigUtil;
.super Ljava/lang/Object;
.source "ApConfigUtil.java"


# static fields
.field private static final sBandToOperatingClass:Landroid/util/SparseArray;

.field private static final sRandom:Ljava/util/Random;

.field private static sVerboseLoggingEnabled:Z


# direct methods
.method public static synthetic $r8$lambda$-iaEzmMVgW-2zUdFZmpl0cUC-O8(Ljava/util/List;Landroid/net/wifi/WifiAvailableChannel;)V
    .registers 2

    .line 462
    invoke-virtual {p1}, Landroid/net/wifi/WifiAvailableChannel;->getFrequencyMhz()I

    move-result p1

    invoke-static {p1}, Landroid/net/wifi/ScanResult;->convertFrequencyMhzToChannelIfSupported(I)I

    move-result p1

    .line 461
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public static synthetic $r8$lambda$F19XAVoUSxr9GLcyWv6fUOiMiqQ(ILjava/lang/Integer;)Ljava/lang/Integer;
    .registers 2

    .line 572
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-static {p1, p0}, Lcom/android/server/wifi/util/ApConfigUtil;->convertChannelToFrequency(II)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$FwUJriXvo3VjgMSawKCIqkjqIMc(Ljava/util/List;Landroid/net/wifi/WifiAvailableChannel;)V
    .registers 2

    .line 459
    invoke-virtual {p1}, Landroid/net/wifi/WifiAvailableChannel;->getFrequencyMhz()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method static constructor <clinit>()V
    .registers 5

    .line 100
    new-instance v0, Ljava/util/Random;

    invoke-direct {v0}, Ljava/util/Random;-><init>()V

    sput-object v0, Lcom/android/server/wifi/util/ApConfigUtil;->sRandom:Ljava/util/Random;

    const/4 v0, 0x0

    .line 101
    sput-boolean v0, Lcom/android/server/wifi/util/ApConfigUtil;->sVerboseLoggingEnabled:Z

    .line 115
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    sput-object v0, Lcom/android/server/wifi/util/ApConfigUtil;->sBandToOperatingClass:Landroid/util/SparseArray;

    const/16 v1, 0x53

    const/16 v2, 0x54

    const/16 v3, 0x51

    const/16 v4, 0x52

    .line 117
    filled-new-array {v3, v4, v1, v2}, [I

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v0, v2, v1}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    const/16 v1, 0x10

    .line 118
    new-array v1, v1, [I

    fill-array-data v1, :array_38

    const/4 v2, 0x2

    invoke-virtual {v0, v2, v1}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    const/4 v1, 0x6

    .line 120
    new-array v1, v1, [I

    fill-array-data v1, :array_5c

    const/4 v2, 0x4

    invoke-virtual {v0, v2, v1}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    return-void

    nop

    :array_38
    .array-data 4
        0x73
        0x74
        0x75
        0x76
        0x77
        0x78
        0x79
        0x7a
        0x7b
        0x7c
        0x7d
        0x7e
        0x7f
        0x80
        0x81
        0x82
    .end array-data

    :array_5c
    .array-data 4
        0x83
        0x84
        0x85
        0x86
        0x87
        0x88
    .end array-data
.end method

.method private static addDfsChannelsIfNeeded(Ljava/util/List;ILcom/android/server/wifi/WifiNative;Landroid/net/wifi/util/WifiResourceCache;Z)Ljava/util/List;
    .registers 7

    const v0, 0x7f020058

    .line 415
    invoke-virtual {p3, v0}, Landroid/net/wifi/util/WifiResourceCache;->getBoolean(I)Z

    move-result p3

    if-eqz p3, :cond_32

    const/4 p3, 0x2

    if-ne p1, p3, :cond_32

    const/4 p1, 0x4

    .line 417
    invoke-virtual {p2, p1}, Lcom/android/server/wifi/WifiNative;->getChannelsForBand(I)[I

    move-result-object p1

    .line 419
    array-length p2, p1

    const/4 p3, 0x0

    :goto_13
    if-ge p3, p2, :cond_32

    aget v0, p1, p3

    if-eqz p4, :cond_1a

    goto :goto_1e

    .line 421
    :cond_1a
    invoke-static {v0}, Landroid/net/wifi/ScanResult;->convertFrequencyMhzToChannelIfSupported(I)I

    move-result v0

    .line 422
    :goto_1e
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {p0, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2f

    .line 423
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p0, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_2f
    add-int/lit8 p3, p3, 0x1

    goto :goto_13

    :cond_32
    return-object p0
.end method

.method public static apConfig2wifiScannerBand(I)I
    .registers 3

    .line 0
    const/4 v0, 0x1

    if-eq p0, v0, :cond_13

    const/4 v0, 0x2

    if-eq p0, v0, :cond_13

    const/4 v0, 0x4

    const/16 v1, 0x8

    if-eq p0, v0, :cond_12

    if-eq p0, v1, :cond_f

    const/4 p0, 0x0

    return p0

    :cond_f
    const/16 p0, 0x10

    return p0

    :cond_12
    return v1

    :cond_13
    return v0
.end method

.method public static append24GToBandIf24GSupported(ILandroid/net/wifi/WifiContext;)I
    .registers 3

    const/4 v0, 0x1

    .line 255
    invoke-static {v0, p1}, Lcom/android/server/wifi/util/ApConfigUtil;->isBandSupported(ILandroid/net/wifi/WifiContext;)Z

    move-result p1

    if-eqz p1, :cond_8

    or-int/2addr p0, v0

    :cond_8
    return p0
.end method

.method public static append5GToBandIf5GSupported(ILandroid/net/wifi/WifiContext;)I
    .registers 3

    const/4 v0, 0x2

    .line 269
    invoke-static {v0, p1}, Lcom/android/server/wifi/util/ApConfigUtil;->isBandSupported(ILandroid/net/wifi/WifiContext;)Z

    move-result p1

    if-eqz p1, :cond_8

    or-int/2addr p0, v0

    :cond_8
    return p0
.end method

.method public static bandToString(I)Ljava/lang/String;
    .registers 3

    .line 128
    new-instance v0, Ljava/util/StringJoiner;

    const-string v1, " & "

    invoke-direct {v0, v1}, Ljava/util/StringJoiner;-><init>(Ljava/lang/CharSequence;)V

    .line 129
    const-string v1, "unspecified"

    invoke-virtual {v0, v1}, Ljava/util/StringJoiner;->setEmptyValue(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    and-int/lit8 v1, p0, 0x1

    if-eqz v1, :cond_15

    .line 131
    const-string v1, "2Ghz"

    invoke-virtual {v0, v1}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    :cond_15
    and-int/lit8 v1, p0, 0x2

    if-eqz v1, :cond_1e

    .line 136
    const-string v1, "5Ghz"

    invoke-virtual {v0, v1}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    :cond_1e
    and-int/lit8 v1, p0, 0x4

    if-eqz v1, :cond_27

    .line 141
    const-string v1, "6Ghz"

    invoke-virtual {v0, v1}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    :cond_27
    and-int/lit8 v1, p0, 0x8

    if-eqz v1, :cond_30

    .line 146
    const-string v1, "60Ghz"

    invoke-virtual {v0, v1}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    :cond_30
    and-int/lit8 p0, p0, -0x10

    if-eqz p0, :cond_37

    .line 150
    const-string p0, "Invalid band"

    return-object p0

    .line 152
    :cond_37
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static canHALConvertRestrictedSecurityTypeFor6GHz(Landroid/net/wifi/util/WifiResourceCache;I)Z
    .registers 3

    const/4 v0, 0x2

    if-ne p1, v0, :cond_e

    const p1, 0x7f020051

    .line 837
    invoke-virtual {p0, p1}, Landroid/net/wifi/util/WifiResourceCache;->getBoolean(I)Z

    move-result p0

    if-eqz p0, :cond_e

    const/4 p0, 0x1

    return p0

    :cond_e
    const/4 p0, 0x0

    return p0
.end method

.method public static checkConfigurationChangeNeedToRestart(Landroid/net/wifi/SoftApConfiguration;Landroid/net/wifi/SoftApConfiguration;)Z
    .registers 4

    .line 1469
    invoke-virtual {p0}, Landroid/net/wifi/SoftApConfiguration;->getWifiSsid()Landroid/net/wifi/WifiSsid;

    move-result-object v0

    invoke-virtual {p1}, Landroid/net/wifi/SoftApConfiguration;->getWifiSsid()Landroid/net/wifi/WifiSsid;

    move-result-object v1

    invoke-static {v0, v1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_71

    .line 1470
    invoke-virtual {p0}, Landroid/net/wifi/SoftApConfiguration;->getBssid()Landroid/net/MacAddress;

    move-result-object v0

    invoke-virtual {p1}, Landroid/net/wifi/SoftApConfiguration;->getBssid()Landroid/net/MacAddress;

    move-result-object v1

    invoke-static {v0, v1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_71

    .line 1471
    invoke-virtual {p0}, Landroid/net/wifi/SoftApConfiguration;->getSecurityType()I

    move-result v0

    invoke-virtual {p1}, Landroid/net/wifi/SoftApConfiguration;->getSecurityType()I

    move-result v1

    if-ne v0, v1, :cond_71

    .line 1472
    invoke-virtual {p0}, Landroid/net/wifi/SoftApConfiguration;->getPassphrase()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Landroid/net/wifi/SoftApConfiguration;->getPassphrase()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_71

    .line 1473
    invoke-virtual {p0}, Landroid/net/wifi/SoftApConfiguration;->isHiddenSsid()Z

    move-result v0

    invoke-virtual {p1}, Landroid/net/wifi/SoftApConfiguration;->isHiddenSsid()Z

    move-result v1

    if-ne v0, v1, :cond_71

    .line 1474
    invoke-virtual {p0}, Landroid/net/wifi/SoftApConfiguration;->getBand()I

    move-result v0

    invoke-virtual {p1}, Landroid/net/wifi/SoftApConfiguration;->getBand()I

    move-result v1

    if-ne v0, v1, :cond_71

    .line 1475
    invoke-virtual {p0}, Landroid/net/wifi/SoftApConfiguration;->getChannel()I

    move-result v0

    invoke-virtual {p1}, Landroid/net/wifi/SoftApConfiguration;->getChannel()I

    move-result v1

    if-ne v0, v1, :cond_71

    .line 1476
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result v0

    if-eqz v0, :cond_6f

    invoke-virtual {p0}, Landroid/net/wifi/SoftApConfiguration;->getChannels()Landroid/util/SparseIntArray;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    .line 1477
    invoke-virtual {p1}, Landroid/net/wifi/SoftApConfiguration;->getChannels()Landroid/util/SparseIntArray;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_6f

    goto :goto_71

    :cond_6f
    const/4 p0, 0x0

    return p0

    :cond_71
    :goto_71
    const/4 p0, 0x1

    return p0
.end method

.method public static checkSupportAllConfiguration(Landroid/net/wifi/SoftApConfiguration;Landroid/net/wifi/SoftApCapability;)Z
    .registers 11

    const-wide/16 v0, 0x2

    .line 1490
    invoke-virtual {p1, v0, v1}, Landroid/net/wifi/SoftApCapability;->areFeaturesSupported(J)Z

    move-result v0

    const-string v1, "ApConfigUtil"

    const/4 v2, 0x0

    if-nez v0, :cond_27

    .line 1491
    invoke-virtual {p0}, Landroid/net/wifi/SoftApConfiguration;->getMaxNumberOfClients()I

    move-result v0

    if-nez v0, :cond_21

    invoke-virtual {p0}, Landroid/net/wifi/SoftApConfiguration;->isClientControlByUserEnabled()Z

    move-result v0

    if-nez v0, :cond_21

    .line 1492
    invoke-virtual {p0}, Landroid/net/wifi/SoftApConfiguration;->getBlockedClientList()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-eqz v0, :cond_27

    .line 1493
    :cond_21
    const-string p0, "Error, Client control requires HAL support"

    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    :cond_27
    const-wide/16 v3, 0x4

    .line 1496
    invoke-virtual {p1, v3, v4}, Landroid/net/wifi/SoftApCapability;->areFeaturesSupported(J)Z

    move-result v0

    const/4 v3, 0x2

    if-nez v0, :cond_43

    .line 1497
    invoke-virtual {p0}, Landroid/net/wifi/SoftApConfiguration;->getSecurityType()I

    move-result v0

    if-eq v0, v3, :cond_3d

    .line 1498
    invoke-virtual {p0}, Landroid/net/wifi/SoftApConfiguration;->getSecurityType()I

    move-result v0

    const/4 v4, 0x3

    if-ne v0, v4, :cond_43

    .line 1499
    :cond_3d
    const-string p0, "Error, SAE requires HAL support"

    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    :cond_43
    const-wide/16 v4, 0x8

    .line 1503
    invoke-virtual {p1, v4, v5}, Landroid/net/wifi/SoftApCapability;->areFeaturesSupported(J)Z

    move-result v0

    const/4 v4, 0x1

    if-nez v0, :cond_70

    .line 1504
    invoke-virtual {p0}, Landroid/net/wifi/SoftApConfiguration;->getBssid()Landroid/net/MacAddress;

    move-result-object v0

    if-eqz v0, :cond_58

    .line 1505
    const-string p0, "Error, MAC address customization requires HAL support"

    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    .line 1508
    :cond_58
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result v0

    if-eqz v0, :cond_70

    .line 1509
    invoke-virtual {p0}, Landroid/net/wifi/SoftApConfiguration;->getMacRandomizationSetting()I

    move-result v0

    if-eq v0, v4, :cond_6a

    .line 1511
    invoke-virtual {p0}, Landroid/net/wifi/SoftApConfiguration;->getMacRandomizationSetting()I

    move-result v0

    if-ne v0, v3, :cond_70

    .line 1513
    :cond_6a
    const-string p0, "Error, MAC randomization requires HAL support"

    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    .line 1518
    :cond_70
    invoke-virtual {p0}, Landroid/net/wifi/SoftApConfiguration;->getBands()[I

    move-result-object v0

    array-length v3, v0

    move v5, v2

    move v6, v5

    :goto_77
    if-ge v5, v3, :cond_7f

    aget v7, v0, v5

    or-int/2addr v6, v7

    add-int/lit8 v5, v5, 0x1

    goto :goto_77

    :cond_7f
    const-wide/16 v7, 0x20

    .line 1521
    invoke-virtual {p1, v7, v8}, Landroid/net/wifi/SoftApCapability;->areFeaturesSupported(J)Z

    move-result v0

    if-nez v0, :cond_91

    and-int/lit8 v0, v6, 0x1

    if-eqz v0, :cond_91

    .line 1523
    const-string p0, "Error, 2.4Ghz band requires HAL support"

    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    :cond_91
    const-wide/16 v7, 0x40

    .line 1527
    invoke-virtual {p1, v7, v8}, Landroid/net/wifi/SoftApCapability;->areFeaturesSupported(J)Z

    move-result v0

    if-nez v0, :cond_a3

    and-int/lit8 v0, v6, 0x2

    if-eqz v0, :cond_a3

    .line 1529
    const-string p0, "Error, 5Ghz band requires HAL support"

    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    :cond_a3
    const-wide/16 v7, 0x80

    .line 1533
    invoke-virtual {p1, v7, v8}, Landroid/net/wifi/SoftApCapability;->areFeaturesSupported(J)Z

    move-result v0

    if-nez v0, :cond_b5

    and-int/lit8 v0, v6, 0x4

    if-eqz v0, :cond_b5

    .line 1535
    const-string p0, "Error, 6Ghz band requires HAL support"

    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    :cond_b5
    const-wide/16 v7, 0x100

    .line 1539
    invoke-virtual {p1, v7, v8}, Landroid/net/wifi/SoftApCapability;->areFeaturesSupported(J)Z

    move-result v0

    if-nez v0, :cond_c7

    and-int/lit8 v0, v6, 0x8

    if-eqz v0, :cond_c7

    .line 1541
    const-string p0, "Error, 60Ghz band requires HAL support"

    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    :cond_c7
    const-wide/16 v5, 0x400

    .line 1545
    invoke-virtual {p1, v5, v6}, Landroid/net/wifi/SoftApCapability;->areFeaturesSupported(J)Z

    move-result v0

    if-nez v0, :cond_dc

    .line 1546
    invoke-virtual {p0}, Landroid/net/wifi/SoftApConfiguration;->getSecurityType()I

    move-result v0

    const/4 v3, 0x4

    if-ne v0, v3, :cond_dc

    .line 1547
    const-string p0, "Error, OWE transition requires HAL support"

    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    :cond_dc
    const-wide/16 v5, 0x800

    .line 1551
    invoke-virtual {p1, v5, v6}, Landroid/net/wifi/SoftApCapability;->areFeaturesSupported(J)Z

    move-result v0

    if-nez v0, :cond_f1

    .line 1552
    invoke-virtual {p0}, Landroid/net/wifi/SoftApConfiguration;->getSecurityType()I

    move-result v0

    const/4 v3, 0x5

    if-ne v0, v3, :cond_f1

    .line 1553
    const-string p0, "Error, OWE requires HAL support"

    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    .line 1559
    :cond_f1
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result v0

    if-eqz v0, :cond_137

    invoke-virtual {p0}, Landroid/net/wifi/SoftApConfiguration;->getBands()[I

    move-result-object v0

    array-length v0, v0

    if-le v0, v4, :cond_137

    .line 1560
    invoke-virtual {p0}, Landroid/net/wifi/SoftApConfiguration;->getBands()[I

    move-result-object v0

    .line 1561
    aget v3, v0, v2

    and-int/lit8 v3, v3, 0x8

    if-nez v3, :cond_131

    aget v0, v0, v4

    and-int/lit8 v0, v0, 0x8

    if-eqz v0, :cond_10f

    goto :goto_131

    :cond_10f
    const-wide/16 v5, 0x1

    .line 1566
    invoke-virtual {p1, v5, v6}, Landroid/net/wifi/SoftApCapability;->areFeaturesSupported(J)Z

    move-result p1

    if-nez p1, :cond_137

    .line 1567
    invoke-virtual {p0}, Landroid/net/wifi/SoftApConfiguration;->getChannels()Landroid/util/SparseIntArray;

    move-result-object p1

    invoke-virtual {p1, v2}, Landroid/util/SparseIntArray;->valueAt(I)I

    move-result p1

    if-eqz p1, :cond_12b

    .line 1568
    invoke-virtual {p0}, Landroid/net/wifi/SoftApConfiguration;->getChannels()Landroid/util/SparseIntArray;

    move-result-object p0

    invoke-virtual {p0, v4}, Landroid/util/SparseIntArray;->valueAt(I)I

    move-result p0

    if-nez p0, :cond_137

    .line 1569
    :cond_12b
    const-string p0, "Error, dual APs requires HAL ACS support when channel isn\'t specified"

    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    .line 1563
    :cond_131
    :goto_131
    const-string p0, "Error, dual APs doesn\'t support on 60GHz"

    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    :cond_137
    return v4
.end method

.method public static chooseApChannel(ILcom/android/server/wifi/coex/CoexManager;Landroid/net/wifi/util/WifiResourceCache;Landroid/net/wifi/SoftApCapability;)I
    .registers 21

    move/from16 v0, p0

    .line 547
    invoke-static {v0}, Lcom/android/server/wifi/util/ApConfigUtil;->isBandValid(I)Z

    move-result v1

    const/4 v2, -0x1

    const-string v3, "ApConfigUtil"

    if-nez v1, :cond_1d

    .line 548
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v4, "Invalid band: "

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    .line 552
    :cond_1d
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    .line 553
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result v4

    if-eqz v4, :cond_2c

    .line 554
    invoke-static/range {p1 .. p1}, Lcom/android/server/wifi/util/ApConfigUtil;->getUnsafeChannelFreqsFromCoex(Lcom/android/server/wifi/coex/CoexManager;)Ljava/util/Set;

    move-result-object v1

    :cond_2c
    const/16 v4, 0x8

    const/4 v5, 0x4

    const/4 v6, 0x2

    const/4 v7, 0x1

    .line 556
    filled-new-array {v4, v5, v6, v7}, [I

    move-result-object v4

    const/4 v8, 0x0

    move v9, v8

    move v10, v9

    :goto_38
    if-ge v9, v5, :cond_d2

    .line 562
    aget v11, v4, v9

    and-int v12, v0, v11

    if-nez v12, :cond_44

    move-object/from16 v12, p3

    goto/16 :goto_ce

    :cond_44
    move-object/from16 v12, p3

    .line 566
    invoke-virtual {v12, v11}, Landroid/net/wifi/SoftApCapability;->getSupportedChannelList(I)[I

    move-result-object v13

    if-eqz v13, :cond_ce

    .line 567
    array-length v14, v13

    if-nez v14, :cond_51

    goto/16 :goto_ce

    .line 571
    :cond_51
    invoke-static {v13}, Ljava/util/Arrays;->stream([I)Ljava/util/stream/IntStream;

    move-result-object v13

    invoke-interface {v13}, Ljava/util/stream/IntStream;->boxed()Ljava/util/stream/Stream;

    move-result-object v13

    new-instance v14, Lcom/android/server/wifi/util/ApConfigUtil$$ExternalSyntheticLambda2;

    invoke-direct {v14, v11}, Lcom/android/server/wifi/util/ApConfigUtil$$ExternalSyntheticLambda2;-><init>(I)V

    .line 572
    invoke-interface {v13, v14}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v11

    .line 573
    invoke-static {}, Ljava/util/stream/Collectors;->toList()Ljava/util/stream/Collector;

    move-result-object v13

    invoke-interface {v11, v13}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/util/List;

    .line 575
    new-instance v13, Ljava/util/ArrayList;

    invoke-direct {v13}, Ljava/util/ArrayList;-><init>()V

    .line 576
    new-instance v14, Ljava/util/ArrayList;

    invoke-direct {v14}, Ljava/util/ArrayList;-><init>()V

    .line 577
    invoke-interface {v11}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :goto_7a
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v15

    if-eqz v15, :cond_97

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Ljava/lang/Integer;

    invoke-virtual {v15}, Ljava/lang/Integer;->intValue()I

    .line 578
    invoke-interface {v1, v15}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v16

    if-eqz v16, :cond_93

    .line 579
    invoke-interface {v14, v15}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_7a

    .line 581
    :cond_93
    invoke-interface {v13, v15}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_7a

    .line 585
    :cond_97
    invoke-interface {v13}, Ljava/util/List;->isEmpty()Z

    move-result v11

    if-nez v11, :cond_b2

    .line 586
    sget-object v0, Lcom/android/server/wifi/util/ApConfigUtil;->sRandom:Ljava/util/Random;

    invoke-interface {v13}, Ljava/util/List;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/util/Random;->nextInt(I)I

    move-result v0

    invoke-interface {v13, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    return v0

    .line 587
    :cond_b2
    invoke-interface {v14}, Ljava/util/List;->isEmpty()Z

    move-result v11

    if-nez v11, :cond_ce

    if-nez v10, :cond_ce

    .line 589
    sget-object v10, Lcom/android/server/wifi/util/ApConfigUtil;->sRandom:Ljava/util/Random;

    .line 590
    invoke-interface {v14}, Ljava/util/List;->size()I

    move-result v11

    invoke-virtual {v10, v11}, Ljava/util/Random;->nextInt(I)I

    move-result v10

    .line 589
    invoke-interface {v14, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/Integer;

    invoke-virtual {v10}, Ljava/lang/Integer;->intValue()I

    move-result v10

    :cond_ce
    :goto_ce
    add-int/lit8 v9, v9, 0x1

    goto/16 :goto_38

    .line 595
    :cond_d2
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result v4

    if-eqz v4, :cond_e0

    .line 597
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/wifi/coex/CoexManager;->getCoexRestrictions()I

    move-result v4

    and-int/2addr v4, v6

    if-eqz v4, :cond_e0

    move v8, v7

    :cond_e0
    if-nez v8, :cond_e5

    if-eqz v10, :cond_e5

    return v10

    .line 604
    :cond_e5
    invoke-static {v0, v7}, Lcom/android/server/wifi/util/ApConfigUtil;->containsBand(II)Z

    move-result v0

    if-eqz v0, :cond_107

    const/4 v0, 0x6

    .line 605
    invoke-static {v0, v7}, Lcom/android/server/wifi/util/ApConfigUtil;->convertChannelToFrequency(II)I

    move-result v0

    .line 607
    const-string v2, "Allowed channel list not specified, selecting default channel"

    invoke-static {v3, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz v8, :cond_106

    .line 608
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_106

    .line 609
    const-string v1, "Default channel is hard restricted due to coex"

    invoke-static {v3, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_106
    return v0

    .line 613
    :cond_107
    const-string v0, "No available channels"

    invoke-static {v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v2
.end method

.method public static collectAllowedAcsChannels(ILjava/lang/String;[I)Ljava/util/List;
    .registers 3

    .line 1636
    invoke-static {p0, p1}, Lcom/android/server/wifi/util/ApConfigUtil;->getOemAllowedChannels(ILjava/lang/String;)Ljava/util/Set;

    move-result-object p1

    .line 1639
    invoke-static {p0, p2}, Lcom/android/server/wifi/util/ApConfigUtil;->getCallerAllowedChannels(I[I)Ljava/util/Set;

    move-result-object p0

    invoke-interface {p1, p0}, Ljava/util/Set;->retainAll(Ljava/util/Collection;)Z

    .line 1641
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    return-object p0
.end method

.method public static containsBand(II)Z
    .registers 2

    .line 0
    and-int/2addr p0, p1

    if-eqz p0, :cond_5

    const/4 p0, 0x1

    return p0

    :cond_5
    const/4 p0, 0x0

    return p0
.end method

.method public static convertChannelToFrequency(II)I
    .registers 2

    .line 205
    invoke-static {p1}, Lcom/android/server/wifi/util/ApConfigUtil;->apConfig2wifiScannerBand(I)I

    move-result p1

    .line 204
    invoke-static {p0, p1}, Landroid/net/wifi/ScanResult;->convertChannelToFrequencyMhzIfSupported(II)I

    move-result p0

    return p0
.end method

.method public static convertFrequencyToBand(I)I
    .registers 2

    .line 215
    invoke-static {p0}, Landroid/net/wifi/ScanResult;->is24GHz(I)Z

    move-result v0

    if-eqz v0, :cond_8

    const/4 p0, 0x1

    return p0

    .line 217
    :cond_8
    invoke-static {p0}, Landroid/net/wifi/ScanResult;->is5GHz(I)Z

    move-result v0

    if-eqz v0, :cond_10

    const/4 p0, 0x2

    return p0

    .line 219
    :cond_10
    invoke-static {p0}, Landroid/net/wifi/ScanResult;->is6GHz(I)Z

    move-result v0

    if-eqz v0, :cond_18

    const/4 p0, 0x4

    return p0

    .line 221
    :cond_18
    invoke-static {p0}, Landroid/net/wifi/ScanResult;->is60GHz(I)Z

    move-result p0

    if-eqz p0, :cond_21

    const/16 p0, 0x8

    return p0

    :cond_21
    const/4 p0, -0x1

    return p0
.end method

.method public static convertStringToChannelList(Ljava/lang/String;)Ljava/util/List;
    .registers 11

    .line 337
    const-string v0, "-"

    const-string v1, "ApConfigUtil"

    if-nez p0, :cond_8

    const/4 p0, 0x0

    return-object p0

    .line 341
    :cond_8
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 343
    const-string v3, ","

    invoke-virtual {p0, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    array-length v3, p0

    const/4 v4, 0x0

    move v5, v4

    :goto_16
    if-ge v5, v3, :cond_a5

    aget-object v6, p0, v5

    .line 345
    :try_start_1a
    invoke-virtual {v6, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v7

    if-eqz v7, :cond_80

    .line 346
    invoke-virtual {v6, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v6

    .line 347
    array-length v7, v6

    const/4 v8, 0x2

    if-eq v7, v8, :cond_40

    .line 348
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Unrecognized channel range, Length is "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    array-length v6, v6

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v1, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_a1

    :catch_3e
    move-exception v6

    goto :goto_90

    .line 351
    :cond_40
    aget-object v7, v6, v4

    invoke-virtual {v7}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v7

    const/4 v8, 0x1

    .line 352
    aget-object v6, v6, v8

    invoke-virtual {v6}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v6

    if-le v7, v6, :cond_74

    .line 354
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "Invalid channel range, from "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, " to "

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v1, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_a1

    :cond_74
    :goto_74
    if-gt v7, v6, :cond_a1

    .line 359
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-interface {v2, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v7, v7, 0x1

    goto :goto_74

    .line 362
    :cond_80
    invoke-virtual {v6}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v2, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_8f
    .catch Ljava/lang/NumberFormatException; {:try_start_1a .. :try_end_8f} :catch_3e

    goto :goto_a1

    .line 366
    :goto_90
    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "Malformed channel value detected: "

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v1, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_a1
    :goto_a1
    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_16

    :cond_a5
    return-object v2
.end method

.method public static convertWifiConfigBandToSoftApConfigBand(I)I
    .registers 2

    .line 0
    const/4 v0, -0x1

    if-eq p0, v0, :cond_9

    const/4 v0, 0x1

    if-eq p0, v0, :cond_7

    return v0

    :cond_7
    const/4 p0, 0x2

    return p0

    :cond_9
    const/4 p0, 0x3

    return p0
.end method

.method public static deepCopyForSoftApInfoMap(Ljava/util/Map;)Ljava/util/Map;
    .registers 5

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return-object p0

    .line 1731
    :cond_4
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 1732
    invoke-interface {p0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_11
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_32

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 1733
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    new-instance v3, Landroid/net/wifi/SoftApInfo;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/wifi/SoftApInfo;

    invoke-direct {v3, v1}, Landroid/net/wifi/SoftApInfo;-><init>(Landroid/net/wifi/SoftApInfo;)V

    invoke-interface {v0, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_11

    :cond_32
    return-object v0
.end method

.method public static deepCopyForWifiClientListMap(Ljava/util/Map;)Ljava/util/Map;
    .registers 8

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return-object p0

    .line 1746
    :cond_4
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 1747
    invoke-interface {p0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_11
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_53

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 1748
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 1749
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_2c
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_49

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/net/wifi/WifiClient;

    .line 1750
    new-instance v5, Landroid/net/wifi/WifiClient;

    invoke-virtual {v4}, Landroid/net/wifi/WifiClient;->getMacAddress()Landroid/net/MacAddress;

    move-result-object v6

    .line 1751
    invoke-virtual {v4}, Landroid/net/wifi/WifiClient;->getApInstanceIdentifier()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v5, v6, v4}, Landroid/net/wifi/WifiClient;-><init>(Landroid/net/MacAddress;Ljava/lang/String;)V

    .line 1750
    invoke-interface {v2, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_2c

    .line 1753
    :cond_49
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_11

    :cond_53
    return-object v0
.end method

.method public static enableVerboseLogging(Z)V
    .registers 1

    .line 108
    sput-boolean p0, Lcom/android/server/wifi/util/ApConfigUtil;->sVerboseLoggingEnabled:Z

    return-void
.end method

.method public static fromWifiConfiguration(Landroid/net/wifi/WifiConfiguration;)Landroid/net/wifi/SoftApConfiguration;
    .registers 8

    .line 1081
    const-string v0, "Invalid WifiConfiguration"

    const-string v1, "ApConfigUtil"

    new-instance v2, Landroid/net/wifi/SoftApConfiguration$Builder;

    invoke-direct {v2}, Landroid/net/wifi/SoftApConfiguration$Builder;-><init>()V

    const/4 v3, 0x0

    .line 1086
    :try_start_a
    iget-object v4, p0, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    invoke-virtual {v2, v4}, Landroid/net/wifi/SoftApConfiguration$Builder;->setSsid(Ljava/lang/String;)Landroid/net/wifi/SoftApConfiguration$Builder;

    .line 1087
    invoke-virtual {p0}, Landroid/net/wifi/WifiConfiguration;->getAuthType()I

    move-result v4

    const/4 v5, 0x4

    const/4 v6, 0x1

    if-ne v4, v5, :cond_21

    .line 1088
    iget-object v4, p0, Landroid/net/wifi/WifiConfiguration;->preSharedKey:Ljava/lang/String;

    invoke-virtual {v2, v4, v6}, Landroid/net/wifi/SoftApConfiguration$Builder;->setPassphrase(Ljava/lang/String;I)Landroid/net/wifi/SoftApConfiguration$Builder;

    goto :goto_21

    :catch_1d
    move-exception p0

    goto :goto_47

    :catch_1f
    move-exception p0

    goto :goto_57

    .line 1091
    :cond_21
    :goto_21
    iget-boolean v4, p0, Landroid/net/wifi/WifiConfiguration;->hiddenSSID:Z

    invoke-virtual {v2, v4}, Landroid/net/wifi/SoftApConfiguration$Builder;->setHiddenSsid(Z)Landroid/net/wifi/SoftApConfiguration$Builder;

    .line 1094
    iget v4, p0, Landroid/net/wifi/WifiConfiguration;->apBand:I

    if-eqz v4, :cond_35

    const/4 v5, 0x2

    if-eq v4, v6, :cond_34

    if-eq v4, v5, :cond_31

    const/4 v6, 0x3

    goto :goto_35

    :cond_31
    const/16 v6, 0x8

    goto :goto_35

    :cond_34
    move v6, v5

    .line 1109
    :cond_35
    :goto_35
    iget v4, p0, Landroid/net/wifi/WifiConfiguration;->apChannel:I

    if-nez v4, :cond_3d

    .line 1110
    invoke-virtual {v2, v6}, Landroid/net/wifi/SoftApConfiguration$Builder;->setBand(I)Landroid/net/wifi/SoftApConfiguration$Builder;

    goto :goto_42

    .line 1112
    :cond_3d
    iget p0, p0, Landroid/net/wifi/WifiConfiguration;->apChannel:I

    invoke-virtual {v2, p0, v6}, Landroid/net/wifi/SoftApConfiguration$Builder;->setChannel(II)Landroid/net/wifi/SoftApConfiguration$Builder;
    :try_end_42
    .catch Ljava/lang/IllegalArgumentException; {:try_start_a .. :try_end_42} :catch_1f
    .catch Ljava/lang/IllegalStateException; {:try_start_a .. :try_end_42} :catch_1d

    .line 1121
    :goto_42
    invoke-virtual {v2}, Landroid/net/wifi/SoftApConfiguration$Builder;->build()Landroid/net/wifi/SoftApConfiguration;

    move-result-object p0

    return-object p0

    .line 1118
    :goto_47
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v3

    .line 1115
    :goto_57
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v3
.end method

.method public static getAvailableChannelFreqsForBand(ILcom/android/server/wifi/WifiNative;Landroid/content/res/Resources;Z)Ljava/util/List;
    .registers 8

    .line 484
    invoke-static {p0}, Lcom/android/server/wifi/util/ApConfigUtil;->isBandValid(I)Z

    move-result p2

    const/4 v0, 0x0

    if-eqz p2, :cond_c4

    invoke-static {p0}, Lcom/android/server/wifi/util/ApConfigUtil;->isMultiband(I)Z

    move-result p2

    if-eqz p2, :cond_f

    goto/16 :goto_c4

    .line 487
    :cond_f
    invoke-static {}, Lcom/android/server/wifi/WifiInjector;->getInstance()Lcom/android/server/wifi/WifiInjector;

    move-result-object p2

    invoke-virtual {p2}, Lcom/android/server/wifi/WifiInjector;->getContext()Landroid/net/wifi/WifiContext;

    move-result-object p2

    .line 488
    invoke-virtual {p2}, Landroid/net/wifi/WifiContext;->getResourceCache()Landroid/net/wifi/util/WifiResourceCache;

    move-result-object p2

    .line 490
    invoke-static {p0}, Lcom/android/server/wifi/util/ApConfigUtil;->apConfig2wifiScannerBand(I)I

    move-result v1

    .line 495
    invoke-virtual {p1}, Lcom/android/server/wifi/WifiNative;->isHalSupported()Z

    move-result v2

    const/4 v3, 0x1

    if-nez v2, :cond_27

    goto :goto_36

    .line 499
    :cond_27
    invoke-virtual {p1}, Lcom/android/server/wifi/WifiNative;->isHalStarted()Z

    move-result v2

    if-nez v2, :cond_2e

    return-object v0

    .line 503
    :cond_2e
    invoke-static {v1, p1, p2, p3}, Lcom/android/server/wifi/util/ApConfigUtil;->getHalAvailableChannelsForBand(ILcom/android/server/wifi/WifiNative;Landroid/net/wifi/util/WifiResourceCache;Z)Ljava/util/List;

    move-result-object v0

    if-nez v0, :cond_35

    goto :goto_36

    :cond_35
    const/4 v3, 0x0

    :goto_36
    if-eqz v3, :cond_3c

    .line 511
    invoke-static {v1, p1, p2, p3}, Lcom/android/server/wifi/util/ApConfigUtil;->getWifiCondAvailableChannelsForBand(ILcom/android/server/wifi/WifiNative;Landroid/net/wifi/util/WifiResourceCache;Z)Ljava/util/List;

    move-result-object v0

    .line 514
    :cond_3c
    invoke-static {p2, p0}, Lcom/android/server/wifi/util/ApConfigUtil;->getConfiguredChannelList(Landroid/net/wifi/util/WifiResourceCache;I)Ljava/util/List;

    move-result-object p1

    if-eqz p1, :cond_c4

    .line 515
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_c4

    if-nez v0, :cond_4c

    goto/16 :goto_c4

    .line 518
    :cond_4c
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    .line 520
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_55
    :goto_55
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_87

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v2

    if-eqz p3, :cond_7d

    .line 522
    invoke-static {v2, p0}, Lcom/android/server/wifi/util/ApConfigUtil;->convertChannelToFrequency(II)I

    move-result v1

    .line 523
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_55

    .line 524
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {p2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_55

    .line 526
    :cond_7d
    invoke-interface {v0, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_55

    .line 527
    invoke-interface {p2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_55

    .line 530
    :cond_87
    sget-boolean p1, Lcom/android/server/wifi/util/ApConfigUtil;->sVerboseLoggingEnabled:Z

    if-eqz p1, :cond_c3

    .line 531
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "Filtered channel list for band "

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Lcom/android/server/wifi/util/ApConfigUtil;->bandToString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " : "

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 532
    invoke-interface {p2}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object p0

    new-instance p3, Lcom/android/server/wifi/SoftApManager$$ExternalSyntheticLambda0;

    invoke-direct {p3}, Lcom/android/server/wifi/SoftApManager$$ExternalSyntheticLambda0;-><init>()V

    invoke-interface {p0, p3}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object p0

    const-string p3, ","

    invoke-static {p3}, Ljava/util/stream/Collectors;->joining(Ljava/lang/CharSequence;)Ljava/util/stream/Collector;

    move-result-object p3

    invoke-interface {p0, p3}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 531
    const-string p1, "ApConfigUtil"

    invoke-static {p1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_c3
    return-object p2

    :cond_c4
    :goto_c4
    return-object v0
.end method

.method public static getBandFromOperatingClass(I)I
    .registers 7

    const/4 v0, 0x0

    move v1, v0

    .line 163
    :goto_2
    sget-object v2, Lcom/android/server/wifi/util/ApConfigUtil;->sBandToOperatingClass:Landroid/util/SparseArray;

    invoke-virtual {v2}, Landroid/util/SparseArray;->size()I

    move-result v3

    if-ge v1, v3, :cond_23

    .line 164
    invoke-virtual {v2, v1}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v3

    .line 165
    invoke-virtual {v2, v3}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [I

    move v4, v0

    .line 167
    :goto_15
    array-length v5, v2

    if-ge v4, v5, :cond_20

    .line 168
    aget v5, v2, v4

    if-ne v5, p0, :cond_1d

    return v3

    :cond_1d
    add-int/lit8 v4, v4, 0x1

    goto :goto_15

    :cond_20
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_23
    const/4 p0, -0x1

    return p0
.end method

.method private static getCallerAllowedChannels(I[I)Ljava/util/Set;
    .registers 3

    .line 1713
    array-length v0, p1

    if-nez v0, :cond_8

    .line 1715
    invoke-static {p0}, Lcom/android/server/wifi/util/ApConfigUtil;->getSetForAllChannelsInBand(I)Ljava/util/Set;

    move-result-object p0

    return-object p0

    .line 1719
    :cond_8
    invoke-static {p1}, Ljava/util/stream/IntStream;->of([I)Ljava/util/stream/IntStream;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/stream/IntStream;->boxed()Ljava/util/stream/Stream;

    move-result-object p0

    new-instance p1, Lcom/android/server/wifi/util/ApConfigUtil$$ExternalSyntheticLambda3;

    invoke-direct {p1}, Lcom/android/server/wifi/util/ApConfigUtil$$ExternalSyntheticLambda3;-><init>()V

    .line 1720
    invoke-static {p1}, Ljava/util/stream/Collectors;->toCollection(Ljava/util/function/Supplier;)Ljava/util/stream/Collector;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/Set;

    return-object p0
.end method

.method private static getConfiguredChannelList(Landroid/net/wifi/util/WifiResourceCache;I)Ljava/util/List;
    .registers 3

    const/4 v0, 0x1

    if-eq p1, v0, :cond_33

    const/4 v0, 0x2

    if-eq p1, v0, :cond_27

    const/4 v0, 0x4

    if-eq p1, v0, :cond_1b

    const/16 v0, 0x8

    if-eq p1, v0, :cond_f

    const/4 p0, 0x0

    return-object p0

    :cond_f
    const p1, 0x7f08000f

    .line 403
    invoke-virtual {p0, p1}, Landroid/net/wifi/util/WifiResourceCache;->getString(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/android/server/wifi/util/ApConfigUtil;->convertStringToChannelList(Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    return-object p0

    :cond_1b
    const p1, 0x7f080010

    .line 400
    invoke-virtual {p0, p1}, Landroid/net/wifi/util/WifiResourceCache;->getString(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/android/server/wifi/util/ApConfigUtil;->convertStringToChannelList(Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    return-object p0

    :cond_27
    const p1, 0x7f08000e

    .line 397
    invoke-virtual {p0, p1}, Landroid/net/wifi/util/WifiResourceCache;->getString(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/android/server/wifi/util/ApConfigUtil;->convertStringToChannelList(Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    return-object p0

    :cond_33
    const p1, 0x7f08000d

    .line 394
    invoke-virtual {p0, p1}, Landroid/net/wifi/util/WifiResourceCache;->getString(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/android/server/wifi/util/ApConfigUtil;->convertStringToChannelList(Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method private static getHalAvailableChannelsForBand(ILcom/android/server/wifi/WifiNative;Landroid/net/wifi/util/WifiResourceCache;Z)Ljava/util/List;
    .registers 7

    const/4 v0, 0x2

    const/4 v1, 0x0

    .line 449
    invoke-virtual {p1, p0, v0, v1}, Lcom/android/server/wifi/WifiNative;->getUsableChannels(III)Ljava/util/List;

    move-result-object v0

    if-nez v0, :cond_a

    const/4 p0, 0x0

    return-object p0

    .line 457
    :cond_a
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    if-eqz p3, :cond_1a

    .line 459
    new-instance v2, Lcom/android/server/wifi/util/ApConfigUtil$$ExternalSyntheticLambda0;

    invoke-direct {v2, v1}, Lcom/android/server/wifi/util/ApConfigUtil$$ExternalSyntheticLambda0;-><init>(Ljava/util/List;)V

    invoke-interface {v0, v2}, Ljava/util/List;->forEach(Ljava/util/function/Consumer;)V

    goto :goto_22

    .line 461
    :cond_1a
    new-instance v2, Lcom/android/server/wifi/util/ApConfigUtil$$ExternalSyntheticLambda1;

    invoke-direct {v2, v1}, Lcom/android/server/wifi/util/ApConfigUtil$$ExternalSyntheticLambda1;-><init>(Ljava/util/List;)V

    invoke-interface {v0, v2}, Ljava/util/List;->forEach(Ljava/util/function/Consumer;)V

    .line 465
    :goto_22
    invoke-static {v1, p0, p1, p2, p3}, Lcom/android/server/wifi/util/ApConfigUtil;->addDfsChannelsIfNeeded(Ljava/util/List;ILcom/android/server/wifi/WifiNative;Landroid/net/wifi/util/WifiResourceCache;Z)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static getMaximumSupportedMLD(Landroid/net/wifi/WifiContext;Z)I
    .registers 4

    .line 990
    invoke-virtual {p0}, Landroid/net/wifi/WifiContext;->getResourceCache()Landroid/net/wifi/util/WifiResourceCache;

    move-result-object v0

    const v1, 0x7f05007e

    .line 991
    invoke-virtual {v0, v1}, Landroid/net/wifi/util/WifiResourceCache;->getInteger(I)I

    move-result v0

    const/4 v1, 0x1

    if-lez v0, :cond_12

    if-nez p1, :cond_11

    return v1

    :cond_11
    return v0

    .line 999
    :cond_12
    invoke-virtual {p0}, Landroid/net/wifi/WifiContext;->getResourceCache()Landroid/net/wifi/util/WifiResourceCache;

    move-result-object p0

    const p1, 0x7f020053

    invoke-virtual {p0, p1}, Landroid/net/wifi/util/WifiResourceCache;->getBoolean(I)Z

    move-result p0

    if-eqz p0, :cond_21

    const/4 p0, 0x2

    return p0

    :cond_21
    return v1
.end method

.method private static getOemAllowedChannels(ILjava/lang/String;)Ljava/util/Set;
    .registers 11

    .line 1673
    const-string v0, "-"

    const-string v1, "ApConfigUtil"

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_f

    .line 1675
    invoke-static {p0}, Lcom/android/server/wifi/util/ApConfigUtil;->getSetForAllChannelsInBand(I)Ljava/util/Set;

    move-result-object p0

    return-object p0

    .line 1679
    :cond_f
    new-instance p0, Ljava/util/HashSet;

    invoke-direct {p0}, Ljava/util/HashSet;-><init>()V

    .line 1681
    const-string v2, ","

    invoke-virtual {p1, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    array-length v2, p1

    const/4 v3, 0x0

    move v4, v3

    :goto_1d
    if-ge v4, v2, :cond_bd

    aget-object v5, p1, v4

    .line 1683
    :try_start_21
    invoke-virtual {v5, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_92

    .line 1684
    invoke-virtual {v5, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v5

    .line 1685
    array-length v6, v5

    const/4 v7, 0x2

    if-eq v6, v7, :cond_48

    .line 1686
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Unrecognized channel range, length is "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    array-length v5, v5

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v1, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_b9

    :catch_46
    move-exception v5

    goto :goto_a8

    .line 1689
    :cond_48
    aget-object v6, v5, v3

    invoke-virtual {v6}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v6

    const/4 v7, 0x1

    .line 1690
    aget-object v5, v5, v7

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    if-le v6, v5, :cond_7c

    .line 1692
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Invalid channel range, from "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, " to "

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v1, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_b9

    .line 1696
    :cond_7c
    invoke-static {v6, v5}, Ljava/util/stream/IntStream;->rangeClosed(II)Ljava/util/stream/IntStream;

    move-result-object v5

    .line 1697
    invoke-interface {v5}, Ljava/util/stream/IntStream;->boxed()Ljava/util/stream/Stream;

    move-result-object v5

    invoke-static {}, Ljava/util/stream/Collectors;->toSet()Ljava/util/stream/Collector;

    move-result-object v6

    invoke-interface {v5, v6}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/Collection;

    .line 1696
    invoke-interface {p0, v5}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    goto :goto_b9

    .line 1698
    :cond_92
    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_b9

    .line 1699
    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    .line 1700
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {p0, v5}, Ljava/util/Set;->add(Ljava/lang/Object;)Z
    :try_end_a7
    .catch Ljava/lang/NumberFormatException; {:try_start_21 .. :try_end_a7} :catch_46

    goto :goto_b9

    .line 1704
    :goto_a8
    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "Malformed channel value detected: "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v1, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_b9
    :goto_b9
    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_1d

    :cond_bd
    return-object p0
.end method

.method private static getSetForAllChannelsInBand(I)Ljava/util/Set;
    .registers 3

    const/4 v0, 0x1

    if-eq p0, v0, :cond_4f

    const/4 v1, 0x2

    if-eq p0, v1, :cond_38

    const/4 v1, 0x4

    if-eq p0, v1, :cond_23

    .line 1667
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Invalid band: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Lcom/android/server/wifi/util/ApConfigUtil;->bandToString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "ApConfigUtil"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1668
    sget-object p0, Ljava/util/Collections;->EMPTY_SET:Ljava/util/Set;

    return-object p0

    :cond_23
    const/16 p0, 0xe9

    .line 1661
    invoke-static {v0, p0}, Ljava/util/stream/IntStream;->rangeClosed(II)Ljava/util/stream/IntStream;

    move-result-object p0

    .line 1664
    invoke-interface {p0}, Ljava/util/stream/IntStream;->boxed()Ljava/util/stream/Stream;

    move-result-object p0

    .line 1665
    invoke-static {}, Ljava/util/stream/Collectors;->toSet()Ljava/util/stream/Collector;

    move-result-object v0

    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/Set;

    return-object p0

    :cond_38
    const/16 p0, 0x20

    const/16 v0, 0xb1

    .line 1654
    invoke-static {p0, v0}, Ljava/util/stream/IntStream;->rangeClosed(II)Ljava/util/stream/IntStream;

    move-result-object p0

    .line 1657
    invoke-interface {p0}, Ljava/util/stream/IntStream;->boxed()Ljava/util/stream/Stream;

    move-result-object p0

    .line 1658
    invoke-static {}, Ljava/util/stream/Collectors;->toSet()Ljava/util/stream/Collector;

    move-result-object v0

    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/Set;

    return-object p0

    :cond_4f
    const/16 p0, 0xe

    .line 1647
    invoke-static {v0, p0}, Ljava/util/stream/IntStream;->rangeClosed(II)Ljava/util/stream/IntStream;

    move-result-object p0

    .line 1650
    invoke-interface {p0}, Ljava/util/stream/IntStream;->boxed()Ljava/util/stream/Stream;

    move-result-object p0

    .line 1651
    invoke-static {}, Ljava/util/stream/Collectors;->toSet()Ljava/util/stream/Collector;

    move-result-object v0

    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/Set;

    return-object p0
.end method

.method public static getUnsafeChannelFreqsFromCoex(Lcom/android/server/wifi/coex/CoexManager;)Ljava/util/Set;
    .registers 4

    .line 380
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 381
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result v1

    if-eqz v1, :cond_33

    .line 382
    invoke-virtual {p0}, Lcom/android/server/wifi/coex/CoexManager;->getCoexUnsafeChannels()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_13
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_33

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/wifi/CoexUnsafeChannel;

    .line 384
    invoke-virtual {v1}, Landroid/net/wifi/CoexUnsafeChannel;->getChannel()I

    move-result v2

    invoke-virtual {v1}, Landroid/net/wifi/CoexUnsafeChannel;->getBand()I

    move-result v1

    .line 383
    invoke-static {v2, v1}, Landroid/net/wifi/ScanResult;->convertChannelToFrequencyMhzIfSupported(II)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_13

    :cond_33
    return-object v0
.end method

.method private static getWifiCondAvailableChannelsForBand(ILcom/android/server/wifi/WifiNative;Landroid/net/wifi/util/WifiResourceCache;Z)Ljava/util/List;
    .registers 9

    .line 433
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 435
    invoke-virtual {p1, p0}, Lcom/android/server/wifi/WifiNative;->getChannelsForBand(I)[I

    move-result-object v1

    .line 436
    array-length v2, v1

    const/4 v3, 0x0

    :goto_b
    if-ge v3, v2, :cond_20

    aget v4, v1, v3

    if-eqz p3, :cond_12

    goto :goto_16

    .line 438
    :cond_12
    invoke-static {v4}, Landroid/net/wifi/ScanResult;->convertFrequencyMhzToChannelIfSupported(I)I

    move-result v4

    .line 437
    :goto_16
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_b

    .line 440
    :cond_20
    invoke-static {v0, p0, p1, p2, p3}, Lcom/android/server/wifi/util/ApConfigUtil;->addDfsChannelsIfNeeded(Ljava/util/List;ILcom/android/server/wifi/WifiNative;Landroid/net/wifi/util/WifiResourceCache;Z)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method private static hasAvailableMLD(Landroid/net/wifi/WifiContext;ZIIZ)Z
    .registers 5

    .line 0
    sub-int/2addr p2, p3

    const/4 p0, 0x0

    const/4 p3, 0x1

    if-ge p2, p3, :cond_6

    return p0

    :cond_6
    if-eqz p1, :cond_e

    if-nez p4, :cond_e

    const/4 p1, 0x2

    if-ge p2, p1, :cond_e

    return p0

    :cond_e
    return p3
.end method

.method public static is11beAllowedForThisConfiguration(Lcom/android/server/wifi/nl80211/DeviceWiphyCapabilities;Landroid/net/wifi/WifiContext;Landroid/net/wifi/SoftApConfiguration;ZIIZ)Z
    .registers 9

    .line 937
    invoke-static {p1}, Lcom/android/server/wifi/util/ApConfigUtil;->isIeee80211beSupported(Landroid/net/wifi/WifiContext;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return v1

    :cond_8
    if-nez p6, :cond_15

    if-eqz p0, :cond_14

    const/16 v0, 0x8

    .line 942
    invoke-virtual {p0, v0}, Lcom/android/server/wifi/nl80211/DeviceWiphyCapabilities;->isWifiStandardSupported(I)Z

    move-result p0

    if-nez p0, :cond_15

    :cond_14
    return v1

    .line 948
    :cond_15
    invoke-static {p1, p3, p4, p5, p6}, Lcom/android/server/wifi/util/ApConfigUtil;->hasAvailableMLD(Landroid/net/wifi/WifiContext;ZIIZ)Z

    move-result p0

    if-nez p0, :cond_37

    .line 950
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "No available MLD, hence downgrading from 11be. currentExistingMLD = "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ", isMLDApSupportMLO = "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "ApConfigUtil"

    invoke-static {p1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 961
    :cond_37
    invoke-virtual {p2}, Landroid/net/wifi/SoftApConfiguration;->getSecurityType()I

    move-result p0

    invoke-static {p0}, Lcom/android/server/wifi/util/ApConfigUtil;->is11beDisabledForSecurityType(I)Z

    move-result p0

    if-eqz p0, :cond_42

    return v1

    :cond_42
    const/4 p0, 0x1

    return p0
.end method

.method static is11beDisabledForSecurityType(I)Z
    .registers 3

    .line 0
    const/4 v0, 0x1

    if-eqz p0, :cond_a

    if-eq p0, v0, :cond_a

    const/4 v1, 0x4

    if-eq p0, v1, :cond_a

    const/4 p0, 0x0

    return p0

    :cond_a
    return v0
.end method

.method public static isAcsSupported(Landroid/net/wifi/WifiContext;)Z
    .registers 2

    .line 1359
    invoke-virtual {p0}, Landroid/net/wifi/WifiContext;->getResourceCache()Landroid/net/wifi/util/WifiResourceCache;

    move-result-object p0

    const v0, 0x7f02008b

    invoke-virtual {p0, v0}, Landroid/net/wifi/util/WifiResourceCache;->getBoolean(I)Z

    move-result p0

    return p0
.end method

.method public static isApMacRandomizationSupported(Landroid/net/wifi/WifiContext;)Z
    .registers 2

    .line 1273
    invoke-virtual {p0}, Landroid/net/wifi/WifiContext;->getResourceCache()Landroid/net/wifi/util/WifiResourceCache;

    move-result-object p0

    const v0, 0x7f02007d

    invoke-virtual {p0, v0}, Landroid/net/wifi/util/WifiResourceCache;->getBoolean(I)Z

    move-result p0

    return p0
.end method

.method public static isBandSupported(ILandroid/net/wifi/WifiContext;)Z
    .registers 9

    .line 312
    invoke-static {p0}, Lcom/android/server/wifi/util/ApConfigUtil;->isBandValid(I)Z

    move-result v0

    const-string v1, "ApConfigUtil"

    const/4 v2, 0x0

    if-nez v0, :cond_1b

    .line 313
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Invalid SoftAp band "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    .line 317
    :cond_1b
    sget-object v0, Landroid/net/wifi/SoftApConfiguration;->BAND_TYPES:[I

    array-length v3, v0

    move v4, v2

    :goto_1f
    if-ge v4, v3, :cond_4d

    aget v5, v0, v4

    .line 318
    invoke-static {p0, v5}, Lcom/android/server/wifi/util/ApConfigUtil;->containsBand(II)Z

    move-result v6

    if-eqz v6, :cond_4a

    invoke-static {p1, v5}, Lcom/android/server/wifi/util/ApConfigUtil;->isSoftApBandSupported(Landroid/content/Context;I)Z

    move-result v6

    if-nez v6, :cond_4a

    .line 319
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "Can not start softAp with band "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v5}, Lcom/android/server/wifi/util/ApConfigUtil;->bandToString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " not supported."

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    :cond_4a
    add-int/lit8 v4, v4, 0x1

    goto :goto_1f

    :cond_4d
    const/4 p0, 0x1

    return p0
.end method

.method public static isBandValid(I)Z
    .registers 1

    .line 0
    if-eqz p0, :cond_8

    and-int/lit8 p0, p0, -0x10

    if-nez p0, :cond_8

    const/4 p0, 0x1

    return p0

    :cond_8
    const/4 p0, 0x0

    return p0
.end method

.method public static isBridgedModeSupported(Landroid/net/wifi/WifiContext;Lcom/android/server/wifi/WifiNative;)Z
    .registers 3

    .line 1286
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result v0

    if-eqz v0, :cond_20

    invoke-virtual {p0}, Landroid/net/wifi/WifiContext;->getResourceCache()Landroid/net/wifi/util/WifiResourceCache;

    move-result-object p0

    const v0, 0x7f02001a

    invoke-virtual {p0, v0}, Landroid/net/wifi/util/WifiResourceCache;->getBoolean(I)Z

    move-result p0

    if-eqz p0, :cond_20

    new-instance p0, Lcom/android/server/wifi/util/ApConfigUtil$1;

    invoke-direct {p0}, Lcom/android/server/wifi/util/ApConfigUtil$1;-><init>()V

    .line 1288
    invoke-virtual {p1, p0}, Lcom/android/server/wifi/WifiNative;->canDeviceSupportCreateTypeCombo(Landroid/util/SparseArray;)Z

    move-result p0

    if-eqz p0, :cond_20

    const/4 p0, 0x1

    return p0

    :cond_20
    const/4 p0, 0x0

    return p0
.end method

.method public static isBridgedModeSupportedInConfig(Landroid/net/wifi/WifiContext;)Z
    .registers 2

    .line 1301
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result v0

    if-eqz v0, :cond_15

    invoke-virtual {p0}, Landroid/net/wifi/WifiContext;->getResourceCache()Landroid/net/wifi/util/WifiResourceCache;

    move-result-object p0

    const v0, 0x7f02001a

    invoke-virtual {p0, v0}, Landroid/net/wifi/util/WifiResourceCache;->getBoolean(I)Z

    move-result p0

    if-eqz p0, :cond_15

    const/4 p0, 0x1

    return p0

    :cond_15
    const/4 p0, 0x0

    return p0
.end method

.method public static isClientForceDisconnectSupported(Landroid/net/wifi/WifiContext;)Z
    .registers 2

    .line 1330
    invoke-virtual {p0}, Landroid/net/wifi/WifiContext;->getResourceCache()Landroid/net/wifi/util/WifiResourceCache;

    move-result-object p0

    const v0, 0x7f020050

    invoke-virtual {p0, v0}, Landroid/net/wifi/util/WifiResourceCache;->getBoolean(I)Z

    move-result p0

    return p0
.end method

.method public static isIeee80211axSupported(Landroid/net/wifi/WifiContext;)Z
    .registers 2

    .line 1239
    invoke-virtual {p0}, Landroid/net/wifi/WifiContext;->getResourceCache()Landroid/net/wifi/util/WifiResourceCache;

    move-result-object p0

    const v0, 0x7f02005f

    invoke-virtual {p0, v0}, Landroid/net/wifi/util/WifiResourceCache;->getBoolean(I)Z

    move-result p0

    return p0
.end method

.method public static isIeee80211beEnabledInConfig(Lcom/android/server/wifi/WifiSettingsConfigStore;)Z
    .registers 2

    .line 1262
    sget-object v0, Lcom/android/server/wifi/WifiSettingsConfigStore;->WIFI_WIPHY_11BE_SUPPORTED:Lcom/android/server/wifi/WifiSettingsConfigStore$Key;

    invoke-virtual {p0, v0}, Lcom/android/server/wifi/WifiSettingsConfigStore;->get(Lcom/android/server/wifi/WifiSettingsConfigStore$Key;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public static isIeee80211beSupported(Landroid/net/wifi/WifiContext;)Z
    .registers 2

    .line 1250
    invoke-virtual {p0}, Landroid/net/wifi/WifiContext;->getResourceCache()Landroid/net/wifi/util/WifiResourceCache;

    move-result-object p0

    const v0, 0x7f020060

    invoke-virtual {p0, v0}, Landroid/net/wifi/util/WifiResourceCache;->getBoolean(I)Z

    move-result p0

    return p0
.end method

.method public static isMacCustomizationSupported(Landroid/net/wifi/WifiContext;)Z
    .registers 2

    .line 1370
    invoke-virtual {p0}, Landroid/net/wifi/WifiContext;->getResourceCache()Landroid/net/wifi/util/WifiResourceCache;

    move-result-object p0

    const v0, 0x7f020061

    invoke-virtual {p0, v0}, Landroid/net/wifi/util/WifiResourceCache;->getBoolean(I)Z

    move-result p0

    return p0
.end method

.method public static isMultiband(I)Z
    .registers 2

    .line 0
    add-int/lit8 v0, p0, -0x1

    and-int/2addr p0, v0

    if-eqz p0, :cond_7

    const/4 p0, 0x1

    return p0

    :cond_7
    const/4 p0, 0x0

    return p0
.end method

.method public static isNonPasswordAP(I)Z
    .registers 2

    .line 0
    if-eqz p0, :cond_b

    const/4 v0, 0x4

    if-eq p0, v0, :cond_b

    const/4 v0, 0x5

    if-ne p0, v0, :cond_9

    goto :goto_b

    :cond_9
    const/4 p0, 0x0

    return p0

    :cond_b
    :goto_b
    const/4 p0, 0x1

    return p0
.end method

.method public static isOweSupported(Landroid/net/wifi/WifiContext;)Z
    .registers 2

    .line 1455
    invoke-virtual {p0}, Landroid/net/wifi/WifiContext;->getResourceCache()Landroid/net/wifi/util/WifiResourceCache;

    move-result-object p0

    const v0, 0x7f020062

    invoke-virtual {p0, v0}, Landroid/net/wifi/util/WifiResourceCache;->getBoolean(I)Z

    move-result p0

    return p0
.end method

.method public static isOweTransitionSupported(Landroid/net/wifi/WifiContext;)Z
    .registers 2

    .line 1444
    invoke-virtual {p0}, Landroid/net/wifi/WifiContext;->getResourceCache()Landroid/net/wifi/util/WifiResourceCache;

    move-result-object p0

    const v0, 0x7f020063

    invoke-virtual {p0, v0}, Landroid/net/wifi/util/WifiResourceCache;->getBoolean(I)Z

    move-result p0

    return p0
.end method

.method public static isSecurityTypeRestrictedFor6gBand(I)Z
    .registers 3

    .line 0
    const/4 v0, 0x1

    if-eqz p0, :cond_d

    if-eq p0, v0, :cond_d

    const/4 v1, 0x2

    if-eq p0, v1, :cond_d

    const/4 v1, 0x4

    if-eq p0, v1, :cond_d

    const/4 p0, 0x0

    return p0

    :cond_d
    return v0
.end method

.method public static isSendFreqRangesNeeded(ILandroid/net/wifi/WifiContext;Landroid/net/wifi/SoftApConfiguration;)Z
    .registers 10

    .line 1593
    sget-object v0, Landroid/net/wifi/SoftApConfiguration;->BAND_TYPES:[I

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_5
    const/4 v4, 0x1

    if-ge v3, v1, :cond_30

    aget v5, v0, v3

    and-int v6, p0, v5

    if-eqz v6, :cond_2d

    .line 1596
    invoke-virtual {p1}, Landroid/net/wifi/WifiContext;->getResourceCache()Landroid/net/wifi/util/WifiResourceCache;

    move-result-object v6

    .line 1595
    invoke-static {v6, v5}, Lcom/android/server/wifi/util/ApConfigUtil;->getConfiguredChannelList(Landroid/net/wifi/util/WifiResourceCache;I)Ljava/util/List;

    move-result-object v6

    if-eqz v6, :cond_1f

    .line 1597
    invoke-interface {v6}, Ljava/util/List;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_1f

    return v4

    .line 1601
    :cond_1f
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastT()Z

    move-result v6

    if-eqz v6, :cond_2d

    invoke-virtual {p2, v5}, Landroid/net/wifi/SoftApConfiguration;->getAllowedAcsChannels(I)[I

    move-result-object v5

    array-length v5, v5

    if-eqz v5, :cond_2d

    return v4

    :cond_2d
    add-int/lit8 v3, v3, 0x1

    goto :goto_5

    :cond_30
    and-int/lit8 p1, p0, 0x2

    if-eqz p1, :cond_39

    and-int/lit8 p2, p0, 0x4

    if-nez p2, :cond_39

    return v4

    :cond_39
    if-nez p1, :cond_40

    and-int/lit8 p0, p0, 0x4

    if-eqz p0, :cond_40

    return v4

    :cond_40
    return v2
.end method

.method public static isSoftApBandSupported(Landroid/content/Context;I)Z
    .registers 5

    .line 1385
    instance-of v0, p0, Landroid/net/wifi/WifiContext;

    if-eqz v0, :cond_7

    .line 1386
    check-cast p0, Landroid/net/wifi/WifiContext;

    goto :goto_d

    .line 1388
    :cond_7
    new-instance v0, Landroid/net/wifi/WifiContext;

    invoke-direct {v0, p0}, Landroid/net/wifi/WifiContext;-><init>(Landroid/content/Context;)V

    move-object p0, v0

    :goto_d
    const/4 v0, 0x0

    const/4 v1, 0x1

    if-eq p1, v1, :cond_70

    const/4 v2, 0x2

    if-eq p1, v2, :cond_54

    const/4 v2, 0x4

    if-eq p1, v2, :cond_38

    const/16 v2, 0x8

    if-eq p1, v2, :cond_1c

    return v0

    .line 1404
    :cond_1c
    invoke-virtual {p0}, Landroid/net/wifi/WifiContext;->getResourceCache()Landroid/net/wifi/util/WifiResourceCache;

    move-result-object p1

    const v2, 0x7f02000c

    invoke-virtual {p1, v2}, Landroid/net/wifi/util/WifiResourceCache;->getBoolean(I)Z

    move-result p1

    if-eqz p1, :cond_37

    .line 1405
    invoke-virtual {p0}, Landroid/net/wifi/WifiContext;->getResourceCache()Landroid/net/wifi/util/WifiResourceCache;

    move-result-object p0

    const p1, 0x7f020056

    invoke-virtual {p0, p1}, Landroid/net/wifi/util/WifiResourceCache;->getBoolean(I)Z

    move-result p0

    if-eqz p0, :cond_37

    return v1

    :cond_37
    return v0

    .line 1400
    :cond_38
    invoke-virtual {p0}, Landroid/net/wifi/WifiContext;->getResourceCache()Landroid/net/wifi/util/WifiResourceCache;

    move-result-object p1

    const v2, 0x7f02000d

    invoke-virtual {p1, v2}, Landroid/net/wifi/util/WifiResourceCache;->getBoolean(I)Z

    move-result p1

    if-eqz p1, :cond_53

    .line 1401
    invoke-virtual {p0}, Landroid/net/wifi/WifiContext;->getResourceCache()Landroid/net/wifi/util/WifiResourceCache;

    move-result-object p0

    const p1, 0x7f020057

    invoke-virtual {p0, p1}, Landroid/net/wifi/util/WifiResourceCache;->getBoolean(I)Z

    move-result p0

    if-eqz p0, :cond_53

    return v1

    :cond_53
    return v0

    .line 1396
    :cond_54
    invoke-virtual {p0}, Landroid/net/wifi/WifiContext;->getResourceCache()Landroid/net/wifi/util/WifiResourceCache;

    move-result-object p1

    const v2, 0x7f02000b

    invoke-virtual {p1, v2}, Landroid/net/wifi/util/WifiResourceCache;->getBoolean(I)Z

    move-result p1

    if-eqz p1, :cond_6f

    .line 1397
    invoke-virtual {p0}, Landroid/net/wifi/WifiContext;->getResourceCache()Landroid/net/wifi/util/WifiResourceCache;

    move-result-object p0

    const p1, 0x7f020055

    invoke-virtual {p0, p1}, Landroid/net/wifi/util/WifiResourceCache;->getBoolean(I)Z

    move-result p0

    if-eqz p0, :cond_6f

    return v1

    :cond_6f
    return v0

    .line 1392
    :cond_70
    invoke-virtual {p0}, Landroid/net/wifi/WifiContext;->getResourceCache()Landroid/net/wifi/util/WifiResourceCache;

    move-result-object p1

    const v2, 0x7f02000a

    invoke-virtual {p1, v2}, Landroid/net/wifi/util/WifiResourceCache;->getBoolean(I)Z

    move-result p1

    if-eqz p1, :cond_8b

    .line 1393
    invoke-virtual {p0}, Landroid/net/wifi/WifiContext;->getResourceCache()Landroid/net/wifi/util/WifiResourceCache;

    move-result-object p0

    const p1, 0x7f020054

    invoke-virtual {p0, p1}, Landroid/net/wifi/util/WifiResourceCache;->getBoolean(I)Z

    move-result p0

    if-eqz p0, :cond_8b

    return v1

    :cond_8b
    return v0
.end method

.method public static isSoftApDynamicCountryCodeSupported(Landroid/net/wifi/WifiContext;)Z
    .registers 2

    .line 1420
    invoke-virtual {p0}, Landroid/net/wifi/WifiContext;->getResourceCache()Landroid/net/wifi/util/WifiResourceCache;

    move-result-object p0

    const v0, 0x7f020052

    invoke-virtual {p0, v0}, Landroid/net/wifi/util/WifiResourceCache;->getBoolean(I)Z

    move-result p0

    return p0
.end method

.method public static isSoftApRestartRequiredWhenCountryCodeChanged(Landroid/net/wifi/WifiContext;)Z
    .registers 2

    .line 1433
    invoke-virtual {p0}, Landroid/net/wifi/WifiContext;->getResourceCache()Landroid/net/wifi/util/WifiResourceCache;

    move-result-object p0

    const v0, 0x7f02002e

    invoke-virtual {p0, v0}, Landroid/net/wifi/util/WifiResourceCache;->getBoolean(I)Z

    move-result p0

    return p0
.end method

.method public static isStaWithBridgedModeSupported(Landroid/net/wifi/WifiContext;Lcom/android/server/wifi/WifiNative;)Z
    .registers 3

    .line 1315
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result v0

    if-eqz v0, :cond_20

    invoke-virtual {p0}, Landroid/net/wifi/WifiContext;->getResourceCache()Landroid/net/wifi/util/WifiResourceCache;

    move-result-object p0

    const v0, 0x7f02006d

    invoke-virtual {p0, v0}, Landroid/net/wifi/util/WifiResourceCache;->getBoolean(I)Z

    move-result p0

    if-eqz p0, :cond_20

    new-instance p0, Lcom/android/server/wifi/util/ApConfigUtil$2;

    invoke-direct {p0}, Lcom/android/server/wifi/util/ApConfigUtil$2;-><init>()V

    .line 1317
    invoke-virtual {p1, p0}, Lcom/android/server/wifi/WifiNative;->canDeviceSupportCreateTypeCombo(Landroid/util/SparseArray;)Z

    move-result p0

    if-eqz p0, :cond_20

    const/4 p0, 0x1

    return p0

    :cond_20
    const/4 p0, 0x0

    return p0
.end method

.method public static isWpa3SaeSupported(Landroid/content/Context;)Z
    .registers 2

    .line 1343
    instance-of v0, p0, Landroid/net/wifi/WifiContext;

    if-eqz v0, :cond_7

    .line 1344
    check-cast p0, Landroid/net/wifi/WifiContext;

    goto :goto_d

    .line 1346
    :cond_7
    new-instance v0, Landroid/net/wifi/WifiContext;

    invoke-direct {v0, p0}, Landroid/net/wifi/WifiContext;-><init>(Landroid/content/Context;)V

    move-object p0, v0

    .line 1348
    :goto_d
    invoke-virtual {p0}, Landroid/net/wifi/WifiContext;->getResourceCache()Landroid/net/wifi/util/WifiResourceCache;

    move-result-object p0

    const v0, 0x7f02008d

    invoke-virtual {p0, v0}, Landroid/net/wifi/util/WifiResourceCache;->getBoolean(I)Z

    move-result p0

    return p0
.end method

.method public static maybeUpgradeToDualBand(Landroid/net/wifi/SoftApConfiguration;Landroid/net/wifi/SoftApCapability;Landroid/net/wifi/WifiContext;Lcom/android/wifi/x/com/android/wifi/flags/FeatureFlags;)Landroid/net/wifi/SoftApConfiguration;
    .registers 11

    .line 725
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result p3

    if-nez p3, :cond_7

    return-object p0

    .line 730
    :cond_7
    invoke-virtual {p0}, Landroid/net/wifi/SoftApConfiguration;->getBands()[I

    move-result-object p3

    array-length p3, p3

    const/4 v0, 0x1

    if-eq p3, v0, :cond_11

    goto/16 :goto_80

    .line 750
    :cond_11
    invoke-virtual {p2}, Landroid/net/wifi/WifiContext;->getResourceCache()Landroid/net/wifi/util/WifiResourceCache;

    move-result-object p2

    const p3, 0x7f02006a

    invoke-virtual {p2, p3}, Landroid/net/wifi/util/WifiResourceCache;->getBoolean(I)Z

    move-result p2

    if-nez p2, :cond_1f

    goto :goto_80

    .line 756
    :cond_1f
    invoke-virtual {p1, v0}, Landroid/net/wifi/SoftApCapability;->getSupportedChannelList(I)[I

    move-result-object p2

    array-length p2, p2

    if-eqz p2, :cond_80

    const/4 p2, 0x2

    .line 757
    invoke-virtual {p1, p2}, Landroid/net/wifi/SoftApCapability;->getSupportedChannelList(I)[I

    move-result-object p3

    array-length p3, p3

    if-nez p3, :cond_2f

    goto :goto_80

    .line 762
    :cond_2f
    invoke-virtual {p0}, Landroid/net/wifi/SoftApConfiguration;->getBand()I

    move-result p3

    .line 763
    sget-object v1, Landroid/net/wifi/SoftApConfiguration;->BAND_TYPES:[I

    array-length v2, v1

    const/4 v3, 0x0

    move v4, v3

    :goto_38
    if-ge v4, v2, :cond_50

    aget v5, v1, v4

    if-eq v5, v0, :cond_4d

    if-ne v5, p2, :cond_41

    goto :goto_4d

    :cond_41
    and-int v6, p3, v5

    if-eqz v6, :cond_4d

    .line 768
    invoke-virtual {p1, v5}, Landroid/net/wifi/SoftApCapability;->getSupportedChannelList(I)[I

    move-result-object v5

    array-length v5, v5

    if-lez v5, :cond_4d

    goto :goto_80

    :cond_4d
    :goto_4d
    add-int/lit8 v4, v4, 0x1

    goto :goto_38

    .line 773
    :cond_50
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "Temporarily upgrading config with band "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/net/wifi/SoftApConfiguration;->getBands()[I

    move-result-object p2

    aget p2, p2, v3

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " to 2 + 5GHz bridged."

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "ApConfigUtil"

    invoke-static {p2, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 775
    new-instance p1, Landroid/net/wifi/SoftApConfiguration$Builder;

    invoke-direct {p1, p0}, Landroid/net/wifi/SoftApConfiguration$Builder;-><init>(Landroid/net/wifi/SoftApConfiguration;)V

    const/4 p0, 0x3

    filled-new-array {v0, p0}, [I

    move-result-object p0

    .line 776
    invoke-virtual {p1, p0}, Landroid/net/wifi/SoftApConfiguration$Builder;->setBands([I)Landroid/net/wifi/SoftApConfiguration$Builder;

    move-result-object p0

    .line 777
    invoke-virtual {p0}, Landroid/net/wifi/SoftApConfiguration$Builder;->build()Landroid/net/wifi/SoftApConfiguration;

    move-result-object p0

    :cond_80
    :goto_80
    return-object p0
.end method

.method public static remove6gBandForUnsupportedSecurity(Landroid/net/wifi/util/WifiResourceCache;Landroid/net/wifi/SoftApConfiguration;Z)Landroid/net/wifi/SoftApConfiguration;
    .registers 12

    .line 854
    const-string v0, "ApConfigUtil"

    new-instance v1, Landroid/net/wifi/SoftApConfiguration$Builder;

    invoke-direct {v1, p1}, Landroid/net/wifi/SoftApConfiguration$Builder;-><init>(Landroid/net/wifi/SoftApConfiguration;)V

    .line 857
    :try_start_7
    invoke-virtual {p1}, Landroid/net/wifi/SoftApConfiguration;->getSecurityType()I

    move-result v2

    .line 858
    invoke-virtual {p1}, Landroid/net/wifi/SoftApConfiguration;->getBands()[I

    move-result-object v3

    array-length v3, v3
    :try_end_10
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_10} :catch_30

    const-string v4, "remove BAND_6G if multiple bands are configured as a mask when security type is restricted"

    const/4 v5, 0x1

    if-ne v3, v5, :cond_32

    .line 859
    :try_start_15
    invoke-virtual {p1}, Landroid/net/wifi/SoftApConfiguration;->getBand()I

    move-result p0

    and-int/lit8 p2, p0, 0x4

    if-eqz p2, :cond_8e

    .line 861
    invoke-virtual {p1}, Landroid/net/wifi/SoftApConfiguration;->getSecurityType()I

    move-result p1

    invoke-static {p1}, Lcom/android/server/wifi/util/ApConfigUtil;->isSecurityTypeRestrictedFor6gBand(I)Z

    move-result p1

    if-eqz p1, :cond_8e

    .line 862
    invoke-static {v0, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    and-int/lit8 p0, p0, -0x5

    .line 864
    invoke-virtual {v1, p0}, Landroid/net/wifi/SoftApConfiguration$Builder;->setBand(I)Landroid/net/wifi/SoftApConfiguration$Builder;

    goto :goto_8e

    :catch_30
    move-exception p0

    goto :goto_93

    .line 866
    :cond_32
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result v3

    if-eqz v3, :cond_8e

    .line 867
    invoke-virtual {p1}, Landroid/net/wifi/SoftApConfiguration;->getChannels()Landroid/util/SparseIntArray;

    move-result-object p1

    .line 868
    new-instance v3, Landroid/util/SparseIntArray;

    invoke-virtual {p1}, Landroid/util/SparseIntArray;->size()I

    move-result v5

    invoke-direct {v3, v5}, Landroid/util/SparseIntArray;-><init>(I)V

    .line 869
    invoke-static {v2}, Lcom/android/server/wifi/util/ApConfigUtil;->isSecurityTypeRestrictedFor6gBand(I)Z

    move-result v5

    if-eqz v5, :cond_8e

    const/4 v5, 0x0

    .line 870
    :goto_4c
    invoke-virtual {p1}, Landroid/util/SparseIntArray;->size()I

    move-result v6

    if-ge v5, v6, :cond_8b

    .line 871
    invoke-virtual {p1, v5}, Landroid/util/SparseIntArray;->keyAt(I)I

    move-result v6

    and-int/lit8 v7, v6, 0x4

    if-eqz v7, :cond_7c

    .line 873
    invoke-static {p0, v2}, Lcom/android/server/wifi/util/ApConfigUtil;->canHALConvertRestrictedSecurityTypeFor6GHz(Landroid/net/wifi/util/WifiResourceCache;I)Z

    move-result v7

    if-eqz v7, :cond_7c

    if-eqz p2, :cond_7c

    .line 875
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Do not remove BAND_6G in bridged mode for security type: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v8, " as HAL can convert the security type"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v0, v7}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_81

    .line 879
    :cond_7c
    invoke-static {v0, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    and-int/lit8 v6, v6, -0x5

    .line 883
    :goto_81
    invoke-virtual {p1, v5}, Landroid/util/SparseIntArray;->valueAt(I)I

    move-result v7

    invoke-virtual {v3, v6, v7}, Landroid/util/SparseIntArray;->put(II)V

    add-int/lit8 v5, v5, 0x1

    goto :goto_4c

    .line 885
    :cond_8b
    invoke-virtual {v1, v3}, Landroid/net/wifi/SoftApConfiguration$Builder;->setChannels(Landroid/util/SparseIntArray;)Landroid/net/wifi/SoftApConfiguration$Builder;
    :try_end_8e
    .catch Ljava/lang/Exception; {:try_start_15 .. :try_end_8e} :catch_30

    .line 894
    :cond_8e
    :goto_8e
    invoke-virtual {v1}, Landroid/net/wifi/SoftApConfiguration$Builder;->build()Landroid/net/wifi/SoftApConfiguration;

    move-result-object p0

    return-object p0

    .line 889
    :goto_93
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "Failed to update config by removing 6G band for unsupported security type:"

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return-object p0
.end method

.method public static removeUnavailableBands(Landroid/net/wifi/SoftApCapability;ILcom/android/server/wifi/coex/CoexManager;)I
    .registers 14

    .line 631
    sget-object v0, Landroid/net/wifi/SoftApConfiguration;->BAND_TYPES:[I

    array-length v1, v0

    const/4 v2, 0x0

    move v4, p1

    move v3, v2

    :goto_6
    if-ge v3, v1, :cond_4b

    aget v5, v0, v3

    .line 632
    new-instance v6, Ljava/util/HashSet;

    invoke-direct {v6}, Ljava/util/HashSet;-><init>()V

    and-int v7, p1, v5

    if-eqz v7, :cond_48

    .line 634
    invoke-virtual {p0, v5}, Landroid/net/wifi/SoftApCapability;->getSupportedChannelList(I)[I

    move-result-object v7

    array-length v8, v7

    move v9, v2

    :goto_19
    if-ge v9, v8, :cond_2b

    aget v10, v7, v9

    .line 635
    invoke-static {v10, v5}, Lcom/android/server/wifi/util/ApConfigUtil;->convertChannelToFrequency(II)I

    move-result v10

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-interface {v6, v10}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    add-int/lit8 v9, v9, 0x1

    goto :goto_19

    .line 638
    :cond_2b
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result v7

    if-eqz v7, :cond_40

    .line 639
    invoke-virtual {p2}, Lcom/android/server/wifi/coex/CoexManager;->getCoexRestrictions()I

    move-result v7

    and-int/lit8 v7, v7, 0x2

    if-eqz v7, :cond_40

    .line 641
    invoke-static {p2}, Lcom/android/server/wifi/util/ApConfigUtil;->getUnsafeChannelFreqsFromCoex(Lcom/android/server/wifi/coex/CoexManager;)Ljava/util/Set;

    move-result-object v7

    invoke-interface {v6, v7}, Ljava/util/Set;->removeAll(Ljava/util/Collection;)Z

    .line 643
    :cond_40
    invoke-interface {v6}, Ljava/util/Set;->size()I

    move-result v6

    if-nez v6, :cond_48

    not-int v5, v5

    and-int/2addr v4, v5

    :cond_48
    add-int/lit8 v3, v3, 0x1

    goto :goto_6

    :cond_4b
    return v4
.end method

.method public static removeUnavailableBandsFromConfig(Landroid/net/wifi/SoftApConfiguration;Landroid/net/wifi/SoftApCapability;Lcom/android/server/wifi/coex/CoexManager;Landroid/net/wifi/WifiContext;)Landroid/net/wifi/SoftApConfiguration;
    .registers 14

    .line 665
    const-string v0, "ApConfigUtil"

    const-string v1, "Reset band from "

    new-instance v2, Landroid/net/wifi/SoftApConfiguration$Builder;

    invoke-direct {v2, p0}, Landroid/net/wifi/SoftApConfiguration$Builder;-><init>(Landroid/net/wifi/SoftApConfiguration;)V

    .line 668
    :try_start_9
    invoke-virtual {p0}, Landroid/net/wifi/SoftApConfiguration;->getBands()[I

    move-result-object v3

    array-length v3, v3
    :try_end_e
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_e} :catch_3f

    const-string v4, " to "

    const/4 v5, 0x1

    if-ne v3, v5, :cond_42

    .line 669
    :try_start_13
    invoke-virtual {p0}, Landroid/net/wifi/SoftApConfiguration;->getBand()I

    move-result p0

    .line 670
    invoke-static {p1, p0, p2}, Lcom/android/server/wifi/util/ApConfigUtil;->removeUnavailableBands(Landroid/net/wifi/SoftApCapability;ILcom/android/server/wifi/coex/CoexManager;)I

    move-result p1

    if-eq p1, p0, :cond_af

    .line 674
    invoke-static {p1, p3}, Lcom/android/server/wifi/util/ApConfigUtil;->append24GToBandIf24GSupported(ILandroid/net/wifi/WifiContext;)I

    move-result p1

    .line 676
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, " in single AP configuration"

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 678
    invoke-virtual {v2, p1}, Landroid/net/wifi/SoftApConfiguration$Builder;->setBand(I)Landroid/net/wifi/SoftApConfiguration$Builder;

    goto :goto_af

    :catch_3f
    move-exception p0

    goto/16 :goto_b4

    .line 680
    :cond_42
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result v1

    if-eqz v1, :cond_af

    .line 681
    invoke-virtual {p0}, Landroid/net/wifi/SoftApConfiguration;->getChannels()Landroid/util/SparseIntArray;

    move-result-object p0

    .line 682
    new-instance v1, Landroid/util/SparseIntArray;

    invoke-virtual {p0}, Landroid/util/SparseIntArray;->size()I

    move-result v3

    invoke-direct {v1, v3}, Landroid/util/SparseIntArray;-><init>(I)V

    const/4 v3, 0x0

    move v5, v3

    .line 683
    :goto_57
    invoke-virtual {p0}, Landroid/util/SparseIntArray;->size()I

    move-result v6

    if-ge v5, v6, :cond_9e

    .line 684
    invoke-virtual {p0, v5}, Landroid/util/SparseIntArray;->keyAt(I)I

    move-result v6

    .line 685
    invoke-static {p1, v6, p2}, Lcom/android/server/wifi/util/ApConfigUtil;->removeUnavailableBands(Landroid/net/wifi/SoftApCapability;ILcom/android/server/wifi/coex/CoexManager;)I

    move-result v7

    if-eq v7, v6, :cond_8e

    .line 689
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "Reset band in index "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v9, " from "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, " in dual AP configuration"

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v0, v6}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 692
    :cond_8e
    invoke-static {v7}, Lcom/android/server/wifi/util/ApConfigUtil;->isBandValid(I)Z

    move-result v6

    if-eqz v6, :cond_9b

    .line 693
    invoke-virtual {p0, v5}, Landroid/util/SparseIntArray;->valueAt(I)I

    move-result v6

    invoke-virtual {v1, v7, v6}, Landroid/util/SparseIntArray;->put(II)V

    :cond_9b
    add-int/lit8 v5, v5, 0x1

    goto :goto_57

    .line 696
    :cond_9e
    invoke-virtual {v1}, Landroid/util/SparseIntArray;->size()I

    move-result p0

    if-eqz p0, :cond_a8

    .line 697
    invoke-virtual {v2, v1}, Landroid/net/wifi/SoftApConfiguration$Builder;->setChannels(Landroid/util/SparseIntArray;)Landroid/net/wifi/SoftApConfiguration$Builder;

    goto :goto_af

    .line 700
    :cond_a8
    invoke-static {v3, p3}, Lcom/android/server/wifi/util/ApConfigUtil;->append24GToBandIf24GSupported(ILandroid/net/wifi/WifiContext;)I

    move-result p0

    .line 699
    invoke-virtual {v2, p0}, Landroid/net/wifi/SoftApConfiguration$Builder;->setBand(I)Landroid/net/wifi/SoftApConfiguration$Builder;
    :try_end_af
    .catch Ljava/lang/Exception; {:try_start_13 .. :try_end_af} :catch_3f

    .line 709
    :cond_af
    :goto_af
    invoke-virtual {v2}, Landroid/net/wifi/SoftApConfiguration$Builder;->build()Landroid/net/wifi/SoftApConfiguration;

    move-result-object p0

    return-object p0

    .line 704
    :goto_b4
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "Failed to update config by removing unavailable bands"

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return-object p0
.end method

.method public static removeUnsupportedBands(Landroid/net/wifi/WifiContext;I)I
    .registers 8

    .line 793
    sget-object v0, Landroid/net/wifi/SoftApConfiguration;->BAND_TYPES:[I

    array-length v1, v0

    const/4 v2, 0x0

    move v3, p1

    :goto_5
    if-ge v2, v1, :cond_18

    aget v4, v0, v2

    and-int v5, p1, v4

    if-eqz v5, :cond_15

    .line 794
    invoke-static {p0, v4}, Lcom/android/server/wifi/util/ApConfigUtil;->isSoftApBandSupported(Landroid/content/Context;I)Z

    move-result v5

    if-nez v5, :cond_15

    not-int v4, v4

    and-int/2addr v3, v4

    :cond_15
    add-int/lit8 v2, v2, 0x1

    goto :goto_5

    :cond_18
    return v3
.end method

.method public static updateApChannelConfig(Lcom/android/server/wifi/WifiNative;Lcom/android/server/wifi/coex/CoexManager;Landroid/net/wifi/util/WifiResourceCache;Ljava/lang/String;Landroid/net/wifi/SoftApConfiguration$Builder;Landroid/net/wifi/SoftApConfiguration;Landroid/net/wifi/SoftApCapability;)I
    .registers 12

    .line 1025
    invoke-virtual {p0}, Lcom/android/server/wifi/WifiNative;->isHalStarted()Z

    move-result p0

    const/4 v0, 0x1

    if-nez p0, :cond_c

    const/4 p0, 0x6

    .line 1026
    invoke-virtual {p4, p0, v0}, Landroid/net/wifi/SoftApConfiguration$Builder;->setChannel(II)Landroid/net/wifi/SoftApConfiguration$Builder;

    return v0

    .line 1031
    :cond_c
    invoke-virtual {p5}, Landroid/net/wifi/SoftApConfiguration;->getBand()I

    move-result p0

    const-string v1, "ApConfigUtil"

    const/4 v2, 0x2

    if-ne p0, v2, :cond_1d

    if-nez p3, :cond_1d

    .line 1033
    const-string p0, "5GHz band is not allowed without country code"

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    :cond_1d
    const-wide/16 v3, 0x1

    .line 1036
    invoke-virtual {p6, v3, v4}, Landroid/net/wifi/SoftApCapability;->areFeaturesSupported(J)Z

    move-result p0

    if-nez p0, :cond_68

    .line 1038
    invoke-virtual {p5}, Landroid/net/wifi/SoftApConfiguration;->getChannel()I

    move-result p0

    if-nez p0, :cond_48

    .line 1039
    invoke-virtual {p5}, Landroid/net/wifi/SoftApConfiguration;->getBand()I

    move-result p0

    invoke-static {p0, p1, p2, p6}, Lcom/android/server/wifi/util/ApConfigUtil;->chooseApChannel(ILcom/android/server/wifi/coex/CoexManager;Landroid/net/wifi/util/WifiResourceCache;Landroid/net/wifi/SoftApCapability;)I

    move-result p0

    const/4 p1, -0x1

    if-ne p0, p1, :cond_3d

    .line 1043
    const-string p0, "Failed to get available channel."

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x3

    return p0

    .line 1047
    :cond_3d
    invoke-static {p0}, Landroid/net/wifi/ScanResult;->convertFrequencyMhzToChannelIfSupported(I)I

    move-result p1

    .line 1048
    invoke-static {p0}, Lcom/android/server/wifi/util/ApConfigUtil;->convertFrequencyToBand(I)I

    move-result p0

    .line 1046
    invoke-virtual {p4, p1, p0}, Landroid/net/wifi/SoftApConfiguration$Builder;->setChannel(II)Landroid/net/wifi/SoftApConfiguration$Builder;

    .line 1051
    :cond_48
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastT()Z

    move-result p0

    if-eqz p0, :cond_68

    .line 1053
    sget-boolean p0, Lcom/android/server/wifi/util/ApConfigUtil;->sVerboseLoggingEnabled:Z

    if-eqz p0, :cond_57

    .line 1054
    const-string p0, "Ignoring Allowed ACS channels since ACS is not supported."

    invoke-static {v1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_57
    const/4 p0, 0x0

    .line 1056
    new-array p1, p0, [I

    invoke-virtual {p4, v0, p1}, Landroid/net/wifi/SoftApConfiguration$Builder;->setAllowedAcsChannels(I[I)Landroid/net/wifi/SoftApConfiguration$Builder;

    .line 1058
    new-array p1, p0, [I

    invoke-virtual {p4, v2, p1}, Landroid/net/wifi/SoftApConfiguration$Builder;->setAllowedAcsChannels(I[I)Landroid/net/wifi/SoftApConfiguration$Builder;

    const/4 p1, 0x4

    .line 1060
    new-array p0, p0, [I

    invoke-virtual {p4, p1, p0}, Landroid/net/wifi/SoftApConfiguration$Builder;->setAllowedAcsChannels(I[I)Landroid/net/wifi/SoftApConfiguration$Builder;

    :cond_68
    return v0
.end method

.method public static updateCapabilityFromConfigStore(Landroid/net/wifi/SoftApCapability;Lcom/android/server/wifi/WifiSettingsConfigStore;)Landroid/net/wifi/SoftApCapability;
    .registers 5

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return-object p0

    :cond_4
    const-wide/16 v0, 0x200

    .line 1225
    invoke-virtual {p0, v0, v1}, Landroid/net/wifi/SoftApCapability;->areFeaturesSupported(J)Z

    move-result v2

    if-eqz v2, :cond_13

    .line 1226
    invoke-static {p1}, Lcom/android/server/wifi/util/ApConfigUtil;->isIeee80211beEnabledInConfig(Lcom/android/server/wifi/WifiSettingsConfigStore;)Z

    move-result p1

    invoke-virtual {p0, p1, v0, v1}, Landroid/net/wifi/SoftApCapability;->setSupportedFeatures(ZJ)V

    :cond_13
    return-object p0
.end method

.method public static updateCapabilityFromResource(Landroid/content/Context;)Landroid/net/wifi/SoftApCapability;
    .registers 7

    .line 1134
    instance-of v0, p0, Landroid/net/wifi/WifiContext;

    if-eqz v0, :cond_7

    .line 1135
    check-cast p0, Landroid/net/wifi/WifiContext;

    goto :goto_d

    .line 1137
    :cond_7
    new-instance v0, Landroid/net/wifi/WifiContext;

    invoke-direct {v0, p0}, Landroid/net/wifi/WifiContext;-><init>(Landroid/content/Context;)V

    move-object p0, v0

    .line 1140
    :goto_d
    invoke-static {p0}, Lcom/android/server/wifi/util/ApConfigUtil;->isAcsSupported(Landroid/net/wifi/WifiContext;)Z

    move-result v0

    const-string v1, "ApConfigUtil"

    if-eqz v0, :cond_1d

    .line 1141
    const-string v0, "Update Softap capability, add acs feature support"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const-wide/16 v2, 0x1

    goto :goto_1f

    :cond_1d
    const-wide/16 v2, 0x0

    .line 1145
    :goto_1f
    invoke-static {p0}, Lcom/android/server/wifi/util/ApConfigUtil;->isClientForceDisconnectSupported(Landroid/net/wifi/WifiContext;)Z

    move-result v0

    if-eqz v0, :cond_2d

    .line 1146
    const-string v0, "Update Softap capability, add client control feature support"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const-wide/16 v4, 0x2

    or-long/2addr v2, v4

    .line 1150
    :cond_2d
    invoke-static {p0}, Lcom/android/server/wifi/util/ApConfigUtil;->isWpa3SaeSupported(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_3b

    .line 1151
    const-string v0, "Update Softap capability, add SAE feature support"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const-wide/16 v4, 0x4

    or-long/2addr v2, v4

    .line 1155
    :cond_3b
    invoke-static {p0}, Lcom/android/server/wifi/util/ApConfigUtil;->isMacCustomizationSupported(Landroid/net/wifi/WifiContext;)Z

    move-result v0

    if-eqz v0, :cond_49

    .line 1156
    const-string v0, "Update Softap capability, add MAC customization support"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const-wide/16 v4, 0x8

    or-long/2addr v2, v4

    :cond_49
    const/4 v0, 0x1

    .line 1160
    invoke-static {p0, v0}, Lcom/android/server/wifi/util/ApConfigUtil;->isSoftApBandSupported(Landroid/content/Context;I)Z

    move-result v0

    if-eqz v0, :cond_58

    .line 1161
    const-string v0, "Update Softap capability, add 2.4G support"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const-wide/16 v4, 0x20

    or-long/2addr v2, v4

    :cond_58
    const/4 v0, 0x2

    .line 1165
    invoke-static {p0, v0}, Lcom/android/server/wifi/util/ApConfigUtil;->isSoftApBandSupported(Landroid/content/Context;I)Z

    move-result v0

    if-eqz v0, :cond_67

    .line 1166
    const-string v0, "Update Softap capability, add 5G support"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const-wide/16 v4, 0x40

    or-long/2addr v2, v4

    :cond_67
    const/4 v0, 0x4

    .line 1170
    invoke-static {p0, v0}, Lcom/android/server/wifi/util/ApConfigUtil;->isSoftApBandSupported(Landroid/content/Context;I)Z

    move-result v0

    if-eqz v0, :cond_76

    .line 1171
    const-string v0, "Update Softap capability, add 6G support"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const-wide/16 v4, 0x80

    or-long/2addr v2, v4

    :cond_76
    const/16 v0, 0x8

    .line 1175
    invoke-static {p0, v0}, Lcom/android/server/wifi/util/ApConfigUtil;->isSoftApBandSupported(Landroid/content/Context;I)Z

    move-result v0

    if-eqz v0, :cond_86

    .line 1176
    const-string v0, "Update Softap capability, add 60G support"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const-wide/16 v4, 0x100

    or-long/2addr v2, v4

    .line 1180
    :cond_86
    invoke-static {p0}, Lcom/android/server/wifi/util/ApConfigUtil;->isIeee80211axSupported(Landroid/net/wifi/WifiContext;)Z

    move-result v0

    if-eqz v0, :cond_94

    .line 1181
    const-string v0, "Update Softap capability, add ax support"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const-wide/16 v4, 0x10

    or-long/2addr v2, v4

    .line 1185
    :cond_94
    invoke-static {p0}, Lcom/android/server/wifi/util/ApConfigUtil;->isIeee80211beSupported(Landroid/net/wifi/WifiContext;)Z

    move-result v0

    if-eqz v0, :cond_a2

    .line 1186
    const-string v0, "Update Softap capability, add be support"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const-wide/16 v4, 0x200

    or-long/2addr v2, v4

    .line 1190
    :cond_a2
    invoke-static {p0}, Lcom/android/server/wifi/util/ApConfigUtil;->isOweTransitionSupported(Landroid/net/wifi/WifiContext;)Z

    move-result v0

    if-eqz v0, :cond_b0

    .line 1191
    const-string v0, "Update Softap capability, add OWE Transition feature support"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const-wide/16 v4, 0x400

    or-long/2addr v2, v4

    .line 1195
    :cond_b0
    invoke-static {p0}, Lcom/android/server/wifi/util/ApConfigUtil;->isOweSupported(Landroid/net/wifi/WifiContext;)Z

    move-result v0

    if-eqz v0, :cond_be

    .line 1196
    const-string v0, "Update Softap capability, add OWE feature support"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const-wide/16 v4, 0x800

    or-long/2addr v2, v4

    .line 1200
    :cond_be
    new-instance v0, Landroid/net/wifi/SoftApCapability;

    invoke-direct {v0, v2, v3}, Landroid/net/wifi/SoftApCapability;-><init>(J)V

    .line 1201
    invoke-virtual {p0}, Landroid/net/wifi/WifiContext;->getResourceCache()Landroid/net/wifi/util/WifiResourceCache;

    move-result-object p0

    const v2, 0x7f05005d

    invoke-virtual {p0, v2}, Landroid/net/wifi/util/WifiResourceCache;->getInteger(I)I

    move-result p0

    if-lez p0, :cond_e4

    .line 1204
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Update Softap capability, max client = "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1205
    invoke-virtual {v0, p0}, Landroid/net/wifi/SoftApCapability;->setMaxSupportedClients(I)V

    :cond_e4
    return-object v0
.end method

.method public static updateSoftApCapabilityWithAvailableChannelList(Landroid/net/wifi/SoftApCapability;Landroid/net/wifi/WifiContext;Lcom/android/server/wifi/WifiNative;Landroid/util/SparseArray;)Landroid/net/wifi/SoftApCapability;
    .registers 10

    .line 1771
    new-instance v0, Landroid/net/wifi/SoftApCapability;

    invoke-direct {v0, p0}, Landroid/net/wifi/SoftApCapability;-><init>(Landroid/net/wifi/SoftApCapability;)V

    const/4 p0, 0x0

    if-eqz p3, :cond_23

    .line 1773
    sget-object p2, Landroid/net/wifi/SoftApConfiguration;->BAND_TYPES:[I

    array-length v1, p2

    :goto_b
    if-ge p0, v1, :cond_4f

    aget v2, p2, p0

    .line 1774
    invoke-static {p1, v2}, Lcom/android/server/wifi/util/ApConfigUtil;->isSoftApBandSupported(Landroid/content/Context;I)Z

    move-result v3

    if-eqz v3, :cond_20

    .line 1775
    invoke-virtual {p3, v2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [I

    if-eqz v3, :cond_20

    .line 1777
    invoke-virtual {v0, v2, v3}, Landroid/net/wifi/SoftApCapability;->setSupportedChannelList(I[I)Z

    :cond_20
    add-int/lit8 p0, p0, 0x1

    goto :goto_b

    .line 1785
    :cond_23
    sget-object p3, Landroid/net/wifi/SoftApConfiguration;->BAND_TYPES:[I

    array-length v1, p3

    move v2, p0

    :goto_27
    if-ge v2, v1, :cond_4f

    aget v3, p3, v2

    .line 1786
    invoke-static {p1, v3}, Lcom/android/server/wifi/util/ApConfigUtil;->isSoftApBandSupported(Landroid/content/Context;I)Z

    move-result v4

    if-eqz v4, :cond_4c

    const/4 v4, 0x0

    .line 1787
    invoke-static {v3, p2, v4, p0}, Lcom/android/server/wifi/util/ApConfigUtil;->getAvailableChannelFreqsForBand(ILcom/android/server/wifi/WifiNative;Landroid/content/res/Resources;Z)Ljava/util/List;

    move-result-object v4

    if-eqz v4, :cond_4c

    .line 1792
    invoke-interface {v4}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v4

    new-instance v5, Lcom/android/server/wifi/WifiConnectivityManager$$ExternalSyntheticLambda3;

    invoke-direct {v5}, Lcom/android/server/wifi/WifiConnectivityManager$$ExternalSyntheticLambda3;-><init>()V

    invoke-interface {v4, v5}, Ljava/util/stream/Stream;->mapToInt(Ljava/util/function/ToIntFunction;)Ljava/util/stream/IntStream;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/stream/IntStream;->toArray()[I

    move-result-object v4

    .line 1790
    invoke-virtual {v0, v3, v4}, Landroid/net/wifi/SoftApCapability;->setSupportedChannelList(I[I)Z

    :cond_4c
    add-int/lit8 v2, v2, 0x1

    goto :goto_27

    :cond_4f
    return-object v0
.end method
