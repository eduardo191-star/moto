.class public abstract Lcom/android/server/wifi/scanner/ScanScheduleUtil;
.super Ljava/lang/Object;
.source "ScanScheduleUtil.java"


# direct methods
.method public static bucketEquals(Lcom/android/server/wifi/WifiNative$BucketSettings;Lcom/android/server/wifi/WifiNative$BucketSettings;)Z
    .registers 7

    const/4 v0, 0x0

    if-eqz p0, :cond_45

    if-nez p1, :cond_6

    goto :goto_45

    :cond_6
    const/4 v1, 0x1

    if-ne p0, p1, :cond_a

    return v1

    .line 55
    :cond_a
    iget v2, p0, Lcom/android/server/wifi/WifiNative$BucketSettings;->bucket:I

    iget v3, p1, Lcom/android/server/wifi/WifiNative$BucketSettings;->bucket:I

    if-eq v2, v3, :cond_11

    return v0

    .line 56
    :cond_11
    iget v2, p0, Lcom/android/server/wifi/WifiNative$BucketSettings;->band:I

    iget v3, p1, Lcom/android/server/wifi/WifiNative$BucketSettings;->band:I

    if-eq v2, v3, :cond_18

    return v0

    .line 57
    :cond_18
    iget v2, p0, Lcom/android/server/wifi/WifiNative$BucketSettings;->period_ms:I

    iget v3, p1, Lcom/android/server/wifi/WifiNative$BucketSettings;->period_ms:I

    if-eq v2, v3, :cond_1f

    return v0

    .line 58
    :cond_1f
    iget v2, p0, Lcom/android/server/wifi/WifiNative$BucketSettings;->report_events:I

    iget v3, p1, Lcom/android/server/wifi/WifiNative$BucketSettings;->report_events:I

    if-eq v2, v3, :cond_26

    return v0

    .line 59
    :cond_26
    iget v2, p0, Lcom/android/server/wifi/WifiNative$BucketSettings;->num_channels:I

    iget v3, p1, Lcom/android/server/wifi/WifiNative$BucketSettings;->num_channels:I

    if-eq v2, v3, :cond_2d

    return v0

    :cond_2d
    move v2, v0

    .line 60
    :goto_2e
    iget v3, p0, Lcom/android/server/wifi/WifiNative$BucketSettings;->num_channels:I

    if-ge v2, v3, :cond_44

    .line 61
    iget-object v3, p0, Lcom/android/server/wifi/WifiNative$BucketSettings;->channels:[Lcom/android/server/wifi/WifiNative$ChannelSettings;

    aget-object v3, v3, v2

    iget-object v4, p1, Lcom/android/server/wifi/WifiNative$BucketSettings;->channels:[Lcom/android/server/wifi/WifiNative$ChannelSettings;

    aget-object v4, v4, v2

    invoke-static {v3, v4}, Lcom/android/server/wifi/scanner/ScanScheduleUtil;->channelEquals(Lcom/android/server/wifi/WifiNative$ChannelSettings;Lcom/android/server/wifi/WifiNative$ChannelSettings;)Z

    move-result v3

    if-nez v3, :cond_41

    return v0

    :cond_41
    add-int/lit8 v2, v2, 0x1

    goto :goto_2e

    :cond_44
    return v1

    :cond_45
    :goto_45
    return v0
.end method

.method public static channelEquals(Lcom/android/server/wifi/WifiNative$ChannelSettings;Lcom/android/server/wifi/WifiNative$ChannelSettings;)Z
    .registers 6

    const/4 v0, 0x0

    if-eqz p0, :cond_1f

    if-nez p1, :cond_6

    goto :goto_1f

    :cond_6
    const/4 v1, 0x1

    if-ne p0, p1, :cond_a

    return v1

    .line 42
    :cond_a
    iget v2, p0, Lcom/android/server/wifi/WifiNative$ChannelSettings;->frequency:I

    iget v3, p1, Lcom/android/server/wifi/WifiNative$ChannelSettings;->frequency:I

    if-eq v2, v3, :cond_11

    return v0

    .line 43
    :cond_11
    iget v2, p0, Lcom/android/server/wifi/WifiNative$ChannelSettings;->dwell_time_ms:I

    iget v3, p1, Lcom/android/server/wifi/WifiNative$ChannelSettings;->dwell_time_ms:I

    if-eq v2, v3, :cond_18

    return v0

    .line 44
    :cond_18
    iget-boolean p0, p0, Lcom/android/server/wifi/WifiNative$ChannelSettings;->passive:Z

    iget-boolean p1, p1, Lcom/android/server/wifi/WifiNative$ChannelSettings;->passive:Z

    if-ne p0, p1, :cond_1f

    return v1

    :cond_1f
    :goto_1f
    return v0
.end method

.method public static filterResultsForSettings(Lcom/android/server/wifi/scanner/ChannelHelper;[Landroid/net/wifi/WifiScanner$ScanData;Landroid/net/wifi/WifiScanner$ScanSettings;I)[Landroid/net/wifi/WifiScanner$ScanData;
    .registers 25

    move-object/from16 v0, p1

    move-object/from16 v1, p2

    move/from16 v2, p3

    .line 154
    new-instance v3, Ljava/util/ArrayList;

    array-length v4, v0

    invoke-direct {v3, v4}, Ljava/util/ArrayList;-><init>(I)V

    .line 155
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 156
    array-length v5, v0

    const/4 v6, 0x0

    move v7, v6

    :goto_14
    if-ge v7, v5, :cond_98

    aget-object v8, v0, v7

    .line 158
    invoke-virtual {v8}, Landroid/net/wifi/WifiScanner$ScanData;->getBucketsScanned()I

    move-result v9

    invoke-static {v2, v9}, Lcom/android/server/wifi/scanner/ScanScheduleUtil;->isBucketMaybeScanned(II)Z

    move-result v9

    if-eqz v9, :cond_92

    .line 159
    invoke-interface {v4}, Ljava/util/List;->clear()V

    .line 160
    invoke-virtual {v8}, Landroid/net/wifi/WifiScanner$ScanData;->getResults()[Landroid/net/wifi/ScanResult;

    move-result-object v9

    array-length v10, v9

    move v11, v6

    :goto_2b
    if-ge v11, v10, :cond_4c

    aget-object v12, v9, v11

    .line 161
    iget v13, v12, Landroid/net/wifi/ScanResult;->frequency:I

    move-object/from16 v14, p0

    invoke-virtual {v14, v1, v13}, Lcom/android/server/wifi/scanner/ChannelHelper;->settingsContainChannel(Landroid/net/wifi/WifiScanner$ScanSettings;I)Z

    move-result v13

    if-eqz v13, :cond_3c

    .line 162
    invoke-interface {v4, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 164
    :cond_3c
    iget v12, v1, Landroid/net/wifi/WifiScanner$ScanSettings;->numBssidsPerScan:I

    if-lez v12, :cond_49

    .line 165
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v12

    iget v13, v1, Landroid/net/wifi/WifiScanner$ScanSettings;->numBssidsPerScan:I

    if-lt v12, v13, :cond_49

    goto :goto_4e

    :cond_49
    add-int/lit8 v11, v11, 0x1

    goto :goto_2b

    :cond_4c
    move-object/from16 v14, p0

    .line 172
    :goto_4e
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v9

    invoke-virtual {v8}, Landroid/net/wifi/WifiScanner$ScanData;->getResults()[Landroid/net/wifi/ScanResult;

    move-result-object v10

    array-length v10, v10

    if-ne v9, v10, :cond_5d

    .line 173
    invoke-interface {v3, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_94

    .line 174
    :cond_5d
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v9

    if-gtz v9, :cond_6d

    .line 175
    invoke-virtual {v8}, Landroid/net/wifi/WifiScanner$ScanData;->getBucketsScanned()I

    move-result v9

    .line 174
    invoke-static {v2, v9}, Lcom/android/server/wifi/scanner/ScanScheduleUtil;->isBucketDefinitlyScanned(II)Z

    move-result v9

    if-eqz v9, :cond_94

    .line 176
    :cond_6d
    new-instance v15, Landroid/net/wifi/WifiScanner$ScanData;

    invoke-virtual {v8}, Landroid/net/wifi/WifiScanner$ScanData;->getId()I

    move-result v16

    .line 177
    invoke-virtual {v8}, Landroid/net/wifi/WifiScanner$ScanData;->getFlags()I

    move-result v17

    .line 179
    invoke-virtual {v8}, Landroid/net/wifi/WifiScanner$ScanData;->getScannedBandsInternal()I

    move-result v19

    .line 181
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v8

    new-array v8, v8, [Landroid/net/wifi/ScanResult;

    .line 180
    invoke-interface {v4, v8}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v8

    move-object/from16 v20, v8

    check-cast v20, [Landroid/net/wifi/ScanResult;

    const/16 v18, 0x0

    invoke-direct/range {v15 .. v20}, Landroid/net/wifi/WifiScanner$ScanData;-><init>(IIII[Landroid/net/wifi/ScanResult;)V

    .line 176
    invoke-interface {v3, v15}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_94

    :cond_92
    move-object/from16 v14, p0

    :cond_94
    :goto_94
    add-int/lit8 v7, v7, 0x1

    goto/16 :goto_14

    .line 185
    :cond_98
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v0

    if-nez v0, :cond_a0

    const/4 v0, 0x0

    return-object v0

    .line 188
    :cond_a0
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v0

    new-array v0, v0, [Landroid/net/wifi/WifiScanner$ScanData;

    invoke-interface {v3, v0}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Landroid/net/wifi/WifiScanner$ScanData;

    return-object v0
.end method

.method private static isBucketDefinitlyScanned(II)Z
    .registers 4

    .line 0
    const/4 v0, 0x1

    if-gez p0, :cond_4

    return v0

    :cond_4
    const/4 v1, 0x0

    if-nez p1, :cond_8

    return v1

    :cond_8
    shl-int p0, v0, p0

    and-int/2addr p0, p1

    if-eqz p0, :cond_e

    return v0

    :cond_e
    return v1
.end method

.method private static isBucketMaybeScanned(II)Z
    .registers 3

    .line 0
    const/4 v0, 0x1

    if-eqz p1, :cond_e

    if-gez p0, :cond_6

    goto :goto_e

    :cond_6
    shl-int p0, v0, p0

    and-int/2addr p0, p1

    if-eqz p0, :cond_c

    return v0

    :cond_c
    const/4 p0, 0x0

    return p0

    :cond_e
    :goto_e
    return v0
.end method

.method public static scheduleEquals(Lcom/android/server/wifi/WifiNative$ScanSettings;Lcom/android/server/wifi/WifiNative$ScanSettings;)Z
    .registers 7

    const/4 v0, 0x0

    if-eqz p0, :cond_45

    if-nez p1, :cond_6

    goto :goto_45

    :cond_6
    const/4 v1, 0x1

    if-ne p0, p1, :cond_a

    return v1

    .line 77
    :cond_a
    iget v2, p0, Lcom/android/server/wifi/WifiNative$ScanSettings;->base_period_ms:I

    iget v3, p1, Lcom/android/server/wifi/WifiNative$ScanSettings;->base_period_ms:I

    if-eq v2, v3, :cond_11

    return v0

    .line 78
    :cond_11
    iget v2, p0, Lcom/android/server/wifi/WifiNative$ScanSettings;->max_ap_per_scan:I

    iget v3, p1, Lcom/android/server/wifi/WifiNative$ScanSettings;->max_ap_per_scan:I

    if-eq v2, v3, :cond_18

    return v0

    .line 79
    :cond_18
    iget v2, p0, Lcom/android/server/wifi/WifiNative$ScanSettings;->report_threshold_percent:I

    iget v3, p1, Lcom/android/server/wifi/WifiNative$ScanSettings;->report_threshold_percent:I

    if-eq v2, v3, :cond_1f

    return v0

    .line 80
    :cond_1f
    iget v2, p0, Lcom/android/server/wifi/WifiNative$ScanSettings;->report_threshold_num_scans:I

    iget v3, p1, Lcom/android/server/wifi/WifiNative$ScanSettings;->report_threshold_num_scans:I

    if-eq v2, v3, :cond_26

    return v0

    .line 83
    :cond_26
    iget v2, p0, Lcom/android/server/wifi/WifiNative$ScanSettings;->num_buckets:I

    iget v3, p1, Lcom/android/server/wifi/WifiNative$ScanSettings;->num_buckets:I

    if-eq v2, v3, :cond_2d

    return v0

    :cond_2d
    move v2, v0

    .line 84
    :goto_2e
    iget v3, p0, Lcom/android/server/wifi/WifiNative$ScanSettings;->num_buckets:I

    if-ge v2, v3, :cond_44

    .line 85
    iget-object v3, p0, Lcom/android/server/wifi/WifiNative$ScanSettings;->buckets:[Lcom/android/server/wifi/WifiNative$BucketSettings;

    aget-object v3, v3, v2

    iget-object v4, p1, Lcom/android/server/wifi/WifiNative$ScanSettings;->buckets:[Lcom/android/server/wifi/WifiNative$BucketSettings;

    aget-object v4, v4, v2

    invoke-static {v3, v4}, Lcom/android/server/wifi/scanner/ScanScheduleUtil;->bucketEquals(Lcom/android/server/wifi/WifiNative$BucketSettings;Lcom/android/server/wifi/WifiNative$BucketSettings;)Z

    move-result v3

    if-nez v3, :cond_41

    return v0

    :cond_41
    add-int/lit8 v2, v2, 0x1

    goto :goto_2e

    :cond_44
    return v1

    :cond_45
    :goto_45
    return v0
.end method

.method public static shouldReportFullScanResultForSettings(Lcom/android/server/wifi/scanner/ChannelHelper;Landroid/net/wifi/ScanResult;ILandroid/net/wifi/WifiScanner$ScanSettings;I)Z
    .registers 5

    .line 133
    invoke-static {p4, p2}, Lcom/android/server/wifi/scanner/ScanScheduleUtil;->isBucketMaybeScanned(II)Z

    move-result p2

    if-eqz p2, :cond_d

    .line 134
    iget p1, p1, Landroid/net/wifi/ScanResult;->frequency:I

    invoke-virtual {p0, p3, p1}, Lcom/android/server/wifi/scanner/ChannelHelper;->settingsContainChannel(Landroid/net/wifi/WifiScanner$ScanSettings;I)Z

    move-result p0

    return p0

    :cond_d
    const/4 p0, 0x0

    return p0
.end method
