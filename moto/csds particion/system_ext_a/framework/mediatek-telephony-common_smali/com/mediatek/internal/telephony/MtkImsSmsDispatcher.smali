.class public Lcom/mediatek/internal/telephony/MtkImsSmsDispatcher;
.super Lcom/android/internal/telephony/ImsSmsDispatcher;
.source "MtkImsSmsDispatcher.java"


# static fields
.field private static final blacklist ENG:Z

.field private static final blacklist EVENT_SEND_SMS_AFTER_SET_LOC:I = 0x1e

.field private static final blacklist TAG:Ljava/lang/String; = "MtkImsSmsDispacher"

.field private static final blacklist TIME_SEND_SMS_AFTER_SET_LOC:I = 0x1388


# instance fields
.field private blacklist mEncodingType:Ljava/lang/ThreadLocal;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ThreadLocal<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist mImsSmsIntentReceiver:Landroid/content/BroadcastReceiver;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 2

    .line 112
    const-string v0, "eng"

    sget-object v1, Landroid/os/Build;->TYPE:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    sput-boolean v0, Lcom/mediatek/internal/telephony/MtkImsSmsDispatcher;->ENG:Z

    return-void
.end method

.method public constructor blacklist <init>(Lcom/android/internal/telephony/Phone;Lcom/android/internal/telephony/SmsDispatchersController;)V
    .registers 6
    .param p1, "phone"    # Lcom/android/internal/telephony/Phone;
    .param p2, "smsDispatchersController"    # Lcom/android/internal/telephony/SmsDispatchersController;

    .line 160
    new-instance v0, Lcom/mediatek/internal/telephony/MtkImsSmsDispatcher$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/mediatek/internal/telephony/MtkImsSmsDispatcher$$ExternalSyntheticLambda0;-><init>()V

    invoke-direct {p0, p1, p2, v0}, Lcom/android/internal/telephony/ImsSmsDispatcher;-><init>(Lcom/android/internal/telephony/Phone;Lcom/android/internal/telephony/SmsDispatchersController;Lcom/android/internal/telephony/ImsSmsDispatcher$FeatureConnectorFactory;)V

    .line 113
    new-instance v0, Lcom/mediatek/internal/telephony/MtkImsSmsDispatcher$1;

    invoke-direct {v0, p0}, Lcom/mediatek/internal/telephony/MtkImsSmsDispatcher$1;-><init>(Lcom/mediatek/internal/telephony/MtkImsSmsDispatcher;)V

    iput-object v0, p0, Lcom/mediatek/internal/telephony/MtkImsSmsDispatcher;->mEncodingType:Ljava/lang/ThreadLocal;

    .line 120
    new-instance v0, Lcom/mediatek/internal/telephony/MtkImsSmsDispatcher$2;

    invoke-direct {v0, p0}, Lcom/mediatek/internal/telephony/MtkImsSmsDispatcher$2;-><init>(Lcom/mediatek/internal/telephony/MtkImsSmsDispatcher;)V

    iput-object v0, p0, Lcom/mediatek/internal/telephony/MtkImsSmsDispatcher;->mImsSmsIntentReceiver:Landroid/content/BroadcastReceiver;

    .line 161
    const-string v0, "MtkImsSmsDispacher"

    const-string v1, "Created!"

    invoke-static {v0, v1}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 163
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 164
    .local v0, "filter":Landroid/content/IntentFilter;
    const-string v1, "com.android.ims.IMS_SERVICE_DOWN"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 165
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkImsSmsDispatcher;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkImsSmsDispatcher;->mImsSmsIntentReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v1, v2, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 166
    return-void
.end method

.method static synthetic blacklist access$000(Lcom/mediatek/internal/telephony/MtkImsSmsDispatcher;)Landroid/content/Context;
    .registers 2
    .param p0, "x0"    # Lcom/mediatek/internal/telephony/MtkImsSmsDispatcher;

    .line 103
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkImsSmsDispatcher;->mContext:Landroid/content/Context;

    return-object v0
.end method

.method private blacklist getNewSubmitPduTrackerGsm(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/android/internal/telephony/SmsHeader;ILandroid/app/PendingIntent;Landroid/app/PendingIntent;ZLjava/util/concurrent/atomic/AtomicInteger;Ljava/util/concurrent/atomic/AtomicBoolean;Landroid/net/Uri;Ljava/lang/String;IZII)Lcom/android/internal/telephony/SMSDispatcher$SmsTracker;
    .registers 41
    .param p1, "callingPackage"    # Ljava/lang/String;
    .param p2, "destinationAddress"    # Ljava/lang/String;
    .param p3, "scAddress"    # Ljava/lang/String;
    .param p4, "message"    # Ljava/lang/String;
    .param p5, "smsHeader"    # Lcom/android/internal/telephony/SmsHeader;
    .param p6, "encoding"    # I
    .param p7, "sentIntent"    # Landroid/app/PendingIntent;
    .param p8, "deliveryIntent"    # Landroid/app/PendingIntent;
    .param p9, "lastPart"    # Z
    .param p10, "unsentPartCount"    # Ljava/util/concurrent/atomic/AtomicInteger;
    .param p11, "anyPartFailed"    # Ljava/util/concurrent/atomic/AtomicBoolean;
    .param p12, "messageUri"    # Landroid/net/Uri;
    .param p13, "fullMessageText"    # Ljava/lang/String;
    .param p14, "priority"    # I
    .param p15, "expectMore"    # Z
    .param p16, "validityPeriod"    # I
    .param p17, "messageRef"    # I

    .line 511
    move-object/from16 v15, p5

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eqz p8, :cond_8

    move v7, v0

    goto :goto_9

    :cond_8
    move v7, v1

    .line 512
    :goto_9
    invoke-static/range {p5 .. p5}, Lcom/android/internal/telephony/SmsHeader;->toByteArray(Lcom/android/internal/telephony/SmsHeader;)[B

    move-result-object v8

    iget v10, v15, Lcom/android/internal/telephony/SmsHeader;->languageTable:I

    iget v11, v15, Lcom/android/internal/telephony/SmsHeader;->languageShiftTable:I

    .line 511
    const/4 v3, 0x0

    move-object/from16 v2, p0

    move-object/from16 v4, p3

    move-object/from16 v5, p2

    move-object/from16 v6, p4

    move/from16 v9, p6

    move/from16 v12, p16

    move/from16 v13, p17

    invoke-virtual/range {v2 .. v13}, Lcom/mediatek/internal/telephony/MtkImsSmsDispatcher;->getSubmitPdu(ZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Z[BIIIII)Lcom/android/internal/telephony/SmsMessageBase$SubmitPduBase;

    move-result-object v14

    .line 515
    .local v14, "pdu":Lcom/android/internal/telephony/SmsMessageBase$SubmitPduBase;
    if-eqz v14, :cond_6c

    .line 516
    move-object/from16 v11, p0

    move-object/from16 v10, p2

    move-object/from16 v9, p3

    move-object/from16 v8, p4

    invoke-virtual {v11, v10, v9, v8, v14}, Lcom/mediatek/internal/telephony/MtkImsSmsDispatcher;->getSmsTrackerMap(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/android/internal/telephony/SmsMessageBase$SubmitPduBase;)Ljava/util/HashMap;

    move-result-object v21

    .line 518
    .local v21, "map":Ljava/util/HashMap;
    nop

    .line 519
    invoke-virtual/range {p0 .. p0}, Lcom/mediatek/internal/telephony/MtkImsSmsDispatcher;->getFormat()Ljava/lang/String;

    move-result-object v5

    if-eqz p9, :cond_3f

    if-eqz p15, :cond_3c

    goto :goto_3f

    :cond_3c
    move/from16 v19, v1

    goto :goto_41

    :cond_3f
    :goto_3f
    move/from16 v19, v0

    .line 518
    :goto_41
    const/4 v12, 0x1

    const/4 v13, 0x1

    const/16 v16, 0x0

    const-wide/16 v17, 0x0

    const/16 v20, 0x0

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, v21

    move-object/from16 v3, p7

    move-object/from16 v4, p8

    move-object/from16 v6, p10

    move-object/from16 v7, p11

    move-object/from16 v8, p12

    move-object/from16 v9, p5

    move/from16 v10, v19

    move-object/from16 v11, p13

    move-object/from16 v22, v14

    .end local v14    # "pdu":Lcom/android/internal/telephony/SmsMessageBase$SubmitPduBase;
    .local v22, "pdu":Lcom/android/internal/telephony/SmsMessageBase$SubmitPduBase;
    move/from16 v14, p14

    move/from16 v15, p16

    move/from16 v19, p17

    invoke-virtual/range {v0 .. v20}, Lcom/mediatek/internal/telephony/MtkImsSmsDispatcher;->getSmsTracker(Ljava/lang/String;Ljava/util/HashMap;Landroid/app/PendingIntent;Landroid/app/PendingIntent;Ljava/lang/String;Ljava/util/concurrent/atomic/AtomicInteger;Ljava/util/concurrent/atomic/AtomicBoolean;Landroid/net/Uri;Lcom/android/internal/telephony/SmsHeader;ZLjava/lang/String;ZZIIZJIZ)Lcom/android/internal/telephony/SMSDispatcher$SmsTracker;

    move-result-object v0

    return-object v0

    .line 524
    .end local v21    # "map":Ljava/util/HashMap;
    .end local v22    # "pdu":Lcom/android/internal/telephony/SmsMessageBase$SubmitPduBase;
    .restart local v14    # "pdu":Lcom/android/internal/telephony/SmsMessageBase$SubmitPduBase;
    :cond_6c
    const-string v0, "MtkImsSmsDispacher"

    const-string v1, "getNewSubmitPduTrackerGsm: getSubmitPdu() returned null"

    invoke-static {v0, v1}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 525
    const/4 v0, 0x0

    return-object v0
.end method

.method private blacklist isLimitedService()Z
    .registers 2

    .line 628
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkImsSmsDispatcher;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getServiceState()Landroid/telephony/ServiceState;

    move-result-object v0

    invoke-virtual {v0}, Landroid/telephony/ServiceState;->isEmergencyOnly()Z

    move-result v0

    return v0
.end method


# virtual methods
.method protected blacklist getNewSubmitPduTracker(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/android/internal/telephony/SmsHeader;ILandroid/app/PendingIntent;Landroid/app/PendingIntent;ZLjava/util/concurrent/atomic/AtomicInteger;Ljava/util/concurrent/atomic/AtomicBoolean;Landroid/net/Uri;Ljava/lang/String;IZIJI)Lcom/android/internal/telephony/SMSDispatcher$SmsTracker;
    .registers 38
    .param p1, "callingPackage"    # Ljava/lang/String;
    .param p2, "destinationAddress"    # Ljava/lang/String;
    .param p3, "scAddress"    # Ljava/lang/String;
    .param p4, "message"    # Ljava/lang/String;
    .param p5, "smsHeader"    # Lcom/android/internal/telephony/SmsHeader;
    .param p6, "encoding"    # I
    .param p7, "sentIntent"    # Landroid/app/PendingIntent;
    .param p8, "deliveryIntent"    # Landroid/app/PendingIntent;
    .param p9, "lastPart"    # Z
    .param p10, "unsentPartCount"    # Ljava/util/concurrent/atomic/AtomicInteger;
    .param p11, "anyPartFailed"    # Ljava/util/concurrent/atomic/AtomicBoolean;
    .param p12, "messageUri"    # Landroid/net/Uri;
    .param p13, "fullMessageText"    # Ljava/lang/String;
    .param p14, "priority"    # I
    .param p15, "expectMore"    # Z
    .param p16, "validityPeriod"    # I
    .param p17, "messageId"    # J
    .param p19, "messageRef"    # I

    .line 248
    sget-boolean v0, Lcom/mediatek/internal/telephony/MtkImsSmsDispatcher;->ENG:Z

    if-eqz v0, :cond_b

    .line 249
    const-string v0, "MtkImsSmsDispacher"

    const-string v1, "getNewSubmitPduTracker w/ validity"

    invoke-static {v0, v1}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 252
    :cond_b
    invoke-virtual/range {p0 .. p0}, Lcom/mediatek/internal/telephony/MtkImsSmsDispatcher;->isCdmaMo()Z

    move-result v0

    if-eqz v0, :cond_16

    .line 253
    invoke-super/range {p0 .. p19}, Lcom/android/internal/telephony/ImsSmsDispatcher;->getNewSubmitPduTracker(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/android/internal/telephony/SmsHeader;ILandroid/app/PendingIntent;Landroid/app/PendingIntent;ZLjava/util/concurrent/atomic/AtomicInteger;Ljava/util/concurrent/atomic/AtomicBoolean;Landroid/net/Uri;Ljava/lang/String;IZIJI)Lcom/android/internal/telephony/SMSDispatcher$SmsTracker;

    move-result-object v0

    return-object v0

    .line 258
    :cond_16
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move-object/from16 v4, p4

    move-object/from16 v5, p5

    move/from16 v6, p6

    move-object/from16 v7, p7

    move-object/from16 v8, p8

    move/from16 v9, p9

    move-object/from16 v10, p10

    move-object/from16 v11, p11

    move-object/from16 v12, p12

    move-object/from16 v13, p13

    move/from16 v14, p14

    move/from16 v15, p15

    move/from16 v16, p16

    move/from16 v17, p19

    invoke-direct/range {v0 .. v17}, Lcom/mediatek/internal/telephony/MtkImsSmsDispatcher;->getNewSubmitPduTrackerGsm(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/android/internal/telephony/SmsHeader;ILandroid/app/PendingIntent;Landroid/app/PendingIntent;ZLjava/util/concurrent/atomic/AtomicInteger;Ljava/util/concurrent/atomic/AtomicBoolean;Landroid/net/Uri;Ljava/lang/String;IZII)Lcom/android/internal/telephony/SMSDispatcher$SmsTracker;

    move-result-object v0

    return-object v0
.end method

.method protected blacklist getSmsTracker(Ljava/lang/String;Ljava/util/HashMap;Landroid/app/PendingIntent;Landroid/app/PendingIntent;Ljava/lang/String;Landroid/net/Uri;ZLjava/lang/String;ZZZJI)Lcom/android/internal/telephony/SMSDispatcher$SmsTracker;
    .registers 36
    .param p1, "callingPackage"    # Ljava/lang/String;
    .param p3, "sentIntent"    # Landroid/app/PendingIntent;
    .param p4, "deliveryIntent"    # Landroid/app/PendingIntent;
    .param p5, "format"    # Ljava/lang/String;
    .param p6, "messageUri"    # Landroid/net/Uri;
    .param p7, "expectMore"    # Z
    .param p8, "fullMessageText"    # Ljava/lang/String;
    .param p9, "isText"    # Z
    .param p10, "persistMessage"    # Z
    .param p11, "isForVvm"    # Z
    .param p12, "messageId"    # J
    .param p14, "messageRef"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;",
            "Landroid/app/PendingIntent;",
            "Landroid/app/PendingIntent;",
            "Ljava/lang/String;",
            "Landroid/net/Uri;",
            "Z",
            "Ljava/lang/String;",
            "ZZZJI)",
            "Lcom/android/internal/telephony/SMSDispatcher$SmsTracker;"
        }
    .end annotation

    .local p2, "data":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/Object;>;"
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move-object/from16 v4, p4

    move-object/from16 v5, p5

    move-object/from16 v8, p6

    move/from16 v10, p7

    move-object/from16 v11, p8

    move/from16 v12, p9

    move/from16 v13, p10

    move/from16 v16, p11

    move-wide/from16 v17, p12

    move/from16 v19, p14

    .line 456
    const/4 v15, -0x1

    const/16 v20, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v9, 0x0

    const/4 v14, -0x1

    invoke-virtual/range {v0 .. v20}, Lcom/mediatek/internal/telephony/MtkImsSmsDispatcher;->getSmsTracker(Ljava/lang/String;Ljava/util/HashMap;Landroid/app/PendingIntent;Landroid/app/PendingIntent;Ljava/lang/String;Ljava/util/concurrent/atomic/AtomicInteger;Ljava/util/concurrent/atomic/AtomicBoolean;Landroid/net/Uri;Lcom/android/internal/telephony/SmsHeader;ZLjava/lang/String;ZZIIZJIZ)Lcom/android/internal/telephony/SMSDispatcher$SmsTracker;

    move-result-object v0

    return-object v0
.end method

.method protected blacklist getSubmitPdu(Ljava/lang/String;Ljava/lang/String;II[BZ)Lcom/android/internal/telephony/SmsMessageBase$SubmitPduBase;
    .registers 14
    .param p1, "scAddr"    # Ljava/lang/String;
    .param p2, "destAddr"    # Ljava/lang/String;
    .param p3, "destinationPort"    # I
    .param p4, "originalPort"    # I
    .param p5, "data"    # [B
    .param p6, "statusReportRequested"    # Z

    .line 139
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkImsSmsDispatcher;->isCdmaMo()Z

    move-result v0

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    move v4, p4

    move-object v5, p5

    move v6, p6

    invoke-static/range {v0 .. v6}, Lcom/mediatek/internal/telephony/util/MtkSMSDispatcherUtil;->getSubmitPdu(ZLjava/lang/String;Ljava/lang/String;II[BZ)Lcom/android/internal/telephony/SmsMessageBase$SubmitPduBase;

    move-result-object v0

    return-object v0
.end method

.method protected blacklist getSubmitPdu(Ljava/lang/String;Ljava/lang/String;[B[BZ)Lcom/android/internal/telephony/SmsMessageBase$SubmitPduBase;
    .registers 12
    .param p1, "scAddr"    # Ljava/lang/String;
    .param p2, "destAddr"    # Ljava/lang/String;
    .param p3, "data"    # [B
    .param p4, "smsHeader"    # [B
    .param p5, "statusReportRequested"    # Z

    .line 145
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkImsSmsDispatcher;->isCdmaMo()Z

    move-result v0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move v5, p5

    invoke-static/range {v0 .. v5}, Lcom/mediatek/internal/telephony/util/MtkSMSDispatcherUtil;->getSubmitPdu(ZLjava/lang/String;Ljava/lang/String;[B[BZ)Lcom/android/internal/telephony/SmsMessageBase$SubmitPduBase;

    move-result-object v0

    return-object v0
.end method

.method protected blacklist getSubmitPdu(ZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Z[BIIIII)Lcom/android/internal/telephony/SmsMessageBase$SubmitPduBase;
    .registers 23
    .param p1, "isCdma"    # Z
    .param p2, "scAddress"    # Ljava/lang/String;
    .param p3, "destinationAddress"    # Ljava/lang/String;
    .param p4, "message"    # Ljava/lang/String;
    .param p5, "statusReportRequested"    # Z
    .param p6, "header"    # [B
    .param p7, "encoding"    # I
    .param p8, "languageTable"    # I
    .param p9, "languageShiftTable"    # I
    .param p10, "validityPeriod"    # I
    .param p11, "messageRef"    # I

    .line 153
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkImsSmsDispatcher;->isCdmaMo()Z

    move-result v0

    move-object v1, p2

    move-object v2, p3

    move-object v3, p4

    move/from16 v4, p5

    move-object/from16 v5, p6

    move/from16 v6, p7

    move/from16 v7, p8

    move/from16 v8, p9

    move/from16 v9, p10

    move/from16 v10, p11

    invoke-static/range {v0 .. v10}, Lcom/mediatek/internal/telephony/util/MtkSMSDispatcherUtil;->getSubmitPdu(ZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Z[BIIIII)Lcom/android/internal/telephony/SmsMessageBase$SubmitPduBase;

    move-result-object v0

    return-object v0
.end method

.method public whitelist handleMessage(Landroid/os/Message;)V
    .registers 8
    .param p1, "msg"    # Landroid/os/Message;

    .line 530
    iget v0, p1, Landroid/os/Message;->what:I

    packed-switch v0, :pswitch_data_28

    .line 540
    invoke-super {p0, p1}, Lcom/android/internal/telephony/ImsSmsDispatcher;->handleMessage(Landroid/os/Message;)V

    goto :goto_26

    .line 532
    :pswitch_9
    const-string v0, "EVENT_SEND_SMS_AFTER_SET_LOC"

    const-string v1, "MtkImsSmsDispacher"

    invoke-static {v1, v0}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 533
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, [Lcom/android/internal/telephony/SMSDispatcher$SmsTracker;

    .line 534
    .local v0, "trackers":[Lcom/android/internal/telephony/SMSDispatcher$SmsTracker;
    array-length v2, v0

    const/4 v3, 0x0

    :goto_16
    if-ge v3, v2, :cond_25

    aget-object v4, v0, v3

    .line 535
    .local v4, "tracker":Lcom/android/internal/telephony/SMSDispatcher$SmsTracker;
    const-string v5, "send sms after seconds"

    invoke-static {v1, v5}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 536
    invoke-virtual {p0, v4}, Lcom/mediatek/internal/telephony/MtkImsSmsDispatcher;->sendSms(Lcom/android/internal/telephony/SMSDispatcher$SmsTracker;)V

    .line 534
    .end local v4    # "tracker":Lcom/android/internal/telephony/SMSDispatcher$SmsTracker;
    add-int/lit8 v3, v3, 0x1

    goto :goto_16

    .line 538
    :cond_25
    nop

    .line 542
    .end local v0    # "trackers":[Lcom/android/internal/telephony/SMSDispatcher$SmsTracker;
    :goto_26
    return-void

    nop

    :pswitch_data_28
    .packed-switch 0x1e
        :pswitch_9
    .end packed-switch
.end method

.method protected blacklist isEmergencySmsPossible()Z
    .registers 2

    .line 633
    invoke-super {p0}, Lcom/android/internal/telephony/ImsSmsDispatcher;->isEmergencySmsPossible()Z

    move-result v0

    if-nez v0, :cond_f

    invoke-direct {p0}, Lcom/mediatek/internal/telephony/MtkImsSmsDispatcher;->isLimitedService()Z

    move-result v0

    if-eqz v0, :cond_d

    goto :goto_f

    :cond_d
    const/4 v0, 0x0

    goto :goto_10

    :cond_f
    :goto_f
    const/4 v0, 0x1

    :goto_10
    return v0
.end method

.method protected blacklist onSendMultipartText(Ljava/lang/String;Ljava/lang/String;Ljava/util/ArrayList;Ljava/util/ArrayList;Ljava/util/ArrayList;Landroid/net/Uri;Ljava/lang/String;ZIZI[Lcom/android/internal/telephony/GsmAlphabet$TextEncodingDetails;)I
    .registers 22
    .param p1, "destAddr"    # Ljava/lang/String;
    .param p2, "scAddr"    # Ljava/lang/String;
    .param p6, "messageUri"    # Landroid/net/Uri;
    .param p7, "callingPkg"    # Ljava/lang/String;
    .param p8, "persistMessage"    # Z
    .param p9, "priority"    # I
    .param p10, "expectMore"    # Z
    .param p11, "validityPeriod"    # I
    .param p12, "encodingForParts"    # [Lcom/android/internal/telephony/GsmAlphabet$TextEncodingDetails;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/ArrayList<",
            "Landroid/app/PendingIntent;",
            ">;",
            "Ljava/util/ArrayList<",
            "Landroid/app/PendingIntent;",
            ">;",
            "Landroid/net/Uri;",
            "Ljava/lang/String;",
            "ZIZI[",
            "Lcom/android/internal/telephony/GsmAlphabet$TextEncodingDetails;",
            ")I"
        }
    .end annotation

    .line 427
    .local p3, "parts":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    .local p4, "sentIntents":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/app/PendingIntent;>;"
    .local p5, "deliveryIntents":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/app/PendingIntent;>;"
    move-object v0, p0

    iget-object v1, v0, Lcom/mediatek/internal/telephony/MtkImsSmsDispatcher;->mEncodingType:Ljava/lang/ThreadLocal;

    invoke-virtual {v1}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 428
    .local v1, "encodingType":I
    const-string v2, "MtkImsSmsDispacher"

    if-nez v1, :cond_2d

    .line 429
    invoke-super/range {p0 .. p12}, Lcom/android/internal/telephony/ImsSmsDispatcher;->onSendMultipartText(Ljava/lang/String;Ljava/lang/String;Ljava/util/ArrayList;Ljava/util/ArrayList;Ljava/util/ArrayList;Landroid/net/Uri;Ljava/lang/String;ZIZI[Lcom/android/internal/telephony/GsmAlphabet$TextEncodingDetails;)I

    move-result v1

    .line 432
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "onSendMultipartText encoding = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    move-object v5, p3

    goto :goto_74

    .line 434
    :cond_2d
    invoke-virtual {p3}, Ljava/util/ArrayList;->size()I

    move-result v3

    .line 435
    .local v3, "msgCount":I
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_32
    if-ge v4, v3, :cond_73

    .line 436
    nop

    .line 437
    move-object v5, p3

    invoke-virtual {p3, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/CharSequence;

    .line 436
    const/4 v7, 0x0

    invoke-static {v7, v6, v7}, Lcom/android/internal/telephony/util/SMSDispatcherUtil;->calculateLength(ZLjava/lang/CharSequence;Z)Lcom/android/internal/telephony/GsmAlphabet$TextEncodingDetails;

    move-result-object v6

    .line 438
    .local v6, "details":Lcom/android/internal/telephony/GsmAlphabet$TextEncodingDetails;
    iget v7, v6, Lcom/android/internal/telephony/GsmAlphabet$TextEncodingDetails;->codeUnitSize:I

    if-eq v1, v7, :cond_6e

    if-eqz v1, :cond_4a

    const/4 v7, 0x1

    if-ne v1, v7, :cond_6e

    .line 441
    :cond_4a
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "[enc conflict between details["

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    iget v8, v6, Lcom/android/internal/telephony/GsmAlphabet$TextEncodingDetails;->codeUnitSize:I

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, "] and encoding "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v2, v7}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 443
    iput v1, v6, Lcom/android/internal/telephony/GsmAlphabet$TextEncodingDetails;->codeUnitSize:I

    .line 445
    :cond_6e
    aput-object v6, p12, v4

    .line 435
    .end local v6    # "details":Lcom/android/internal/telephony/GsmAlphabet$TextEncodingDetails;
    add-int/lit8 v4, v4, 0x1

    goto :goto_32

    :cond_73
    move-object v5, p3

    .line 448
    .end local v3    # "msgCount":I
    .end local v4    # "i":I
    :goto_74
    return v1
.end method

.method protected blacklist onSendText(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLandroid/net/Uri;Ljava/lang/String;ZIZII)Lcom/android/internal/telephony/SmsMessageBase$SubmitPduBase;
    .registers 28
    .param p1, "scAddr"    # Ljava/lang/String;
    .param p2, "destAddr"    # Ljava/lang/String;
    .param p3, "text"    # Ljava/lang/String;
    .param p4, "statusReportRequested"    # Z
    .param p5, "messageUri"    # Landroid/net/Uri;
    .param p6, "callingPkg"    # Ljava/lang/String;
    .param p7, "persistMessage"    # Z
    .param p8, "priority"    # I
    .param p9, "expectMore"    # Z
    .param p10, "validityPeriod"    # I
    .param p11, "messageRef"    # I

    .line 396
    move-object/from16 v12, p0

    iget-object v0, v12, Lcom/mediatek/internal/telephony/MtkImsSmsDispatcher;->mEncodingType:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v13

    .line 397
    .local v13, "encodingType":I
    if-nez v13, :cond_15

    .line 398
    invoke-super/range {p0 .. p11}, Lcom/android/internal/telephony/ImsSmsDispatcher;->onSendText(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLandroid/net/Uri;Ljava/lang/String;ZIZII)Lcom/android/internal/telephony/SmsMessageBase$SubmitPduBase;

    move-result-object v0

    return-object v0

    .line 402
    :cond_15
    const/4 v0, 0x0

    move-object/from16 v14, p3

    invoke-static {v0, v14, v0}, Lcom/android/internal/telephony/util/SMSDispatcherUtil;->calculateLength(ZLjava/lang/CharSequence;Z)Lcom/android/internal/telephony/GsmAlphabet$TextEncodingDetails;

    move-result-object v15

    .line 403
    .local v15, "details":Lcom/android/internal/telephony/GsmAlphabet$TextEncodingDetails;
    iget v8, v15, Lcom/android/internal/telephony/GsmAlphabet$TextEncodingDetails;->languageTable:I

    iget v9, v15, Lcom/android/internal/telephony/GsmAlphabet$TextEncodingDetails;->languageShiftTable:I

    const/4 v1, 0x0

    const/4 v6, 0x0

    move-object/from16 v0, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    move/from16 v5, p4

    move v7, v13

    move/from16 v10, p10

    move/from16 v11, p11

    invoke-virtual/range {v0 .. v11}, Lcom/mediatek/internal/telephony/MtkImsSmsDispatcher;->getSubmitPdu(ZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Z[BIIIII)Lcom/android/internal/telephony/SmsMessageBase$SubmitPduBase;

    move-result-object v0

    return-object v0
.end method

.method protected blacklist sendData(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;II[BLandroid/app/PendingIntent;Landroid/app/PendingIntent;)V
    .registers 19
    .param p1, "callingPackage"    # Ljava/lang/String;
    .param p2, "destAddr"    # Ljava/lang/String;
    .param p3, "scAddr"    # Ljava/lang/String;
    .param p4, "destPort"    # I
    .param p5, "originalPort"    # I
    .param p6, "data"    # [B
    .param p7, "sentIntent"    # Landroid/app/PendingIntent;
    .param p8, "deliveryIntent"    # Landroid/app/PendingIntent;

    .line 196
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkImsSmsDispatcher;->isCdmaMo()Z

    move-result v0

    if-nez v0, :cond_a

    .line 197
    invoke-virtual/range {p0 .. p8}, Lcom/mediatek/internal/telephony/MtkImsSmsDispatcher;->sendDataGsm(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;II[BLandroid/app/PendingIntent;Landroid/app/PendingIntent;)V

    goto :goto_19

    .line 201
    :cond_a
    const/4 v9, 0x0

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move v5, p4

    move-object/from16 v6, p6

    move-object/from16 v7, p7

    move-object/from16 v8, p8

    invoke-super/range {v1 .. v9}, Lcom/android/internal/telephony/ImsSmsDispatcher;->sendData(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I[BLandroid/app/PendingIntent;Landroid/app/PendingIntent;Z)V

    .line 204
    :goto_19
    return-void
.end method

.method protected blacklist sendDataGsm(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;II[BLandroid/app/PendingIntent;Landroid/app/PendingIntent;)V
    .registers 28
    .param p1, "callingPackage"    # Ljava/lang/String;
    .param p2, "destAddr"    # Ljava/lang/String;
    .param p3, "scAddr"    # Ljava/lang/String;
    .param p4, "destPort"    # I
    .param p5, "originalPort"    # I
    .param p6, "data"    # [B
    .param p7, "sentIntent"    # Landroid/app/PendingIntent;
    .param p8, "deliveryIntent"    # Landroid/app/PendingIntent;

    .line 294
    move-object/from16 v15, p0

    const-string v0, "sendData: enter"

    const-string v7, "MtkImsSmsDispacher"

    invoke-static {v7, v0}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 295
    const/4 v14, 0x1

    if-eqz p8, :cond_e

    move v6, v14

    goto :goto_10

    :cond_e
    const/4 v0, 0x0

    move v6, v0

    :goto_10
    move-object/from16 v0, p0

    move-object/from16 v1, p3

    move-object/from16 v2, p2

    move/from16 v3, p4

    move/from16 v4, p5

    move-object/from16 v5, p6

    invoke-virtual/range {v0 .. v6}, Lcom/mediatek/internal/telephony/MtkImsSmsDispatcher;->getSubmitPdu(Ljava/lang/String;Ljava/lang/String;II[BZ)Lcom/android/internal/telephony/SmsMessageBase$SubmitPduBase;

    move-result-object v16

    .line 297
    .local v16, "pdu":Lcom/android/internal/telephony/SmsMessageBase$SubmitPduBase;
    if-eqz v16, :cond_5c

    .line 298
    move-object/from16 v0, p0

    move-object/from16 v1, p2

    move-object/from16 v2, p3

    move/from16 v3, p4

    move-object/from16 v4, p6

    move-object/from16 v5, v16

    invoke-virtual/range {v0 .. v5}, Lcom/mediatek/internal/telephony/MtkImsSmsDispatcher;->getSmsTrackerMap(Ljava/lang/String;Ljava/lang/String;I[BLcom/android/internal/telephony/SmsMessageBase$SubmitPduBase;)Ljava/util/HashMap;

    move-result-object v17

    .line 299
    .local v17, "map":Ljava/util/HashMap;
    invoke-virtual/range {p0 .. p0}, Lcom/mediatek/internal/telephony/MtkImsSmsDispatcher;->nextMessageRef()I

    move-result v18

    .line 300
    .local v18, "messageRef":I
    nop

    .line 301
    invoke-virtual/range {p0 .. p0}, Lcom/mediatek/internal/telephony/MtkImsSmsDispatcher;->getFormat()Ljava/lang/String;

    move-result-object v5

    .line 300
    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x1

    const/4 v11, 0x0

    const-wide/16 v12, 0x0

    move-object/from16 v1, p1

    move-object/from16 v2, v17

    move-object/from16 v3, p7

    move-object/from16 v4, p8

    move/from16 v14, v18

    invoke-virtual/range {v0 .. v14}, Lcom/mediatek/internal/telephony/MtkImsSmsDispatcher;->getSmsTracker(Ljava/lang/String;Ljava/util/HashMap;Landroid/app/PendingIntent;Landroid/app/PendingIntent;Ljava/lang/String;Landroid/net/Uri;ZLjava/lang/String;ZZZJI)Lcom/android/internal/telephony/SMSDispatcher$SmsTracker;

    move-result-object v0

    .line 305
    .local v0, "tracker":Lcom/android/internal/telephony/SMSDispatcher$SmsTracker;
    const/4 v1, 0x1

    invoke-virtual {v15, v1, v0}, Lcom/mediatek/internal/telephony/MtkImsSmsDispatcher;->sendSmsByCarrierApp(ZLcom/android/internal/telephony/SMSDispatcher$SmsTracker;)Z

    move-result v1

    if-nez v1, :cond_5b

    .line 306
    invoke-virtual {v15, v0}, Lcom/mediatek/internal/telephony/MtkImsSmsDispatcher;->sendSubmitPdu(Lcom/android/internal/telephony/SMSDispatcher$SmsTracker;)V

    .line 308
    .end local v0    # "tracker":Lcom/android/internal/telephony/SMSDispatcher$SmsTracker;
    .end local v17    # "map":Ljava/util/HashMap;
    .end local v18    # "messageRef":I
    :cond_5b
    goto :goto_61

    .line 309
    :cond_5c
    const-string v0, "sendData(): getSubmitPdu() returned null"

    invoke-static {v7, v0}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 311
    :goto_61
    return-void
.end method

.method public blacklist sendMultipartDataGsm(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/util/ArrayList;Ljava/util/ArrayList;Ljava/util/ArrayList;)V
    .registers 40
    .param p1, "callingPackage"    # Ljava/lang/String;
    .param p2, "destAddr"    # Ljava/lang/String;
    .param p3, "scAddr"    # Ljava/lang/String;
    .param p4, "destPort"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "I",
            "Ljava/util/ArrayList<",
            "Lcom/android/internal/telephony/SmsRawData;",
            ">;",
            "Ljava/util/ArrayList<",
            "Landroid/app/PendingIntent;",
            ">;",
            "Ljava/util/ArrayList<",
            "Landroid/app/PendingIntent;",
            ">;)V"
        }
    .end annotation

    .line 318
    .local p5, "data":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/internal/telephony/SmsRawData;>;"
    .local p6, "sentIntents":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/app/PendingIntent;>;"
    .local p7, "deliveryIntents":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/app/PendingIntent;>;"
    move-object/from16 v15, p0

    move-object/from16 v14, p5

    move-object/from16 v12, p6

    move-object/from16 v13, p7

    const-string v11, "MtkImsSmsDispacher"

    if-nez v14, :cond_12

    .line 319
    const-string v0, "Cannot send multipart data when data is null!"

    invoke-static {v11, v0}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 320
    return-void

    .line 323
    :cond_12
    invoke-static {}, Lcom/mediatek/internal/telephony/MtkImsSmsDispatcher;->getNextConcatenatedRef()I

    move-result v0

    and-int/lit16 v10, v0, 0xff

    .line 324
    .local v10, "refNumber":I
    invoke-virtual/range {p5 .. p5}, Ljava/util/ArrayList;->size()I

    move-result v9

    .line 326
    .local v9, "msgCount":I
    new-array v8, v9, [Lcom/android/internal/telephony/SMSDispatcher$SmsTracker;

    .line 328
    .local v8, "trackers":[Lcom/android/internal/telephony/SMSDispatcher$SmsTracker;
    const/4 v0, 0x0

    move v7, v0

    .local v7, "i":I
    :goto_20
    const/4 v0, 0x0

    const/4 v1, 0x1

    if-ge v7, v9, :cond_e9

    .line 329
    add-int/lit8 v2, v7, 0x1

    move/from16 v6, p4

    invoke-static {v6, v10, v2, v9}, Lcom/mediatek/internal/telephony/MtkSmsHeader;->getSubmitPduHeader(IIII)[B

    move-result-object v16

    .line 332
    .local v16, "smsHeader":[B
    const/4 v2, 0x0

    .line 333
    .local v2, "sentIntent":Landroid/app/PendingIntent;
    if-eqz v12, :cond_3f

    invoke-virtual/range {p6 .. p6}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-le v3, v7, :cond_3f

    .line 334
    invoke-virtual {v12, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    move-object v2, v3

    check-cast v2, Landroid/app/PendingIntent;

    move-object/from16 v17, v2

    goto :goto_41

    .line 337
    :cond_3f
    move-object/from16 v17, v2

    .end local v2    # "sentIntent":Landroid/app/PendingIntent;
    .local v17, "sentIntent":Landroid/app/PendingIntent;
    :goto_41
    const/4 v2, 0x0

    .line 338
    .local v2, "deliveryIntent":Landroid/app/PendingIntent;
    if-eqz v13, :cond_54

    invoke-virtual/range {p7 .. p7}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-le v3, v7, :cond_54

    .line 339
    invoke-virtual {v13, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    move-object v2, v3

    check-cast v2, Landroid/app/PendingIntent;

    move-object/from16 v18, v2

    goto :goto_56

    .line 342
    :cond_54
    move-object/from16 v18, v2

    .end local v2    # "deliveryIntent":Landroid/app/PendingIntent;
    .local v18, "deliveryIntent":Landroid/app/PendingIntent;
    :goto_56
    nop

    .line 343
    invoke-virtual {v14, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/internal/telephony/SmsRawData;

    invoke-virtual {v2}, Lcom/android/internal/telephony/SmsRawData;->getBytes()[B

    move-result-object v3

    if-eqz v18, :cond_65

    move v5, v1

    goto :goto_66

    :cond_65
    move v5, v0

    .line 342
    :goto_66
    move-object/from16 v0, p0

    move-object/from16 v1, p3

    move-object/from16 v2, p2

    move-object/from16 v4, v16

    invoke-virtual/range {v0 .. v5}, Lcom/mediatek/internal/telephony/MtkImsSmsDispatcher;->getSubmitPdu(Ljava/lang/String;Ljava/lang/String;[B[BZ)Lcom/android/internal/telephony/SmsMessageBase$SubmitPduBase;

    move-result-object v19

    .line 344
    .local v19, "pdus":Lcom/android/internal/telephony/SmsMessageBase$SubmitPduBase;
    if-eqz v19, :cond_df

    .line 345
    invoke-virtual {v14, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/internal/telephony/SmsRawData;

    invoke-virtual {v0}, Lcom/android/internal/telephony/SmsRawData;->getBytes()[B

    move-result-object v4

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    move-object/from16 v2, p3

    move/from16 v3, p4

    move-object/from16 v5, v19

    invoke-virtual/range {v0 .. v5}, Lcom/mediatek/internal/telephony/MtkImsSmsDispatcher;->getSmsTrackerMap(Ljava/lang/String;Ljava/lang/String;I[BLcom/android/internal/telephony/SmsMessageBase$SubmitPduBase;)Ljava/util/HashMap;

    move-result-object v20

    .line 349
    .local v20, "map":Ljava/util/HashMap;
    invoke-virtual/range {p0 .. p0}, Lcom/mediatek/internal/telephony/MtkImsSmsDispatcher;->nextMessageRef()I

    move-result v21

    .line 350
    .local v21, "messageRef":I
    nop

    .line 351
    invoke-virtual/range {p0 .. p0}, Lcom/mediatek/internal/telephony/MtkImsSmsDispatcher;->getFormat()Ljava/lang/String;

    move-result-object v5

    const/16 v22, 0x0

    const-wide/16 v23, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x1

    move-object/from16 v1, p1

    move-object/from16 v2, v20

    move-object/from16 v3, v17

    move-object/from16 v4, v18

    move-object/from16 v6, v25

    move/from16 v25, v7

    .end local v7    # "i":I
    .local v25, "i":I
    move/from16 v7, v26

    move-object/from16 v30, v8

    .end local v8    # "trackers":[Lcom/android/internal/telephony/SMSDispatcher$SmsTracker;
    .local v30, "trackers":[Lcom/android/internal/telephony/SMSDispatcher$SmsTracker;
    move-object/from16 v8, v27

    move/from16 v26, v9

    .end local v9    # "msgCount":I
    .local v26, "msgCount":I
    move/from16 v9, v28

    move/from16 v27, v10

    .end local v10    # "refNumber":I
    .local v27, "refNumber":I
    move/from16 v10, v29

    move-object/from16 v31, v11

    move/from16 v11, v22

    move-wide/from16 v12, v23

    move/from16 v14, v21

    invoke-virtual/range {v0 .. v14}, Lcom/mediatek/internal/telephony/MtkImsSmsDispatcher;->getSmsTracker(Ljava/lang/String;Ljava/util/HashMap;Landroid/app/PendingIntent;Landroid/app/PendingIntent;Ljava/lang/String;Landroid/net/Uri;ZLjava/lang/String;ZZZJI)Lcom/android/internal/telephony/SMSDispatcher$SmsTracker;

    move-result-object v0

    move-object/from16 v2, v30

    .end local v30    # "trackers":[Lcom/android/internal/telephony/SMSDispatcher$SmsTracker;
    .local v2, "trackers":[Lcom/android/internal/telephony/SMSDispatcher$SmsTracker;
    aput-object v0, v2, v25

    .line 355
    .end local v20    # "map":Ljava/util/HashMap;
    .end local v21    # "messageRef":I
    nop

    .line 328
    .end local v16    # "smsHeader":[B
    .end local v17    # "sentIntent":Landroid/app/PendingIntent;
    .end local v18    # "deliveryIntent":Landroid/app/PendingIntent;
    .end local v19    # "pdus":Lcom/android/internal/telephony/SmsMessageBase$SubmitPduBase;
    add-int/lit8 v7, v25, 0x1

    move-object/from16 v14, p5

    move-object/from16 v12, p6

    move-object/from16 v13, p7

    move-object v8, v2

    move/from16 v9, v26

    move/from16 v10, v27

    move-object/from16 v11, v31

    .end local v25    # "i":I
    .restart local v7    # "i":I
    goto/16 :goto_20

    .line 356
    .end local v2    # "trackers":[Lcom/android/internal/telephony/SMSDispatcher$SmsTracker;
    .end local v26    # "msgCount":I
    .end local v27    # "refNumber":I
    .restart local v8    # "trackers":[Lcom/android/internal/telephony/SMSDispatcher$SmsTracker;
    .restart local v9    # "msgCount":I
    .restart local v10    # "refNumber":I
    .restart local v16    # "smsHeader":[B
    .restart local v17    # "sentIntent":Landroid/app/PendingIntent;
    .restart local v18    # "deliveryIntent":Landroid/app/PendingIntent;
    .restart local v19    # "pdus":Lcom/android/internal/telephony/SmsMessageBase$SubmitPduBase;
    :cond_df
    move-object/from16 v31, v11

    const-string v0, "sendMultipartDataGsm(): getSubmitPdu() returned null"

    move-object/from16 v3, v31

    invoke-static {v3, v0}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 357
    return-void

    .line 328
    .end local v16    # "smsHeader":[B
    .end local v17    # "sentIntent":Landroid/app/PendingIntent;
    .end local v18    # "deliveryIntent":Landroid/app/PendingIntent;
    .end local v19    # "pdus":Lcom/android/internal/telephony/SmsMessageBase$SubmitPduBase;
    :cond_e9
    move/from16 v25, v7

    move-object v2, v8

    move/from16 v26, v9

    move/from16 v27, v10

    move-object v3, v11

    .line 361
    .end local v7    # "i":I
    .end local v8    # "trackers":[Lcom/android/internal/telephony/SMSDispatcher$SmsTracker;
    .end local v9    # "msgCount":I
    .end local v10    # "refNumber":I
    .restart local v2    # "trackers":[Lcom/android/internal/telephony/SMSDispatcher$SmsTracker;
    .restart local v26    # "msgCount":I
    .restart local v27    # "refNumber":I
    array-length v4, v2

    if-eqz v4, :cond_113

    aget-object v4, v2, v0

    if-nez v4, :cond_f9

    goto :goto_113

    .line 367
    :cond_f9
    array-length v4, v2

    :goto_fa
    if-ge v0, v4, :cond_112

    aget-object v5, v2, v0

    .line 368
    .local v5, "tracker":Lcom/android/internal/telephony/SMSDispatcher$SmsTracker;
    if-eqz v5, :cond_10a

    .line 369
    invoke-virtual {v15, v1, v5}, Lcom/mediatek/internal/telephony/MtkImsSmsDispatcher;->sendSmsByCarrierApp(ZLcom/android/internal/telephony/SMSDispatcher$SmsTracker;)Z

    move-result v6

    if-nez v6, :cond_10f

    .line 370
    invoke-virtual {v15, v5}, Lcom/mediatek/internal/telephony/MtkImsSmsDispatcher;->sendSubmitPdu(Lcom/android/internal/telephony/SMSDispatcher$SmsTracker;)V

    goto :goto_10f

    .line 373
    :cond_10a
    const-string v6, "Null tracker."

    invoke-static {v3, v6}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 367
    .end local v5    # "tracker":Lcom/android/internal/telephony/SMSDispatcher$SmsTracker;
    :cond_10f
    :goto_10f
    add-int/lit8 v0, v0, 0x1

    goto :goto_fa

    .line 376
    :cond_112
    return-void

    .line 362
    :cond_113
    :goto_113
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Cannot send multipart data. trackers length = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    array-length v1, v2

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 364
    return-void
.end method

.method public blacklist sendMultipartTextWithEncodingType(Ljava/lang/String;Ljava/lang/String;Ljava/util/ArrayList;ILjava/util/ArrayList;Ljava/util/ArrayList;Landroid/net/Uri;Ljava/lang/String;ZIZI)V
    .registers 28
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

    .line 229
    .local p3, "parts":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    .local p5, "sentIntents":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/app/PendingIntent;>;"
    .local p6, "deliveryIntents":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/app/PendingIntent;>;"
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkImsSmsDispatcher;->isCdmaMo()Z

    move-result v0

    if-nez v0, :cond_a

    .line 230
    invoke-virtual/range {p0 .. p12}, Lcom/mediatek/internal/telephony/MtkImsSmsDispatcher;->sendMultipartTextWithEncodingTypeGsm(Ljava/lang/String;Ljava/lang/String;Ljava/util/ArrayList;ILjava/util/ArrayList;Ljava/util/ArrayList;Landroid/net/Uri;Ljava/lang/String;ZIZI)V

    goto :goto_26

    .line 235
    :cond_a
    const-wide/16 v13, 0x0

    move-object v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    move-object/from16 v5, p5

    move-object/from16 v6, p6

    move-object/from16 v7, p7

    move-object/from16 v8, p8

    move/from16 v9, p9

    move/from16 v10, p10

    move/from16 v11, p11

    move/from16 v12, p12

    invoke-virtual/range {v1 .. v14}, Lcom/mediatek/internal/telephony/MtkImsSmsDispatcher;->sendMultipartText(Ljava/lang/String;Ljava/lang/String;Ljava/util/ArrayList;Ljava/util/ArrayList;Ljava/util/ArrayList;Landroid/net/Uri;Ljava/lang/String;ZIZIJ)V

    .line 239
    :goto_26
    return-void
.end method

.method public blacklist sendMultipartTextWithEncodingTypeGsm(Ljava/lang/String;Ljava/lang/String;Ljava/util/ArrayList;ILjava/util/ArrayList;Ljava/util/ArrayList;Landroid/net/Uri;Ljava/lang/String;ZIZI)V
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

    .line 414
    .local p3, "parts":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    .local p5, "sentIntents":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/app/PendingIntent;>;"
    .local p6, "deliveryIntents":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/app/PendingIntent;>;"
    move-object/from16 v14, p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "sendMultipartTextWithEncodingType encoding = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move/from16 v15, p4

    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MtkImsSmsDispacher"

    invoke-static {v1, v0}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 415
    iget-object v0, v14, Lcom/mediatek/internal/telephony/MtkImsSmsDispatcher;->mEncodingType:Ljava/lang/ThreadLocal;

    invoke-static/range {p4 .. p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    .line 416
    const-wide/16 v12, 0x0

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move-object/from16 v4, p5

    move-object/from16 v5, p6

    move-object/from16 v6, p7

    move-object/from16 v7, p8

    move/from16 v8, p9

    move/from16 v9, p10

    move/from16 v10, p11

    move/from16 v11, p12

    invoke-virtual/range {v0 .. v13}, Lcom/mediatek/internal/telephony/MtkImsSmsDispatcher;->sendMultipartText(Ljava/lang/String;Ljava/lang/String;Ljava/util/ArrayList;Ljava/util/ArrayList;Ljava/util/ArrayList;Landroid/net/Uri;Ljava/lang/String;ZIZIJ)V

    .line 418
    iget-object v0, v14, Lcom/mediatek/internal/telephony/MtkImsSmsDispatcher;->mEncodingType:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->remove()V

    .line 419
    return-void
.end method

.method public blacklist sendRawPdu([Lcom/android/internal/telephony/SMSDispatcher$SmsTracker;)V
    .registers 12
    .param p1, "trackers"    # [Lcom/android/internal/telephony/SMSDispatcher$SmsTracker;

    .line 545
    const/4 v0, 0x0

    .line 546
    .local v0, "error":I
    const/4 v1, 0x0

    .line 547
    .local v1, "appInfo":Landroid/content/pm/PackageInfo;
    iget-boolean v2, p0, Lcom/mediatek/internal/telephony/MtkImsSmsDispatcher;->mSmsSendDisabled:Z

    const-string v3, "MtkImsSmsDispacher"

    const/4 v4, 0x0

    if-eqz v2, :cond_10

    .line 548
    const-string v2, "Device does not support sending sms."

    invoke-static {v3, v2}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 549
    const/4 v0, 0x4

    goto :goto_6e

    .line 551
    :cond_10
    array-length v2, p1

    move v5, v4

    :goto_12
    if-ge v5, v2, :cond_2c

    aget-object v6, p1, v5

    .line 552
    .local v6, "tracker":Lcom/android/internal/telephony/SMSDispatcher$SmsTracker;
    invoke-virtual {v6}, Lcom/android/internal/telephony/SMSDispatcher$SmsTracker;->getData()Ljava/util/HashMap;

    move-result-object v7

    const-string v8, "pdu"

    invoke-virtual {v7, v8}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    if-nez v7, :cond_29

    .line 553
    const-string v2, "Empty PDU"

    invoke-static {v3, v2}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 554
    const/4 v0, 0x3

    .line 555
    goto :goto_2c

    .line 551
    .end local v6    # "tracker":Lcom/android/internal/telephony/SMSDispatcher$SmsTracker;
    :cond_29
    add-int/lit8 v5, v5, 0x1

    goto :goto_12

    .line 559
    :cond_2c
    :goto_2c
    if-nez v0, :cond_6e

    .line 560
    aget-object v2, p1, v4

    iget v2, v2, Lcom/android/internal/telephony/SMSDispatcher$SmsTracker;->mUserId:I

    invoke-static {v2}, Landroid/os/UserHandle;->of(I)Landroid/os/UserHandle;

    move-result-object v2

    .line 561
    .local v2, "userHandle":Landroid/os/UserHandle;
    iget-object v5, p0, Lcom/mediatek/internal/telephony/MtkImsSmsDispatcher;->mContext:Landroid/content/Context;

    invoke-virtual {v5, v2, v4}, Landroid/content/Context;->createContextAsUser(Landroid/os/UserHandle;I)Landroid/content/Context;

    move-result-object v5

    invoke-virtual {v5}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v5

    .line 565
    .local v5, "pm":Landroid/content/pm/PackageManager;
    :try_start_40
    aget-object v6, p1, v4

    .line 567
    invoke-virtual {v6}, Lcom/android/internal/telephony/SMSDispatcher$SmsTracker;->getAppPackageName()Ljava/lang/String;

    move-result-object v6

    .line 566
    const/16 v7, 0x40

    invoke-virtual {v5, v6, v7}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v3
    :try_end_4c
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_40 .. :try_end_4c} :catch_4e

    move-object v1, v3

    .line 574
    goto :goto_6e

    .line 569
    :catch_4e
    move-exception v6

    .line 570
    .local v6, "e":Landroid/content/pm/PackageManager$NameNotFoundException;
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Can\'t get calling app package info: refusing to send SMS "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    .line 572
    invoke-virtual {p0, p1}, Lcom/mediatek/internal/telephony/MtkImsSmsDispatcher;->getMultiTrackermessageId([Lcom/android/internal/telephony/SMSDispatcher$SmsTracker;)J

    move-result-wide v8

    .line 571
    invoke-static {v8, v9}, Lcom/android/internal/telephony/SmsController;->formatCrossStackMessageId(J)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 570
    invoke-static {v3, v7}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 573
    const/4 v0, 0x1

    .line 578
    .end local v2    # "userHandle":Landroid/os/UserHandle;
    .end local v5    # "pm":Landroid/content/pm/PackageManager;
    .end local v6    # "e":Landroid/content/pm/PackageManager$NameNotFoundException;
    :cond_6e
    :goto_6e
    if-eqz v0, :cond_75

    .line 579
    const/4 v2, -0x1

    invoke-virtual {p0, p1, v0, v2}, Lcom/mediatek/internal/telephony/MtkImsSmsDispatcher;->handleSmsTrackersFailure([Lcom/android/internal/telephony/SMSDispatcher$SmsTracker;II)V

    .line 580
    return-void

    .line 586
    :cond_75
    invoke-virtual {p0, p1}, Lcom/mediatek/internal/telephony/MtkImsSmsDispatcher;->checkDestination([Lcom/android/internal/telephony/SMSDispatcher$SmsTracker;)Z

    move-result v2

    if-eqz v2, :cond_f3

    .line 588
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkImsSmsDispatcher;->mSmsDispatchersController:Lcom/android/internal/telephony/SmsDispatchersController;

    .line 589
    invoke-virtual {v2}, Lcom/android/internal/telephony/SmsDispatchersController;->getUsageMonitor()Lcom/android/internal/telephony/SmsUsageMonitor;

    move-result-object v2

    iget-object v3, v1, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    array-length v5, p1

    .line 590
    invoke-virtual {v2, v3, v5}, Lcom/android/internal/telephony/SmsUsageMonitor;->check(Ljava/lang/String;I)Z

    move-result v2

    if-nez v2, :cond_93

    .line 591
    const/4 v2, 0x4

    invoke-virtual {p0, v2, p1}, Lcom/mediatek/internal/telephony/MtkImsSmsDispatcher;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/mediatek/internal/telephony/MtkImsSmsDispatcher;->sendMessage(Landroid/os/Message;)Z

    .line 592
    return-void

    .line 595
    :cond_93
    const/4 v2, 0x0

    .line 596
    .local v2, "supportT911Location":Z
    const/4 v3, 0x0

    .line 597
    .local v3, "requestLocation":Z
    invoke-static {}, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->getInstance()Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;

    move-result-object v5

    if-eqz v5, :cond_d9

    .line 598
    invoke-static {}, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->getInstance()Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;

    move-result-object v5

    iget-object v6, p0, Lcom/mediatek/internal/telephony/MtkImsSmsDispatcher;->mPhone:Lcom/android/internal/telephony/Phone;

    .line 599
    invoke-virtual {v6}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result v6

    invoke-virtual {v5, v6}, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->isSupportT911Location(I)Z

    move-result v2

    .line 600
    if-eqz v2, :cond_d9

    .line 601
    iget-object v5, p0, Lcom/mediatek/internal/telephony/MtkImsSmsDispatcher;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    aget-object v6, p1, v4

    iget-object v6, v6, Lcom/android/internal/telephony/SMSDispatcher$SmsTracker;->mDestAddress:Ljava/lang/String;

    .line 602
    invoke-virtual {v5, v6}, Landroid/telephony/TelephonyManager;->isEmergencyNumber(Ljava/lang/String;)Z

    move-result v5

    .line 603
    .local v5, "isEmergencyNumber":Z
    invoke-static {}, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->getInstance()Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;

    move-result-object v6

    iget-object v7, p0, Lcom/mediatek/internal/telephony/MtkImsSmsDispatcher;->mPhone:Lcom/android/internal/telephony/Phone;

    .line 604
    invoke-virtual {v7}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result v7

    aget-object v8, p1, v4

    iget-object v8, v8, Lcom/android/internal/telephony/SMSDispatcher$SmsTracker;->mDestAddress:Ljava/lang/String;

    invoke-virtual {v6, v7, v8}, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->isTestEmergencyNumber(ILjava/lang/String;)Z

    move-result v6

    .line 605
    .local v6, "isTestEmergencyNumber":Z
    if-nez v5, :cond_cb

    if-eqz v6, :cond_d9

    .line 606
    :cond_cb
    invoke-static {}, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->getInstance()Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;

    move-result-object v7

    iget-object v8, p0, Lcom/mediatek/internal/telephony/MtkImsSmsDispatcher;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v8}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result v8

    invoke-virtual {v7, v8}, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->requestLocation(I)V

    .line 607
    const/4 v3, 0x1

    .line 612
    .end local v5    # "isEmergencyNumber":Z
    .end local v6    # "isTestEmergencyNumber":Z
    :cond_d9
    if-eqz v3, :cond_e7

    .line 613
    const/16 v5, 0x1e

    invoke-virtual {p0, v5, p1}, Lcom/mediatek/internal/telephony/MtkImsSmsDispatcher;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v5

    const-wide/16 v6, 0x1388

    invoke-virtual {p0, v5, v6, v7}, Lcom/mediatek/internal/telephony/MtkImsSmsDispatcher;->sendMessageDelayed(Landroid/os/Message;J)Z

    goto :goto_f3

    .line 616
    :cond_e7
    array-length v5, p1

    move v6, v4

    :goto_e9
    if-ge v6, v5, :cond_f3

    aget-object v7, p1, v6

    .line 617
    .local v7, "tracker":Lcom/android/internal/telephony/SMSDispatcher$SmsTracker;
    invoke-virtual {p0, v7}, Lcom/mediatek/internal/telephony/MtkImsSmsDispatcher;->sendSms(Lcom/android/internal/telephony/SMSDispatcher$SmsTracker;)V

    .line 616
    .end local v7    # "tracker":Lcom/android/internal/telephony/SMSDispatcher$SmsTracker;
    add-int/lit8 v6, v6, 0x1

    goto :goto_e9

    .line 622
    .end local v2    # "supportT911Location":Z
    .end local v3    # "requestLocation":Z
    :cond_f3
    :goto_f3
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkImsSmsDispatcher;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    aget-object v3, p1, v4

    iget-object v3, v3, Lcom/android/internal/telephony/SMSDispatcher$SmsTracker;->mDestAddress:Ljava/lang/String;

    invoke-virtual {v2, v3}, Landroid/telephony/TelephonyManager;->isEmergencyNumber(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_10b

    .line 623
    new-instance v2, Lcom/android/internal/telephony/AsyncEmergencyContactNotifier;

    iget-object v3, p0, Lcom/mediatek/internal/telephony/MtkImsSmsDispatcher;->mContext:Landroid/content/Context;

    invoke-direct {v2, v3}, Lcom/android/internal/telephony/AsyncEmergencyContactNotifier;-><init>(Landroid/content/Context;)V

    new-array v3, v4, [Ljava/lang/Void;

    invoke-virtual {v2, v3}, Lcom/android/internal/telephony/AsyncEmergencyContactNotifier;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    .line 625
    :cond_10b
    return-void
.end method

.method public blacklist sendTextWithEncodingType(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILandroid/app/PendingIntent;Landroid/app/PendingIntent;Landroid/net/Uri;Ljava/lang/String;ZIZI)V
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

    .line 211
    invoke-virtual/range {p0 .. p0}, Lcom/mediatek/internal/telephony/MtkImsSmsDispatcher;->isCdmaMo()Z

    move-result v0

    if-nez v0, :cond_a

    .line 212
    invoke-virtual/range {p0 .. p12}, Lcom/mediatek/internal/telephony/MtkImsSmsDispatcher;->sendTextWithEncodingTypeGsm(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILandroid/app/PendingIntent;Landroid/app/PendingIntent;Landroid/net/Uri;Ljava/lang/String;ZIZI)V

    goto :goto_28

    .line 217
    :cond_a
    const/4 v13, 0x0

    const-wide/16 v14, 0x0

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    move-object/from16 v5, p5

    move-object/from16 v6, p6

    move-object/from16 v7, p7

    move-object/from16 v8, p8

    move/from16 v9, p9

    move/from16 v10, p10

    move/from16 v11, p11

    move/from16 v12, p12

    invoke-virtual/range {v1 .. v15}, Lcom/mediatek/internal/telephony/MtkImsSmsDispatcher;->sendText(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/app/PendingIntent;Landroid/app/PendingIntent;Landroid/net/Uri;Ljava/lang/String;ZIZIZJ)V

    .line 222
    :goto_28
    return-void
.end method

.method public blacklist sendTextWithEncodingTypeGsm(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILandroid/app/PendingIntent;Landroid/app/PendingIntent;Landroid/net/Uri;Ljava/lang/String;ZIZI)V
    .registers 31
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

    .line 383
    move-object/from16 v15, p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "sendTextWithEncodingTypeGsm encoding = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move/from16 v13, p4

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MtkImsSmsDispacher"

    invoke-static {v1, v0}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 384
    iget-object v0, v15, Lcom/mediatek/internal/telephony/MtkImsSmsDispatcher;->mEncodingType:Ljava/lang/ThreadLocal;

    invoke-static/range {p4 .. p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    .line 385
    const/4 v12, 0x0

    const-wide/16 v16, 0x0

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move-object/from16 v4, p5

    move-object/from16 v5, p6

    move-object/from16 v6, p7

    move-object/from16 v7, p8

    move/from16 v8, p9

    move/from16 v9, p10

    move/from16 v10, p11

    move/from16 v11, p12

    move-wide/from16 v13, v16

    invoke-virtual/range {v0 .. v14}, Lcom/mediatek/internal/telephony/MtkImsSmsDispatcher;->sendText(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/app/PendingIntent;Landroid/app/PendingIntent;Landroid/net/Uri;Ljava/lang/String;ZIZIZJ)V

    .line 387
    iget-object v0, v15, Lcom/mediatek/internal/telephony/MtkImsSmsDispatcher;->mEncodingType:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->remove()V

    .line 388
    return-void
.end method
