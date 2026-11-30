.class public Lcom/mediatek/internal/telephony/MtkSmsDispatchersController;
.super Lcom/android/internal/telephony/SmsDispatchersController;
.source "MtkSmsDispatchersController.java"


# static fields
.field protected static final blacklist EVENT_SMS_READY:I = 0x0

.field private static final blacklist TAG:Ljava/lang/String; = "MtkSmsDispatchersController"

.field private static final blacklist WAKE_LOCK_TIMEOUT:I = 0x1f4


# instance fields
.field private blacklist mSmsReady:Z

.field private blacklist mWakeLock:Landroid/os/PowerManager$WakeLock;


# direct methods
.method public constructor blacklist <init>(Lcom/android/internal/telephony/Phone;Lcom/android/internal/telephony/SmsStorageMonitor;Lcom/android/internal/telephony/SmsUsageMonitor;Lcom/android/internal/telephony/flags/FeatureFlags;)V
    .registers 8
    .param p1, "phone"    # Lcom/android/internal/telephony/Phone;
    .param p2, "storageMonitor"    # Lcom/android/internal/telephony/SmsStorageMonitor;
    .param p3, "usageMonitor"    # Lcom/android/internal/telephony/SmsUsageMonitor;
    .param p4, "featureFlags"    # Lcom/android/internal/telephony/flags/FeatureFlags;

    .line 117
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/internal/telephony/SmsDispatchersController;-><init>(Lcom/android/internal/telephony/Phone;Lcom/android/internal/telephony/SmsStorageMonitor;Lcom/android/internal/telephony/SmsUsageMonitor;Lcom/android/internal/telephony/flags/FeatureFlags;)V

    .line 109
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/mediatek/internal/telephony/MtkSmsDispatchersController;->mSmsReady:Z

    .line 119
    invoke-direct {p0}, Lcom/mediatek/internal/telephony/MtkSmsDispatchersController;->createWakelock()V

    .line 120
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkSmsDispatchersController;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    check-cast v1, Lcom/mediatek/internal/telephony/MtkRIL;

    .line 121
    .local v1, "ci":Lcom/mediatek/internal/telephony/MtkRIL;
    const/4 v2, 0x0

    invoke-virtual {v1, p0, v0, v2}, Lcom/mediatek/internal/telephony/MtkRIL;->registerForSmsReady(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 122
    const-string v0, "MtkSmsDispatchersController"

    const-string v2, "MtkSmsDispatchersController created"

    invoke-static {v0, v2}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 124
    invoke-static {}, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->getInstance()Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;

    move-result-object v0

    if-nez v0, :cond_27

    .line 125
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkSmsDispatchersController;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkSmsDispatchersController;->getLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->init(Landroid/content/Context;Landroid/os/Looper;)Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;

    .line 127
    :cond_27
    return-void
.end method

.method private blacklist createWakelock()V
    .registers 4

    .line 350
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkSmsDispatchersController;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "power"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/PowerManager;

    .line 352
    .local v0, "pm":Landroid/os/PowerManager;
    const-string v1, "SmsCommonEventHelp"

    const/4 v2, 0x1

    invoke-virtual {v0, v2, v1}, Landroid/os/PowerManager;->newWakeLock(ILjava/lang/String;)Landroid/os/PowerManager$WakeLock;

    move-result-object v1

    iput-object v1, p0, Lcom/mediatek/internal/telephony/MtkSmsDispatchersController;->mWakeLock:Landroid/os/PowerManager$WakeLock;

    .line 353
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkSmsDispatchersController;->mWakeLock:Landroid/os/PowerManager$WakeLock;

    invoke-virtual {v1, v2}, Landroid/os/PowerManager$WakeLock;->setReferenceCounted(Z)V

    .line 354
    return-void
.end method

.method private blacklist notifySmsReady(Z)V
    .registers 6
    .param p1, "isReady"    # Z

    .line 358
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.provider.Telephony.SMS_STATE_CHANGED"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 359
    .local v0, "intent":Landroid/content/Intent;
    const-string v1, "ready"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 360
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkSmsDispatchersController;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v1}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result v1

    invoke-static {v0, v1}, Landroid/telephony/SubscriptionManager;->putPhoneIdAndSubIdExtra(Landroid/content/Intent;I)V

    .line 363
    const/high16 v1, 0x1000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 364
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    .line 365
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkSmsDispatchersController;->mWakeLock:Landroid/os/PowerManager$WakeLock;

    const-wide/16 v2, 0x1f4

    invoke-virtual {v1, v2, v3}, Landroid/os/PowerManager$WakeLock;->acquire(J)V

    .line 366
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkSmsDispatchersController;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v1}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    .line 367
    return-void
.end method


# virtual methods
.method public blacklist copyTextMessageToIccCard(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;IJ)I
    .registers 15
    .param p1, "scAddress"    # Ljava/lang/String;
    .param p2, "address"    # Ljava/lang/String;
    .param p4, "status"    # I
    .param p5, "timestamp"    # J
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;IJ)I"
        }
    .end annotation

    .line 188
    .local p3, "text":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkSmsDispatchersController;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getPhoneType()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_18

    .line 189
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkSmsDispatchersController;->mCdmaDispatcher:Lcom/android/internal/telephony/SMSDispatcher;

    move-object v1, v0

    check-cast v1, Lcom/mediatek/internal/telephony/cdma/MtkCdmaSMSDispatcher;

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move v5, p4

    move-wide v6, p5

    invoke-virtual/range {v1 .. v7}, Lcom/mediatek/internal/telephony/cdma/MtkCdmaSMSDispatcher;->copyTextMessageToIccCard(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;IJ)I

    move-result v0

    return v0

    .line 192
    :cond_18
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkSmsDispatchersController;->mGsmDispatcher:Lcom/android/internal/telephony/SMSDispatcher;

    move-object v1, v0

    check-cast v1, Lcom/mediatek/internal/telephony/gsm/MtkGsmSMSDispatcher;

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move v5, p4

    move-wide v6, p5

    invoke-virtual/range {v1 .. v7}, Lcom/mediatek/internal/telephony/gsm/MtkGsmSMSDispatcher;->copyTextMessageToIccCard(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;IJ)I

    move-result v0

    return v0
.end method

.method protected blacklist handleIccFull()V
    .registers 2

    .line 304
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkSmsDispatchersController;->isCdmaMo()Z

    move-result v0

    if-eqz v0, :cond_7

    goto :goto_e

    .line 306
    :cond_7
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkSmsDispatchersController;->mGsmDispatcher:Lcom/android/internal/telephony/SMSDispatcher;

    check-cast v0, Lcom/mediatek/internal/telephony/gsm/MtkGsmSMSDispatcher;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/gsm/MtkGsmSMSDispatcher;->handleIccFull()V

    .line 308
    :goto_e
    return-void
.end method

.method public whitelist handleMessage(Landroid/os/Message;)V
    .registers 4
    .param p1, "msg"    # Landroid/os/Message;

    .line 333
    iget v0, p1, Landroid/os/Message;->what:I

    packed-switch v0, :pswitch_data_32

    .line 342
    invoke-super {p0, p1}, Lcom/android/internal/telephony/SmsDispatchersController;->handleMessage(Landroid/os/Message;)V

    goto :goto_30

    .line 335
    :pswitch_9
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "SMS is ready, Phone: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkSmsDispatchersController;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v1}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MtkSmsDispatchersController"

    invoke-static {v1, v0}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 336
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/mediatek/internal/telephony/MtkSmsDispatchersController;->mSmsReady:Z

    .line 338
    iget-boolean v0, p0, Lcom/mediatek/internal/telephony/MtkSmsDispatchersController;->mSmsReady:Z

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/MtkSmsDispatchersController;->notifySmsReady(Z)V

    .line 339
    nop

    .line 344
    :goto_30
    return-void

    nop

    :pswitch_data_32
    .packed-switch 0x0
        :pswitch_9
    .end packed-switch
.end method

.method public blacklist isSmsReady()Z
    .registers 2

    .line 325
    iget-boolean v0, p0, Lcom/mediatek/internal/telephony/MtkSmsDispatchersController;->mSmsReady:Z

    return v0
.end method

.method protected blacklist sendData(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;II[BLandroid/app/PendingIntent;Landroid/app/PendingIntent;)V
    .registers 20
    .param p1, "callingPackage"    # Ljava/lang/String;
    .param p2, "destAddr"    # Ljava/lang/String;
    .param p3, "scAddr"    # Ljava/lang/String;
    .param p4, "destPort"    # I
    .param p5, "originalPort"    # I
    .param p6, "data"    # [B
    .param p7, "sentIntent"    # Landroid/app/PendingIntent;
    .param p8, "deliveryIntent"    # Landroid/app/PendingIntent;

    .line 158
    move-object v0, p0

    invoke-static {p3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_c

    .line 159
    invoke-virtual {p0, p1}, Lcom/mediatek/internal/telephony/MtkSmsDispatchersController;->getSmscAddressFromUSIMWithPhoneIdentity(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .end local p3    # "scAddr":Ljava/lang/String;
    .local v1, "scAddr":Ljava/lang/String;
    goto :goto_d

    .line 158
    .end local v1    # "scAddr":Ljava/lang/String;
    .restart local p3    # "scAddr":Ljava/lang/String;
    :cond_c
    move-object v1, p3

    .line 162
    .end local p3    # "scAddr":Ljava/lang/String;
    .restart local v1    # "scAddr":Ljava/lang/String;
    :goto_d
    iget-object v2, v0, Lcom/mediatek/internal/telephony/MtkSmsDispatchersController;->mImsSmsDispatcher:Lcom/android/internal/telephony/ImsSmsDispatcher;

    invoke-virtual {v2}, Lcom/android/internal/telephony/ImsSmsDispatcher;->isAvailable()Z

    move-result v2

    if-eqz v2, :cond_29

    .line 163
    iget-object v2, v0, Lcom/mediatek/internal/telephony/MtkSmsDispatchersController;->mImsSmsDispatcher:Lcom/android/internal/telephony/ImsSmsDispatcher;

    check-cast v2, Lcom/mediatek/internal/telephony/MtkImsSmsDispatcher;

    move-object v3, p1

    move-object v4, p2

    move-object v5, v1

    move v6, p4

    move/from16 v7, p5

    move-object/from16 v8, p6

    move-object/from16 v9, p7

    move-object/from16 v10, p8

    invoke-virtual/range {v2 .. v10}, Lcom/mediatek/internal/telephony/MtkImsSmsDispatcher;->sendData(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;II[BLandroid/app/PendingIntent;Landroid/app/PendingIntent;)V

    goto :goto_56

    .line 165
    :cond_29
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkSmsDispatchersController;->isCdmaMo()Z

    move-result v2

    if-eqz v2, :cond_43

    .line 166
    iget-object v2, v0, Lcom/mediatek/internal/telephony/MtkSmsDispatchersController;->mCdmaDispatcher:Lcom/android/internal/telephony/SMSDispatcher;

    check-cast v2, Lcom/mediatek/internal/telephony/cdma/MtkCdmaSMSDispatcher;

    move-object v3, p1

    move-object v4, p2

    move-object v5, v1

    move v6, p4

    move/from16 v7, p5

    move-object/from16 v8, p6

    move-object/from16 v9, p7

    move-object/from16 v10, p8

    invoke-virtual/range {v2 .. v10}, Lcom/mediatek/internal/telephony/cdma/MtkCdmaSMSDispatcher;->sendData(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;II[BLandroid/app/PendingIntent;Landroid/app/PendingIntent;)V

    goto :goto_56

    .line 169
    :cond_43
    iget-object v2, v0, Lcom/mediatek/internal/telephony/MtkSmsDispatchersController;->mGsmDispatcher:Lcom/android/internal/telephony/SMSDispatcher;

    check-cast v2, Lcom/mediatek/internal/telephony/gsm/MtkGsmSMSDispatcher;

    move-object v3, p1

    move-object v4, p2

    move-object v5, v1

    move v6, p4

    move/from16 v7, p5

    move-object/from16 v8, p6

    move-object/from16 v9, p7

    move-object/from16 v10, p8

    invoke-virtual/range {v2 .. v10}, Lcom/mediatek/internal/telephony/gsm/MtkGsmSMSDispatcher;->sendData(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;II[BLandroid/app/PendingIntent;Landroid/app/PendingIntent;)V

    .line 172
    :goto_56
    return-void
.end method

.method protected blacklist sendMultipartTextWithEncodingType(Ljava/lang/String;Ljava/lang/String;Ljava/util/ArrayList;ILjava/util/ArrayList;Ljava/util/ArrayList;Landroid/net/Uri;Ljava/lang/String;ZIZI)V
    .registers 29
    .param p1, "destAddr"    # Ljava/lang/String;
    .param p2, "scAddr"    # Ljava/lang/String;
    .param p4, "encodingType"    # I
    .param p7, "messageUri"    # Landroid/net/Uri;
    .param p8, "callingPkg"    # Ljava/lang/String;
    .param p9, "persistMessage"    # Z
    .param p10, "priority"    # I
    .param p11, "expectMore"    # Z
    .param p12, "validityPeriod"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;I",
            "Ljava/util/ArrayList<",
            "Landroid/app/PendingIntent;",
            ">;",
            "Ljava/util/ArrayList<",
            "Landroid/app/PendingIntent;",
            ">;",
            "Landroid/net/Uri;",
            "Ljava/lang/String;",
            "ZIZI)V"
        }
    .end annotation

    .line 280
    .local p3, "parts":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    .local p5, "sentIntents":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/app/PendingIntent;>;"
    .local p6, "deliveryIntents":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/app/PendingIntent;>;"
    move-object/from16 v0, p0

    invoke-static/range {p2 .. p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_10

    .line 281
    move-object/from16 v1, p8

    invoke-virtual {v0, v1}, Lcom/mediatek/internal/telephony/MtkSmsDispatchersController;->getSmscAddressFromUSIMWithPhoneIdentity(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    move-object v15, v2

    .end local p2    # "scAddr":Ljava/lang/String;
    .local v2, "scAddr":Ljava/lang/String;
    goto :goto_14

    .line 280
    .end local v2    # "scAddr":Ljava/lang/String;
    .restart local p2    # "scAddr":Ljava/lang/String;
    :cond_10
    move-object/from16 v1, p8

    move-object/from16 v15, p2

    .line 284
    .end local p2    # "scAddr":Ljava/lang/String;
    .local v15, "scAddr":Ljava/lang/String;
    :goto_14
    iget-object v2, v0, Lcom/mediatek/internal/telephony/MtkSmsDispatchersController;->mImsSmsDispatcher:Lcom/android/internal/telephony/ImsSmsDispatcher;

    invoke-virtual {v2}, Lcom/android/internal/telephony/ImsSmsDispatcher;->isAvailable()Z

    move-result v2

    if-eqz v2, :cond_3b

    .line 285
    iget-object v2, v0, Lcom/mediatek/internal/telephony/MtkSmsDispatchersController;->mImsSmsDispatcher:Lcom/android/internal/telephony/ImsSmsDispatcher;

    check-cast v2, Lcom/mediatek/internal/telephony/MtkImsSmsDispatcher;

    move-object/from16 v3, p1

    move-object v4, v15

    move-object/from16 v5, p3

    move/from16 v6, p4

    move-object/from16 v7, p5

    move-object/from16 v8, p6

    move-object/from16 v9, p7

    move-object/from16 v10, p8

    move/from16 v11, p9

    move/from16 v12, p10

    move/from16 v13, p11

    move/from16 v14, p12

    invoke-virtual/range {v2 .. v14}, Lcom/mediatek/internal/telephony/MtkImsSmsDispatcher;->sendMultipartTextWithEncodingType(Ljava/lang/String;Ljava/lang/String;Ljava/util/ArrayList;ILjava/util/ArrayList;Ljava/util/ArrayList;Landroid/net/Uri;Ljava/lang/String;ZIZI)V

    goto :goto_7e

    .line 288
    :cond_3b
    invoke-virtual/range {p0 .. p0}, Lcom/mediatek/internal/telephony/MtkSmsDispatchersController;->isCdmaMo()Z

    move-result v2

    if-eqz v2, :cond_60

    .line 289
    iget-object v2, v0, Lcom/mediatek/internal/telephony/MtkSmsDispatchersController;->mCdmaDispatcher:Lcom/android/internal/telephony/SMSDispatcher;

    check-cast v2, Lcom/mediatek/internal/telephony/cdma/MtkCdmaSMSDispatcher;

    move-object/from16 v3, p1

    move-object v4, v15

    move-object/from16 v5, p3

    move/from16 v6, p4

    move-object/from16 v7, p5

    move-object/from16 v8, p6

    move-object/from16 v9, p7

    move-object/from16 v10, p8

    move/from16 v11, p9

    move/from16 v12, p10

    move/from16 v13, p11

    move/from16 v14, p12

    invoke-virtual/range {v2 .. v14}, Lcom/mediatek/internal/telephony/cdma/MtkCdmaSMSDispatcher;->sendMultipartTextWithEncodingType(Ljava/lang/String;Ljava/lang/String;Ljava/util/ArrayList;ILjava/util/ArrayList;Ljava/util/ArrayList;Landroid/net/Uri;Ljava/lang/String;ZIZI)V

    goto :goto_7e

    .line 293
    :cond_60
    iget-object v2, v0, Lcom/mediatek/internal/telephony/MtkSmsDispatchersController;->mGsmDispatcher:Lcom/android/internal/telephony/SMSDispatcher;

    check-cast v2, Lcom/mediatek/internal/telephony/gsm/MtkGsmSMSDispatcher;

    move-object/from16 v3, p1

    move-object v4, v15

    move-object/from16 v5, p3

    move/from16 v6, p4

    move-object/from16 v7, p5

    move-object/from16 v8, p6

    move-object/from16 v9, p7

    move-object/from16 v10, p8

    move/from16 v11, p9

    move/from16 v12, p10

    move/from16 v13, p11

    move/from16 v14, p12

    invoke-virtual/range {v2 .. v14}, Lcom/mediatek/internal/telephony/gsm/MtkGsmSMSDispatcher;->sendMultipartTextWithEncodingType(Ljava/lang/String;Ljava/lang/String;Ljava/util/ArrayList;ILjava/util/ArrayList;Ljava/util/ArrayList;Landroid/net/Uri;Ljava/lang/String;ZIZI)V

    .line 297
    :goto_7e
    return-void
.end method

.method protected blacklist sendTextWithEncodingType(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILandroid/app/PendingIntent;Landroid/app/PendingIntent;Landroid/net/Uri;Ljava/lang/String;ZIZI)V
    .registers 29
    .param p1, "destAddr"    # Ljava/lang/String;
    .param p2, "scAddr"    # Ljava/lang/String;
    .param p3, "text"    # Ljava/lang/String;
    .param p4, "encodingType"    # I
    .param p5, "sentIntent"    # Landroid/app/PendingIntent;
    .param p6, "deliveryIntent"    # Landroid/app/PendingIntent;
    .param p7, "messageUri"    # Landroid/net/Uri;
    .param p8, "callingPkg"    # Ljava/lang/String;
    .param p9, "persistMessage"    # Z
    .param p10, "priority"    # I
    .param p11, "expectMore"    # Z
    .param p12, "validityPeriod"    # I

    .line 230
    move-object/from16 v0, p0

    invoke-static/range {p2 .. p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_10

    .line 231
    move-object/from16 v1, p8

    invoke-virtual {v0, v1}, Lcom/mediatek/internal/telephony/MtkSmsDispatchersController;->getSmscAddressFromUSIMWithPhoneIdentity(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    move-object v15, v2

    .end local p2    # "scAddr":Ljava/lang/String;
    .local v2, "scAddr":Ljava/lang/String;
    goto :goto_14

    .line 230
    .end local v2    # "scAddr":Ljava/lang/String;
    .restart local p2    # "scAddr":Ljava/lang/String;
    :cond_10
    move-object/from16 v1, p8

    move-object/from16 v15, p2

    .line 234
    .end local p2    # "scAddr":Ljava/lang/String;
    .local v15, "scAddr":Ljava/lang/String;
    :goto_14
    iget-object v2, v0, Lcom/mediatek/internal/telephony/MtkSmsDispatchersController;->mImsSmsDispatcher:Lcom/android/internal/telephony/ImsSmsDispatcher;

    invoke-virtual {v2}, Lcom/android/internal/telephony/ImsSmsDispatcher;->isAvailable()Z

    move-result v2

    if-eqz v2, :cond_3b

    .line 235
    iget-object v2, v0, Lcom/mediatek/internal/telephony/MtkSmsDispatchersController;->mImsSmsDispatcher:Lcom/android/internal/telephony/ImsSmsDispatcher;

    check-cast v2, Lcom/mediatek/internal/telephony/MtkImsSmsDispatcher;

    move-object/from16 v3, p1

    move-object v4, v15

    move-object/from16 v5, p3

    move/from16 v6, p4

    move-object/from16 v7, p5

    move-object/from16 v8, p6

    move-object/from16 v9, p7

    move-object/from16 v10, p8

    move/from16 v11, p9

    move/from16 v12, p10

    move/from16 v13, p11

    move/from16 v14, p12

    invoke-virtual/range {v2 .. v14}, Lcom/mediatek/internal/telephony/MtkImsSmsDispatcher;->sendTextWithEncodingType(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILandroid/app/PendingIntent;Landroid/app/PendingIntent;Landroid/net/Uri;Ljava/lang/String;ZIZI)V

    goto :goto_7e

    .line 238
    :cond_3b
    invoke-virtual/range {p0 .. p0}, Lcom/mediatek/internal/telephony/MtkSmsDispatchersController;->isCdmaMo()Z

    move-result v2

    if-eqz v2, :cond_60

    .line 239
    iget-object v2, v0, Lcom/mediatek/internal/telephony/MtkSmsDispatchersController;->mCdmaDispatcher:Lcom/android/internal/telephony/SMSDispatcher;

    check-cast v2, Lcom/mediatek/internal/telephony/cdma/MtkCdmaSMSDispatcher;

    move-object/from16 v3, p1

    move-object v4, v15

    move-object/from16 v5, p3

    move/from16 v6, p4

    move-object/from16 v7, p5

    move-object/from16 v8, p6

    move-object/from16 v9, p7

    move-object/from16 v10, p8

    move/from16 v11, p9

    move/from16 v12, p10

    move/from16 v13, p11

    move/from16 v14, p12

    invoke-virtual/range {v2 .. v14}, Lcom/mediatek/internal/telephony/cdma/MtkCdmaSMSDispatcher;->sendTextWithEncodingType(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILandroid/app/PendingIntent;Landroid/app/PendingIntent;Landroid/net/Uri;Ljava/lang/String;ZIZI)V

    goto :goto_7e

    .line 243
    :cond_60
    iget-object v2, v0, Lcom/mediatek/internal/telephony/MtkSmsDispatchersController;->mGsmDispatcher:Lcom/android/internal/telephony/SMSDispatcher;

    check-cast v2, Lcom/mediatek/internal/telephony/gsm/MtkGsmSMSDispatcher;

    move-object/from16 v3, p1

    move-object v4, v15

    move-object/from16 v5, p3

    move/from16 v6, p4

    move-object/from16 v7, p5

    move-object/from16 v8, p6

    move-object/from16 v9, p7

    move-object/from16 v10, p8

    move/from16 v11, p9

    move/from16 v12, p10

    move/from16 v13, p11

    move/from16 v14, p12

    invoke-virtual/range {v2 .. v14}, Lcom/mediatek/internal/telephony/gsm/MtkGsmSMSDispatcher;->sendTextWithEncodingType(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILandroid/app/PendingIntent;Landroid/app/PendingIntent;Landroid/net/Uri;Ljava/lang/String;ZIZI)V

    .line 247
    :goto_7e
    return-void
.end method

.method protected blacklist setSmsMemoryStatus(Z)V
    .registers 3
    .param p1, "status"    # Z

    .line 318
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkSmsDispatchersController;->isCdmaMo()Z

    move-result v0

    if-eqz v0, :cond_7

    goto :goto_e

    .line 320
    :cond_7
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkSmsDispatchersController;->mGsmDispatcher:Lcom/android/internal/telephony/SMSDispatcher;

    check-cast v0, Lcom/mediatek/internal/telephony/gsm/MtkGsmSMSDispatcher;

    invoke-virtual {v0, p1}, Lcom/mediatek/internal/telephony/gsm/MtkGsmSMSDispatcher;->setSmsMemoryStatus(Z)V

    .line 322
    :goto_e
    return-void
.end method
