.class public Lcom/mediatek/internal/telephony/gsm/MtkGsmInboundSmsHandler;
.super Lcom/android/internal/telephony/gsm/GsmInboundSmsHandler;
.source "MtkGsmInboundSmsHandler.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mediatek/internal/telephony/gsm/MtkGsmInboundSmsHandler$MtkDefaultState;,
        Lcom/mediatek/internal/telephony/gsm/MtkGsmInboundSmsHandler$MtkStartupState;,
        Lcom/mediatek/internal/telephony/gsm/MtkGsmInboundSmsHandler$MtkIdleState;,
        Lcom/mediatek/internal/telephony/gsm/MtkGsmInboundSmsHandler$MtkDeliveringState;,
        Lcom/mediatek/internal/telephony/gsm/MtkGsmInboundSmsHandler$MtkWaitingState;
    }
.end annotation


# static fields
.field private static final blacklist EVENT_SMS_EINFO_EXTENSIONS:I = 0x2009

.field private static final blacklist TN_VALIDATION_FAILED:I = 0x2

.field private static final blacklist TN_VALIDATION_NOTHING:I = 0x0

.field private static final blacklist TN_VALIDATION_PASSED:I = 0x1


# instance fields
.field private blacklist mPAssertedIdentity:I

.field private blacklist mTag:Ljava/lang/String;


# direct methods
.method static bridge synthetic blacklist -$$Nest$mhandleSmsEInfoExtensions(Lcom/mediatek/internal/telephony/gsm/MtkGsmInboundSmsHandler;Landroid/os/AsyncResult;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/mediatek/internal/telephony/gsm/MtkGsmInboundSmsHandler;->handleSmsEInfoExtensions(Landroid/os/AsyncResult;)V

    return-void
.end method

.method public constructor blacklist <init>(Landroid/content/Context;Lcom/android/internal/telephony/SmsStorageMonitor;Lcom/android/internal/telephony/Phone;Landroid/os/Looper;)V
    .registers 9
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "storageMonitor"    # Lcom/android/internal/telephony/SmsStorageMonitor;
    .param p3, "phone"    # Lcom/android/internal/telephony/Phone;
    .param p4, "looper"    # Landroid/os/Looper;

    .line 128
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/internal/telephony/gsm/GsmInboundSmsHandler;-><init>(Landroid/content/Context;Lcom/android/internal/telephony/SmsStorageMonitor;Lcom/android/internal/telephony/Phone;Landroid/os/Looper;)V

    .line 113
    const-string v0, "MtkGsmInboundSmsHandler"

    iput-object v0, p0, Lcom/mediatek/internal/telephony/gsm/MtkGsmInboundSmsHandler;->mTag:Ljava/lang/String;

    .line 120
    const/4 v0, 0x0

    iput v0, p0, Lcom/mediatek/internal/telephony/gsm/MtkGsmInboundSmsHandler;->mPAssertedIdentity:I

    .line 131
    new-instance v0, Lcom/mediatek/internal/telephony/gsm/MtkGsmInboundSmsHandler$MtkDefaultState;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/mediatek/internal/telephony/gsm/MtkGsmInboundSmsHandler$MtkDefaultState;-><init>(Lcom/mediatek/internal/telephony/gsm/MtkGsmInboundSmsHandler;Lcom/mediatek/internal/telephony/gsm/MtkGsmInboundSmsHandler$MtkDefaultState-IA;)V

    iput-object v0, p0, Lcom/mediatek/internal/telephony/gsm/MtkGsmInboundSmsHandler;->mDefaultState:Lcom/android/internal/telephony/InboundSmsHandler$DefaultState;

    .line 132
    new-instance v0, Lcom/mediatek/internal/telephony/gsm/MtkGsmInboundSmsHandler$MtkStartupState;

    invoke-direct {v0, p0, v1}, Lcom/mediatek/internal/telephony/gsm/MtkGsmInboundSmsHandler$MtkStartupState;-><init>(Lcom/mediatek/internal/telephony/gsm/MtkGsmInboundSmsHandler;Lcom/mediatek/internal/telephony/gsm/MtkGsmInboundSmsHandler$MtkStartupState-IA;)V

    iput-object v0, p0, Lcom/mediatek/internal/telephony/gsm/MtkGsmInboundSmsHandler;->mStartupState:Lcom/android/internal/telephony/InboundSmsHandler$StartupState;

    .line 133
    new-instance v0, Lcom/mediatek/internal/telephony/gsm/MtkGsmInboundSmsHandler$MtkIdleState;

    invoke-direct {v0, p0, v1}, Lcom/mediatek/internal/telephony/gsm/MtkGsmInboundSmsHandler$MtkIdleState;-><init>(Lcom/mediatek/internal/telephony/gsm/MtkGsmInboundSmsHandler;Lcom/mediatek/internal/telephony/gsm/MtkGsmInboundSmsHandler$MtkIdleState-IA;)V

    iput-object v0, p0, Lcom/mediatek/internal/telephony/gsm/MtkGsmInboundSmsHandler;->mIdleState:Lcom/android/internal/telephony/InboundSmsHandler$IdleState;

    .line 134
    new-instance v0, Lcom/mediatek/internal/telephony/gsm/MtkGsmInboundSmsHandler$MtkDeliveringState;

    invoke-direct {v0, p0, v1}, Lcom/mediatek/internal/telephony/gsm/MtkGsmInboundSmsHandler$MtkDeliveringState;-><init>(Lcom/mediatek/internal/telephony/gsm/MtkGsmInboundSmsHandler;Lcom/mediatek/internal/telephony/gsm/MtkGsmInboundSmsHandler$MtkDeliveringState-IA;)V

    iput-object v0, p0, Lcom/mediatek/internal/telephony/gsm/MtkGsmInboundSmsHandler;->mDeliveringState:Lcom/android/internal/telephony/InboundSmsHandler$DeliveringState;

    .line 135
    new-instance v0, Lcom/mediatek/internal/telephony/gsm/MtkGsmInboundSmsHandler$MtkWaitingState;

    invoke-direct {v0, p0, v1}, Lcom/mediatek/internal/telephony/gsm/MtkGsmInboundSmsHandler$MtkWaitingState;-><init>(Lcom/mediatek/internal/telephony/gsm/MtkGsmInboundSmsHandler;Lcom/mediatek/internal/telephony/gsm/MtkGsmInboundSmsHandler$MtkWaitingState-IA;)V

    iput-object v0, p0, Lcom/mediatek/internal/telephony/gsm/MtkGsmInboundSmsHandler;->mWaitingState:Lcom/android/internal/telephony/InboundSmsHandler$WaitingState;

    .line 137
    iget-object v0, p0, Lcom/mediatek/internal/telephony/gsm/MtkGsmInboundSmsHandler;->mDefaultState:Lcom/android/internal/telephony/InboundSmsHandler$DefaultState;

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/gsm/MtkGsmInboundSmsHandler;->addState(Lcom/android/internal/telephony/State;)V

    .line 138
    iget-object v0, p0, Lcom/mediatek/internal/telephony/gsm/MtkGsmInboundSmsHandler;->mStartupState:Lcom/android/internal/telephony/InboundSmsHandler$StartupState;

    iget-object v2, p0, Lcom/mediatek/internal/telephony/gsm/MtkGsmInboundSmsHandler;->mDefaultState:Lcom/android/internal/telephony/InboundSmsHandler$DefaultState;

    invoke-virtual {p0, v0, v2}, Lcom/mediatek/internal/telephony/gsm/MtkGsmInboundSmsHandler;->addState(Lcom/android/internal/telephony/State;Lcom/android/internal/telephony/State;)V

    .line 139
    iget-object v0, p0, Lcom/mediatek/internal/telephony/gsm/MtkGsmInboundSmsHandler;->mIdleState:Lcom/android/internal/telephony/InboundSmsHandler$IdleState;

    iget-object v2, p0, Lcom/mediatek/internal/telephony/gsm/MtkGsmInboundSmsHandler;->mDefaultState:Lcom/android/internal/telephony/InboundSmsHandler$DefaultState;

    invoke-virtual {p0, v0, v2}, Lcom/mediatek/internal/telephony/gsm/MtkGsmInboundSmsHandler;->addState(Lcom/android/internal/telephony/State;Lcom/android/internal/telephony/State;)V

    .line 140
    iget-object v0, p0, Lcom/mediatek/internal/telephony/gsm/MtkGsmInboundSmsHandler;->mDeliveringState:Lcom/android/internal/telephony/InboundSmsHandler$DeliveringState;

    iget-object v2, p0, Lcom/mediatek/internal/telephony/gsm/MtkGsmInboundSmsHandler;->mDefaultState:Lcom/android/internal/telephony/InboundSmsHandler$DefaultState;

    invoke-virtual {p0, v0, v2}, Lcom/mediatek/internal/telephony/gsm/MtkGsmInboundSmsHandler;->addState(Lcom/android/internal/telephony/State;Lcom/android/internal/telephony/State;)V

    .line 141
    iget-object v0, p0, Lcom/mediatek/internal/telephony/gsm/MtkGsmInboundSmsHandler;->mWaitingState:Lcom/android/internal/telephony/InboundSmsHandler$WaitingState;

    iget-object v2, p0, Lcom/mediatek/internal/telephony/gsm/MtkGsmInboundSmsHandler;->mDeliveringState:Lcom/android/internal/telephony/InboundSmsHandler$DeliveringState;

    invoke-virtual {p0, v0, v2}, Lcom/mediatek/internal/telephony/gsm/MtkGsmInboundSmsHandler;->addState(Lcom/android/internal/telephony/State;Lcom/android/internal/telephony/State;)V

    .line 143
    iget-object v0, p0, Lcom/mediatek/internal/telephony/gsm/MtkGsmInboundSmsHandler;->mStartupState:Lcom/android/internal/telephony/InboundSmsHandler$StartupState;

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/gsm/MtkGsmInboundSmsHandler;->setInitialState(Lcom/android/internal/telephony/State;)V

    .line 145
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "MtkGsmInboundSmsHandler-"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p3}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/internal/telephony/gsm/MtkGsmInboundSmsHandler;->mTag:Ljava/lang/String;

    .line 146
    const-string v0, "created InboundSmsHandler from MtkGsmInboundSmsHandler"

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/gsm/MtkGsmInboundSmsHandler;->log(Ljava/lang/String;)V

    .line 148
    iget-object v0, p3, Lcom/android/internal/telephony/Phone;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    check-cast v0, Lcom/mediatek/internal/telephony/MtkRIL;

    .line 149
    .local v0, "ci":Lcom/mediatek/internal/telephony/MtkRIL;
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/gsm/MtkGsmInboundSmsHandler;->getHandler()Landroid/os/Handler;

    move-result-object v2

    const/16 v3, 0x2009

    invoke-virtual {v0, v2, v3, v1}, Lcom/mediatek/internal/telephony/MtkRIL;->registerForSmsInfoExt(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 150
    return-void
.end method

.method private blacklist handleAutoRegMessage([B)V
    .registers 5
    .param p1, "pdu"    # [B

    .line 282
    invoke-static {}, Lcom/android/internal/telephony/ProxyController;->getInstance()Lcom/android/internal/telephony/ProxyController;

    move-result-object v0

    check-cast v0, Lcom/mediatek/internal/telephony/MtkProxyController;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkProxyController;->getDeviceRegisterController()Lcom/mediatek/internal/telephony/devreg/DeviceRegisterController;

    move-result-object v0

    iget-object v1, p0, Lcom/mediatek/internal/telephony/gsm/MtkGsmInboundSmsHandler;->mPhone:Lcom/android/internal/telephony/Phone;

    .line 283
    invoke-virtual {v1}, Lcom/android/internal/telephony/Phone;->getSubId()I

    move-result v1

    const-string v2, "3gpp"

    invoke-virtual {v0, v1, v2, p1}, Lcom/mediatek/internal/telephony/devreg/DeviceRegisterController;->handleAutoRegMessage(ILjava/lang/String;[B)V

    .line 284
    return-void
.end method

.method private blacklist handleSmsEInfoExtensions(Landroid/os/AsyncResult;)V
    .registers 4
    .param p1, "ar"    # Landroid/os/AsyncResult;

    .line 393
    iget-object v0, p1, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    if-eqz v0, :cond_1d

    .line 394
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Exception processing handleSmsEInfoExtensions: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p1, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/gsm/MtkGsmInboundSmsHandler;->loge(Ljava/lang/String;)V

    .line 395
    return-void

    .line 398
    :cond_1d
    :try_start_1d
    iget-object v0, p1, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    .line 402
    .local v0, "info":Ljava/lang/String;
    if-eqz v0, :cond_42

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_2a

    goto :goto_42

    .line 404
    :cond_2a
    const-string v1, "verstat=TN-Validation-Passed"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_36

    .line 405
    const/4 v1, 0x1

    iput v1, p0, Lcom/mediatek/internal/telephony/gsm/MtkGsmInboundSmsHandler;->mPAssertedIdentity:I

    goto :goto_41

    .line 406
    :cond_36
    const-string v1, "verstat=TN-Validation-Failed"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_41

    .line 407
    const/4 v1, 0x2

    iput v1, p0, Lcom/mediatek/internal/telephony/gsm/MtkGsmInboundSmsHandler;->mPAssertedIdentity:I
    :try_end_41
    .catch Ljava/lang/RuntimeException; {:try_start_1d .. :try_end_41} :catch_43

    .line 411
    .end local v0    # "info":Ljava/lang/String;
    :cond_41
    :goto_41
    goto :goto_49

    .line 403
    .restart local v0    # "info":Ljava/lang/String;
    :cond_42
    :goto_42
    return-void

    .line 409
    .end local v0    # "info":Ljava/lang/String;
    :catch_43
    move-exception v0

    .line 410
    .local v0, "ex":Ljava/lang/RuntimeException;
    const-string v1, "Exception dispatching message"

    invoke-virtual {p0, v1, v0}, Lcom/mediatek/internal/telephony/gsm/MtkGsmInboundSmsHandler;->loge(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 412
    .end local v0    # "ex":Ljava/lang/RuntimeException;
    :goto_49
    return-void
.end method

.method public static blacklist makeInboundSmsHandler(Landroid/content/Context;Lcom/android/internal/telephony/SmsStorageMonitor;Lcom/android/internal/telephony/Phone;Landroid/os/Looper;)Lcom/mediatek/internal/telephony/gsm/MtkGsmInboundSmsHandler;
    .registers 5
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "storageMonitor"    # Lcom/android/internal/telephony/SmsStorageMonitor;
    .param p2, "phone"    # Lcom/android/internal/telephony/Phone;
    .param p3, "looper"    # Landroid/os/Looper;

    .line 157
    new-instance v0, Lcom/mediatek/internal/telephony/gsm/MtkGsmInboundSmsHandler;

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/mediatek/internal/telephony/gsm/MtkGsmInboundSmsHandler;-><init>(Landroid/content/Context;Lcom/android/internal/telephony/SmsStorageMonitor;Lcom/android/internal/telephony/Phone;Landroid/os/Looper;)V

    .line 159
    .local v0, "handler":Lcom/mediatek/internal/telephony/gsm/MtkGsmInboundSmsHandler;
    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/gsm/MtkGsmInboundSmsHandler;->start()V

    .line 160
    return-object v0
.end method


# virtual methods
.method protected blacklist deleteFromRawTable(Ljava/lang/String;[Ljava/lang/String;I)V
    .registers 6
    .param p1, "deleteWhere"    # Ljava/lang/String;
    .param p2, "deleteWhereArgs"    # [Ljava/lang/String;
    .param p3, "deleteType"    # I

    .line 314
    const/4 v0, 0x1

    if-ne p3, v0, :cond_6

    sget-object v0, Lcom/mediatek/internal/telephony/gsm/MtkGsmInboundSmsHandler;->sRawUriPermanentDelete:Landroid/net/Uri;

    goto :goto_8

    :cond_6
    sget-object v0, Lcom/mediatek/internal/telephony/gsm/MtkGsmInboundSmsHandler;->sRawUri:Landroid/net/Uri;

    .line 315
    .local v0, "uri":Landroid/net/Uri;
    :goto_8
    if-nez p1, :cond_12

    if-nez p2, :cond_12

    .line 318
    const-string v1, "No rows need be deleted from raw table!"

    invoke-virtual {p0, v1}, Lcom/mediatek/internal/telephony/gsm/MtkGsmInboundSmsHandler;->loge(Ljava/lang/String;)V

    .line 319
    return-void

    .line 321
    :cond_12
    invoke-super {p0, p1, p2, p3}, Lcom/android/internal/telephony/gsm/GsmInboundSmsHandler;->deleteFromRawTable(Ljava/lang/String;[Ljava/lang/String;I)V

    .line 322
    return-void
.end method

.method public blacklist dispatchIntent(Landroid/content/Intent;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;Lcom/android/internal/telephony/InboundSmsHandler$SmsBroadcastReceiver;Landroid/os/UserHandle;I)V
    .registers 11
    .param p1, "intent"    # Landroid/content/Intent;
    .param p2, "permission"    # Ljava/lang/String;
    .param p3, "appOp"    # Ljava/lang/String;
    .param p4, "opts"    # Landroid/os/Bundle;
    .param p5, "resultReceiver"    # Lcom/android/internal/telephony/InboundSmsHandler$SmsBroadcastReceiver;
    .param p6, "user"    # Landroid/os/UserHandle;
    .param p7, "subId"    # I

    .line 300
    const-string v0, "rTime"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-virtual {p1, v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    .line 301
    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    .line 302
    .local v0, "action":Ljava/lang/String;
    const-string v1, "android.provider.Telephony.SMS_DELIVER"

    invoke-virtual {v1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3b

    iget v1, p0, Lcom/mediatek/internal/telephony/gsm/MtkGsmInboundSmsHandler;->mPAssertedIdentity:I

    if-eqz v1, :cond_3b

    .line 304
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "dispatchIntent with caller_verification="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/mediatek/internal/telephony/gsm/MtkGsmInboundSmsHandler;->mPAssertedIdentity:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/mediatek/internal/telephony/gsm/MtkGsmInboundSmsHandler;->log(Ljava/lang/String;)V

    .line 305
    const-string v1, "caller_verification"

    iget v2, p0, Lcom/mediatek/internal/telephony/gsm/MtkGsmInboundSmsHandler;->mPAssertedIdentity:I

    invoke-virtual {p1, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 306
    const/4 v1, 0x0

    iput v1, p0, Lcom/mediatek/internal/telephony/gsm/MtkGsmInboundSmsHandler;->mPAssertedIdentity:I

    .line 308
    :cond_3b
    invoke-super/range {p0 .. p7}, Lcom/android/internal/telephony/gsm/GsmInboundSmsHandler;->dispatchIntent(Landroid/content/Intent;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;Lcom/android/internal/telephony/InboundSmsHandler$SmsBroadcastReceiver;Landroid/os/UserHandle;I)V

    .line 309
    return-void
.end method

.method protected blacklist dispatchMessageRadioSpecific(Lcom/android/internal/telephony/SmsMessageBase;II)I
    .registers 7
    .param p1, "smsb"    # Lcom/android/internal/telephony/SmsMessageBase;
    .param p2, "smsSource"    # I
    .param p3, "token"    # I

    .line 269
    move-object v0, p1

    check-cast v0, Lcom/android/internal/telephony/gsm/SmsMessage;

    .line 271
    .local v0, "sms":Lcom/android/internal/telephony/gsm/SmsMessage;
    invoke-virtual {v0}, Lcom/android/internal/telephony/gsm/SmsMessage;->getDisplayOriginatingAddress()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_23

    .line 272
    invoke-virtual {v0}, Lcom/android/internal/telephony/gsm/SmsMessage;->getDisplayOriginatingAddress()Ljava/lang/String;

    move-result-object v1

    const-string v2, "10659401"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_23

    .line 273
    const-string v1, "handleAutoRegMessage."

    invoke-virtual {p0, v1}, Lcom/mediatek/internal/telephony/gsm/MtkGsmInboundSmsHandler;->log(Ljava/lang/String;)V

    .line 274
    invoke-virtual {v0}, Lcom/android/internal/telephony/gsm/SmsMessage;->getPdu()[B

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/mediatek/internal/telephony/gsm/MtkGsmInboundSmsHandler;->handleAutoRegMessage([B)V

    .line 275
    const/4 v1, 0x1

    return v1

    .line 278
    :cond_23
    invoke-super {p0, p1, p2, p3}, Lcom/android/internal/telephony/gsm/GsmInboundSmsHandler;->dispatchMessageRadioSpecific(Lcom/android/internal/telephony/SmsMessageBase;II)I

    move-result v1

    return v1
.end method

.method protected blacklist log(Ljava/lang/String;)V
    .registers 3
    .param p1, "s"    # Ljava/lang/String;

    .line 370
    iget-object v0, p0, Lcom/mediatek/internal/telephony/gsm/MtkGsmInboundSmsHandler;->mTag:Ljava/lang/String;

    invoke-static {v0, p1}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 371
    return-void
.end method

.method protected blacklist loge(Ljava/lang/String;)V
    .registers 3
    .param p1, "s"    # Ljava/lang/String;

    .line 379
    iget-object v0, p0, Lcom/mediatek/internal/telephony/gsm/MtkGsmInboundSmsHandler;->mTag:Ljava/lang/String;

    invoke-static {v0, p1}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 380
    return-void
.end method

.method protected blacklist loge(Ljava/lang/String;Ljava/lang/Throwable;)V
    .registers 4
    .param p1, "s"    # Ljava/lang/String;
    .param p2, "e"    # Ljava/lang/Throwable;

    .line 389
    iget-object v0, p0, Lcom/mediatek/internal/telephony/gsm/MtkGsmInboundSmsHandler;->mTag:Ljava/lang/String;

    invoke-static {v0, p1, p2}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 390
    return-void
.end method

.method protected blacklist onCheckIfOverrideStates()Z
    .registers 2

    .line 361
    const/4 v0, 0x1

    return v0
.end method

.method protected blacklist onCreateSmsMessage([BLjava/lang/String;)Landroid/telephony/SmsMessage;
    .registers 4
    .param p1, "pdu"    # [B
    .param p2, "format"    # Ljava/lang/String;

    .line 332
    const-string v0, "3gpp"

    invoke-static {p1, v0}, Lmediatek/telephony/MtkSmsMessage;->createFromPdu([BLjava/lang/String;)Lmediatek/telephony/MtkSmsMessage;

    move-result-object v0

    return-object v0
.end method

.method protected blacklist onDispatchWapPdu([[B[BLcom/android/internal/telephony/InboundSmsHandler$SmsBroadcastReceiver;Ljava/lang/String;IJ)I
    .registers 20
    .param p1, "smsPdus"    # [[B
    .param p2, "pdu"    # [B
    .param p3, "receiver"    # Lcom/android/internal/telephony/InboundSmsHandler$SmsBroadcastReceiver;
    .param p4, "address"    # Ljava/lang/String;
    .param p5, "subId"    # I
    .param p6, "messageId"    # J

    .line 339
    move-object v9, p0

    invoke-static {}, Lcom/mediatek/internal/telephony/util/MtkSmsCommonUtil;->isWapPushSupport()Z

    move-result v0

    if-eqz v0, :cond_39

    .line 340
    const-string v0, "dispatch wap push pdu with addr & sc addr"

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/gsm/MtkGsmInboundSmsHandler;->log(Ljava/lang/String;)V

    .line 341
    const/4 v0, 0x0

    aget-object v0, p1, v0

    .line 342
    const-string v1, "3gpp"

    invoke-static {v0, v1}, Lmediatek/telephony/MtkSmsMessage;->createFromPdu([BLjava/lang/String;)Lmediatek/telephony/MtkSmsMessage;

    move-result-object v10

    .line 344
    .local v10, "sms":Lmediatek/telephony/MtkSmsMessage;
    const-string v0, ""

    .line 345
    .local v0, "sca":Ljava/lang/String;
    if-eqz v10, :cond_25

    .line 346
    invoke-virtual {v10}, Lmediatek/telephony/MtkSmsMessage;->getServiceCenterAddress()Ljava/lang/String;

    move-result-object v0

    .line 347
    if-nez v0, :cond_23

    .line 349
    const-string v0, ""

    move-object v11, v0

    goto :goto_26

    .line 347
    :cond_23
    move-object v11, v0

    goto :goto_26

    .line 345
    :cond_25
    move-object v11, v0

    .line 352
    .end local v0    # "sca":Ljava/lang/String;
    .local v11, "sca":Ljava/lang/String;
    :goto_26
    iget-object v0, v9, Lcom/mediatek/internal/telephony/gsm/MtkGsmInboundSmsHandler;->mWapPush:Lcom/android/internal/telephony/WapPushOverSms;

    check-cast v0, Lcom/mediatek/internal/telephony/MtkWapPushOverSms;

    move-object v1, p2

    move-object v2, p3

    move-object v3, p0

    move-object/from16 v4, p4

    move-object v5, v11

    move/from16 v6, p5

    move-wide/from16 v7, p6

    invoke-virtual/range {v0 .. v8}, Lcom/mediatek/internal/telephony/MtkWapPushOverSms;->dispatchWapPdu([BLcom/android/internal/telephony/InboundSmsHandler$SmsBroadcastReceiver;Lcom/android/internal/telephony/InboundSmsHandler;Ljava/lang/String;Ljava/lang/String;IJ)I

    move-result v0

    return v0

    .line 355
    .end local v10    # "sms":Lmediatek/telephony/MtkSmsMessage;
    .end local v11    # "sca":Ljava/lang/String;
    :cond_39
    invoke-super/range {p0 .. p7}, Lcom/android/internal/telephony/gsm/GsmInboundSmsHandler;->onDispatchWapPdu([[B[BLcom/android/internal/telephony/InboundSmsHandler$SmsBroadcastReceiver;Ljava/lang/String;IJ)I

    move-result v0

    return v0
.end method

.method protected blacklist onModifyQueryWhereArgs([Ljava/lang/String;)[Ljava/lang/String;
    .registers 6
    .param p1, "whereArgs"    # [Ljava/lang/String;

    .line 326
    iget-object v0, p0, Lcom/mediatek/internal/telephony/gsm/MtkGsmInboundSmsHandler;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getSubId()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    .line 327
    .local v0, "subId":Ljava/lang/String;
    const/4 v1, 0x0

    aget-object v1, p1, v1

    const/4 v2, 0x1

    aget-object v2, p1, v2

    const/4 v3, 0x2

    aget-object v3, p1, v3

    filled-new-array {v1, v2, v3, v0}, [Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method protected blacklist onQuitting()V
    .registers 3

    .line 291
    invoke-super {p0}, Lcom/android/internal/telephony/gsm/GsmInboundSmsHandler;->onQuitting()V

    .line 292
    iget-object v0, p0, Lcom/mediatek/internal/telephony/gsm/MtkGsmInboundSmsHandler;->mPhone:Lcom/android/internal/telephony/Phone;

    iget-object v0, v0, Lcom/android/internal/telephony/Phone;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    check-cast v0, Lcom/mediatek/internal/telephony/MtkRIL;

    .line 293
    .local v0, "ci":Lcom/mediatek/internal/telephony/MtkRIL;
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/gsm/MtkGsmInboundSmsHandler;->getHandler()Landroid/os/Handler;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mediatek/internal/telephony/MtkRIL;->unregisterForSmsInfoExt(Landroid/os/Handler;)V

    .line 294
    return-void
.end method
