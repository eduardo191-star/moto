.class public Lcom/android/server/wifi/aware/WifiAwareNativeCallback;
.super Ljava/lang/Object;
.source "WifiAwareNativeCallback.java"

# interfaces
.implements Lcom/android/server/wifi/hal/WifiNanIface$Callback;
.implements Lcom/android/server/wifi/aware/WifiAwareShellCommand$DelegatedShellCommand;


# instance fields
.field private final mCallbackCounter:Landroid/util/SparseIntArray;

.field private final mChannelInfoPerNdp:Landroid/util/SparseArray;

.field private mVerboseLoggingEnabled:Z

.field private final mWifiAwareStateManager:Lcom/android/server/wifi/aware/WifiAwareStateManager;


# direct methods
.method public constructor <init>(Lcom/android/server/wifi/aware/WifiAwareStateManager;)V
    .registers 3

    .line 53
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 49
    iput-boolean v0, p0, Lcom/android/server/wifi/aware/WifiAwareNativeCallback;->mVerboseLoggingEnabled:Z

    .line 81
    new-instance v0, Landroid/util/SparseIntArray;

    invoke-direct {v0}, Landroid/util/SparseIntArray;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareNativeCallback;->mCallbackCounter:Landroid/util/SparseIntArray;

    .line 82
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareNativeCallback;->mChannelInfoPerNdp:Landroid/util/SparseArray;

    .line 54
    iput-object p1, p0, Lcom/android/server/wifi/aware/WifiAwareNativeCallback;->mWifiAwareStateManager:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    return-void
.end method

.method private convertChannelInfoToJsonString()Ljava/lang/String;
    .registers 9

    .line 479
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const/4 v1, 0x0

    .line 481
    :goto_6
    :try_start_6
    iget-object v2, p0, Lcom/android/server/wifi/aware/WifiAwareNativeCallback;->mChannelInfoPerNdp:Landroid/util/SparseArray;

    invoke-virtual {v2}, Landroid/util/SparseArray;->size()I

    move-result v2

    if-ge v1, v2, :cond_74

    .line 482
    new-instance v2, Lorg/json/JSONArray;

    invoke-direct {v2}, Lorg/json/JSONArray;-><init>()V

    .line 483
    iget-object v3, p0, Lcom/android/server/wifi/aware/WifiAwareNativeCallback;->mChannelInfoPerNdp:Landroid/util/SparseArray;

    invoke-virtual {v3, v1}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_1f
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_51

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/net/wifi/aware/WifiAwareChannelInfo;

    .line 484
    new-instance v5, Lorg/json/JSONObject;

    invoke-direct {v5}, Lorg/json/JSONObject;-><init>()V

    .line 485
    const-string v6, "channelFreq"

    invoke-virtual {v4}, Landroid/net/wifi/aware/WifiAwareChannelInfo;->getChannelFrequencyMhz()I

    move-result v7

    invoke-virtual {v5, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 486
    const-string v6, "channelBandwidth"

    invoke-virtual {v4}, Landroid/net/wifi/aware/WifiAwareChannelInfo;->getChannelBandwidth()I

    move-result v7

    invoke-virtual {v5, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 487
    const-string v6, "numSpatialStreams"

    invoke-virtual {v4}, Landroid/net/wifi/aware/WifiAwareChannelInfo;->getSpatialStreamCount()I

    move-result v4

    invoke-virtual {v5, v6, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 488
    invoke-virtual {v2, v5}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_1f

    :catch_4f
    move-exception p0

    goto :goto_61

    .line 490
    :cond_51
    iget-object v3, p0, Lcom/android/server/wifi/aware/WifiAwareNativeCallback;->mChannelInfoPerNdp:Landroid/util/SparseArray;

    invoke-virtual {v3, v1}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_5e
    .catch Lorg/json/JSONException; {:try_start_6 .. :try_end_5e} :catch_4f

    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    .line 493
    :goto_61
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onCommand: get_channel_info e="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v1, "WifiAwareNativeCallback"

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 495
    :cond_74
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private incrementCbCount(I)V
    .registers 3

    .line 85
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareNativeCallback;->mCallbackCounter:Landroid/util/SparseIntArray;

    invoke-virtual {p0, p1}, Landroid/util/SparseIntArray;->get(I)I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {p0, p1, v0}, Landroid/util/SparseIntArray;->put(II)V

    return-void
.end method


# virtual methods
.method public dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .registers 4

    .line 464
    const-string p1, "WifiAwareNativeCallback:"

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 465
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "  mCallbackCounter: "

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p3, p0, Lcom/android/server/wifi/aware/WifiAwareNativeCallback;->mCallbackCounter:Landroid/util/SparseIntArray;

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 466
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "  mChannelInfoPerNdp: "

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareNativeCallback;->mChannelInfoPerNdp:Landroid/util/SparseArray;

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return-void
.end method

.method public enableVerboseLogging(Z)V
    .registers 2

    .line 62
    iput-boolean p1, p0, Lcom/android/server/wifi/aware/WifiAwareNativeCallback;->mVerboseLoggingEnabled:Z

    return-void
.end method

.method public eventBootstrappingConfirm(IIII[B)V
    .registers 6

    .line 444
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareNativeCallback;->mWifiAwareStateManager:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-virtual/range {p0 .. p5}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->onBootstrappingConfirmNotification(IIII[B)V

    return-void
.end method

.method public eventBootstrappingRequest(II[BII[B)V
    .registers 7

    .line 437
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareNativeCallback;->mWifiAwareStateManager:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-virtual/range {p0 .. p6}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->onBootstrappingRequestNotification(II[BII[B)V

    return-void
.end method

.method public eventClusterEvent(I[B)V
    .registers 5

    const/4 v0, 0x0

    .line 312
    invoke-direct {p0, v0}, Lcom/android/server/wifi/aware/WifiAwareNativeCallback;->incrementCbCount(I)V

    if-nez p1, :cond_c

    .line 314
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareNativeCallback;->mWifiAwareStateManager:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-virtual {p0, p2}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->onInterfaceAddressChangeNotification([B)V

    return-void

    :cond_c
    const/4 v1, 0x1

    if-ne p1, v1, :cond_15

    .line 316
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareNativeCallback;->mWifiAwareStateManager:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-virtual {p0, v0, p2}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->onClusterChangeNotification(I[B)V

    return-void

    :cond_15
    const/4 v0, 0x2

    if-ne p1, v0, :cond_1e

    .line 319
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareNativeCallback;->mWifiAwareStateManager:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-virtual {p0, v1, p2}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->onClusterChangeNotification(I[B)V

    return-void

    .line 322
    :cond_1e
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p2, "eventClusterEvent: invalid eventType="

    invoke-direct {p0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "WifiAwareNativeCallback"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public eventDataPathConfirm(IIZ[B[BLjava/util/List;)V
    .registers 9

    const/16 v0, 0x9

    .line 392
    invoke-direct {p0, v0}, Lcom/android/server/wifi/aware/WifiAwareNativeCallback;->incrementCbCount(I)V

    if-eqz p6, :cond_c

    .line 394
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareNativeCallback;->mChannelInfoPerNdp:Landroid/util/SparseArray;

    invoke-virtual {v0, p2, p6}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 396
    :cond_c
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareNativeCallback;->mWifiAwareStateManager:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    move-object v1, p4

    move p4, p1

    move p1, p2

    move-object p2, v1

    invoke-virtual/range {p0 .. p6}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->onDataPathConfirmNotification(I[BZI[BLjava/util/List;)V

    return-void
.end method

.method public eventDataPathRequest(B[BI[B)V
    .registers 6

    const/16 v0, 0x8

    .line 383
    invoke-direct {p0, v0}, Lcom/android/server/wifi/aware/WifiAwareNativeCallback;->incrementCbCount(I)V

    .line 384
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareNativeCallback;->mWifiAwareStateManager:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->onDataPathRequestNotification(I[BI[B)V

    return-void
.end method

.method public eventDataPathScheduleUpdate([BLjava/util/ArrayList;Ljava/util/List;)V
    .registers 8

    const/16 v0, 0xb

    .line 403
    invoke-direct {p0, v0}, Lcom/android/server/wifi/aware/WifiAwareNativeCallback;->incrementCbCount(I)V

    .line 404
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_a
    if-ge v1, v0, :cond_1e

    invoke-virtual {p2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    add-int/lit8 v1, v1, 0x1

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    .line 405
    iget-object v3, p0, Lcom/android/server/wifi/aware/WifiAwareNativeCallback;->mChannelInfoPerNdp:Landroid/util/SparseArray;

    invoke-virtual {v3, v2, p3}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    goto :goto_a

    .line 407
    :cond_1e
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareNativeCallback;->mWifiAwareStateManager:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-virtual {p0, p1, p2, p3}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->onDataPathScheduleUpdateNotification([BLjava/util/ArrayList;Ljava/util/List;)V

    return-void
.end method

.method public eventDataPathTerminated(I)V
    .registers 3

    const/16 v0, 0xa

    .line 413
    invoke-direct {p0, v0}, Lcom/android/server/wifi/aware/WifiAwareNativeCallback;->incrementCbCount(I)V

    .line 414
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareNativeCallback;->mChannelInfoPerNdp:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->remove(I)V

    .line 415
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareNativeCallback;->mWifiAwareStateManager:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->onDataPathEndNotification(I)V

    return-void
.end method

.method public eventDisabled(I)V
    .registers 3

    const/4 v0, 0x1

    .line 328
    invoke-direct {p0, v0}, Lcom/android/server/wifi/aware/WifiAwareNativeCallback;->incrementCbCount(I)V

    .line 329
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareNativeCallback;->mWifiAwareStateManager:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->onAwareDownNotification(I)V

    return-void
.end method

.method public eventFollowupReceived(BI[B[B)V
    .registers 6

    const/4 v0, 0x6

    .line 365
    invoke-direct {p0, v0}, Lcom/android/server/wifi/aware/WifiAwareNativeCallback;->incrementCbCount(I)V

    .line 366
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareNativeCallback;->mWifiAwareStateManager:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->onMessageReceivedNotification(II[B[B)V

    return-void
.end method

.method public eventMatch(BI[B[B[BII[BI[B[BLandroid/net/wifi/aware/AwarePairingConfig;Ljava/util/List;)V
    .registers 15

    const/4 v0, 0x4

    .line 349
    invoke-direct {p0, v0}, Lcom/android/server/wifi/aware/WifiAwareNativeCallback;->incrementCbCount(I)V

    .line 350
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareNativeCallback;->mWifiAwareStateManager:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-virtual/range {p0 .. p13}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->onMatchNotification(II[B[B[BII[BI[B[BLandroid/net/wifi/aware/AwarePairingConfig;Ljava/util/List;)V

    return-void
.end method

.method public eventMatchExpired(BI)V
    .registers 4

    const/4 v0, 0x5

    .line 358
    invoke-direct {p0, v0}, Lcom/android/server/wifi/aware/WifiAwareNativeCallback;->incrementCbCount(I)V

    .line 359
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareNativeCallback;->mWifiAwareStateManager:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->onMatchExpiredNotification(II)V

    return-void
.end method

.method public eventPairingConfirm(IZIIZLcom/android/server/wifi/aware/PairingConfigManager$PairingSecurityAssociationInfo;)V
    .registers 7

    .line 429
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareNativeCallback;->mWifiAwareStateManager:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-virtual/range {p0 .. p6}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->onPairingConfirmNotification(IZIIZLcom/android/server/wifi/aware/PairingConfigManager$PairingSecurityAssociationInfo;)V

    return-void
.end method

.method public eventPairingRequest(II[BIIZ[B[B)V
    .registers 9

    .line 421
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareNativeCallback;->mWifiAwareStateManager:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-virtual/range {p0 .. p8}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->onPairingRequestNotification(II[BIIZ[B[B)V

    return-void
.end method

.method public eventPublishTerminated(BI)V
    .registers 4

    const/4 v0, 0x2

    .line 334
    invoke-direct {p0, v0}, Lcom/android/server/wifi/aware/WifiAwareNativeCallback;->incrementCbCount(I)V

    .line 335
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareNativeCallback;->mWifiAwareStateManager:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    const/4 v0, 0x1

    invoke-virtual {p0, p1, p2, v0}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->onSessionTerminatedNotification(IIZ)V

    return-void
.end method

.method public eventSubscribeTerminated(BI)V
    .registers 4

    const/4 v0, 0x3

    .line 340
    invoke-direct {p0, v0}, Lcom/android/server/wifi/aware/WifiAwareNativeCallback;->incrementCbCount(I)V

    .line 341
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareNativeCallback;->mWifiAwareStateManager:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    const/4 v0, 0x0

    invoke-virtual {p0, p1, p2, v0}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->onSessionTerminatedNotification(IIZ)V

    return-void
.end method

.method public eventSuspensionModeChanged(Z)V
    .registers 2

    .line 450
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareNativeCallback;->mWifiAwareStateManager:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->onSuspensionModeChangedNotification(Z)V

    return-void
.end method

.method public eventTransmitFollowup(SI)V
    .registers 4

    const/4 v0, 0x7

    .line 372
    invoke-direct {p0, v0}, Lcom/android/server/wifi/aware/WifiAwareNativeCallback;->incrementCbCount(I)V

    .line 376
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareNativeCallback;->mWifiAwareStateManager:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    if-nez p2, :cond_c

    .line 374
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->onMessageSendSuccessNotification(S)V

    return-void

    .line 376
    :cond_c
    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->onMessageSendFailNotification(SI)V

    return-void
.end method

.method public notifyCapabilitiesResponse(SLcom/android/server/wifi/aware/Capabilities;)V
    .registers 3

    .line 161
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareNativeCallback;->mWifiAwareStateManager:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->onCapabilitiesUpdateResponse(SLcom/android/server/wifi/aware/Capabilities;)V

    return-void
.end method

.method public notifyConfigResponse(SI)V
    .registers 3

    .line 184
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareNativeCallback;->mWifiAwareStateManager:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    if-nez p2, :cond_8

    .line 182
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->onConfigSuccessResponse(S)V

    return-void

    .line 184
    :cond_8
    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->onConfigFailedResponse(SI)V

    return-void
.end method

.method public notifyCreateDataInterfaceResponse(SI)V
    .registers 4

    .line 222
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareNativeCallback;->mWifiAwareStateManager:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    if-nez p2, :cond_6

    const/4 v0, 0x1

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    :goto_7
    invoke-virtual {p0, p1, v0, p2}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->onCreateDataPathInterfaceResponse(SZI)V

    return-void
.end method

.method public notifyDeleteDataInterfaceResponse(SI)V
    .registers 4

    .line 228
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareNativeCallback;->mWifiAwareStateManager:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    if-nez p2, :cond_6

    const/4 v0, 0x1

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    :goto_7
    invoke-virtual {p0, p1, v0, p2}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->onDeleteDataPathInterfaceResponse(SZI)V

    return-void
.end method

.method public notifyDisableResponse(SI)V
    .registers 3

    .line 190
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareNativeCallback;->mWifiAwareStateManager:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->onDisableResponse(SI)V

    return-void
.end method

.method public notifyEnableResponse(SI)V
    .registers 4

    if-eqz p2, :cond_d

    const/16 v0, 0xa

    if-ne p2, v0, :cond_7

    goto :goto_d

    .line 175
    :cond_7
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareNativeCallback;->mWifiAwareStateManager:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->onConfigFailedResponse(SI)V

    return-void

    .line 173
    :cond_d
    :goto_d
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareNativeCallback;->mWifiAwareStateManager:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->onConfigSuccessResponse(S)V

    return-void
.end method

.method public notifyInitiateBootstrappingResponse(SII)V
    .registers 4

    .line 281
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareNativeCallback;->mWifiAwareStateManager:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    if-nez p2, :cond_8

    .line 278
    invoke-virtual {p0, p1, p3}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->onInitiateBootStrappingResponseSuccess(SI)V

    return-void

    .line 281
    :cond_8
    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->onInitiateBootStrappingResponseFail(SI)V

    return-void
.end method

.method public notifyInitiateDataPathResponse(SII)V
    .registers 4

    .line 238
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareNativeCallback;->mWifiAwareStateManager:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    if-nez p2, :cond_8

    .line 236
    invoke-virtual {p0, p1, p3}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->onInitiateDataPathResponseSuccess(SI)V

    return-void

    .line 238
    :cond_8
    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->onInitiateDataPathResponseFail(SI)V

    return-void
.end method

.method public notifyInitiatePairingResponse(SII)V
    .registers 4

    .line 260
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareNativeCallback;->mWifiAwareStateManager:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    if-nez p2, :cond_8

    .line 258
    invoke-virtual {p0, p1, p3}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->onInitiatePairingResponseSuccess(SI)V

    return-void

    .line 260
    :cond_8
    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->onInitiatePairingResponseFail(SI)V

    return-void
.end method

.method public notifyRangingResults(Ljava/util/ArrayList;B)V
    .registers 3

    .line 166
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareNativeCallback;->mWifiAwareStateManager:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->onRangingResults(Ljava/util/List;I)V

    return-void
.end method

.method public notifyRespondToBootstrappingIndicationResponse(SI)V
    .registers 3

    .line 290
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareNativeCallback;->mWifiAwareStateManager:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    if-nez p2, :cond_8

    .line 288
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->onRespondToBootstrappingIndicationResponseSuccess(S)V

    return-void

    .line 290
    :cond_8
    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->onRespondToBootstrappingIndicationResponseFail(SI)V

    return-void
.end method

.method public notifyRespondToDataPathIndicationResponse(SI)V
    .registers 4

    .line 244
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareNativeCallback;->mWifiAwareStateManager:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    if-nez p2, :cond_6

    const/4 v0, 0x1

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    :goto_7
    invoke-virtual {p0, p1, v0, p2}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->onRespondToDataPathSetupRequestResponse(SZI)V

    return-void
.end method

.method public notifyRespondToPairingIndicationResponse(SI)V
    .registers 3

    .line 270
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareNativeCallback;->mWifiAwareStateManager:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    if-nez p2, :cond_8

    .line 268
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->onRespondToPairingIndicationResponseSuccess(S)V

    return-void

    .line 270
    :cond_8
    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->onRespondToPairingIndicationResponseFail(SI)V

    return-void
.end method

.method public notifyResumeResponse(SI)V
    .registers 3

    .line 301
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareNativeCallback;->mWifiAwareStateManager:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->onResumeResponse(SI)V

    return-void
.end method

.method public notifyStartPublishResponse(SIB)V
    .registers 5

    .line 198
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareNativeCallback;->mWifiAwareStateManager:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    const/4 v0, 0x1

    if-nez p2, :cond_9

    .line 196
    invoke-virtual {p0, p1, v0, p3}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->onSessionConfigSuccessResponse(SZB)V

    return-void

    .line 198
    :cond_9
    invoke-virtual {p0, p1, v0, p2}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->onSessionConfigFailResponse(SZI)V

    return-void
.end method

.method public notifyStartSubscribeResponse(SIB)V
    .registers 5

    .line 207
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareNativeCallback;->mWifiAwareStateManager:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    const/4 v0, 0x0

    if-nez p2, :cond_9

    .line 205
    invoke-virtual {p0, p1, v0, p3}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->onSessionConfigSuccessResponse(SZB)V

    return-void

    .line 207
    :cond_9
    invoke-virtual {p0, p1, v0, p2}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->onSessionConfigFailResponse(SZI)V

    return-void
.end method

.method public notifySuspendResponse(SI)V
    .registers 3

    .line 296
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareNativeCallback;->mWifiAwareStateManager:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->onSuspendResponse(SI)V

    return-void
.end method

.method public notifyTerminateDataPathResponse(SI)V
    .registers 4

    .line 250
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareNativeCallback;->mWifiAwareStateManager:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    if-nez p2, :cond_6

    const/4 v0, 0x1

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    :goto_7
    invoke-virtual {p0, p1, v0, p2}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->onEndDataPathResponse(SZI)V

    return-void
.end method

.method public notifyTerminatePairingResponse(SI)V
    .registers 4

    .line 306
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareNativeCallback;->mWifiAwareStateManager:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    if-nez p2, :cond_6

    const/4 v0, 0x1

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    :goto_7
    invoke-virtual {p0, p1, v0, p2}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->onEndPairingResponse(SZI)V

    return-void
.end method

.method public notifyTransmitFollowupResponse(SI)V
    .registers 3

    .line 216
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareNativeCallback;->mWifiAwareStateManager:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    if-nez p2, :cond_8

    .line 214
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->onMessageSendQueuedSuccessResponse(S)V

    return-void

    .line 216
    :cond_8
    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->onMessageSendQueuedFailResponse(SI)V

    return-void
.end method

.method public onCommand(Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;)I
    .registers 8

    .line 95
    invoke-virtual {p1}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getErrPrintWriter()Ljava/io/PrintWriter;

    move-result-object v0

    .line 96
    invoke-virtual {p1}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getOutPrintWriter()Ljava/io/PrintWriter;

    move-result-object v1

    .line 98
    invoke-virtual {p1}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v2

    .line 99
    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    const-string v3, "get_cb_count"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    const/4 v4, -0x1

    const/4 v5, 0x0

    if-nez v3, :cond_3b

    const-string v3, "get_channel_info"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_27

    .line 138
    const-string p0, "Unknown \'wifiaware native_cb <cmd>\'"

    invoke-virtual {v0, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return v4

    .line 128
    :cond_27
    invoke-virtual {p1}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextOption()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_33

    .line 130
    const-string p0, "Unknown option to \'get_channel_info\'"

    invoke-virtual {v0, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return v4

    .line 133
    :cond_33
    invoke-direct {p0}, Lcom/android/server/wifi/aware/WifiAwareNativeCallback;->convertChannelInfoToJsonString()Ljava/lang/String;

    move-result-object p0

    .line 134
    invoke-virtual {v1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return v5

    .line 101
    :cond_3b
    invoke-virtual {p1}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextOption()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_51

    .line 104
    const-string v2, "--reset"

    invoke-virtual {v2, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_4b

    const/4 p1, 0x1

    goto :goto_52

    .line 107
    :cond_4b
    const-string p0, "Unknown option to \'get_cb_count\'"

    invoke-virtual {v0, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return v4

    :cond_51
    move p1, v5

    .line 112
    :goto_52
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    move v2, v5

    .line 114
    :goto_58
    :try_start_58
    iget-object v3, p0, Lcom/android/server/wifi/aware/WifiAwareNativeCallback;->mCallbackCounter:Landroid/util/SparseIntArray;

    invoke-virtual {v3}, Landroid/util/SparseIntArray;->size()I

    move-result v3

    if-ge v2, v3, :cond_8a

    .line 115
    iget-object v3, p0, Lcom/android/server/wifi/aware/WifiAwareNativeCallback;->mCallbackCounter:Landroid/util/SparseIntArray;

    invoke-virtual {v3, v2}, Landroid/util/SparseIntArray;->keyAt(I)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lcom/android/server/wifi/aware/WifiAwareNativeCallback;->mCallbackCounter:Landroid/util/SparseIntArray;

    .line 116
    invoke-virtual {v4, v2}, Landroid/util/SparseIntArray;->valueAt(I)I

    move-result v4

    .line 115
    invoke-virtual {v0, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    :try_end_73
    .catch Lorg/json/JSONException; {:try_start_58 .. :try_end_73} :catch_76

    add-int/lit8 v2, v2, 0x1

    goto :goto_58

    :catch_76
    move-exception v2

    .line 119
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "onCommand: get_cb_count e="

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "WifiAwareNativeCallback"

    invoke-static {v3, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 121
    :cond_8a
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    if-eqz p1, :cond_98

    .line 123
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareNativeCallback;->mCallbackCounter:Landroid/util/SparseIntArray;

    invoke-virtual {p0}, Landroid/util/SparseIntArray;->clear()V

    :cond_98
    return v5
.end method

.method public onHelp(Ljava/lang/String;Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;)V
    .registers 4

    .line 151
    invoke-virtual {p2}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getOutPrintWriter()Ljava/io/PrintWriter;

    move-result-object p0

    .line 153
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "  "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 154
    const-string p1, "    get_cb_count [--reset]: gets the number of callbacks (and optionally reset count)"

    invoke-virtual {p0, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 156
    const-string p1, "    get_channel_info: prints out existing NDP channel info as a JSON String"

    invoke-virtual {p0, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return-void
.end method

.method public onReset()V
    .registers 1

    .line 0
    return-void
.end method

.method resetChannelInfo()V
    .registers 1

    .line 457
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareNativeCallback;->mChannelInfoPerNdp:Landroid/util/SparseArray;

    invoke-virtual {p0}, Landroid/util/SparseArray;->clear()V

    return-void
.end method
