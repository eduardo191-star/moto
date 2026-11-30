.class public Lcom/mediatek/internal/telephony/cdma/MtkCdmaSMSDispatcher;
.super Lcom/android/internal/telephony/cdma/CdmaSMSDispatcher;
.source "MtkCdmaSMSDispatcher.java"


# static fields
.field private static final blacklist ENG:Z

.field private static final blacklist EVENT_COPY_TEXT_MESSAGE_DONE:I = 0x6a

.field private static final blacklist RESULT_ERROR_RUIM_PLUG_OUT:I = 0x6b

.field private static final blacklist RESULT_ERROR_SUCCESS:I = 0x0

.field private static final blacklist TAG:Ljava/lang/String; = "MtkCdmaSMSDispatcher"

.field private static final blacklist VDBG:Z = false

.field private static final blacklist WAKE_LOCK_TIMEOUT:I = 0x1f4


# instance fields
.field private blacklist mCopied:Z

.field private blacklist mEncodingType:Ljava/lang/ThreadLocal;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ThreadLocal<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field protected blacklist mLock:Ljava/lang/Object;

.field private blacklist mOriginalPort:Ljava/lang/ThreadLocal;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ThreadLocal<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field protected blacklist mSuccess:Z


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 2

    .line 106
    const-string v0, "eng"

    sget-object v1, Landroid/os/Build;->TYPE:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    sput-boolean v0, Lcom/mediatek/internal/telephony/cdma/MtkCdmaSMSDispatcher;->ENG:Z

    return-void
.end method

.method public constructor blacklist <init>(Lcom/android/internal/telephony/Phone;Lcom/android/internal/telephony/SmsDispatchersController;)V
    .registers 5
    .param p1, "phone"    # Lcom/android/internal/telephony/Phone;
    .param p2, "smsDispatchersController"    # Lcom/android/internal/telephony/SmsDispatchersController;

    .line 132
    invoke-direct {p0, p1, p2}, Lcom/android/internal/telephony/cdma/CdmaSMSDispatcher;-><init>(Lcom/android/internal/telephony/Phone;Lcom/android/internal/telephony/SmsDispatchersController;)V

    .line 103
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/mediatek/internal/telephony/cdma/MtkCdmaSMSDispatcher;->mLock:Ljava/lang/Object;

    .line 104
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/mediatek/internal/telephony/cdma/MtkCdmaSMSDispatcher;->mCopied:Z

    .line 105
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/mediatek/internal/telephony/cdma/MtkCdmaSMSDispatcher;->mSuccess:Z

    .line 111
    new-instance v0, Lcom/mediatek/internal/telephony/cdma/MtkCdmaSMSDispatcher$1;

    invoke-direct {v0, p0}, Lcom/mediatek/internal/telephony/cdma/MtkCdmaSMSDispatcher$1;-><init>(Lcom/mediatek/internal/telephony/cdma/MtkCdmaSMSDispatcher;)V

    iput-object v0, p0, Lcom/mediatek/internal/telephony/cdma/MtkCdmaSMSDispatcher;->mOriginalPort:Ljava/lang/ThreadLocal;

    .line 118
    new-instance v0, Lcom/mediatek/internal/telephony/cdma/MtkCdmaSMSDispatcher$2;

    invoke-direct {v0, p0}, Lcom/mediatek/internal/telephony/cdma/MtkCdmaSMSDispatcher$2;-><init>(Lcom/mediatek/internal/telephony/cdma/MtkCdmaSMSDispatcher;)V

    iput-object v0, p0, Lcom/mediatek/internal/telephony/cdma/MtkCdmaSMSDispatcher;->mEncodingType:Ljava/lang/ThreadLocal;

    .line 133
    const-string v0, "MtkCdmaSMSDispatcher"

    const-string v1, "MtkCdmaSMSDispatcher created"

    invoke-static {v0, v1}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 134
    return-void
.end method

.method private blacklist isSimAbsent()Z
    .registers 6

    .line 474
    iget-object v0, p0, Lcom/mediatek/internal/telephony/cdma/MtkCdmaSMSDispatcher;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result v0

    invoke-static {v0}, Lcom/android/internal/telephony/PhoneFactory;->getPhone(I)Lcom/android/internal/telephony/Phone;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getIccCard()Lcom/android/internal/telephony/IccCard;

    move-result-object v0

    .line 476
    .local v0, "card":Lcom/android/internal/telephony/IccCard;
    if-nez v0, :cond_13

    .line 477
    sget-object v1, Lcom/android/internal/telephony/IccCardConstants$State;->UNKNOWN:Lcom/android/internal/telephony/IccCardConstants$State;

    .local v1, "state":Lcom/android/internal/telephony/IccCardConstants$State;
    goto :goto_17

    .line 479
    .end local v1    # "state":Lcom/android/internal/telephony/IccCardConstants$State;
    :cond_13
    invoke-virtual {v0}, Lcom/android/internal/telephony/IccCard;->getState()Lcom/android/internal/telephony/IccCardConstants$State;

    move-result-object v1

    .line 481
    .restart local v1    # "state":Lcom/android/internal/telephony/IccCardConstants$State;
    :goto_17
    sget-object v2, Lcom/android/internal/telephony/IccCardConstants$State;->ABSENT:Lcom/android/internal/telephony/IccCardConstants$State;

    if-eq v1, v2, :cond_22

    sget-object v2, Lcom/android/internal/telephony/IccCardConstants$State;->NOT_READY:Lcom/android/internal/telephony/IccCardConstants$State;

    if-ne v1, v2, :cond_20

    goto :goto_22

    :cond_20
    const/4 v2, 0x0

    goto :goto_23

    :cond_22
    :goto_22
    const/4 v2, 0x1

    .line 483
    .local v2, "ret":Z
    :goto_23
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "isSimAbsent state = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " ret="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "MtkCdmaSMSDispatcher"

    invoke-static {v4, v3}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 484
    return v2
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

    .line 226
    .local p3, "text":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/mediatek/internal/telephony/cdma/MtkCdmaSMSDispatcher;->mSuccess:Z

    .line 228
    invoke-interface {p3}, Ljava/util/List;->size()I

    move-result v1

    .line 229
    .local v1, "msgCount":I
    const-string v2, "MtkCdmaSMSDispatcher"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "copyTextMessageToIccCard status = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ", msgCount = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 230
    if-ge v1, v0, :cond_2c

    .line 231
    return v0

    .line 234
    :cond_2c
    const/4 v2, 0x1

    .line 235
    .local v2, "isDeliverPdu":Z
    if-eq p4, v0, :cond_4b

    const/4 v3, 0x3

    if-ne p4, v3, :cond_33

    goto :goto_4b

    .line 238
    :cond_33
    const/4 v3, 0x5

    if-eq p4, v3, :cond_42

    const/4 v3, 0x7

    if-ne p4, v3, :cond_3a

    goto :goto_42

    .line 242
    :cond_3a
    const-string v3, "MtkCdmaSMSDispatcher"

    const-string v4, "copyTextMessageToIccCard invalid status, default is deliver pdu"

    invoke-static {v3, v4}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 243
    return v0

    .line 239
    :cond_42
    :goto_42
    const-string v3, "MtkCdmaSMSDispatcher"

    const-string v4, "copyTextMessageToIccCard to encode submit pdu"

    invoke-static {v3, v4}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 240
    const/4 v2, 0x0

    goto :goto_53

    .line 236
    :cond_4b
    :goto_4b
    const-string v3, "MtkCdmaSMSDispatcher"

    const-string v4, "copyTextMessageToIccCard to encode deliver pdu"

    invoke-static {v3, v4}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 237
    const/4 v2, 0x1

    .line 246
    :goto_53
    if-nez v2, :cond_65

    invoke-static {p2}, Lcom/mediatek/internal/telephony/util/MtkSMSDispatcherUtil;->checkPhoneNumber(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_65

    .line 247
    const-string v0, "MtkCdmaSMSDispatcher"

    const-string v3, "copyTextMessageToIccCard invalid dest address"

    invoke-static {v0, v3}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 248
    const/16 v0, 0x8

    return v0

    .line 251
    :cond_65
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_66
    if-ge v3, v1, :cond_a2

    .line 252
    iget-boolean v4, p0, Lcom/mediatek/internal/telephony/cdma/MtkCdmaSMSDispatcher;->mSuccess:Z

    if-nez v4, :cond_6d

    .line 253
    return v0

    .line 255
    :cond_6d
    invoke-interface {p3, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-static {p2, v4, p5, p6}, Lcom/mediatek/internal/telephony/cdma/MtkSmsMessage;->createEfPdu(Ljava/lang/String;Ljava/lang/String;J)Lcom/android/internal/telephony/cdma/SmsMessage$SubmitPdu;

    move-result-object v4

    .line 256
    .local v4, "pdu":Lcom/android/internal/telephony/cdma/SmsMessage$SubmitPdu;
    if-eqz v4, :cond_a1

    .line 257
    iget-object v5, p0, Lcom/mediatek/internal/telephony/cdma/MtkCdmaSMSDispatcher;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    iget-object v6, v4, Lcom/android/internal/telephony/cdma/SmsMessage$SubmitPdu;->encodedMessage:[B

    .line 258
    const/16 v7, 0x6a

    invoke-virtual {p0, v7}, Lcom/mediatek/internal/telephony/cdma/MtkCdmaSMSDispatcher;->obtainMessage(I)Landroid/os/Message;

    move-result-object v7

    .line 257
    invoke-interface {v5, p4, v6, v7}, Lcom/android/internal/telephony/CommandsInterface;->writeSmsToRuim(I[BLandroid/os/Message;)V

    .line 262
    iget-object v5, p0, Lcom/mediatek/internal/telephony/cdma/MtkCdmaSMSDispatcher;->mLock:Ljava/lang/Object;

    monitor-enter v5

    .line 263
    const/4 v6, 0x0

    :try_start_8a
    iput-boolean v6, p0, Lcom/mediatek/internal/telephony/cdma/MtkCdmaSMSDispatcher;->mCopied:Z
    :try_end_8c
    .catchall {:try_start_8a .. :try_end_8c} :catchall_9e

    .line 265
    :goto_8c
    :try_start_8c
    iget-boolean v6, p0, Lcom/mediatek/internal/telephony/cdma/MtkCdmaSMSDispatcher;->mCopied:Z

    if-nez v6, :cond_96

    .line 266
    iget-object v6, p0, Lcom/mediatek/internal/telephony/cdma/MtkCdmaSMSDispatcher;->mLock:Ljava/lang/Object;

    invoke-virtual {v6}, Ljava/lang/Object;->wait()V
    :try_end_95
    .catch Ljava/lang/InterruptedException; {:try_start_8c .. :try_end_95} :catch_9b
    .catchall {:try_start_8c .. :try_end_95} :catchall_9e

    goto :goto_8c

    .line 270
    :cond_96
    nop

    .line 271
    :try_start_97
    monitor-exit v5

    .line 251
    .end local v4    # "pdu":Lcom/android/internal/telephony/cdma/SmsMessage$SubmitPdu;
    add-int/lit8 v3, v3, 0x1

    goto :goto_66

    .line 268
    .restart local v4    # "pdu":Lcom/android/internal/telephony/cdma/SmsMessage$SubmitPdu;
    :catch_9b
    move-exception v6

    .line 269
    .local v6, "e":Ljava/lang/InterruptedException;
    monitor-exit v5

    return v0

    .line 271
    .end local v6    # "e":Ljava/lang/InterruptedException;
    :catchall_9e
    move-exception v0

    monitor-exit v5
    :try_end_a0
    .catchall {:try_start_97 .. :try_end_a0} :catchall_9e

    throw v0

    .line 260
    :cond_a1
    return v0

    .line 273
    .end local v3    # "i":I
    .end local v4    # "pdu":Lcom/android/internal/telephony/cdma/SmsMessage$SubmitPdu;
    :cond_a2
    iget-boolean v3, p0, Lcom/mediatek/internal/telephony/cdma/MtkCdmaSMSDispatcher;->mSuccess:Z

    xor-int/2addr v0, v3

    return v0
.end method

.method public whitelist handleMessage(Landroid/os/Message;)V
    .registers 6
    .param p1, "msg"    # Landroid/os/Message;

    .line 434
    iget v0, p1, Landroid/os/Message;->what:I

    packed-switch v0, :pswitch_data_28

    .line 448
    invoke-super {p0, p1}, Lcom/android/internal/telephony/cdma/CdmaSMSDispatcher;->handleMessage(Landroid/os/Message;)V

    goto :goto_26

    .line 438
    :pswitch_9
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/os/AsyncResult;

    .line 439
    .local v0, "ar":Landroid/os/AsyncResult;
    iget-object v1, p0, Lcom/mediatek/internal/telephony/cdma/MtkCdmaSMSDispatcher;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 440
    :try_start_10
    iget-object v2, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    const/4 v3, 0x1

    if-nez v2, :cond_17

    move v2, v3

    goto :goto_18

    :cond_17
    const/4 v2, 0x0

    :goto_18
    iput-boolean v2, p0, Lcom/mediatek/internal/telephony/cdma/MtkCdmaSMSDispatcher;->mSuccess:Z

    .line 441
    iput-boolean v3, p0, Lcom/mediatek/internal/telephony/cdma/MtkCdmaSMSDispatcher;->mCopied:Z

    .line 442
    iget-object v2, p0, Lcom/mediatek/internal/telephony/cdma/MtkCdmaSMSDispatcher;->mLock:Ljava/lang/Object;

    invoke-virtual {v2}, Ljava/lang/Object;->notifyAll()V

    .line 443
    monitor-exit v1

    .line 444
    goto :goto_26

    .line 443
    :catchall_23
    move-exception v2

    monitor-exit v1
    :try_end_25
    .catchall {:try_start_10 .. :try_end_25} :catchall_23

    throw v2

    .line 450
    .end local v0    # "ar":Landroid/os/AsyncResult;
    :goto_26
    return-void

    nop

    :pswitch_data_28
    .packed-switch 0x6a
        :pswitch_9
    .end packed-switch
.end method

.method protected blacklist handleSendComplete(Landroid/os/AsyncResult;)V
    .registers 7
    .param p1, "ar"    # Landroid/os/AsyncResult;

    .line 454
    iget-object v0, p1, Landroid/os/AsyncResult;->userObj:Ljava/lang/Object;

    check-cast v0, Lcom/android/internal/telephony/SMSDispatcher$SmsTracker;

    .line 455
    .local v0, "tracker":Lcom/android/internal/telephony/SMSDispatcher$SmsTracker;
    iget-object v1, p1, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    if-eqz v1, :cond_42

    .line 456
    iget-object v1, p1, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    if-eqz v1, :cond_42

    .line 457
    iget-object v1, p1, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    check-cast v1, Lcom/android/internal/telephony/SmsResponse;

    iget v1, v1, Lcom/android/internal/telephony/SmsResponse;->mErrorCode:I

    .line 458
    .local v1, "errorCode":I
    const/16 v2, 0x6b

    const/4 v3, 0x1

    if-ne v1, v2, :cond_24

    .line 459
    const-string v2, "MtkCdmaSMSDispatcher"

    const-string v4, "RUIM card is plug out"

    invoke-static {v2, v4}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 460
    iget-object v2, p0, Lcom/mediatek/internal/telephony/cdma/MtkCdmaSMSDispatcher;->mContext:Landroid/content/Context;

    invoke-virtual {v0, v2, v3, v1}, Lcom/android/internal/telephony/SMSDispatcher$SmsTracker;->onFailed(Landroid/content/Context;II)V

    .line 461
    return-void

    .line 463
    :cond_24
    iget-object v2, p0, Lcom/mediatek/internal/telephony/cdma/MtkCdmaSMSDispatcher;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v2}, Lcom/android/internal/telephony/Phone;->getServiceState()Landroid/telephony/ServiceState;

    move-result-object v2

    invoke-virtual {v2}, Landroid/telephony/ServiceState;->getState()I

    move-result v2

    .line 464
    .local v2, "ss":I
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/cdma/MtkCdmaSMSDispatcher;->isIms()Z

    move-result v4

    if-nez v4, :cond_42

    if-eqz v2, :cond_42

    invoke-direct {p0}, Lcom/mediatek/internal/telephony/cdma/MtkCdmaSMSDispatcher;->isSimAbsent()Z

    move-result v4

    if-eqz v4, :cond_42

    .line 465
    iget-object v4, p0, Lcom/mediatek/internal/telephony/cdma/MtkCdmaSMSDispatcher;->mContext:Landroid/content/Context;

    invoke-virtual {v0, v4, v3, v1}, Lcom/android/internal/telephony/SMSDispatcher$SmsTracker;->onFailed(Landroid/content/Context;II)V

    .line 466
    return-void

    .line 470
    .end local v1    # "errorCode":I
    .end local v2    # "ss":I
    :cond_42
    invoke-super {p0, p1}, Lcom/android/internal/telephony/cdma/CdmaSMSDispatcher;->handleSendComplete(Landroid/os/AsyncResult;)V

    .line 471
    return-void
.end method

.method protected blacklist onSendData(Ljava/lang/String;Ljava/lang/String;I[BZI)Lcom/android/internal/telephony/SmsMessageBase$SubmitPduBase;
    .registers 14
    .param p1, "scAddr"    # Ljava/lang/String;
    .param p2, "destAddr"    # Ljava/lang/String;
    .param p3, "destPort"    # I
    .param p4, "data"    # [B
    .param p5, "statusReportRequested"    # Z
    .param p6, "messageRef"    # I

    .line 202
    iget-object v0, p0, Lcom/mediatek/internal/telephony/cdma/MtkCdmaSMSDispatcher;->mOriginalPort:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/4 v1, -0x1

    if-ne v0, v1, :cond_14

    .line 203
    invoke-super/range {p0 .. p6}, Lcom/android/internal/telephony/cdma/CdmaSMSDispatcher;->onSendData(Ljava/lang/String;Ljava/lang/String;I[BZI)Lcom/android/internal/telephony/SmsMessageBase$SubmitPduBase;

    move-result-object v0

    return-object v0

    .line 206
    :cond_14
    iget-object v0, p0, Lcom/mediatek/internal/telephony/cdma/MtkCdmaSMSDispatcher;->mOriginalPort:Ljava/lang/ThreadLocal;

    .line 207
    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v4

    .line 206
    move-object v1, p1

    move-object v2, p2

    move v3, p3

    move-object v5, p4

    move v6, p5

    invoke-static/range {v1 .. v6}, Lcom/mediatek/internal/telephony/cdma/MtkSmsMessage;->getSubmitPdu(Ljava/lang/String;Ljava/lang/String;II[BZ)Lcom/android/internal/telephony/cdma/SmsMessage$SubmitPdu;

    move-result-object v0

    return-object v0
.end method

.method protected blacklist onSendMultipartText(Ljava/lang/String;Ljava/lang/String;Ljava/util/ArrayList;Ljava/util/ArrayList;Ljava/util/ArrayList;Landroid/net/Uri;Ljava/lang/String;ZIZI[Lcom/android/internal/telephony/GsmAlphabet$TextEncodingDetails;)I
    .registers 20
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

    .line 413
    .local p3, "parts":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    .local p4, "sentIntents":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/app/PendingIntent;>;"
    .local p5, "deliveryIntents":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/app/PendingIntent;>;"
    move-object v0, p0

    iget-object v1, v0, Lcom/mediatek/internal/telephony/cdma/MtkCdmaSMSDispatcher;->mEncodingType:Ljava/lang/ThreadLocal;

    invoke-virtual {v1}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 414
    .local v1, "encodingType":I
    const/4 v2, 0x1

    if-eq v1, v2, :cond_1d

    const/4 v2, 0x2

    if-eq v1, v2, :cond_1d

    const/4 v2, 0x3

    if-ne v1, v2, :cond_17

    goto :goto_1d

    .line 425
    :cond_17
    invoke-super/range {p0 .. p12}, Lcom/android/internal/telephony/cdma/CdmaSMSDispatcher;->onSendMultipartText(Ljava/lang/String;Ljava/lang/String;Ljava/util/ArrayList;Ljava/util/ArrayList;Ljava/util/ArrayList;Landroid/net/Uri;Ljava/lang/String;ZIZI[Lcom/android/internal/telephony/GsmAlphabet$TextEncodingDetails;)I

    move-result v1

    move-object v4, p3

    goto :goto_3a

    .line 417
    :cond_1d
    :goto_1d
    invoke-virtual {p3}, Ljava/util/ArrayList;->size()I

    move-result v2

    .line 418
    .local v2, "msgCount":I
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_22
    if-ge v3, v2, :cond_38

    .line 419
    nop

    .line 420
    move-object v4, p3

    invoke-virtual {p3, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/CharSequence;

    const/4 v6, 0x0

    invoke-static {v5, v6, v1}, Lcom/mediatek/internal/telephony/cdma/MtkSmsMessage;->calculateLength(Ljava/lang/CharSequence;ZI)Lcom/android/internal/telephony/GsmAlphabet$TextEncodingDetails;

    move-result-object v5

    .line 421
    .local v5, "details":Lcom/android/internal/telephony/GsmAlphabet$TextEncodingDetails;
    iput v1, v5, Lcom/android/internal/telephony/GsmAlphabet$TextEncodingDetails;->codeUnitSize:I

    .line 422
    aput-object v5, p12, v3

    .line 418
    .end local v5    # "details":Lcom/android/internal/telephony/GsmAlphabet$TextEncodingDetails;
    add-int/lit8 v3, v3, 0x1

    goto :goto_22

    :cond_38
    move-object v4, p3

    .line 424
    .end local v2    # "msgCount":I
    .end local v3    # "i":I
    nop

    .line 429
    :goto_3a
    return v1
.end method

.method protected blacklist onSendText(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLandroid/net/Uri;Ljava/lang/String;ZIZII)Lcom/android/internal/telephony/SmsMessageBase$SubmitPduBase;
    .registers 23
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

    .line 340
    move-object v0, p0

    iget-object v1, v0, Lcom/mediatek/internal/telephony/cdma/MtkCdmaSMSDispatcher;->mEncodingType:Ljava/lang/ThreadLocal;

    invoke-virtual {v1}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 341
    .local v1, "encodingType":I
    const/4 v2, 0x1

    if-eq v1, v2, :cond_1c

    const/4 v2, 0x2

    if-eq v1, v2, :cond_1c

    const/4 v2, 0x3

    if-ne v1, v2, :cond_17

    goto :goto_1c

    .line 347
    :cond_17
    invoke-super/range {p0 .. p11}, Lcom/android/internal/telephony/cdma/CdmaSMSDispatcher;->onSendText(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLandroid/net/Uri;Ljava/lang/String;ZIZII)Lcom/android/internal/telephony/SmsMessageBase$SubmitPduBase;

    move-result-object v2

    return-object v2

    .line 344
    :cond_1c
    :goto_1c
    const/4 v6, 0x0

    const/4 v10, 0x1

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move v5, p4

    move v7, v1

    move/from16 v8, p10

    move/from16 v9, p8

    invoke-static/range {v2 .. v10}, Lcom/mediatek/internal/telephony/cdma/MtkSmsMessage;->getSubmitPdu(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLcom/android/internal/telephony/SmsHeader;IIIZ)Lcom/android/internal/telephony/cdma/SmsMessage$SubmitPdu;

    move-result-object v2

    return-object v2
.end method

.method public blacklist sendData(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;II[BLandroid/app/PendingIntent;Landroid/app/PendingIntent;)V
    .registers 19
    .param p1, "callingPackage"    # Ljava/lang/String;
    .param p2, "destAddr"    # Ljava/lang/String;
    .param p3, "scAddr"    # Ljava/lang/String;
    .param p4, "destPort"    # I
    .param p5, "originalPort"    # I
    .param p6, "data"    # [B
    .param p7, "sentIntent"    # Landroid/app/PendingIntent;
    .param p8, "deliveryIntent"    # Landroid/app/PendingIntent;

    .line 192
    move-object v9, p0

    iget-object v0, v9, Lcom/mediatek/internal/telephony/cdma/MtkCdmaSMSDispatcher;->mOriginalPort:Ljava/lang/ThreadLocal;

    invoke-static {p5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    .line 193
    const/4 v8, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move v4, p4

    move-object/from16 v5, p6

    move-object/from16 v6, p7

    move-object/from16 v7, p8

    invoke-virtual/range {v0 .. v8}, Lcom/mediatek/internal/telephony/cdma/MtkCdmaSMSDispatcher;->sendData(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I[BLandroid/app/PendingIntent;Landroid/app/PendingIntent;Z)V

    .line 195
    iget-object v0, v9, Lcom/mediatek/internal/telephony/cdma/MtkCdmaSMSDispatcher;->mOriginalPort:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->remove()V

    .line 196
    return-void
.end method

.method public blacklist sendMultipartTextWithEncodingType(Ljava/lang/String;Ljava/lang/String;Ljava/util/ArrayList;ILjava/util/ArrayList;Ljava/util/ArrayList;Landroid/net/Uri;Ljava/lang/String;ZIZI)V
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

    .line 400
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

    const-string v1, "MtkCdmaSMSDispatcher"

    invoke-static {v1, v0}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 401
    iget-object v0, v14, Lcom/mediatek/internal/telephony/cdma/MtkCdmaSMSDispatcher;->mEncodingType:Ljava/lang/ThreadLocal;

    invoke-static/range {p4 .. p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    .line 402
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

    invoke-virtual/range {v0 .. v13}, Lcom/mediatek/internal/telephony/cdma/MtkCdmaSMSDispatcher;->sendMultipartText(Ljava/lang/String;Ljava/lang/String;Ljava/util/ArrayList;Ljava/util/ArrayList;Ljava/util/ArrayList;Landroid/net/Uri;Ljava/lang/String;ZIZIJ)V

    .line 404
    iget-object v0, v14, Lcom/mediatek/internal/telephony/cdma/MtkCdmaSMSDispatcher;->mEncodingType:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->remove()V

    .line 405
    return-void
.end method

.method public blacklist sendSms(Lcom/android/internal/telephony/SMSDispatcher$SmsTracker;)V
    .registers 6
    .param p1, "tracker"    # Lcom/android/internal/telephony/SMSDispatcher$SmsTracker;

    .line 139
    iget-object v0, p0, Lcom/mediatek/internal/telephony/cdma/MtkCdmaSMSDispatcher;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getServiceState()Landroid/telephony/ServiceState;

    move-result-object v0

    invoke-virtual {v0}, Landroid/telephony/ServiceState;->getState()I

    move-result v0

    .line 141
    .local v0, "ss":I
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/cdma/MtkCdmaSMSDispatcher;->isIms()Z

    move-result v1

    if-nez v1, :cond_2a

    if-eqz v0, :cond_2a

    .line 149
    invoke-direct {p0}, Lcom/mediatek/internal/telephony/cdma/MtkCdmaSMSDispatcher;->isSimAbsent()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_20

    .line 150
    iget-object v1, p0, Lcom/mediatek/internal/telephony/cdma/MtkCdmaSMSDispatcher;->mContext:Landroid/content/Context;

    const/4 v3, 0x1

    invoke-virtual {p1, v1, v3, v2}, Lcom/android/internal/telephony/SMSDispatcher$SmsTracker;->onFailed(Landroid/content/Context;II)V

    goto :goto_29

    .line 152
    :cond_20
    iget-object v1, p0, Lcom/mediatek/internal/telephony/cdma/MtkCdmaSMSDispatcher;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/mediatek/internal/telephony/cdma/MtkCdmaSMSDispatcher;->getNotInServiceError(I)I

    move-result v3

    invoke-virtual {p1, v1, v3, v2}, Lcom/android/internal/telephony/SMSDispatcher$SmsTracker;->onFailed(Landroid/content/Context;II)V

    .line 155
    :goto_29
    return-void

    .line 157
    :cond_2a
    invoke-super {p0, p1}, Lcom/android/internal/telephony/cdma/CdmaSMSDispatcher;->sendSms(Lcom/android/internal/telephony/SMSDispatcher$SmsTracker;)V

    .line 158
    return-void
.end method

.method public blacklist sendTextWithEncodingType(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILandroid/app/PendingIntent;Landroid/app/PendingIntent;Landroid/net/Uri;Ljava/lang/String;ZIZI)V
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

    .line 327
    move-object/from16 v15, p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "sendTextWithEncodingType encoding = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move/from16 v13, p4

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MtkCdmaSMSDispatcher"

    invoke-static {v1, v0}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 328
    iget-object v0, v15, Lcom/mediatek/internal/telephony/cdma/MtkCdmaSMSDispatcher;->mEncodingType:Ljava/lang/ThreadLocal;

    invoke-static/range {p4 .. p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    .line 329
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

    invoke-virtual/range {v0 .. v14}, Lcom/mediatek/internal/telephony/cdma/MtkCdmaSMSDispatcher;->sendText(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/app/PendingIntent;Landroid/app/PendingIntent;Landroid/net/Uri;Ljava/lang/String;ZIZIZJ)V

    .line 331
    iget-object v0, v15, Lcom/mediatek/internal/telephony/cdma/MtkCdmaSMSDispatcher;->mEncodingType:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->remove()V

    .line 332
    return-void
.end method
