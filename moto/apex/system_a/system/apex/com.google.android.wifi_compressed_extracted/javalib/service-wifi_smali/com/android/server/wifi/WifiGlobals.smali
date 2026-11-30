.class public Lcom/android/server/wifi/WifiGlobals;
.super Ljava/lang/Object;
.source "WifiGlobals.java"


# instance fields
.field private mCarrierSpecificEapFailureConfigMapPerCarrierId:Landroid/util/SparseArray;

.field private final mContext:Landroid/net/wifi/WifiContext;

.field private final mCountryCodeToAfcServers:Ljava/util/Map;

.field private mDisableFirmwareRoamingInIdleMode:Z

.field private final mIpReachabilityDisconnectEnabled:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private final mIsBluetoothConnected:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private final mIsD2dStaConcurrencySupported:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private mIsPollRssiIntervalOverridden:Z

.field private mIsUsingExternalScorer:Z

.field private final mIsWepAllowed:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private mIsWpa3SaeH2eSupported:Z

.field private mIsWpa3SaeUpgradeOffloadEnabled:Z

.field private mMacRandomizationUnsupportedSsidPrefixes:Ljava/util/Set;

.field private final mPollRssiIntervalMillis:Ljava/util/concurrent/atomic/AtomicInteger;

.field private final mPollRssiLongIntervalMillis:Ljava/util/concurrent/atomic/AtomicInteger;

.field private final mPollRssiShortIntervalMillis:Ljava/util/concurrent/atomic/AtomicInteger;

.field private final mSendDhcpHostnameRestriction:Ljava/util/concurrent/atomic/AtomicInteger;

.field private mVerboseLoggingLevel:I

.field private final mWifiResourceCache:Landroid/net/wifi/util/WifiResourceCache;


# direct methods
.method public constructor <init>(Landroid/net/wifi/WifiContext;)V
    .registers 9

    .line 79
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 56
    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    const/4 v1, -0x1

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    iput-object v0, p0, Lcom/android/server/wifi/WifiGlobals;->mPollRssiIntervalMillis:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 57
    new-instance v1, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v1}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>()V

    iput-object v1, p0, Lcom/android/server/wifi/WifiGlobals;->mPollRssiShortIntervalMillis:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 58
    new-instance v2, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v2}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>()V

    iput-object v2, p0, Lcom/android/server/wifi/WifiGlobals;->mPollRssiLongIntervalMillis:Ljava/util/concurrent/atomic/AtomicInteger;

    const/4 v3, 0x0

    .line 59
    iput-boolean v3, p0, Lcom/android/server/wifi/WifiGlobals;->mIsPollRssiIntervalOverridden:Z

    .line 60
    new-instance v4, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v5, 0x1

    invoke-direct {v4, v5}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v4, p0, Lcom/android/server/wifi/WifiGlobals;->mIpReachabilityDisconnectEnabled:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 61
    new-instance v4, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v4, v3}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v4, p0, Lcom/android/server/wifi/WifiGlobals;->mIsBluetoothConnected:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 63
    new-instance v4, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v4, v3}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v4, p0, Lcom/android/server/wifi/WifiGlobals;->mIsWepAllowed:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 64
    new-instance v4, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v4, v3}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v4, p0, Lcom/android/server/wifi/WifiGlobals;->mIsD2dStaConcurrencySupported:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 65
    new-instance v4, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v4}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>()V

    iput-object v4, p0, Lcom/android/server/wifi/WifiGlobals;->mSendDhcpHostnameRestriction:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 68
    iput-boolean v3, p0, Lcom/android/server/wifi/WifiGlobals;->mDisableFirmwareRoamingInIdleMode:Z

    .line 71
    iput v3, p0, Lcom/android/server/wifi/WifiGlobals;->mVerboseLoggingLevel:I

    .line 72
    iput-boolean v3, p0, Lcom/android/server/wifi/WifiGlobals;->mIsUsingExternalScorer:Z

    .line 73
    new-instance v4, Landroid/util/ArraySet;

    invoke-direct {v4}, Landroid/util/ArraySet;-><init>()V

    iput-object v4, p0, Lcom/android/server/wifi/WifiGlobals;->mMacRandomizationUnsupportedSsidPrefixes:Ljava/util/Set;

    .line 75
    new-instance v4, Landroid/util/SparseArray;

    invoke-direct {v4}, Landroid/util/SparseArray;-><init>()V

    iput-object v4, p0, Lcom/android/server/wifi/WifiGlobals;->mCarrierSpecificEapFailureConfigMapPerCarrierId:Landroid/util/SparseArray;

    .line 80
    iput-object p1, p0, Lcom/android/server/wifi/WifiGlobals;->mContext:Landroid/net/wifi/WifiContext;

    .line 81
    invoke-virtual {p1}, Landroid/net/wifi/WifiContext;->getResourceCache()Landroid/net/wifi/util/WifiResourceCache;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/wifi/WifiGlobals;->mWifiResourceCache:Landroid/net/wifi/util/WifiResourceCache;

    const v4, 0x7f02004c

    .line 83
    invoke-virtual {p1, v4}, Landroid/net/wifi/util/WifiResourceCache;->getBoolean(I)Z

    move-result v4

    iput-boolean v4, p0, Lcom/android/server/wifi/WifiGlobals;->mIsWpa3SaeUpgradeOffloadEnabled:Z

    const v4, 0x7f050079

    .line 84
    invoke-virtual {p1, v4}, Landroid/net/wifi/util/WifiResourceCache;->getInteger(I)I

    move-result v6

    invoke-virtual {v0, v6}, Ljava/util/concurrent/atomic/AtomicInteger;->set(I)V

    .line 86
    invoke-virtual {p1, v4}, Landroid/net/wifi/util/WifiResourceCache;->getInteger(I)I

    move-result v0

    invoke-virtual {v1, v0}, Ljava/util/concurrent/atomic/AtomicInteger;->set(I)V

    const v0, 0x7f05007a

    .line 88
    invoke-virtual {p1, v0}, Landroid/net/wifi/util/WifiResourceCache;->getInteger(I)I

    move-result v0

    invoke-virtual {v2, v0}, Ljava/util/concurrent/atomic/AtomicInteger;->set(I)V

    const v0, 0x7f02004a

    .line 91
    invoke-virtual {p1, v0}, Landroid/net/wifi/util/WifiResourceCache;->getBoolean(I)Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/server/wifi/WifiGlobals;->mIsWpa3SaeH2eSupported:Z

    .line 92
    new-instance v0, Landroid/util/ArraySet;

    const v1, 0x7f01000f

    invoke-virtual {p1, v1}, Landroid/net/wifi/util/WifiResourceCache;->getStringArray(I)[Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Landroid/util/ArraySet;-><init>([Ljava/lang/Object;)V

    .line 94
    invoke-direct {p0}, Lcom/android/server/wifi/WifiGlobals;->getCountryCodeToAfcServersMap()Ljava/util/Map;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/wifi/WifiGlobals;->mCountryCodeToAfcServers:Ljava/util/Map;

    .line 95
    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_d9

    .line 96
    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_a5
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_d9

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 97
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-le v1, v5, :cond_d3

    invoke-virtual {v0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const/16 v2, 0x22

    if-ne v1, v2, :cond_d3

    .line 98
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    sub-int/2addr v1, v5

    invoke-virtual {v0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    if-ne v1, v2, :cond_d3

    .line 99
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    sub-int/2addr v1, v5

    invoke-virtual {v0, v3, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    .line 100
    :cond_d3
    iget-object v1, p0, Lcom/android/server/wifi/WifiGlobals;->mMacRandomizationUnsupportedSsidPrefixes:Ljava/util/Set;

    invoke-interface {v1, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_a5

    .line 103
    :cond_d9
    invoke-direct {p0}, Lcom/android/server/wifi/WifiGlobals;->loadCarrierSpecificEapFailureConfigMap()V

    return-void
.end method

.method private getCountryCodeToAfcServersMap()Ljava/util/Map;
    .registers 9

    .line 167
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 168
    iget-object p0, p0, Lcom/android/server/wifi/WifiGlobals;->mWifiResourceCache:Landroid/net/wifi/util/WifiResourceCache;

    const v1, 0x7f010001

    invoke-virtual {p0, v1}, Landroid/net/wifi/util/WifiResourceCache;->getStringArray(I)[Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_11

    goto :goto_37

    .line 176
    :cond_11
    array-length v1, p0

    const/4 v2, 0x0

    move v3, v2

    :goto_14
    if-ge v3, v1, :cond_37

    aget-object v4, p0, v3

    .line 177
    const-string v5, ","

    invoke-virtual {v4, v5}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    .line 180
    array-length v5, v4

    const/4 v6, 0x2

    if-ge v5, v6, :cond_23

    goto :goto_34

    .line 183
    :cond_23
    aget-object v5, v4, v2

    array-length v6, v4

    const/4 v7, 0x1

    invoke-static {v4, v7, v6}, Ljava/util/Arrays;->copyOfRange([Ljava/lang/Object;II)[Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [Ljava/lang/String;

    invoke-static {v4}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    invoke-interface {v0, v5, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :goto_34
    add-int/lit8 v3, v3, 0x1

    goto :goto_14

    :cond_37
    :goto_37
    return-object v0
.end method

.method private loadCarrierSpecificEapFailureConfigMap()V
    .registers 15

    .line 129
    iget-object v0, p0, Lcom/android/server/wifi/WifiGlobals;->mWifiResourceCache:Landroid/net/wifi/util/WifiResourceCache;

    const v1, 0x7f01000c

    invoke-virtual {v0, v1}, Landroid/net/wifi/util/WifiResourceCache;->getStringArray(I)[Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_d

    goto/16 :goto_b0

    .line 134
    :cond_d
    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_10
    if-ge v3, v1, :cond_b0

    aget-object v4, v0, v3

    if-nez v4, :cond_18

    goto/16 :goto_ac

    .line 138
    :cond_18
    const-string v5, ","

    invoke-virtual {v4, v5}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v5

    .line 139
    array-length v6, v5

    const/4 v7, 0x5

    const-string v8, "WifiGlobals"

    if-eq v6, v7, :cond_2f

    .line 141
    const-string v5, "Failed to parse eapFailureOverrides line="

    invoke-virtual {v5, v4}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v8, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_ac

    .line 145
    :cond_2f
    :try_start_2f
    aget-object v6, v5, v2

    invoke-virtual {v6}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v6

    const/4 v7, 0x1

    .line 146
    aget-object v9, v5, v7

    invoke-virtual {v9}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v9

    const/4 v10, 0x2

    .line 147
    aget-object v10, v5, v10

    invoke-virtual {v10}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v10

    invoke-static {v10}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v10

    const/4 v11, 0x3

    .line 148
    aget-object v11, v5, v11

    invoke-virtual {v11}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v11

    invoke-static {v11}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v11

    const/4 v12, 0x4

    .line 149
    aget-object v5, v5, v12

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    .line 150
    iget-object v12, p0, Lcom/android/server/wifi/WifiGlobals;->mCarrierSpecificEapFailureConfigMapPerCarrierId:Landroid/util/SparseArray;

    invoke-virtual {v12, v6}, Landroid/util/SparseArray;->contains(I)Z

    move-result v12

    if-nez v12, :cond_7a

    .line 151
    iget-object v12, p0, Lcom/android/server/wifi/WifiGlobals;->mCarrierSpecificEapFailureConfigMapPerCarrierId:Landroid/util/SparseArray;

    new-instance v13, Landroid/util/SparseArray;

    invoke-direct {v13}, Landroid/util/SparseArray;-><init>()V

    invoke-virtual {v12, v6, v13}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    goto :goto_7a

    :catch_78
    move-exception v5

    goto :goto_93

    .line 154
    :cond_7a
    :goto_7a
    iget-object v12, p0, Lcom/android/server/wifi/WifiGlobals;->mCarrierSpecificEapFailureConfigMapPerCarrierId:Landroid/util/SparseArray;

    .line 155
    invoke-virtual {v12, v6}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/util/SparseArray;

    .line 156
    new-instance v12, Lcom/android/server/wifi/WifiBlocklistMonitor$CarrierSpecificEapFailureConfig;

    const v13, 0xea60

    mul-int/2addr v5, v13

    if-lez v10, :cond_8b

    goto :goto_8c

    :cond_8b
    move v7, v2

    :goto_8c
    invoke-direct {v12, v11, v5, v7}, Lcom/android/server/wifi/WifiBlocklistMonitor$CarrierSpecificEapFailureConfig;-><init>(IIZ)V

    invoke-virtual {v6, v9, v12}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V
    :try_end_92
    .catch Ljava/lang/Exception; {:try_start_2f .. :try_end_92} :catch_78

    goto :goto_ac

    .line 160
    :goto_93
    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "Parsing eapFailureOverrides line="

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ". Exception occurred:"

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v8, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_ac
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_10

    :cond_b0
    :goto_b0
    return-void
.end method


# virtual methods
.method public disableNudDisconnectsForWapiInSpecificCc()Z
    .registers 2

    .line 590
    iget-object p0, p0, Lcom/android/server/wifi/WifiGlobals;->mWifiResourceCache:Landroid/net/wifi/util/WifiResourceCache;

    const v0, 0x7f020021

    invoke-virtual {p0, v0}, Landroid/net/wifi/util/WifiResourceCache;->getBoolean(I)Z

    move-result p0

    return p0
.end method

.method public disableUnwantedNetworkOnLowRssi()Z
    .registers 2

    .line 582
    iget-object p0, p0, Lcom/android/server/wifi/WifiGlobals;->mWifiResourceCache:Landroid/net/wifi/util/WifiResourceCache;

    const v0, 0x7f020022

    invoke-virtual {p0, v0}, Landroid/net/wifi/util/WifiResourceCache;->getBoolean(I)Z

    move-result p0

    return p0
.end method

.method public dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .registers 10

    .line 697
    const-string p1, "Dump of WifiGlobals"

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 698
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "mPollRssiIntervalMillis="

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p3, p0, Lcom/android/server/wifi/WifiGlobals;->mPollRssiIntervalMillis:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {p3}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result p3

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 699
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "mIsPollRssiIntervalOverridden="

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean p3, p0, Lcom/android/server/wifi/WifiGlobals;->mIsPollRssiIntervalOverridden:Z

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 700
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "mPollRssiShortIntervalMillis="

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p3, p0, Lcom/android/server/wifi/WifiGlobals;->mPollRssiShortIntervalMillis:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {p3}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result p3

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 701
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "mPollRssiLongIntervalMillis="

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p3, p0, Lcom/android/server/wifi/WifiGlobals;->mPollRssiLongIntervalMillis:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {p3}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result p3

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 702
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "mIpReachabilityDisconnectEnabled="

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p3, p0, Lcom/android/server/wifi/WifiGlobals;->mIpReachabilityDisconnectEnabled:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p3}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result p3

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 703
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "mIsBluetoothConnected="

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p3, p0, Lcom/android/server/wifi/WifiGlobals;->mIsBluetoothConnected:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p3}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result p3

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 704
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "mIsWpa3SaeUpgradeOffloadEnabled="

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean p3, p0, Lcom/android/server/wifi/WifiGlobals;->mIsWpa3SaeUpgradeOffloadEnabled:Z

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 705
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "mIsUsingExternalScorer="

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean p3, p0, Lcom/android/server/wifi/WifiGlobals;->mIsUsingExternalScorer:Z

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 707
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "mIsWepAllowed="

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p3, p0, Lcom/android/server/wifi/WifiGlobals;->mIsWepAllowed:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p3}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result p3

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 708
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "mDisableFirmwareRoamingInIdleMode="

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean p3, p0, Lcom/android/server/wifi/WifiGlobals;->mDisableFirmwareRoamingInIdleMode:Z

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 709
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "IsD2dSupportedWhenInfraStaDisabled="

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 710
    invoke-virtual {p0}, Lcom/android/server/wifi/WifiGlobals;->isD2dSupportedWhenInfraStaDisabled()Z

    move-result p3

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 709
    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 711
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "mIsWpa3SaeH2eSupported="

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean p3, p0, Lcom/android/server/wifi/WifiGlobals;->mIsWpa3SaeH2eSupported:Z

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    const/4 p1, 0x0

    move p3, p1

    .line 712
    :goto_105
    iget-object v0, p0, Lcom/android/server/wifi/WifiGlobals;->mCarrierSpecificEapFailureConfigMapPerCarrierId:Landroid/util/SparseArray;

    invoke-virtual {v0}, Landroid/util/SparseArray;->size()I

    move-result v0

    if-ge p3, v0, :cond_175

    .line 713
    iget-object v0, p0, Lcom/android/server/wifi/WifiGlobals;->mCarrierSpecificEapFailureConfigMapPerCarrierId:Landroid/util/SparseArray;

    invoke-virtual {v0, p3}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v0

    .line 714
    iget-object v1, p0, Lcom/android/server/wifi/WifiGlobals;->mCarrierSpecificEapFailureConfigMapPerCarrierId:Landroid/util/SparseArray;

    .line 715
    invoke-virtual {v1, p3}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/util/SparseArray;

    move v2, p1

    .line 716
    :goto_11c
    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v3

    if-ge v2, v3, :cond_172

    .line 717
    invoke-virtual {v1, v2}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v3

    .line 718
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "carrierId="

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, ", eapFailureCode="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ", displayNotification="

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 720
    invoke-virtual {v1, v2}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/wifi/WifiBlocklistMonitor$CarrierSpecificEapFailureConfig;

    iget-boolean v3, v3, Lcom/android/server/wifi/WifiBlocklistMonitor$CarrierSpecificEapFailureConfig;->displayNotification:Z

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v3, ", threshold="

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 721
    invoke-virtual {v1, v2}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/wifi/WifiBlocklistMonitor$CarrierSpecificEapFailureConfig;

    iget v3, v3, Lcom/android/server/wifi/WifiBlocklistMonitor$CarrierSpecificEapFailureConfig;->threshold:I

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ", durationMs="

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 722
    invoke-virtual {v1, v2}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/wifi/WifiBlocklistMonitor$CarrierSpecificEapFailureConfig;

    iget v3, v3, Lcom/android/server/wifi/WifiBlocklistMonitor$CarrierSpecificEapFailureConfig;->durationMs:I

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 718
    invoke-virtual {p2, v3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_11c

    :cond_172
    add-int/lit8 p3, p3, 0x1

    goto :goto_105

    .line 725
    :cond_175
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "mSendDhcpHostnameRestriction="

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/android/server/wifi/WifiGlobals;->mSendDhcpHostnameRestriction:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {p0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return-void
.end method

.method public enableWpa3SaeH2eSupport()V
    .registers 2

    const/4 v0, 0x1

    .line 409
    iput-boolean v0, p0, Lcom/android/server/wifi/WifiGlobals;->mIsWpa3SaeH2eSupported:Z

    return-void
.end method

.method public flushAnqpCacheOnWifiToggleOffEvent()Z
    .registers 2

    .line 391
    iget-object p0, p0, Lcom/android/server/wifi/WifiGlobals;->mWifiResourceCache:Landroid/net/wifi/util/WifiResourceCache;

    const v0, 0x7f02002d

    .line 392
    invoke-virtual {p0, v0}, Landroid/net/wifi/util/WifiResourceCache;->getBoolean(I)Z

    move-result p0

    return p0
.end method

.method public getAfcServerUrlsForCountry(Ljava/lang/String;)Ljava/util/List;
    .registers 2

    .line 214
    iget-object p0, p0, Lcom/android/server/wifi/WifiGlobals;->mCountryCodeToAfcServers:Ljava/util/Map;

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    return-object p0
.end method

.method public getCarrierSpecificEapFailureConfig(II)Lcom/android/server/wifi/WifiBlocklistMonitor$CarrierSpecificEapFailureConfig;
    .registers 4

    .line 115
    iget-object v0, p0, Lcom/android/server/wifi/WifiGlobals;->mCarrierSpecificEapFailureConfigMapPerCarrierId:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->contains(I)Z

    move-result v0

    if-nez v0, :cond_a

    const/4 p0, 0x0

    return-object p0

    .line 118
    :cond_a
    iget-object p0, p0, Lcom/android/server/wifi/WifiGlobals;->mCarrierSpecificEapFailureConfigMapPerCarrierId:Landroid/util/SparseArray;

    invoke-virtual {p0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/util/SparseArray;

    invoke-virtual {p0, p2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/wifi/WifiBlocklistMonitor$CarrierSpecificEapFailureConfig;

    return-object p0
.end method

.method public getCarrierSpecificEapFailureConfigMapSize()I
    .registers 1

    .line 125
    iget-object p0, p0, Lcom/android/server/wifi/WifiGlobals;->mCarrierSpecificEapFailureConfigMapPerCarrierId:Landroid/util/SparseArray;

    invoke-virtual {p0}, Landroid/util/SparseArray;->size()I

    move-result p0

    return p0
.end method

.method public getClientModeImplNumLogRecs()I
    .registers 2

    .line 453
    iget-object p0, p0, Lcom/android/server/wifi/WifiGlobals;->mWifiResourceCache:Landroid/net/wifi/util/WifiResourceCache;

    const v0, 0x7f05001c

    invoke-virtual {p0, v0}, Landroid/net/wifi/util/WifiResourceCache;->getInteger(I)I

    move-result p0

    return p0
.end method

.method public getClientRssiMonitorHysteresisDb()I
    .registers 2

    .line 530
    iget-object p0, p0, Lcom/android/server/wifi/WifiGlobals;->mWifiResourceCache:Landroid/net/wifi/util/WifiResourceCache;

    const v0, 0x7f05001d

    invoke-virtual {p0, v0}, Landroid/net/wifi/util/WifiResourceCache;->getInteger(I)I

    move-result p0

    return p0
.end method

.method public getClientRssiMonitorThresholdDbm()I
    .registers 2

    .line 521
    iget-object p0, p0, Lcom/android/server/wifi/WifiGlobals;->mWifiResourceCache:Landroid/net/wifi/util/WifiResourceCache;

    const v0, 0x7f05001e

    invoke-virtual {p0, v0}, Landroid/net/wifi/util/WifiResourceCache;->getInteger(I)I

    move-result p0

    return p0
.end method

.method public getInternalScorerType()I
    .registers 2

    .line 674
    iget-object p0, p0, Lcom/android/server/wifi/WifiGlobals;->mWifiResourceCache:Landroid/net/wifi/util/WifiResourceCache;

    const v0, 0x7f050001

    invoke-virtual {p0, v0}, Landroid/net/wifi/util/WifiResourceCache;->getInteger(I)I

    move-result p0

    return p0
.end method

.method public getIpReachabilityDisconnectEnabled()Z
    .registers 1

    .line 206
    iget-object p0, p0, Lcom/android/server/wifi/WifiGlobals;->mIpReachabilityDisconnectEnabled:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result p0

    return p0
.end method

.method public getMacRandomizationUnsupportedSsidPrefixes()Ljava/util/Set;
    .registers 1

    .line 190
    iget-object p0, p0, Lcom/android/server/wifi/WifiGlobals;->mMacRandomizationUnsupportedSsidPrefixes:Ljava/util/Set;

    return-object p0
.end method

.method public getNetworkNotFoundEventThreshold()I
    .registers 2

    .line 598
    iget-object p0, p0, Lcom/android/server/wifi/WifiGlobals;->mWifiResourceCache:Landroid/net/wifi/util/WifiResourceCache;

    const v0, 0x7f05006c

    invoke-virtual {p0, v0}, Landroid/net/wifi/util/WifiResourceCache;->getInteger(I)I

    move-result p0

    return p0
.end method

.method public getPollRssiIntervalMillis()I
    .registers 1

    .line 196
    iget-object p0, p0, Lcom/android/server/wifi/WifiGlobals;->mPollRssiIntervalMillis:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {p0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result p0

    return p0
.end method

.method public getPollRssiLongIntervalMillis()I
    .registers 1

    .line 502
    iget-object p0, p0, Lcom/android/server/wifi/WifiGlobals;->mPollRssiLongIntervalMillis:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {p0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result p0

    return p0
.end method

.method public getPollRssiShortIntervalMillis()I
    .registers 1

    .line 488
    iget-object p0, p0, Lcom/android/server/wifi/WifiGlobals;->mPollRssiShortIntervalMillis:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {p0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result p0

    return p0
.end method

.method public getRepeatedNudFailuresThreshold()I
    .registers 2

    .line 316
    iget-object p0, p0, Lcom/android/server/wifi/WifiGlobals;->mWifiResourceCache:Landroid/net/wifi/util/WifiResourceCache;

    const v0, 0x7f050040

    .line 317
    invoke-virtual {p0, v0}, Landroid/net/wifi/util/WifiResourceCache;->getInteger(I)I

    move-result p0

    return p0
.end method

.method public getRepeatedNudFailuresWindowMs()I
    .registers 2

    .line 324
    iget-object p0, p0, Lcom/android/server/wifi/WifiGlobals;->mWifiResourceCache:Landroid/net/wifi/util/WifiResourceCache;

    const v0, 0x7f050041

    .line 325
    invoke-virtual {p0, v0}, Landroid/net/wifi/util/WifiResourceCache;->getInteger(I)I

    move-result p0

    return p0
.end method

.method public getSendDhcpHostnameRestriction()I
    .registers 1

    .line 649
    iget-object p0, p0, Lcom/android/server/wifi/WifiGlobals;->mSendDhcpHostnameRestriction:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {p0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result p0

    return p0
.end method

.method public getShowKeyVerboseLoggingModeEnabled()Z
    .registers 2

    .line 426
    iget p0, p0, Lcom/android/server/wifi/WifiGlobals;->mVerboseLoggingLevel:I

    const/4 v0, 0x2

    if-ne p0, v0, :cond_7

    const/4 p0, 0x1

    return p0

    :cond_7
    const/4 p0, 0x0

    return p0
.end method

.method public getVerboseLoggingLevel()I
    .registers 1

    .line 421
    iget p0, p0, Lcom/android/server/wifi/WifiGlobals;->mVerboseLoggingLevel:I

    return p0
.end method

.method public getWifiConfigMaxDisableDurationMs()J
    .registers 3

    .line 656
    iget-object p0, p0, Lcom/android/server/wifi/WifiGlobals;->mWifiResourceCache:Landroid/net/wifi/util/WifiResourceCache;

    const v0, 0x7f050042

    .line 657
    invoke-virtual {p0, v0}, Landroid/net/wifi/util/WifiResourceCache;->getInteger(I)I

    move-result p0

    int-to-long v0, p0

    return-wide v0
.end method

.method public getWifiLowConnectedScoreScanPeriodSeconds()I
    .registers 2

    .line 470
    iget-object p0, p0, Lcom/android/server/wifi/WifiGlobals;->mWifiResourceCache:Landroid/net/wifi/util/WifiResourceCache;

    const v0, 0x7f050065

    invoke-virtual {p0, v0}, Landroid/net/wifi/util/WifiResourceCache;->getInteger(I)I

    move-result p0

    return p0
.end method

.method public getWifiLowConnectedScoreThresholdToTriggerScanForMbb()I
    .registers 2

    .line 464
    iget-object p0, p0, Lcom/android/server/wifi/WifiGlobals;->mWifiResourceCache:Landroid/net/wifi/util/WifiResourceCache;

    const v0, 0x7f050066

    invoke-virtual {p0, v0}, Landroid/net/wifi/util/WifiResourceCache;->getInteger(I)I

    move-result p0

    return p0
.end method

.method public getWifiP2pDeviceNamePostfixNumDigits()I
    .registers 2

    .line 447
    iget-object p0, p0, Lcom/android/server/wifi/WifiGlobals;->mWifiResourceCache:Landroid/net/wifi/util/WifiResourceCache;

    const v0, 0x7f050070

    .line 448
    invoke-virtual {p0, v0}, Landroid/net/wifi/util/WifiResourceCache;->getInteger(I)I

    move-result p0

    return p0
.end method

.method public getWifiP2pDeviceNamePrefix()Ljava/lang/String;
    .registers 2

    .line 441
    iget-object p0, p0, Lcom/android/server/wifi/WifiGlobals;->mWifiResourceCache:Landroid/net/wifi/util/WifiResourceCache;

    const v0, 0x7f080009

    .line 442
    invoke-virtual {p0, v0}, Landroid/net/wifi/util/WifiResourceCache;->getString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public isAdjustPollRssiIntervalEnabled()Z
    .registers 2

    .line 539
    iget-object p0, p0, Lcom/android/server/wifi/WifiGlobals;->mWifiResourceCache:Landroid/net/wifi/util/WifiResourceCache;

    const v0, 0x7f02000e

    invoke-virtual {p0, v0}, Landroid/net/wifi/util/WifiResourceCache;->getBoolean(I)Z

    move-result p0

    return p0
.end method

.method public isAfcSupportedOnDevice()Z
    .registers 3

    .line 221
    iget-object v0, p0, Lcom/android/server/wifi/WifiGlobals;->mWifiResourceCache:Landroid/net/wifi/util/WifiResourceCache;

    const v1, 0x7f02000f

    invoke-virtual {v0, v1}, Landroid/net/wifi/util/WifiResourceCache;->getBoolean(I)Z

    move-result v0

    if-eqz v0, :cond_23

    iget-object v0, p0, Lcom/android/server/wifi/WifiGlobals;->mWifiResourceCache:Landroid/net/wifi/util/WifiResourceCache;

    const v1, 0x7f020057

    .line 222
    invoke-virtual {v0, v1}, Landroid/net/wifi/util/WifiResourceCache;->getBoolean(I)Z

    move-result v0

    if-eqz v0, :cond_23

    iget-object p0, p0, Lcom/android/server/wifi/WifiGlobals;->mWifiResourceCache:Landroid/net/wifi/util/WifiResourceCache;

    const v0, 0x7f02000d

    .line 223
    invoke-virtual {p0, v0}, Landroid/net/wifi/util/WifiResourceCache;->getBoolean(I)Z

    move-result p0

    if-eqz p0, :cond_23

    const/4 p0, 0x1

    return p0

    :cond_23
    const/4 p0, 0x0

    return p0
.end method

.method public isBackgroundScanSupported()Z
    .registers 2

    .line 565
    iget-object p0, p0, Lcom/android/server/wifi/WifiGlobals;->mWifiResourceCache:Landroid/net/wifi/util/WifiResourceCache;

    const v0, 0x7f02007e

    .line 566
    invoke-virtual {p0, v0}, Landroid/net/wifi/util/WifiResourceCache;->getBoolean(I)Z

    move-result p0

    return p0
.end method

.method public isBluetoothConnected()Z
    .registers 1

    .line 249
    iget-object p0, p0, Lcom/android/server/wifi/WifiGlobals;->mIsBluetoothConnected:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result p0

    return p0
.end method

.method public isConnectedMacRandomizationEnabled()Z
    .registers 2

    .line 259
    iget-object p0, p0, Lcom/android/server/wifi/WifiGlobals;->mWifiResourceCache:Landroid/net/wifi/util/WifiResourceCache;

    const v0, 0x7f02007f

    invoke-virtual {p0, v0}, Landroid/net/wifi/util/WifiResourceCache;->getBoolean(I)Z

    move-result p0

    return p0
.end method

.method public isD2dSupportedWhenInfraStaDisabled()Z
    .registers 3

    .line 627
    iget-object v0, p0, Lcom/android/server/wifi/WifiGlobals;->mWifiResourceCache:Landroid/net/wifi/util/WifiResourceCache;

    const v1, 0x7f02001d

    .line 628
    invoke-virtual {v0, v1}, Landroid/net/wifi/util/WifiResourceCache;->getBoolean(I)Z

    move-result v0

    if-eqz v0, :cond_15

    iget-object p0, p0, Lcom/android/server/wifi/WifiGlobals;->mIsD2dStaConcurrencySupported:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 629
    invoke-virtual {p0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result p0

    if-nez p0, :cond_15

    const/4 p0, 0x1

    return p0

    :cond_15
    const/4 p0, 0x0

    return p0
.end method

.method public isDeprecatedSecurityTypeNetwork(Landroid/net/wifi/WifiConfiguration;)Z
    .registers 5

    const/4 v0, 0x0

    if-nez p1, :cond_4

    return v0

    .line 336
    :cond_4
    invoke-virtual {p0}, Lcom/android/server/wifi/WifiGlobals;->isWepDeprecated()Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_12

    invoke-virtual {p1, v2}, Landroid/net/wifi/WifiConfiguration;->isSecurityType(I)Z

    move-result v1

    if-eqz v1, :cond_12

    return v2

    .line 339
    :cond_12
    invoke-virtual {p0}, Lcom/android/server/wifi/WifiGlobals;->isWpaPersonalDeprecated()Z

    move-result p0

    if-eqz p0, :cond_1f

    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->isWpaPersonalOnlyConfiguration()Z

    move-result p0

    if-eqz p0, :cond_1f

    return v2

    :cond_1f
    return v0
.end method

.method public isDisableFirmwareRoamingInIdleMode()Z
    .registers 2

    .line 299
    iget-object p0, p0, Lcom/android/server/wifi/WifiGlobals;->mWifiResourceCache:Landroid/net/wifi/util/WifiResourceCache;

    const v0, 0x7f020020

    .line 300
    invoke-virtual {p0, v0}, Landroid/net/wifi/util/WifiResourceCache;->getBoolean(I)Z

    move-result p0

    return p0
.end method

.method public isInsecureEnterpriseConfigurationAllowed()Z
    .registers 2

    .line 476
    iget-object p0, p0, Lcom/android/server/wifi/WifiGlobals;->mWifiResourceCache:Landroid/net/wifi/util/WifiResourceCache;

    const v0, 0x7f020010

    invoke-virtual {p0, v0}, Landroid/net/wifi/util/WifiResourceCache;->getBoolean(I)Z

    move-result p0

    return p0
.end method

.method public isMLDApSupported()Z
    .registers 2

    .line 664
    iget-object p0, p0, Lcom/android/server/wifi/WifiGlobals;->mWifiResourceCache:Landroid/net/wifi/util/WifiResourceCache;

    const v0, 0x7f05007e

    .line 665
    invoke-virtual {p0, v0}, Landroid/net/wifi/util/WifiResourceCache;->getInteger(I)I

    move-result p0

    if-eqz p0, :cond_d

    const/4 p0, 0x1

    return p0

    :cond_d
    const/4 p0, 0x0

    return p0
.end method

.method public isNetworkSelectionSetTargetBssid()Z
    .registers 2

    .line 633
    iget-object p0, p0, Lcom/android/server/wifi/WifiGlobals;->mWifiResourceCache:Landroid/net/wifi/util/WifiResourceCache;

    const v0, 0x7f02003f

    invoke-virtual {p0, v0}, Landroid/net/wifi/util/WifiResourceCache;->getBoolean(I)Z

    move-result p0

    return p0
.end method

.method public isOweUpgradeEnabled()Z
    .registers 2

    .line 381
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result v0

    if-eqz v0, :cond_13

    iget-object p0, p0, Lcom/android/server/wifi/WifiGlobals;->mWifiResourceCache:Landroid/net/wifi/util/WifiResourceCache;

    const v0, 0x7f020042

    .line 382
    invoke-virtual {p0, v0}, Landroid/net/wifi/util/WifiResourceCache;->getBoolean(I)Z

    move-result p0

    if-eqz p0, :cond_13

    const/4 p0, 0x1

    return p0

    :cond_13
    const/4 p0, 0x0

    return p0
.end method

.method public isP2pMacRandomizationSupported()Z
    .registers 2

    .line 482
    iget-object p0, p0, Lcom/android/server/wifi/WifiGlobals;->mWifiResourceCache:Landroid/net/wifi/util/WifiResourceCache;

    const v0, 0x7f020089

    invoke-virtual {p0, v0}, Landroid/net/wifi/util/WifiResourceCache;->getBoolean(I)Z

    move-result p0

    return p0
.end method

.method public isPollRssiIntervalOverridden()Z
    .registers 1

    .line 550
    iget-boolean p0, p0, Lcom/android/server/wifi/WifiGlobals;->mIsPollRssiIntervalOverridden:Z

    return p0
.end method

.method public isPreEvaluationEnabled()Z
    .registers 2

    .line 692
    iget-object p0, p0, Lcom/android/server/wifi/WifiGlobals;->mWifiResourceCache:Landroid/net/wifi/util/WifiResourceCache;

    const v0, 0x7f020004

    invoke-virtual {p0, v0}, Landroid/net/wifi/util/WifiResourceCache;->getBoolean(I)Z

    move-result p0

    return p0
.end method

.method public isSaveFactoryMacToConfigStoreEnabled()Z
    .registers 2

    .line 458
    iget-object p0, p0, Lcom/android/server/wifi/WifiGlobals;->mWifiResourceCache:Landroid/net/wifi/util/WifiResourceCache;

    const v0, 0x7f02004d

    .line 459
    invoke-virtual {p0, v0}, Landroid/net/wifi/util/WifiResourceCache;->getBoolean(I)Z

    move-result p0

    return p0
.end method

.method public isSupportMultiInternetDual5G()Z
    .registers 2

    .line 308
    iget-object p0, p0, Lcom/android/server/wifi/WifiGlobals;->mWifiResourceCache:Landroid/net/wifi/util/WifiResourceCache;

    const v0, 0x7f020012

    invoke-virtual {p0, v0}, Landroid/net/wifi/util/WifiResourceCache;->getBoolean(I)Z

    move-result p0

    return p0
.end method

.method public isSwPnoEnabled()Z
    .registers 2

    .line 574
    iget-object p0, p0, Lcom/android/server/wifi/WifiGlobals;->mWifiResourceCache:Landroid/net/wifi/util/WifiResourceCache;

    const v0, 0x7f020070

    .line 575
    invoke-virtual {p0, v0}, Landroid/net/wifi/util/WifiResourceCache;->getBoolean(I)Z

    move-result p0

    return p0
.end method

.method public isUsingExternalScorer()Z
    .registers 1

    .line 436
    iget-boolean p0, p0, Lcom/android/server/wifi/WifiGlobals;->mIsUsingExternalScorer:Z

    return p0
.end method

.method public isWepAllowed()Z
    .registers 1

    .line 613
    iget-object p0, p0, Lcom/android/server/wifi/WifiGlobals;->mIsWepAllowed:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result p0

    return p0
.end method

.method public isWepDeprecated()Z
    .registers 3

    .line 269
    iget-object v0, p0, Lcom/android/server/wifi/WifiGlobals;->mWifiResourceCache:Landroid/net/wifi/util/WifiResourceCache;

    const v1, 0x7f02007b

    invoke-virtual {v0, v1}, Landroid/net/wifi/util/WifiResourceCache;->getBoolean(I)Z

    move-result v0

    if-nez v0, :cond_21

    iget-object v0, p0, Lcom/android/server/wifi/WifiGlobals;->mWifiResourceCache:Landroid/net/wifi/util/WifiResourceCache;

    const v1, 0x7f02007a

    .line 270
    invoke-virtual {v0, v1}, Landroid/net/wifi/util/WifiResourceCache;->getBoolean(I)Z

    move-result v0

    if-eqz v0, :cond_1f

    iget-object p0, p0, Lcom/android/server/wifi/WifiGlobals;->mIsWepAllowed:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 271
    invoke-virtual {p0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result p0

    if-nez p0, :cond_1f

    goto :goto_21

    :cond_1f
    const/4 p0, 0x0

    return p0

    :cond_21
    :goto_21
    const/4 p0, 0x1

    return p0
.end method

.method public isWepSupported()Z
    .registers 2

    .line 280
    iget-object p0, p0, Lcom/android/server/wifi/WifiGlobals;->mWifiResourceCache:Landroid/net/wifi/util/WifiResourceCache;

    const v0, 0x7f02007b

    invoke-virtual {p0, v0}, Landroid/net/wifi/util/WifiResourceCache;->getBoolean(I)Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method public isWifiInterfaceAddedSelfRecoveryEnabled()Z
    .registers 2

    .line 557
    iget-object p0, p0, Lcom/android/server/wifi/WifiGlobals;->mWifiResourceCache:Landroid/net/wifi/util/WifiResourceCache;

    const v0, 0x7f020033

    invoke-virtual {p0, v0}, Landroid/net/wifi/util/WifiResourceCache;->getBoolean(I)Z

    move-result p0

    return p0
.end method

.method public isWpa3SaeH2eSupported()Z
    .registers 1

    .line 401
    iget-boolean p0, p0, Lcom/android/server/wifi/WifiGlobals;->mIsWpa3SaeH2eSupported:Z

    return p0
.end method

.method public isWpa3SaeUpgradeEnabled()Z
    .registers 2

    .line 351
    iget-object p0, p0, Lcom/android/server/wifi/WifiGlobals;->mWifiResourceCache:Landroid/net/wifi/util/WifiResourceCache;

    const v0, 0x7f02004b

    .line 352
    invoke-virtual {p0, v0}, Landroid/net/wifi/util/WifiResourceCache;->getBoolean(I)Z

    move-result p0

    return p0
.end method

.method public isWpa3SaeUpgradeOffloadEnabled()Z
    .registers 1

    .line 361
    iget-boolean p0, p0, Lcom/android/server/wifi/WifiGlobals;->mIsWpa3SaeUpgradeOffloadEnabled:Z

    return p0
.end method

.method public isWpaPersonalDeprecated()Z
    .registers 2

    .line 290
    iget-object p0, p0, Lcom/android/server/wifi/WifiGlobals;->mWifiResourceCache:Landroid/net/wifi/util/WifiResourceCache;

    const v0, 0x7f02007c

    .line 291
    invoke-virtual {p0, v0}, Landroid/net/wifi/util/WifiResourceCache;->getBoolean(I)Z

    move-result p0

    return p0
.end method

.method public setBluetoothConnected(Z)V
    .registers 2

    .line 244
    iget-object p0, p0, Lcom/android/server/wifi/WifiGlobals;->mIsBluetoothConnected:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p0, p1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    return-void
.end method

.method public setBluetoothEnabled(Z)V
    .registers 2

    if-nez p1, :cond_8

    .line 238
    iget-object p0, p0, Lcom/android/server/wifi/WifiGlobals;->mIsBluetoothConnected:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    :cond_8
    return-void
.end method

.method public setD2dStaConcurrencySupported(Z)V
    .registers 2

    .line 620
    iget-object p0, p0, Lcom/android/server/wifi/WifiGlobals;->mIsD2dStaConcurrencySupported:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p0, p1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    return-void
.end method

.method public setIpReachabilityDisconnectEnabled(Z)V
    .registers 2

    .line 229
    iget-object p0, p0, Lcom/android/server/wifi/WifiGlobals;->mIpReachabilityDisconnectEnabled:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p0, p1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    return-void
.end method

.method public setPollRssiIntervalMillis(I)V
    .registers 2

    .line 201
    iget-object p0, p0, Lcom/android/server/wifi/WifiGlobals;->mPollRssiIntervalMillis:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {p0, p1}, Ljava/util/concurrent/atomic/AtomicInteger;->set(I)V

    return-void
.end method

.method public setPollRssiIntervalOverridden(Z)V
    .registers 2

    .line 545
    iput-boolean p1, p0, Lcom/android/server/wifi/WifiGlobals;->mIsPollRssiIntervalOverridden:Z

    return-void
.end method

.method public setPollRssiLongIntervalMillis(I)V
    .registers 2

    .line 511
    iget-object p0, p0, Lcom/android/server/wifi/WifiGlobals;->mPollRssiLongIntervalMillis:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {p0, p1}, Ljava/util/concurrent/atomic/AtomicInteger;->set(I)V

    return-void
.end method

.method public setPollRssiShortIntervalMillis(I)V
    .registers 2

    .line 493
    iget-object p0, p0, Lcom/android/server/wifi/WifiGlobals;->mPollRssiShortIntervalMillis:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {p0, p1}, Ljava/util/concurrent/atomic/AtomicInteger;->set(I)V

    return-void
.end method

.method public setSendDhcpHostnameRestriction(I)V
    .registers 2

    .line 641
    iget-object p0, p0, Lcom/android/server/wifi/WifiGlobals;->mSendDhcpHostnameRestriction:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {p0, p1}, Ljava/util/concurrent/atomic/AtomicInteger;->set(I)V

    return-void
.end method

.method public setUsingExternalScorer(Z)V
    .registers 2

    .line 431
    iput-boolean p1, p0, Lcom/android/server/wifi/WifiGlobals;->mIsUsingExternalScorer:Z

    return-void
.end method

.method public setVerboseLoggingLevel(I)V
    .registers 2

    .line 416
    iput p1, p0, Lcom/android/server/wifi/WifiGlobals;->mVerboseLoggingLevel:I

    return-void
.end method

.method public setWepAllowed(Z)V
    .registers 2

    .line 606
    iget-object p0, p0, Lcom/android/server/wifi/WifiGlobals;->mIsWepAllowed:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p0, p1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    return-void
.end method

.method public setWpa3SaeUpgradeOffloadEnabled()V
    .registers 3

    .line 369
    const-string v0, "WifiGlobals"

    const-string v1, "Device supports CROSS-AKM feature - Enable WPA3 SAE auto-upgrade offload"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x1

    .line 370
    iput-boolean v0, p0, Lcom/android/server/wifi/WifiGlobals;->mIsWpa3SaeUpgradeOffloadEnabled:Z

    return-void
.end method
