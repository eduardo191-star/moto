.class public Lcom/mediatek/internal/telephony/MtkUiccSmsController;
.super Lcom/mediatek/internal/telephony/IMtkSms$Stub;
.source "MtkUiccSmsController.java"


# static fields
.field static final blacklist LOG_TAG:Ljava/lang/String; = "Mtk_RIL_UiccSmsController"


# direct methods
.method protected constructor blacklist <init>()V
    .registers 3

    .line 76
    invoke-direct {p0}, Lcom/mediatek/internal/telephony/IMtkSms$Stub;-><init>()V

    .line 77
    const-string v0, "imtksms"

    invoke-static {v0}, Landroid/os/ServiceManager;->getService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v1

    if-nez v1, :cond_e

    .line 78
    invoke-static {v0, p0}, Landroid/os/ServiceManager;->addService(Ljava/lang/String;Landroid/os/IBinder;)V

    .line 80
    :cond_e
    return-void
.end method

.method private blacklist getIccSmsInterfaceManager(I)Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;
    .registers 3
    .param p1, "subId"    # I

    .line 109
    invoke-direct {p0, p1}, Lcom/mediatek/internal/telephony/MtkUiccSmsController;->getPhone(I)Lcom/android/internal/telephony/Phone;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getIccSmsInterfaceManager()Lcom/android/internal/telephony/IccSmsInterfaceManager;

    move-result-object v0

    check-cast v0, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;

    return-object v0
.end method

.method private blacklist getPhone(I)Lcom/android/internal/telephony/Phone;
    .registers 3
    .param p1, "subId"    # I

    .line 83
    invoke-static {p1}, Landroid/telephony/SubscriptionManager;->getPhoneId(I)I

    move-result v0

    invoke-static {v0}, Lcom/android/internal/telephony/PhoneFactory;->getPhone(I)Lcom/android/internal/telephony/Phone;

    move-result-object v0

    .line 84
    .local v0, "phone":Lcom/android/internal/telephony/Phone;
    if-nez v0, :cond_e

    .line 85
    invoke-static {}, Lcom/android/internal/telephony/PhoneFactory;->getDefaultPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v0

    .line 87
    :cond_e
    return-object v0
.end method

.method private blacklist sendDataInternal(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;II[BLandroid/app/PendingIntent;Landroid/app/PendingIntent;Z)V
    .registers 22
    .param p1, "subId"    # I
    .param p2, "callingPackage"    # Ljava/lang/String;
    .param p3, "destAddr"    # Ljava/lang/String;
    .param p4, "scAddr"    # Ljava/lang/String;
    .param p5, "destPort"    # I
    .param p6, "originalPort"    # I
    .param p7, "data"    # [B
    .param p8, "sentIntent"    # Landroid/app/PendingIntent;
    .param p9, "deliveryIntent"    # Landroid/app/PendingIntent;
    .param p10, "checkPermission"    # Z

    .line 241
    invoke-direct {p0, p1}, Lcom/mediatek/internal/telephony/MtkUiccSmsController;->getIccSmsInterfaceManager(I)Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;

    move-result-object v10

    .line 242
    .local v10, "iccSmsIntMgr":Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;
    if-eqz v10, :cond_1b

    .line 243
    move-object v0, v10

    move-object v1, p2

    move-object v2, p3

    move-object v3, p4

    move/from16 v4, p5

    move/from16 v5, p6

    move-object/from16 v6, p7

    move-object/from16 v7, p8

    move-object/from16 v8, p9

    move/from16 v9, p10

    invoke-virtual/range {v0 .. v9}, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->sendDataWithOriginalPort(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;II[BLandroid/app/PendingIntent;Landroid/app/PendingIntent;Z)V

    move v1, p1

    goto :goto_34

    .line 246
    :cond_1b
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "sendDataInternal iccSmsIntMgr is null forsubscription: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move v1, p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "Mtk_RIL_UiccSmsController"

    invoke-static {v2, v0}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 249
    :goto_34
    return-void
.end method

.method private blacklist sendErrorInPendingIntent(Landroid/app/PendingIntent;I)V
    .registers 4
    .param p1, "intent"    # Landroid/app/PendingIntent;
    .param p2, "errorCode"    # I

    .line 91
    if-eqz p1, :cond_7

    .line 93
    :try_start_2
    invoke-virtual {p1, p2}, Landroid/app/PendingIntent;->send(I)V
    :try_end_5
    .catch Landroid/app/PendingIntent$CanceledException; {:try_start_2 .. :try_end_5} :catch_6

    .line 95
    goto :goto_7

    .line 94
    :catch_6
    move-exception v0

    .line 97
    :cond_7
    :goto_7
    return-void
.end method

.method private blacklist sendErrorInPendingIntents(Ljava/util/List;I)V
    .registers 5
    .param p2, "errorCode"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/app/PendingIntent;",
            ">;I)V"
        }
    .end annotation

    .line 100
    .local p1, "intents":Ljava/util/List;, "Ljava/util/List<Landroid/app/PendingIntent;>;"
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_4
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_14

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/PendingIntent;

    .line 101
    .local v1, "intent":Landroid/app/PendingIntent;
    invoke-direct {p0, v1, p2}, Lcom/mediatek/internal/telephony/MtkUiccSmsController;->sendErrorInPendingIntent(Landroid/app/PendingIntent;I)V

    .line 102
    .end local v1    # "intent":Landroid/app/PendingIntent;
    goto :goto_4

    .line 103
    :cond_14
    return-void
.end method


# virtual methods
.method public blacklist activateCellBroadcastSmsForSubscriber(IZ)Z
    .registers 6
    .param p1, "subId"    # I
    .param p2, "activate"    # Z

    .line 617
    invoke-direct {p0, p1}, Lcom/mediatek/internal/telephony/MtkUiccSmsController;->getIccSmsInterfaceManager(I)Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;

    move-result-object v0

    .line 618
    .local v0, "iccSmsIntMgr":Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;
    if-eqz v0, :cond_b

    .line 619
    invoke-virtual {v0, p2}, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->activateCellBroadcastSms(Z)Z

    move-result v1

    return v1

    .line 621
    :cond_b
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "activateCellBroadcastSmsForSubscriber iccSmsIntMgr is null forsubscription: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "Mtk_RIL_UiccSmsController"

    invoke-static {v2, v1}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 625
    const/4 v1, 0x0

    return v1
.end method

.method public blacklist copyTextMessageToIccCardForSubscriber(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;IJ)I
    .registers 19
    .param p1, "subId"    # I
    .param p2, "callingPackage"    # Ljava/lang/String;
    .param p3, "scAddress"    # Ljava/lang/String;
    .param p4, "address"    # Ljava/lang/String;
    .param p6, "status"    # I
    .param p7, "timestamp"    # J
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;IJ)I"
        }
    .end annotation

    .line 156
    .local p5, "text":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    const/4 v0, 0x1

    .line 157
    .local v0, "result":I
    invoke-direct {p0, p1}, Lcom/mediatek/internal/telephony/MtkUiccSmsController;->getIccSmsInterfaceManager(I)Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;

    move-result-object v9

    .line 158
    .local v9, "iccSmsIntMgr":Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;
    if-eqz v9, :cond_16

    .line 159
    move-object v1, v9

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    move/from16 v6, p6

    move-wide/from16 v7, p7

    invoke-virtual/range {v1 .. v8}, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->copyTextMessageToIccCard(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;IJ)I

    move-result v0

    move v2, p1

    goto :goto_2f

    .line 162
    :cond_16
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "sendStoredMultipartText iccSmsIntMgr is null for subscription: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move v2, p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v3, "Mtk_RIL_UiccSmsController"

    invoke-static {v3, v1}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 166
    :goto_2f
    return v0
.end method

.method public blacklist getAllMessagesFromIccEfByModeForSubscriber(ILjava/lang/String;I)Ljava/util/List;
    .registers 9
    .param p1, "subId"    # I
    .param p2, "callingPackage"    # Ljava/lang/String;
    .param p3, "mode"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/lang/String;",
            "I)",
            "Ljava/util/List<",
            "Lcom/android/internal/telephony/SmsRawData;",
            ">;"
        }
    .end annotation

    .line 124
    invoke-virtual {p0, p1}, Lcom/mediatek/internal/telephony/MtkUiccSmsController;->isSmsReadyForSubscriber(I)Z

    move-result v0

    const/4 v1, 0x0

    const-string v2, "Mtk_RIL_UiccSmsController"

    if-nez v0, :cond_f

    .line 125
    const-string v0, "getAllMessagesFromIccEf SMS not ready"

    invoke-static {v2, v0}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 126
    return-object v1

    .line 130
    :cond_f
    invoke-direct {p0, p1}, Lcom/mediatek/internal/telephony/MtkUiccSmsController;->getIccSmsInterfaceManager(I)Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;

    move-result-object v0

    .line 131
    .local v0, "iccSmsIntMgr":Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;
    if-eqz v0, :cond_1a

    .line 132
    invoke-virtual {v0, p2, p3}, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->getAllMessagesFromIccEfByMode(Ljava/lang/String;I)Ljava/util/List;

    move-result-object v1

    return-object v1

    .line 134
    :cond_1a
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "getAllMessagesFromIccEfByModeForSubscriber iccSmsIntMgr is null for Subscription: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 137
    return-object v1
.end method

.method public blacklist getCellBroadcastLangsForSubscriber(I)Ljava/lang/String;
    .registers 5
    .param p1, "subId"    # I

    .line 716
    invoke-direct {p0, p1}, Lcom/mediatek/internal/telephony/MtkUiccSmsController;->getIccSmsInterfaceManager(I)Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;

    move-result-object v0

    .line 717
    .local v0, "iccSmsIntMgr":Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;
    if-eqz v0, :cond_b

    .line 718
    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->getCellBroadcastLangs()Ljava/lang/String;

    move-result-object v1

    return-object v1

    .line 720
    :cond_b
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getCellBroadcastLangsForSubscriber iccSmsIntMgr is null forsubscription: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "Mtk_RIL_UiccSmsController"

    invoke-static {v2, v1}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 724
    const-string v1, ""

    return-object v1
.end method

.method public blacklist getCellBroadcastRangesForSubscriber(I)Ljava/lang/String;
    .registers 5
    .param p1, "subId"    # I

    .line 679
    invoke-direct {p0, p1}, Lcom/mediatek/internal/telephony/MtkUiccSmsController;->getIccSmsInterfaceManager(I)Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;

    move-result-object v0

    .line 680
    .local v0, "iccSmsIntMgr":Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;
    if-eqz v0, :cond_b

    .line 681
    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->getCellBroadcastRanges()Ljava/lang/String;

    move-result-object v1

    return-object v1

    .line 683
    :cond_b
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getCellBroadcastRangesForSubscriber iccSmsIntMgr is null forsubscription: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "Mtk_RIL_UiccSmsController"

    invoke-static {v2, v1}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 687
    const-string v1, ""

    return-object v1
.end method

.method public blacklist getMessageFromIccEfForSubscriber(ILjava/lang/String;I)Lcom/android/internal/telephony/SmsRawData;
    .registers 7
    .param p1, "subId"    # I
    .param p2, "callingPackage"    # Ljava/lang/String;
    .param p3, "index"    # I

    .line 578
    invoke-direct {p0, p1}, Lcom/mediatek/internal/telephony/MtkUiccSmsController;->getIccSmsInterfaceManager(I)Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;

    move-result-object v0

    .line 579
    .local v0, "iccSmsIntMgr":Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;
    if-eqz v0, :cond_b

    .line 580
    invoke-virtual {v0, p2, p3}, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->getMessageFromIccEf(Ljava/lang/String;I)Lcom/android/internal/telephony/SmsRawData;

    move-result-object v1

    return-object v1

    .line 582
    :cond_b
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getMessageFromIccEfForSubscriber iccSmsIntMgr is null forsubscription: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "Mtk_RIL_UiccSmsController"

    invoke-static {v2, v1}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 586
    const/4 v1, 0x0

    return-object v1
.end method

.method public blacklist getScAddressForSubscriber(I)Ljava/lang/String;
    .registers 5
    .param p1, "subId"    # I

    .line 735
    invoke-direct {p0, p1}, Lcom/mediatek/internal/telephony/MtkUiccSmsController;->getIccSmsInterfaceManager(I)Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;

    move-result-object v0

    .line 736
    .local v0, "iccSmsIntMgr":Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;
    if-eqz v0, :cond_b

    .line 737
    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->getScAddress()Ljava/lang/String;

    move-result-object v1

    return-object v1

    .line 739
    :cond_b
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getScAddress iccSmsIntMgr is null forsubscription: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "Mtk_RIL_UiccSmsController"

    invoke-static {v2, v1}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 743
    const/4 v1, 0x0

    return-object v1
.end method

.method public blacklist getScAddressWithErrorCodeForSubscriber(I)Landroid/os/Bundle;
    .registers 5
    .param p1, "subId"    # I

    .line 754
    invoke-direct {p0, p1}, Lcom/mediatek/internal/telephony/MtkUiccSmsController;->getIccSmsInterfaceManager(I)Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;

    move-result-object v0

    .line 755
    .local v0, "iccSmsIntMgr":Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;
    if-eqz v0, :cond_b

    .line 756
    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->getScAddressWithErrorCode()Landroid/os/Bundle;

    move-result-object v1

    return-object v1

    .line 758
    :cond_b
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getScAddressWithErrorCode iccSmsIntMgr is null forsubscription: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "Mtk_RIL_UiccSmsController"

    invoke-static {v2, v1}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 762
    const/4 v1, 0x0

    return-object v1
.end method

.method public blacklist getSmsParametersForSubscriber(ILjava/lang/String;)Lmediatek/telephony/MtkSmsParameters;
    .registers 6
    .param p1, "subId"    # I
    .param p2, "callingPackage"    # Ljava/lang/String;

    .line 534
    invoke-direct {p0, p1}, Lcom/mediatek/internal/telephony/MtkUiccSmsController;->getIccSmsInterfaceManager(I)Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;

    move-result-object v0

    .line 535
    .local v0, "iccSmsIntMgr":Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;
    if-eqz v0, :cond_b

    .line 536
    invoke-virtual {v0, p2}, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->getSmsParameters(Ljava/lang/String;)Lmediatek/telephony/MtkSmsParameters;

    move-result-object v1

    return-object v1

    .line 538
    :cond_b
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getSmsParametersForSubscriber iccSmsIntMgr is null forsubscription: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "Mtk_RIL_UiccSmsController"

    invoke-static {v2, v1}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 542
    const/4 v1, 0x0

    return-object v1
.end method

.method public blacklist getSmsSimMemoryStatusForSubscriber(ILjava/lang/String;)Lcom/mediatek/internal/telephony/MtkIccSmsStorageStatus;
    .registers 6
    .param p1, "subId"    # I
    .param p2, "callingPackage"    # Ljava/lang/String;

    .line 298
    invoke-direct {p0, p1}, Lcom/mediatek/internal/telephony/MtkUiccSmsController;->getIccSmsInterfaceManager(I)Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;

    move-result-object v0

    .line 299
    .local v0, "iccSmsIntMgr":Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;
    if-eqz v0, :cond_b

    .line 300
    invoke-virtual {v0, p2}, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->getSmsSimMemoryStatus(Ljava/lang/String;)Lcom/mediatek/internal/telephony/MtkIccSmsStorageStatus;

    move-result-object v1

    return-object v1

    .line 302
    :cond_b
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setSmsMemoryStatus iccSmsIntMgr is null forsubscription: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "Mtk_RIL_UiccSmsController"

    invoke-static {v2, v1}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 306
    const/4 v1, 0x0

    return-object v1
.end method

.method public blacklist insertRawMessageToIccCardForSubscriber(ILjava/lang/String;I[B[B)Lmediatek/telephony/MtkSimSmsInsertStatus;
    .registers 10
    .param p1, "subId"    # I
    .param p2, "callingPackage"    # Ljava/lang/String;
    .param p3, "status"    # I
    .param p4, "pdu"    # [B
    .param p5, "smsc"    # [B

    .line 439
    invoke-direct {p0, p1}, Lcom/mediatek/internal/telephony/MtkUiccSmsController;->getIccSmsInterfaceManager(I)Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;

    move-result-object v0

    .line 441
    .local v0, "iccSmsIntMgr":Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;
    const/4 v1, 0x0

    .line 442
    .local v1, "ret":Lmediatek/telephony/MtkSimSmsInsertStatus;
    if-eqz v0, :cond_c

    .line 443
    invoke-virtual {v0, p2, p3, p4, p5}, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->insertRawMessageToIccCard(Ljava/lang/String;I[B[B)Lmediatek/telephony/MtkSimSmsInsertStatus;

    move-result-object v1

    goto :goto_24

    .line 445
    :cond_c
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "insertRawMessageToIccCardForSubscriber iccSmsIntMgr is null forsubscription: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "Mtk_RIL_UiccSmsController"

    invoke-static {v3, v2}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 449
    :goto_24
    return-object v1
.end method

.method public blacklist insertTextMessageToIccCardForSubscriber(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;IJ)Lmediatek/telephony/MtkSimSmsInsertStatus;
    .registers 18
    .param p1, "subId"    # I
    .param p2, "callingPackage"    # Ljava/lang/String;
    .param p3, "scAddress"    # Ljava/lang/String;
    .param p4, "address"    # Ljava/lang/String;
    .param p6, "status"    # I
    .param p7, "timestamp"    # J
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;IJ)",
            "Lmediatek/telephony/MtkSimSmsInsertStatus;"
        }
    .end annotation

    .line 413
    .local p5, "text":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-direct {p0, p1}, Lcom/mediatek/internal/telephony/MtkUiccSmsController;->getIccSmsInterfaceManager(I)Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;

    move-result-object v8

    .line 414
    .local v8, "iccSmsIntMgr":Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;
    if-eqz v8, :cond_13

    .line 415
    move-object v0, v8

    move-object v1, p2

    move-object v2, p3

    move-object v3, p4

    move-object v4, p5

    move v5, p6

    move-wide/from16 v6, p7

    invoke-virtual/range {v0 .. v7}, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->insertTextMessageToIccCard(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;IJ)Lmediatek/telephony/MtkSimSmsInsertStatus;

    move v1, p1

    goto :goto_2c

    .line 418
    :cond_13
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "sendMultipartTextWithEncodingTypeForSubscriber iccSmsIntMgr is null for subscription: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move v1, p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "Mtk_RIL_UiccSmsController"

    invoke-static {v2, v0}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 422
    :goto_2c
    const/4 v0, 0x0

    return-object v0
.end method

.method public blacklist isSmsReadyForSubscriber(I)Z
    .registers 5
    .param p1, "subId"    # I

    .line 259
    invoke-direct {p0, p1}, Lcom/mediatek/internal/telephony/MtkUiccSmsController;->getIccSmsInterfaceManager(I)Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;

    move-result-object v0

    .line 260
    .local v0, "iccSmsIntMgr":Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;
    if-eqz v0, :cond_b

    .line 261
    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->isSmsReady()Z

    move-result v1

    return v1

    .line 263
    :cond_b
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "isSmsReady iccSmsIntMgr is null forsubscription: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "Mtk_RIL_UiccSmsController"

    invoke-static {v2, v1}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 267
    const/4 v1, 0x0

    return v1
.end method

.method public blacklist queryCellBroadcastSmsActivationForSubscriber(I)Z
    .registers 5
    .param p1, "subId"    # I

    .line 597
    invoke-direct {p0, p1}, Lcom/mediatek/internal/telephony/MtkUiccSmsController;->getIccSmsInterfaceManager(I)Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;

    move-result-object v0

    .line 598
    .local v0, "iccSmsIntMgr":Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;
    if-eqz v0, :cond_b

    .line 599
    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->queryCellBroadcastSmsActivation()Z

    move-result v1

    return v1

    .line 601
    :cond_b
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setCellBroadcastSmsConfigForSubscriber iccSmsIntMgr is null forsubscription: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "Mtk_RIL_UiccSmsController"

    invoke-static {v2, v1}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 605
    const/4 v1, 0x0

    return v1
.end method

.method public blacklist removeCellBroadcastMsgForSubscriber(III)Z
    .registers 7
    .param p1, "subId"    # I
    .param p2, "channelId"    # I
    .param p3, "serialId"    # I

    .line 639
    invoke-direct {p0, p1}, Lcom/mediatek/internal/telephony/MtkUiccSmsController;->getIccSmsInterfaceManager(I)Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;

    move-result-object v0

    .line 640
    .local v0, "iccSmsIntMgr":Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;
    if-eqz v0, :cond_b

    .line 641
    invoke-virtual {v0, p2, p3}, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->removeCellBroadcastMsg(II)Z

    move-result v1

    return v1

    .line 643
    :cond_b
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "removeCellBroadcastMsg iccSmsIntMgr is null for subscription: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "Mtk_RIL_UiccSmsController"

    invoke-static {v2, v1}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 647
    const/4 v1, 0x0

    return v1
.end method

.method public blacklist sendData(ILjava/lang/String;Ljava/lang/String;II[BLandroid/app/PendingIntent;Landroid/app/PendingIntent;)V
    .registers 20
    .param p1, "subId"    # I
    .param p2, "destAddr"    # Ljava/lang/String;
    .param p3, "scAddr"    # Ljava/lang/String;
    .param p4, "destPort"    # I
    .param p5, "originalPort"    # I
    .param p6, "data"    # [B
    .param p7, "sentIntent"    # Landroid/app/PendingIntent;
    .param p8, "deliveryIntent"    # Landroid/app/PendingIntent;

    .line 234
    invoke-static {}, Landroid/app/ActivityThread;->currentPackageName()Ljava/lang/String;

    move-result-object v2

    const/4 v10, 0x0

    move-object v0, p0

    move v1, p1

    move-object v3, p2

    move-object v4, p3

    move v5, p4

    move/from16 v6, p5

    move-object/from16 v7, p6

    move-object/from16 v8, p7

    move-object/from16 v9, p8

    invoke-direct/range {v0 .. v10}, Lcom/mediatek/internal/telephony/MtkUiccSmsController;->sendDataInternal(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;II[BLandroid/app/PendingIntent;Landroid/app/PendingIntent;Z)V

    .line 236
    return-void
.end method

.method public blacklist sendDataWithOriginalPortForSubscriber(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;II[BLandroid/app/PendingIntent;Landroid/app/PendingIntent;)V
    .registers 21
    .param p1, "subId"    # I
    .param p2, "callingPackage"    # Ljava/lang/String;
    .param p3, "destAddr"    # Ljava/lang/String;
    .param p4, "scAddr"    # Ljava/lang/String;
    .param p5, "destPort"    # I
    .param p6, "originalPort"    # I
    .param p7, "data"    # [B
    .param p8, "sentIntent"    # Landroid/app/PendingIntent;
    .param p9, "deliveryIntent"    # Landroid/app/PendingIntent;

    .line 200
    const/4 v10, 0x1

    move-object v0, p0

    move v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move/from16 v5, p5

    move/from16 v6, p6

    move-object/from16 v7, p7

    move-object/from16 v8, p8

    move-object/from16 v9, p9

    invoke-direct/range {v0 .. v10}, Lcom/mediatek/internal/telephony/MtkUiccSmsController;->sendDataInternal(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;II[BLandroid/app/PendingIntent;Landroid/app/PendingIntent;Z)V

    .line 202
    return-void
.end method

.method public blacklist sendMultipartTextWithEncodingTypeForSubscriber(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;ILjava/util/List;Ljava/util/List;Z)V
    .registers 20
    .param p1, "subId"    # I
    .param p2, "callingPackage"    # Ljava/lang/String;
    .param p3, "destAddr"    # Ljava/lang/String;
    .param p4, "scAddr"    # Ljava/lang/String;
    .param p6, "encodingType"    # I
    .param p9, "persistMessageForNonDefaultSmsApp"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;I",
            "Ljava/util/List<",
            "Landroid/app/PendingIntent;",
            ">;",
            "Ljava/util/List<",
            "Landroid/app/PendingIntent;",
            ">;Z)V"
        }
    .end annotation

    .line 384
    .local p5, "parts":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .local p7, "sentIntents":Ljava/util/List;, "Ljava/util/List<Landroid/app/PendingIntent;>;"
    .local p8, "deliveryIntents":Ljava/util/List;, "Ljava/util/List<Landroid/app/PendingIntent;>;"
    invoke-direct {p0, p1}, Lcom/mediatek/internal/telephony/MtkUiccSmsController;->getIccSmsInterfaceManager(I)Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;

    move-result-object v9

    .line 385
    .local v9, "iccSmsIntMgr":Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;
    if-eqz v9, :cond_1b

    .line 386
    move-object v0, v9

    move-object v1, p2

    move-object v2, p3

    move-object v3, p4

    move-object v4, p5

    move/from16 v5, p6

    move-object/from16 v6, p7

    move-object/from16 v7, p8

    move/from16 v8, p9

    invoke-virtual/range {v0 .. v8}, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->sendMultipartTextWithEncodingType(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;ILjava/util/List;Ljava/util/List;Z)V

    move-object v2, p0

    move v1, p1

    move-object/from16 v3, p7

    goto :goto_3b

    .line 389
    :cond_1b
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "sendMultipartTextWithEncodingTypeForSubscriber iccSmsIntMgr is null for subscription: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move v1, p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "Mtk_RIL_UiccSmsController"

    invoke-static {v2, v0}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 392
    const/4 v0, 0x1

    move-object v2, p0

    move-object/from16 v3, p7

    invoke-direct {p0, v3, v0}, Lcom/mediatek/internal/telephony/MtkUiccSmsController;->sendErrorInPendingIntents(Ljava/util/List;I)V

    .line 394
    :goto_3b
    return-void
.end method

.method public blacklist sendMultipartTextWithExtraParamsForSubscriber(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Landroid/os/Bundle;Ljava/util/List;Ljava/util/List;Z)V
    .registers 20
    .param p1, "subId"    # I
    .param p2, "callingPackage"    # Ljava/lang/String;
    .param p3, "destAddr"    # Ljava/lang/String;
    .param p4, "scAddr"    # Ljava/lang/String;
    .param p6, "extraParams"    # Landroid/os/Bundle;
    .param p9, "persistMessageForNonDefaultSmsApp"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Landroid/os/Bundle;",
            "Ljava/util/List<",
            "Landroid/app/PendingIntent;",
            ">;",
            "Ljava/util/List<",
            "Landroid/app/PendingIntent;",
            ">;Z)V"
        }
    .end annotation

    .line 512
    .local p5, "parts":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .local p7, "sentIntents":Ljava/util/List;, "Ljava/util/List<Landroid/app/PendingIntent;>;"
    .local p8, "deliveryIntents":Ljava/util/List;, "Ljava/util/List<Landroid/app/PendingIntent;>;"
    invoke-direct {p0, p1}, Lcom/mediatek/internal/telephony/MtkUiccSmsController;->getIccSmsInterfaceManager(I)Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;

    move-result-object v9

    .line 513
    .local v9, "iccSmsIntMgr":Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;
    if-eqz v9, :cond_1b

    .line 514
    move-object v0, v9

    move-object v1, p2

    move-object v2, p3

    move-object v3, p4

    move-object v4, p5

    move-object/from16 v5, p6

    move-object/from16 v6, p7

    move-object/from16 v7, p8

    move/from16 v8, p9

    invoke-virtual/range {v0 .. v8}, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->sendMultipartTextWithExtraParams(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Landroid/os/Bundle;Ljava/util/List;Ljava/util/List;Z)V

    move-object v2, p0

    move v1, p1

    move-object/from16 v3, p7

    goto :goto_3b

    .line 517
    :cond_1b
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "sendTextWithExtraParamsForSubscriber iccSmsIntMgr is null forsubscription: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move v1, p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "Mtk_RIL_UiccSmsController"

    invoke-static {v2, v0}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 520
    const/4 v0, 0x1

    move-object v2, p0

    move-object/from16 v3, p7

    invoke-direct {p0, v3, v0}, Lcom/mediatek/internal/telephony/MtkUiccSmsController;->sendErrorInPendingIntents(Ljava/util/List;I)V

    .line 522
    :goto_3b
    return-void
.end method

.method public blacklist sendTextWithEncodingTypeForSubscriber(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILandroid/app/PendingIntent;Landroid/app/PendingIntent;Z)V
    .registers 20
    .param p1, "subId"    # I
    .param p2, "callingPackage"    # Ljava/lang/String;
    .param p3, "destAddr"    # Ljava/lang/String;
    .param p4, "scAddr"    # Ljava/lang/String;
    .param p5, "text"    # Ljava/lang/String;
    .param p6, "encodingType"    # I
    .param p7, "sentIntent"    # Landroid/app/PendingIntent;
    .param p8, "deliveryIntent"    # Landroid/app/PendingIntent;
    .param p9, "persistMessageForNonDefaultSmsApp"    # Z

    .line 341
    invoke-direct {p0, p1}, Lcom/mediatek/internal/telephony/MtkUiccSmsController;->getIccSmsInterfaceManager(I)Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;

    move-result-object v9

    .line 342
    .local v9, "iccSmsIntMgr":Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;
    if-eqz v9, :cond_1b

    .line 343
    move-object v0, v9

    move-object v1, p2

    move-object v2, p3

    move-object v3, p4

    move-object v4, p5

    move/from16 v5, p6

    move-object/from16 v6, p7

    move-object/from16 v7, p8

    move/from16 v8, p9

    invoke-virtual/range {v0 .. v8}, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->sendTextWithEncodingType(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILandroid/app/PendingIntent;Landroid/app/PendingIntent;Z)V

    move-object v2, p0

    move v1, p1

    move-object/from16 v3, p7

    goto :goto_3b

    .line 346
    :cond_1b
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "sendTextWithEncodingTypeForSubscriber iccSmsIntMgr is null forsubscription: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move v1, p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "Mtk_RIL_UiccSmsController"

    invoke-static {v2, v0}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 349
    const/4 v0, 0x1

    move-object v2, p0

    move-object/from16 v3, p7

    invoke-direct {p0, v3, v0}, Lcom/mediatek/internal/telephony/MtkUiccSmsController;->sendErrorInPendingIntent(Landroid/app/PendingIntent;I)V

    .line 351
    :goto_3b
    return-void
.end method

.method public blacklist sendTextWithExtraParamsForSubscriber(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;Landroid/app/PendingIntent;Landroid/app/PendingIntent;Z)V
    .registers 20
    .param p1, "subId"    # I
    .param p2, "callingPackage"    # Ljava/lang/String;
    .param p3, "destAddr"    # Ljava/lang/String;
    .param p4, "scAddr"    # Ljava/lang/String;
    .param p5, "text"    # Ljava/lang/String;
    .param p6, "extraParams"    # Landroid/os/Bundle;
    .param p7, "sentIntent"    # Landroid/app/PendingIntent;
    .param p8, "deliveryIntent"    # Landroid/app/PendingIntent;
    .param p9, "persistMessageForNonDefaultSmsApp"    # Z

    .line 474
    invoke-direct {p0, p1}, Lcom/mediatek/internal/telephony/MtkUiccSmsController;->getIccSmsInterfaceManager(I)Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;

    move-result-object v9

    .line 475
    .local v9, "iccSmsIntMgr":Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;
    if-eqz v9, :cond_1b

    .line 476
    move-object v0, v9

    move-object v1, p2

    move-object v2, p3

    move-object v3, p4

    move-object v4, p5

    move-object/from16 v5, p6

    move-object/from16 v6, p7

    move-object/from16 v7, p8

    move/from16 v8, p9

    invoke-virtual/range {v0 .. v8}, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->sendTextWithExtraParams(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;Landroid/app/PendingIntent;Landroid/app/PendingIntent;Z)V

    move-object v2, p0

    move v1, p1

    move-object/from16 v3, p7

    goto :goto_3b

    .line 479
    :cond_1b
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "sendTextWithExtraParamsForSubscriber iccSmsIntMgr is null forsubscription: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move v1, p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "Mtk_RIL_UiccSmsController"

    invoke-static {v2, v0}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 482
    const/4 v0, 0x1

    move-object v2, p0

    move-object/from16 v3, p7

    invoke-direct {p0, v3, v0}, Lcom/mediatek/internal/telephony/MtkUiccSmsController;->sendErrorInPendingIntent(Landroid/app/PendingIntent;I)V

    .line 484
    :goto_3b
    return-void
.end method

.method public blacklist setCellBroadcastLangsForSubscriber(ILjava/lang/String;)Z
    .registers 6
    .param p1, "subId"    # I
    .param p2, "lang"    # Ljava/lang/String;

    .line 698
    invoke-direct {p0, p1}, Lcom/mediatek/internal/telephony/MtkUiccSmsController;->getIccSmsInterfaceManager(I)Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;

    move-result-object v0

    .line 699
    .local v0, "iccSmsIntMgr":Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;
    if-eqz v0, :cond_b

    .line 700
    invoke-virtual {v0, p2}, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->setCellBroadcastLangs(Ljava/lang/String;)Z

    move-result v1

    return v1

    .line 702
    :cond_b
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setCellBroadcastLangsForSubscriber iccSmsIntMgr is null forsubscription: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "Mtk_RIL_UiccSmsController"

    invoke-static {v2, v1}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 706
    const/4 v1, 0x0

    return v1
.end method

.method public blacklist setEtwsConfigForSubscriber(II)Z
    .registers 6
    .param p1, "subId"    # I
    .param p2, "mode"    # I

    .line 660
    invoke-direct {p0, p1}, Lcom/mediatek/internal/telephony/MtkUiccSmsController;->getIccSmsInterfaceManager(I)Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;

    move-result-object v0

    .line 661
    .local v0, "iccSmsIntMgr":Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;
    if-eqz v0, :cond_b

    .line 662
    invoke-virtual {v0, p2}, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->setEtwsConfig(I)Z

    move-result v1

    return v1

    .line 664
    :cond_b
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setEtwsConfigForSubscriber iccSmsIntMgr is null forsubscription: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "Mtk_RIL_UiccSmsController"

    invoke-static {v2, v1}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 668
    const/4 v1, 0x0

    return v1
.end method

.method public blacklist setScAddressForSubscriber(ILjava/lang/String;)Z
    .registers 6
    .param p1, "subId"    # I
    .param p2, "address"    # Ljava/lang/String;

    .line 774
    invoke-direct {p0, p1}, Lcom/mediatek/internal/telephony/MtkUiccSmsController;->getIccSmsInterfaceManager(I)Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;

    move-result-object v0

    .line 775
    .local v0, "iccSmsIntMgr":Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;
    if-eqz v0, :cond_b

    .line 776
    invoke-virtual {v0, p2}, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->setScAddress(Ljava/lang/String;)Z

    move-result v1

    return v1

    .line 778
    :cond_b
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setScAddress iccSmsIntMgr is null forsubscription: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "Mtk_RIL_UiccSmsController"

    invoke-static {v2, v1}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 782
    const/4 v1, 0x0

    return v1
.end method

.method public blacklist setSmsMemoryStatusForSubscriber(IZ)V
    .registers 6
    .param p1, "subId"    # I
    .param p2, "status"    # Z

    .line 279
    invoke-direct {p0, p1}, Lcom/mediatek/internal/telephony/MtkUiccSmsController;->getIccSmsInterfaceManager(I)Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;

    move-result-object v0

    .line 280
    .local v0, "iccSmsIntMgr":Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;
    if-eqz v0, :cond_a

    .line 281
    invoke-virtual {v0, p2}, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->setSmsMemoryStatus(Z)V

    goto :goto_22

    .line 283
    :cond_a
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setSmsMemoryStatus iccSmsIntMgr is null forsubscription: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "Mtk_RIL_UiccSmsController"

    invoke-static {v2, v1}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 286
    :goto_22
    return-void
.end method

.method public blacklist setSmsParametersForSubscriber(ILjava/lang/String;Lmediatek/telephony/MtkSmsParameters;)Z
    .registers 7
    .param p1, "subId"    # I
    .param p2, "callingPackage"    # Ljava/lang/String;
    .param p3, "params"    # Lmediatek/telephony/MtkSmsParameters;

    .line 556
    invoke-direct {p0, p1}, Lcom/mediatek/internal/telephony/MtkUiccSmsController;->getIccSmsInterfaceManager(I)Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;

    move-result-object v0

    .line 557
    .local v0, "iccSmsIntMgr":Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;
    if-eqz v0, :cond_b

    .line 558
    invoke-virtual {v0, p2, p3}, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->setSmsParameters(Ljava/lang/String;Lmediatek/telephony/MtkSmsParameters;)Z

    move-result v1

    return v1

    .line 560
    :cond_b
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setSmsParametersForSubscriber iccSmsIntMgr is null forsubscription: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "Mtk_RIL_UiccSmsController"

    invoke-static {v2, v1}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 564
    const/4 v1, 0x0

    return v1
.end method
