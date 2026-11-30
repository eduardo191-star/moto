.class public abstract Lcom/android/server/uwb/secure/FiRaSecureChannel;
.super Ljava/lang/Object;
.source "FiRaSecureChannel.java"


# instance fields
.field private final mDataReceiver:Lcom/android/server/uwb/discovery/Transport$DataReceiver;

.field private mDynamicSlotIdentifier:Ljava/util/Optional;

.field protected final mRunningProfileSessionInfo:Lcom/android/server/uwb/pm/RunningProfileSessionInfo;

.field protected mSecureChannelCallback:Lcom/android/server/uwb/secure/FiRaSecureChannel$SecureChannelCallback;

.field protected final mSecureElementChannel:Lcom/android/server/uwb/secure/SecureElementChannel;

.field protected mStatus:Lcom/android/server/uwb/secure/FiRaSecureChannel$Status;

.field private final mTransport:Lcom/android/server/uwb/discovery/Transport;

.field final mWorkHandler:Landroid/os/Handler;


# direct methods
.method public static synthetic $r8$lambda$9HzF-mFkLAhclSgdrT8vd-zCRVE(Lcom/android/server/uwb/secure/FiRaSecureChannel;[B)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/uwb/secure/FiRaSecureChannel;->lambda$handleScMessage$1([B)V

    return-void
.end method

.method public static synthetic $r8$lambda$ISnXbwPMC2ssiGl3irbk7TiqfK4(Lcom/android/server/uwb/secure/FiRaSecureChannel;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/uwb/secure/FiRaSecureChannel;->lambda$handleScMessage$0()V

    return-void
.end method

.method public static synthetic $r8$lambda$IyZHs49SVg-8oTP56c5ElovaFDI(Lcom/android/server/uwb/secure/FiRaSecureChannel;Lcom/android/server/uwb/secure/iso7816/CommandApdu;Lcom/android/server/uwb/secure/FiRaSecureChannel$ExternalRequestCallback;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/uwb/secure/FiRaSecureChannel;->lambda$sendLocalCommandApdu$2(Lcom/android/server/uwb/secure/iso7816/CommandApdu;Lcom/android/server/uwb/secure/FiRaSecureChannel$ExternalRequestCallback;)V

    return-void
.end method

.method public static synthetic $r8$lambda$PmMedIrOryy4_5JoHrBiOvODUUE(Lcom/android/server/uwb/secure/FiRaSecureChannel;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/uwb/secure/FiRaSecureChannel;->lambda$terminateLocally$3()V

    return-void
.end method

.method constructor <init>(Lcom/android/server/uwb/secure/SecureElementChannel;Lcom/android/server/uwb/discovery/Transport;Landroid/os/Looper;Lcom/android/server/uwb/pm/RunningProfileSessionInfo;)V
    .registers 6

    .line 109
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 102
    sget-object v0, Lcom/android/server/uwb/secure/FiRaSecureChannel$Status;->UNINITIALIZED:Lcom/android/server/uwb/secure/FiRaSecureChannel$Status;

    iput-object v0, p0, Lcom/android/server/uwb/secure/FiRaSecureChannel;->mStatus:Lcom/android/server/uwb/secure/FiRaSecureChannel$Status;

    .line 103
    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/uwb/secure/FiRaSecureChannel;->mDynamicSlotIdentifier:Ljava/util/Optional;

    .line 122
    new-instance v0, Lcom/android/server/uwb/secure/FiRaSecureChannel$2;

    invoke-direct {v0, p0}, Lcom/android/server/uwb/secure/FiRaSecureChannel$2;-><init>(Lcom/android/server/uwb/secure/FiRaSecureChannel;)V

    iput-object v0, p0, Lcom/android/server/uwb/secure/FiRaSecureChannel;->mDataReceiver:Lcom/android/server/uwb/discovery/Transport$DataReceiver;

    .line 110
    iput-object p1, p0, Lcom/android/server/uwb/secure/FiRaSecureChannel;->mSecureElementChannel:Lcom/android/server/uwb/secure/SecureElementChannel;

    .line 111
    iput-object p2, p0, Lcom/android/server/uwb/secure/FiRaSecureChannel;->mTransport:Lcom/android/server/uwb/discovery/Transport;

    .line 112
    new-instance p1, Lcom/android/server/uwb/secure/FiRaSecureChannel$1;

    invoke-direct {p1, p0, p3}, Lcom/android/server/uwb/secure/FiRaSecureChannel$1;-><init>(Lcom/android/server/uwb/secure/FiRaSecureChannel;Landroid/os/Looper;)V

    iput-object p1, p0, Lcom/android/server/uwb/secure/FiRaSecureChannel;->mWorkHandler:Landroid/os/Handler;

    .line 119
    iput-object p4, p0, Lcom/android/server/uwb/secure/FiRaSecureChannel;->mRunningProfileSessionInfo:Lcom/android/server/uwb/pm/RunningProfileSessionInfo;

    return-void
.end method

.method private handleDispatchResponseForSc(Lcom/android/server/uwb/secure/csml/DispatchResponse;)V
    .registers 6

    .line 289
    invoke-virtual {p1}, Lcom/android/server/uwb/secure/csml/DispatchResponse;->getOutboundData()Ljava/util/Optional;

    move-result-object v0

    .line 290
    invoke-virtual {v0}, Ljava/util/Optional;->isPresent()Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_4b

    .line 291
    invoke-virtual {v0}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/uwb/secure/csml/DispatchResponse$OutboundData;

    iget v1, v1, Lcom/android/server/uwb/secure/csml/DispatchResponse$OutboundData;->target:I

    if-ne v1, v2, :cond_28

    .line 292
    iget-object v1, p0, Lcom/android/server/uwb/secure/FiRaSecureChannel;->mWorkHandler:Landroid/os/Handler;

    .line 293
    invoke-virtual {v0}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/uwb/secure/csml/DispatchResponse$OutboundData;

    iget-object v0, v0, Lcom/android/server/uwb/secure/csml/DispatchResponse$OutboundData;->data:[B

    const/4 v3, 0x4

    invoke-virtual {v1, v3, v0}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    .line 292
    invoke-virtual {v1, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    goto :goto_4b

    .line 295
    :cond_28
    iget-object v1, p0, Lcom/android/server/uwb/secure/FiRaSecureChannel;->mStatus:Lcom/android/server/uwb/secure/FiRaSecureChannel$Status;

    sget-object v3, Lcom/android/server/uwb/secure/FiRaSecureChannel$Status;->ESTABLISHED:Lcom/android/server/uwb/secure/FiRaSecureChannel$Status;

    if-eq v1, v3, :cond_4b

    .line 296
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "Session set up, ignore data to host, dup as SW "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 299
    invoke-virtual {v0}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/uwb/secure/csml/DispatchResponse$OutboundData;

    iget-object v0, v0, Lcom/android/server/uwb/secure/csml/DispatchResponse$OutboundData;->data:[B

    .line 298
    invoke-static {v0}, Lcom/android/server/uwb/util/DataTypeConversionUtil;->byteArrayToHexString([B)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 296
    invoke-direct {p0, v0}, Lcom/android/server/uwb/secure/FiRaSecureChannel;->logw(Ljava/lang/String;)V

    .line 303
    :cond_4b
    :goto_4b
    iget-object p1, p1, Lcom/android/server/uwb/secure/csml/DispatchResponse;->notifications:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_51
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_ef

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/uwb/secure/csml/DispatchResponse$Notification;

    .line 304
    iget v1, v0, Lcom/android/server/uwb/secure/csml/DispatchResponse$Notification;->notificationEventId:I

    if-eqz v1, :cond_c8

    if-eq v1, v2, :cond_94

    const/4 v3, 0x2

    if-eq v1, v3, :cond_81

    const/4 v3, 0x3

    if-eq v1, v3, :cond_7d

    .line 346
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "Unexpected notification from dispatch response: "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v0, v0, Lcom/android/server/uwb/secure/csml/DispatchResponse$Notification;->notificationEventId:I

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/server/uwb/secure/FiRaSecureChannel;->logw(Ljava/lang/String;)V

    goto :goto_51

    .line 332
    :cond_7d
    invoke-virtual {p0}, Lcom/android/server/uwb/secure/FiRaSecureChannel;->cleanUpTerminatedOrAbortedSession()V

    goto :goto_51

    .line 335
    :cond_81
    const-string v1, "RDS available and SC terminated automatically"

    invoke-direct {p0, v1}, Lcom/android/server/uwb/secure/FiRaSecureChannel;->logd(Ljava/lang/String;)V

    .line 339
    check-cast v0, Lcom/android/server/uwb/secure/csml/DispatchResponse$RdsAvailableNotification;

    .line 341
    sget-object v1, Lcom/android/server/uwb/secure/FiRaSecureChannel$Status;->TERMINATED:Lcom/android/server/uwb/secure/FiRaSecureChannel$Status;

    iput-object v1, p0, Lcom/android/server/uwb/secure/FiRaSecureChannel;->mStatus:Lcom/android/server/uwb/secure/FiRaSecureChannel$Status;

    .line 342
    iget-object v1, p0, Lcom/android/server/uwb/secure/FiRaSecureChannel;->mSecureChannelCallback:Lcom/android/server/uwb/secure/FiRaSecureChannel$SecureChannelCallback;

    iget v0, v0, Lcom/android/server/uwb/secure/csml/DispatchResponse$RdsAvailableNotification;->sessionId:I

    invoke-interface {v1, v0}, Lcom/android/server/uwb/secure/FiRaSecureChannel$SecureChannelCallback;->onRdsAvailableAndTerminated(I)V

    goto :goto_51

    .line 319
    :cond_94
    const-string v1, "SC established"

    invoke-direct {p0, v1}, Lcom/android/server/uwb/secure/FiRaSecureChannel;->logd(Ljava/lang/String;)V

    .line 320
    sget-object v1, Lcom/android/server/uwb/secure/FiRaSecureChannel$Status;->ESTABLISHED:Lcom/android/server/uwb/secure/FiRaSecureChannel$Status;

    iput-object v1, p0, Lcom/android/server/uwb/secure/FiRaSecureChannel;->mStatus:Lcom/android/server/uwb/secure/FiRaSecureChannel$Status;

    .line 321
    check-cast v0, Lcom/android/server/uwb/secure/csml/DispatchResponse$SecureChannelEstablishedNotification;

    .line 323
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "defaultSessionId from notification: "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, v0, Lcom/android/server/uwb/secure/csml/DispatchResponse$SecureChannelEstablishedNotification;->defaultSessionId:Ljava/util/Optional;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/android/server/uwb/secure/FiRaSecureChannel;->logd(Ljava/lang/String;)V

    .line 325
    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    move-result-object v1

    .line 326
    iget-object v0, v0, Lcom/android/server/uwb/secure/csml/DispatchResponse$SecureChannelEstablishedNotification;->defaultSessionId:Ljava/util/Optional;

    invoke-virtual {v0}, Ljava/util/Optional;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_c2

    .line 327
    invoke-direct {p0}, Lcom/android/server/uwb/secure/FiRaSecureChannel;->readDefaultSessionId()Ljava/util/Optional;

    move-result-object v1

    .line 329
    :cond_c2
    iget-object v0, p0, Lcom/android/server/uwb/secure/FiRaSecureChannel;->mSecureChannelCallback:Lcom/android/server/uwb/secure/FiRaSecureChannel$SecureChannelCallback;

    invoke-interface {v0, v1}, Lcom/android/server/uwb/secure/FiRaSecureChannel$SecureChannelCallback;->onEstablished(Ljava/util/Optional;)V

    goto :goto_51

    .line 306
    :cond_c8
    const-string v1, "ADF selected"

    invoke-direct {p0, v1}, Lcom/android/server/uwb/secure/FiRaSecureChannel;->logd(Ljava/lang/String;)V

    .line 307
    check-cast v0, Lcom/android/server/uwb/secure/csml/DispatchResponse$AdfSelectedNotification;

    .line 309
    iget-object v0, v0, Lcom/android/server/uwb/secure/csml/DispatchResponse$AdfSelectedNotification;->adfOid:Lcom/android/server/uwb/util/ObjectIdentifier;

    .line 310
    iget-object v1, p0, Lcom/android/server/uwb/secure/FiRaSecureChannel;->mRunningProfileSessionInfo:Lcom/android/server/uwb/pm/RunningProfileSessionInfo;

    iget-object v1, v1, Lcom/android/server/uwb/pm/RunningProfileSessionInfo;->oidOfProvisionedAdf:Lcom/android/server/uwb/util/ObjectIdentifier;

    .line 311
    invoke-virtual {v1, v0}, Lcom/android/server/uwb/util/ObjectIdentifier;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_e9

    .line 312
    const-string v0, "The selected ADF doesn\'t match the provisioned ADF."

    invoke-direct {p0, v0}, Lcom/android/server/uwb/secure/FiRaSecureChannel;->logw(Ljava/lang/String;)V

    .line 313
    iget-object v0, p0, Lcom/android/server/uwb/secure/FiRaSecureChannel;->mSecureChannelCallback:Lcom/android/server/uwb/secure/FiRaSecureChannel$SecureChannelCallback;

    sget-object v1, Lcom/android/server/uwb/secure/FiRaSecureChannel$SetupError;->ADF_NOT_MATCHED:Lcom/android/server/uwb/secure/FiRaSecureChannel$SetupError;

    invoke-interface {v0, v1}, Lcom/android/server/uwb/secure/FiRaSecureChannel$SecureChannelCallback;->onSetUpError(Lcom/android/server/uwb/secure/FiRaSecureChannel$SetupError;)V

    goto/16 :goto_51

    .line 315
    :cond_e9
    sget-object v0, Lcom/android/server/uwb/secure/FiRaSecureChannel$Status;->ADF_SELECTED:Lcom/android/server/uwb/secure/FiRaSecureChannel$Status;

    iput-object v0, p0, Lcom/android/server/uwb/secure/FiRaSecureChannel;->mStatus:Lcom/android/server/uwb/secure/FiRaSecureChannel$Status;

    goto/16 :goto_51

    :cond_ef
    return-void
.end method

.method private synthetic lambda$handleScMessage$0()V
    .registers 3

    .line 137
    invoke-virtual {p0}, Lcom/android/server/uwb/secure/FiRaSecureChannel;->doOpenSeChannelAfterInit()Z

    move-result v0

    if-eqz v0, :cond_10

    .line 138
    iget-object v0, p0, Lcom/android/server/uwb/secure/FiRaSecureChannel;->mWorkHandler:Landroid/os/Handler;

    const/4 v1, 0x1

    .line 139
    invoke-virtual {v0, v1}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v1

    .line 138
    invoke-virtual {v0, v1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    .line 142
    :cond_10
    iget-object v0, p0, Lcom/android/server/uwb/secure/FiRaSecureChannel;->mTransport:Lcom/android/server/uwb/discovery/Transport;

    iget-object v1, p0, Lcom/android/server/uwb/secure/FiRaSecureChannel;->mDataReceiver:Lcom/android/server/uwb/discovery/Transport$DataReceiver;

    invoke-interface {v0, v1}, Lcom/android/server/uwb/discovery/Transport;->registerDataReceiver(Lcom/android/server/uwb/discovery/Transport$DataReceiver;)V

    .line 143
    sget-object v0, Lcom/android/server/uwb/secure/FiRaSecureChannel$Status;->INITIALIZED:Lcom/android/server/uwb/secure/FiRaSecureChannel$Status;

    iput-object v0, p0, Lcom/android/server/uwb/secure/FiRaSecureChannel;->mStatus:Lcom/android/server/uwb/secure/FiRaSecureChannel$Status;

    return-void
.end method

.method private synthetic lambda$handleScMessage$1([B)V
    .registers 2

    .line 173
    invoke-direct {p0, p1}, Lcom/android/server/uwb/secure/FiRaSecureChannel;->swapOutAdf([B)Z

    return-void
.end method

.method private synthetic lambda$sendLocalCommandApdu$2(Lcom/android/server/uwb/secure/iso7816/CommandApdu;Lcom/android/server/uwb/secure/FiRaSecureChannel$ExternalRequestCallback;)V
    .registers 7

    .line 403
    const-string v0, "Applet failed to handle the APDU: "

    :try_start_2
    iget-object v1, p0, Lcom/android/server/uwb/secure/FiRaSecureChannel;->mSecureElementChannel:Lcom/android/server/uwb/secure/SecureElementChannel;

    invoke-virtual {v1}, Lcom/android/server/uwb/secure/SecureElementChannel;->isOpened()Z

    move-result v1

    if-eqz v1, :cond_39

    .line 407
    iget-object v1, p0, Lcom/android/server/uwb/secure/FiRaSecureChannel;->mSecureElementChannel:Lcom/android/server/uwb/secure/SecureElementChannel;

    invoke-virtual {v1, p1}, Lcom/android/server/uwb/secure/SecureElementChannel;->transmit(Lcom/android/server/uwb/secure/iso7816/CommandApdu;)Lcom/android/server/uwb/secure/iso7816/ResponseApdu;

    move-result-object v1

    .line 408
    invoke-virtual {v1}, Lcom/android/server/uwb/secure/iso7816/ResponseApdu;->getStatusWord()I

    move-result v2

    sget-object v3, Lcom/android/server/uwb/secure/iso7816/StatusWord;->SW_NO_ERROR:Lcom/android/server/uwb/secure/iso7816/StatusWord;

    invoke-virtual {v3}, Lcom/android/server/uwb/secure/iso7816/StatusWord;->toInt()I

    move-result v3

    if-ne v2, v3, :cond_26

    .line 409
    invoke-virtual {v1}, Lcom/android/server/uwb/secure/iso7816/ResponseApdu;->getResponseData()[B

    move-result-object p1

    invoke-interface {p2, p1}, Lcom/android/server/uwb/secure/FiRaSecureChannel$ExternalRequestCallback;->onSuccess([B)V

    return-void

    :catch_24
    move-exception p1

    goto :goto_41

    .line 411
    :cond_26
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/server/uwb/secure/FiRaSecureChannel;->logw(Ljava/lang/String;)V

    .line 412
    invoke-interface {p2}, Lcom/android/server/uwb/secure/FiRaSecureChannel$ExternalRequestCallback;->onFailure()V

    return-void

    .line 404
    :cond_39
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "the OMAPI channel is not opened."

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_41
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_41} :catch_24
    .catch Ljava/lang/IllegalStateException; {:try_start_2 .. :try_end_41} :catch_24

    .line 415
    :goto_41
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "sendLocalCommandApdu failed as: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/server/uwb/secure/FiRaSecureChannel;->logw(Ljava/lang/String;)V

    .line 416
    invoke-interface {p2}, Lcom/android/server/uwb/secure/FiRaSecureChannel$ExternalRequestCallback;->onFailure()V

    return-void
.end method

.method private synthetic lambda$terminateLocally$3()V
    .registers 5

    .line 427
    const-string v0, "Terminate response error: "

    iget-object v1, p0, Lcom/android/server/uwb/secure/FiRaSecureChannel;->mStatus:Lcom/android/server/uwb/secure/FiRaSecureChannel$Status;

    sget-object v2, Lcom/android/server/uwb/secure/FiRaSecureChannel$Status;->ESTABLISHED:Lcom/android/server/uwb/secure/FiRaSecureChannel$Status;

    const/4 v3, 0x0

    if-eq v1, v2, :cond_f

    .line 428
    iget-object p0, p0, Lcom/android/server/uwb/secure/FiRaSecureChannel;->mSecureChannelCallback:Lcom/android/server/uwb/secure/FiRaSecureChannel$SecureChannelCallback;

    invoke-interface {p0, v3}, Lcom/android/server/uwb/secure/FiRaSecureChannel$SecureChannelCallback;->onTerminated(Z)V

    return-void

    .line 433
    :cond_f
    invoke-static {}, Lcom/android/server/uwb/secure/csml/CsmlUtil;->constructTerminateSessionGetDoTlv()Lcom/android/server/uwb/secure/iso7816/TlvDatum;

    move-result-object v1

    .line 434
    invoke-static {v1}, Lcom/android/server/uwb/secure/csml/GetDoCommand;->build(Lcom/android/server/uwb/secure/iso7816/TlvDatum;)Lcom/android/server/uwb/secure/csml/GetDoCommand;

    move-result-object v1

    .line 436
    :try_start_17
    iget-object v2, p0, Lcom/android/server/uwb/secure/FiRaSecureChannel;->mSecureElementChannel:Lcom/android/server/uwb/secure/SecureElementChannel;

    .line 438
    invoke-virtual {v2, v1}, Lcom/android/server/uwb/secure/SecureElementChannel;->transmit(Lcom/android/server/uwb/secure/csml/FiRaCommand;)Lcom/android/server/uwb/secure/iso7816/ResponseApdu;

    move-result-object v1

    .line 437
    invoke-static {v1}, Lcom/android/server/uwb/secure/csml/GetDoResponse;->fromResponseApdu(Lcom/android/server/uwb/secure/iso7816/ResponseApdu;)Lcom/android/server/uwb/secure/csml/GetDoResponse;

    move-result-object v1

    .line 439
    invoke-virtual {v1}, Lcom/android/server/uwb/secure/csml/FiRaResponse;->isSuccess()Z

    move-result v2

    if-eqz v2, :cond_33

    .line 440
    iget-object v0, p0, Lcom/android/server/uwb/secure/FiRaSecureChannel;->mSecureChannelCallback:Lcom/android/server/uwb/secure/FiRaSecureChannel$SecureChannelCallback;

    invoke-interface {v0, v3}, Lcom/android/server/uwb/secure/FiRaSecureChannel$SecureChannelCallback;->onTerminated(Z)V

    .line 441
    sget-object v0, Lcom/android/server/uwb/secure/FiRaSecureChannel$Status;->TERMINATED:Lcom/android/server/uwb/secure/FiRaSecureChannel$Status;

    iput-object v0, p0, Lcom/android/server/uwb/secure/FiRaSecureChannel;->mStatus:Lcom/android/server/uwb/secure/FiRaSecureChannel$Status;

    return-void

    :catch_31
    move-exception v0

    goto :goto_47

    .line 443
    :cond_33
    new-instance v2, Ljava/lang/IllegalStateException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, v1, Lcom/android/server/uwb/secure/csml/FiRaResponse;->statusWord:Lcom/android/server/uwb/secure/iso7816/StatusWord;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v2
    :try_end_47
    .catch Ljava/io/IOException; {:try_start_17 .. :try_end_47} :catch_31
    .catch Ljava/lang/IllegalStateException; {:try_start_17 .. :try_end_47} :catch_31

    .line 447
    :goto_47
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Error happened on termination locally: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/server/uwb/secure/FiRaSecureChannel;->logw(Ljava/lang/String;)V

    .line 448
    sget-object v0, Lcom/android/server/uwb/secure/FiRaSecureChannel$Status;->ABNORMAL:Lcom/android/server/uwb/secure/FiRaSecureChannel$Status;

    iput-object v0, p0, Lcom/android/server/uwb/secure/FiRaSecureChannel;->mStatus:Lcom/android/server/uwb/secure/FiRaSecureChannel$Status;

    .line 449
    iget-object p0, p0, Lcom/android/server/uwb/secure/FiRaSecureChannel;->mSecureChannelCallback:Lcom/android/server/uwb/secure/FiRaSecureChannel$SecureChannelCallback;

    const/4 v0, 0x1

    invoke-interface {p0, v0}, Lcom/android/server/uwb/secure/FiRaSecureChannel$SecureChannelCallback;->onTerminated(Z)V

    return-void
.end method

.method private logd(Ljava/lang/String;)V
    .registers 2

    .line 515
    const-string p0, "FiRaSecureChannel"

    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private logw(Ljava/lang/String;)V
    .registers 2

    .line 512
    const-string p0, "FiRaSecureChannel"

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private readDefaultSessionId()Ljava/util/Optional;
    .registers 4

    .line 354
    invoke-static {}, Lcom/android/server/uwb/secure/csml/CsmlUtil;->constructGetSessionIdGetDoTlv()Lcom/android/server/uwb/secure/iso7816/TlvDatum;

    move-result-object v0

    .line 355
    invoke-static {v0}, Lcom/android/server/uwb/secure/csml/GetDoCommand;->build(Lcom/android/server/uwb/secure/iso7816/TlvDatum;)Lcom/android/server/uwb/secure/csml/GetDoCommand;

    move-result-object v0

    .line 357
    :try_start_8
    iget-object v1, p0, Lcom/android/server/uwb/secure/FiRaSecureChannel;->mSecureElementChannel:Lcom/android/server/uwb/secure/SecureElementChannel;

    .line 358
    invoke-virtual {v1, v0}, Lcom/android/server/uwb/secure/SecureElementChannel;->transmit(Lcom/android/server/uwb/secure/csml/FiRaCommand;)Lcom/android/server/uwb/secure/iso7816/ResponseApdu;

    move-result-object v0

    if-eqz v0, :cond_3f

    .line 359
    invoke-virtual {v0}, Lcom/android/server/uwb/secure/iso7816/ResponseApdu;->getStatusWord()I

    move-result v1

    sget-object v2, Lcom/android/server/uwb/secure/iso7816/StatusWord;->SW_NO_ERROR:Lcom/android/server/uwb/secure/iso7816/StatusWord;

    invoke-virtual {v2}, Lcom/android/server/uwb/secure/iso7816/StatusWord;->toInt()I

    move-result v2

    if-ne v1, v2, :cond_3f

    .line 360
    invoke-virtual {v0}, Lcom/android/server/uwb/secure/iso7816/ResponseApdu;->getResponseData()[B

    move-result-object v0

    invoke-static {v0}, Lcom/android/server/uwb/secure/iso7816/TlvParser;->parseOneTlv([B)Lcom/android/server/uwb/secure/iso7816/TlvDatum;

    move-result-object v0

    if-eqz v0, :cond_4c

    .line 361
    iget-object v1, v0, Lcom/android/server/uwb/secure/iso7816/TlvDatum;->tag:Lcom/android/server/uwb/secure/iso7816/TlvDatum$Tag;

    sget-object v2, Lcom/android/server/uwb/secure/csml/CsmlUtil;->SESSION_ID_TAG:Lcom/android/server/uwb/secure/iso7816/TlvDatum$Tag;

    .line 362
    invoke-static {v1, v2}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4c

    .line 363
    iget-object v0, v0, Lcom/android/server/uwb/secure/iso7816/TlvDatum;->value:[B

    .line 364
    invoke-static {v0}, Lcom/android/server/uwb/util/DataTypeConversionUtil;->arbitraryByteArrayToI32([B)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    .line 363
    invoke-static {v0}, Ljava/util/Optional;->of(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p0

    return-object p0

    .line 367
    :cond_3f
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "no valid APDU response."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_47
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_47} :catch_47
    .catch Ljava/lang/IllegalStateException; {:try_start_8 .. :try_end_47} :catch_47

    .line 370
    :catch_47
    const-string v0, "error to getSessionId DO."

    invoke-direct {p0, v0}, Lcom/android/server/uwb/secure/FiRaSecureChannel;->logw(Ljava/lang/String;)V

    .line 372
    :cond_4c
    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    move-result-object p0

    return-object p0
.end method

.method private swapOutAdf([B)Z
    .registers 4

    .line 229
    invoke-static {p1}, Lcom/android/server/uwb/secure/csml/SwapOutAdfCommand;->build([B)Lcom/android/server/uwb/secure/csml/SwapOutAdfCommand;

    move-result-object p1

    .line 231
    :try_start_4
    iget-object v0, p0, Lcom/android/server/uwb/secure/FiRaSecureChannel;->mSecureElementChannel:Lcom/android/server/uwb/secure/SecureElementChannel;

    .line 233
    invoke-virtual {v0, p1}, Lcom/android/server/uwb/secure/SecureElementChannel;->transmit(Lcom/android/server/uwb/secure/csml/FiRaCommand;)Lcom/android/server/uwb/secure/iso7816/ResponseApdu;

    move-result-object p1

    .line 232
    invoke-static {p1}, Lcom/android/server/uwb/secure/csml/SwapOutAdfResponse;->fromResponseApdu(Lcom/android/server/uwb/secure/iso7816/ResponseApdu;)Lcom/android/server/uwb/secure/csml/SwapOutAdfResponse;

    move-result-object p1

    .line 234
    invoke-virtual {p1}, Lcom/android/server/uwb/secure/csml/FiRaResponse;->isSuccess()Z

    move-result v0

    if-eqz v0, :cond_1e

    .line 237
    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/uwb/secure/FiRaSecureChannel;->mDynamicSlotIdentifier:Ljava/util/Optional;

    const/4 p0, 0x1

    return p0

    :catch_1c
    move-exception p1

    goto :goto_2a

    .line 235
    :cond_1e
    new-instance v0, Ljava/lang/IllegalStateException;

    iget-object p1, p1, Lcom/android/server/uwb/secure/csml/FiRaResponse;->statusWord:Lcom/android/server/uwb/secure/iso7816/StatusWord;

    invoke-virtual {p1}, Lcom/android/server/uwb/secure/iso7816/StatusWord;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_2a
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_2a} :catch_1c
    .catch Ljava/lang/IllegalStateException; {:try_start_4 .. :try_end_2a} :catch_1c

    .line 239
    :goto_2a
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Failed to swap out ADF with exception: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/server/uwb/secure/FiRaSecureChannel;->logw(Ljava/lang/String;)V

    const/4 p0, 0x0

    return p0
.end method


# virtual methods
.method cleanUpTerminatedOrAbortedSession()V
    .registers 2

    .line 384
    iget-object p0, p0, Lcom/android/server/uwb/secure/FiRaSecureChannel;->mWorkHandler:Landroid/os/Handler;

    const/4 v0, 0x6

    .line 385
    invoke-virtual {p0, v0}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    .line 384
    invoke-virtual {p0, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    return-void
.end method

.method protected abstract doOpenSeChannelAfterInit()Z
.end method

.method protected handleScMessage(Landroid/os/Message;)V
    .registers 5

    .line 132
    iget v0, p1, Landroid/os/Message;->what:I

    if-eqz v0, :cond_5b

    const/4 v1, 0x4

    if-eq v0, v1, :cond_43

    const/4 v1, 0x5

    if-eq v0, v1, :cond_3b

    const/4 p1, 0x6

    if-eq v0, p1, :cond_e

    return-void

    .line 173
    :cond_e
    iget-object p1, p0, Lcom/android/server/uwb/secure/FiRaSecureChannel;->mDynamicSlotIdentifier:Ljava/util/Optional;

    new-instance v0, Lcom/android/server/uwb/secure/FiRaSecureChannel$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0}, Lcom/android/server/uwb/secure/FiRaSecureChannel$$ExternalSyntheticLambda2;-><init>(Lcom/android/server/uwb/secure/FiRaSecureChannel;)V

    invoke-virtual {p1, v0}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    .line 175
    iget-object p1, p0, Lcom/android/server/uwb/secure/FiRaSecureChannel;->mSecureElementChannel:Lcom/android/server/uwb/secure/SecureElementChannel;

    invoke-virtual {p1}, Lcom/android/server/uwb/secure/SecureElementChannel;->closeChannel()Z

    move-result p1

    if-eqz p1, :cond_2b

    .line 176
    sget-object p1, Lcom/android/server/uwb/secure/FiRaSecureChannel$Status;->INITIALIZED:Lcom/android/server/uwb/secure/FiRaSecureChannel$Status;

    iput-object p1, p0, Lcom/android/server/uwb/secure/FiRaSecureChannel;->mStatus:Lcom/android/server/uwb/secure/FiRaSecureChannel$Status;

    .line 177
    iget-object p0, p0, Lcom/android/server/uwb/secure/FiRaSecureChannel;->mSecureChannelCallback:Lcom/android/server/uwb/secure/FiRaSecureChannel$SecureChannelCallback;

    const/4 p1, 0x0

    invoke-interface {p0, p1}, Lcom/android/server/uwb/secure/FiRaSecureChannel$SecureChannelCallback;->onSeChannelClosed(Z)V

    return-void

    .line 179
    :cond_2b
    const-string p1, "error happened on closing SE channel"

    invoke-direct {p0, p1}, Lcom/android/server/uwb/secure/FiRaSecureChannel;->logw(Ljava/lang/String;)V

    .line 180
    sget-object p1, Lcom/android/server/uwb/secure/FiRaSecureChannel$Status;->ABNORMAL:Lcom/android/server/uwb/secure/FiRaSecureChannel$Status;

    iput-object p1, p0, Lcom/android/server/uwb/secure/FiRaSecureChannel;->mStatus:Lcom/android/server/uwb/secure/FiRaSecureChannel$Status;

    .line 181
    iget-object p0, p0, Lcom/android/server/uwb/secure/FiRaSecureChannel;->mSecureChannelCallback:Lcom/android/server/uwb/secure/FiRaSecureChannel$SecureChannelCallback;

    const/4 p1, 0x1

    invoke-interface {p0, p1}, Lcom/android/server/uwb/secure/FiRaSecureChannel$SecureChannelCallback;->onSeChannelClosed(Z)V

    return-void

    .line 169
    :cond_3b
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, [B

    .line 170
    invoke-virtual {p0, p1}, Lcom/android/server/uwb/secure/FiRaSecureChannel;->processRemoteCommandOrResponse([B)V

    return-void

    .line 147
    :cond_43
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, [B

    .line 148
    iget p1, p1, Landroid/os/Message;->arg1:I

    if-nez p1, :cond_4e

    .line 151
    sget-object p1, Lcom/android/server/uwb/discovery/info/FiraConnectorMessage$MessageType;->COMMAND:Lcom/android/server/uwb/discovery/info/FiraConnectorMessage$MessageType;

    goto :goto_50

    :cond_4e
    sget-object p1, Lcom/android/server/uwb/discovery/info/FiraConnectorMessage$MessageType;->COMMAND_RESPOND:Lcom/android/server/uwb/discovery/info/FiraConnectorMessage$MessageType;

    .line 152
    :goto_50
    iget-object v1, p0, Lcom/android/server/uwb/secure/FiRaSecureChannel;->mTransport:Lcom/android/server/uwb/discovery/Transport;

    new-instance v2, Lcom/android/server/uwb/secure/FiRaSecureChannel$3;

    invoke-direct {v2, p0}, Lcom/android/server/uwb/secure/FiRaSecureChannel$3;-><init>(Lcom/android/server/uwb/secure/FiRaSecureChannel;)V

    invoke-interface {v1, p1, v0, v2}, Lcom/android/server/uwb/discovery/Transport;->sendData(Lcom/android/server/uwb/discovery/info/FiraConnectorMessage$MessageType;[BLcom/android/server/uwb/discovery/Transport$SendingDataCallback;)V

    return-void

    .line 134
    :cond_5b
    iget-object p1, p0, Lcom/android/server/uwb/secure/FiRaSecureChannel;->mSecureElementChannel:Lcom/android/server/uwb/secure/SecureElementChannel;

    new-instance v0, Lcom/android/server/uwb/secure/FiRaSecureChannel$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lcom/android/server/uwb/secure/FiRaSecureChannel$$ExternalSyntheticLambda1;-><init>(Lcom/android/server/uwb/secure/FiRaSecureChannel;)V

    invoke-virtual {p1, v0}, Lcom/android/server/uwb/secure/SecureElementChannel;->init(Lcom/android/server/uwb/secure/omapi/OmapiConnection$InitCompletionCallback;)V

    return-void
.end method

.method public init(Lcom/android/server/uwb/secure/FiRaSecureChannel$SecureChannelCallback;)V
    .registers 4

    .line 194
    iget-object v0, p0, Lcom/android/server/uwb/secure/FiRaSecureChannel;->mStatus:Lcom/android/server/uwb/secure/FiRaSecureChannel$Status;

    sget-object v1, Lcom/android/server/uwb/secure/FiRaSecureChannel$Status;->ABNORMAL:Lcom/android/server/uwb/secure/FiRaSecureChannel$Status;

    if-eq v0, v1, :cond_13

    .line 197
    iget-object v0, p0, Lcom/android/server/uwb/secure/FiRaSecureChannel;->mWorkHandler:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    .line 198
    iput-object p1, p0, Lcom/android/server/uwb/secure/FiRaSecureChannel;->mSecureChannelCallback:Lcom/android/server/uwb/secure/FiRaSecureChannel$SecureChannelCallback;

    return-void

    .line 195
    :cond_13
    const-string p0, "fatal error, the session should be discarded"

    invoke-static {p0}, Lcom/android/server/uwb/UwbServiceCore$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-void
.end method

.method protected abstract preprocessRemoteCommand([B)Z
.end method

.method processRemoteCommandOrResponse([B)V
    .registers 5

    .line 251
    const-string v0, "Dispatch Command error: "

    invoke-virtual {p0, p1}, Lcom/android/server/uwb/secure/FiRaSecureChannel;->preprocessRemoteCommand([B)Z

    move-result v1

    if-eqz v1, :cond_a

    goto/16 :goto_86

    .line 256
    :cond_a
    :try_start_a
    iget-object v1, p0, Lcom/android/server/uwb/secure/FiRaSecureChannel;->mSecureElementChannel:Lcom/android/server/uwb/secure/SecureElementChannel;

    invoke-virtual {v1}, Lcom/android/server/uwb/secure/SecureElementChannel;->isOpened()Z

    move-result v1

    if-eqz v1, :cond_4c

    .line 260
    invoke-static {p1}, Lcom/android/server/uwb/secure/csml/DispatchCommand;->build([B)Lcom/android/server/uwb/secure/csml/DispatchCommand;

    move-result-object p1

    .line 261
    iget-object v1, p0, Lcom/android/server/uwb/secure/FiRaSecureChannel;->mSecureElementChannel:Lcom/android/server/uwb/secure/SecureElementChannel;

    .line 263
    invoke-virtual {v1, p1}, Lcom/android/server/uwb/secure/SecureElementChannel;->transmit(Lcom/android/server/uwb/secure/csml/FiRaCommand;)Lcom/android/server/uwb/secure/iso7816/ResponseApdu;

    move-result-object p1

    .line 262
    invoke-static {p1}, Lcom/android/server/uwb/secure/csml/DispatchResponse;->fromResponseApdu(Lcom/android/server/uwb/secure/iso7816/ResponseApdu;)Lcom/android/server/uwb/secure/csml/DispatchResponse;

    move-result-object p1

    .line 264
    iget-object v1, p0, Lcom/android/server/uwb/secure/FiRaSecureChannel;->mStatus:Lcom/android/server/uwb/secure/FiRaSecureChannel$Status;

    sget-object v2, Lcom/android/server/uwb/secure/FiRaSecureChannel$Status;->ESTABLISHED:Lcom/android/server/uwb/secure/FiRaSecureChannel$Status;

    if-ne v1, v2, :cond_2e

    .line 266
    iget-object v0, p0, Lcom/android/server/uwb/secure/FiRaSecureChannel;->mSecureChannelCallback:Lcom/android/server/uwb/secure/FiRaSecureChannel$SecureChannelCallback;

    invoke-interface {v0, p1}, Lcom/android/server/uwb/secure/FiRaSecureChannel$SecureChannelCallback;->onDispatchResponseAvailable(Lcom/android/server/uwb/secure/csml/DispatchResponse;)V

    return-void

    :catch_2c
    move-exception p1

    goto :goto_54

    .line 268
    :cond_2e
    invoke-virtual {p1}, Lcom/android/server/uwb/secure/csml/FiRaResponse;->isSuccess()Z

    move-result v1

    if-eqz v1, :cond_38

    .line 272
    invoke-direct {p0, p1}, Lcom/android/server/uwb/secure/FiRaSecureChannel;->handleDispatchResponseForSc(Lcom/android/server/uwb/secure/csml/DispatchResponse;)V

    return-void

    .line 269
    :cond_38
    new-instance v1, Ljava/lang/IllegalStateException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p1, p1, Lcom/android/server/uwb/secure/csml/FiRaResponse;->statusWord:Lcom/android/server/uwb/secure/iso7816/StatusWord;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 257
    :cond_4c
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "the SE is not opened to handle command."

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_54
    .catch Ljava/io/IOException; {:try_start_a .. :try_end_54} :catch_2c
    .catch Ljava/lang/IllegalStateException; {:try_start_a .. :try_end_54} :catch_2c

    .line 275
    :goto_54
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Dispatch command failed for "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/server/uwb/secure/FiRaSecureChannel;->logw(Ljava/lang/String;)V

    .line 276
    iget-object p1, p0, Lcom/android/server/uwb/secure/FiRaSecureChannel;->mStatus:Lcom/android/server/uwb/secure/FiRaSecureChannel$Status;

    sget-object v0, Lcom/android/server/uwb/secure/FiRaSecureChannel$Status;->ESTABLISHED:Lcom/android/server/uwb/secure/FiRaSecureChannel$Status;

    .line 283
    iget-object v1, p0, Lcom/android/server/uwb/secure/FiRaSecureChannel;->mSecureChannelCallback:Lcom/android/server/uwb/secure/FiRaSecureChannel$SecureChannelCallback;

    if-eq p1, v0, :cond_83

    .line 277
    sget-object p1, Lcom/android/server/uwb/secure/FiRaSecureChannel$SetupError;->DISPATCH:Lcom/android/server/uwb/secure/FiRaSecureChannel$SetupError;

    invoke-interface {v1, p1}, Lcom/android/server/uwb/secure/FiRaSecureChannel$SecureChannelCallback;->onSetUpError(Lcom/android/server/uwb/secure/FiRaSecureChannel$SetupError;)V

    .line 278
    sget-object p1, Lcom/android/server/uwb/secure/iso7816/ResponseApdu;->SW_CONDITIONS_NOT_SATISFIED_APDU:Lcom/android/server/uwb/secure/iso7816/ResponseApdu;

    .line 279
    iget-object p0, p0, Lcom/android/server/uwb/secure/FiRaSecureChannel;->mWorkHandler:Landroid/os/Handler;

    const/4 v0, 0x4

    .line 280
    invoke-virtual {p1}, Lcom/android/server/uwb/secure/iso7816/ResponseApdu;->toByteArray()[B

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    .line 279
    invoke-virtual {p0, p1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    goto :goto_86

    .line 283
    :cond_83
    invoke-interface {v1}, Lcom/android/server/uwb/secure/FiRaSecureChannel$SecureChannelCallback;->onDispatchCommandFailure()V

    :goto_86
    return-void
.end method

.method sendLocalCommandApdu(Lcom/android/server/uwb/secure/iso7816/CommandApdu;Lcom/android/server/uwb/secure/FiRaSecureChannel$ExternalRequestCallback;)V
    .registers 5

    .line 400
    iget-object v0, p0, Lcom/android/server/uwb/secure/FiRaSecureChannel;->mWorkHandler:Landroid/os/Handler;

    new-instance v1, Lcom/android/server/uwb/secure/FiRaSecureChannel$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1, p2}, Lcom/android/server/uwb/secure/FiRaSecureChannel$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/uwb/secure/FiRaSecureChannel;Lcom/android/server/uwb/secure/iso7816/CommandApdu;Lcom/android/server/uwb/secure/FiRaSecureChannel$ExternalRequestCallback;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method sendLocalFiRaCommand(Lcom/android/server/uwb/secure/csml/FiRaCommand;Lcom/android/server/uwb/secure/FiRaSecureChannel$ExternalRequestCallback;)V
    .registers 3

    .line 391
    invoke-virtual {p1}, Lcom/android/server/uwb/secure/csml/FiRaCommand;->getCommandApdu()Lcom/android/server/uwb/secure/iso7816/CommandApdu;

    move-result-object p1

    invoke-virtual {p0, p1, p2}, Lcom/android/server/uwb/secure/FiRaSecureChannel;->sendLocalCommandApdu(Lcom/android/server/uwb/secure/iso7816/CommandApdu;Lcom/android/server/uwb/secure/FiRaSecureChannel$ExternalRequestCallback;)V

    return-void
.end method

.method sendRawDataToRemote([B)V
    .registers 3

    .line 380
    iget-object p0, p0, Lcom/android/server/uwb/secure/FiRaSecureChannel;->mWorkHandler:Landroid/os/Handler;

    const/4 v0, 0x4

    invoke-virtual {p0, v0, p1}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    return-void
.end method

.method protected final swapInAdf([BLcom/android/server/uwb/util/ObjectIdentifier;[B)Z
    .registers 4

    .line 211
    invoke-static {p1, p2, p3}, Lcom/android/server/uwb/secure/csml/SwapInAdfCommand;->build([BLcom/android/server/uwb/util/ObjectIdentifier;[B)Lcom/android/server/uwb/secure/csml/SwapInAdfCommand;

    move-result-object p1

    .line 213
    :try_start_4
    iget-object p2, p0, Lcom/android/server/uwb/secure/FiRaSecureChannel;->mSecureElementChannel:Lcom/android/server/uwb/secure/SecureElementChannel;

    .line 215
    invoke-virtual {p2, p1}, Lcom/android/server/uwb/secure/SecureElementChannel;->transmit(Lcom/android/server/uwb/secure/csml/FiRaCommand;)Lcom/android/server/uwb/secure/iso7816/ResponseApdu;

    move-result-object p1

    .line 214
    invoke-static {p1}, Lcom/android/server/uwb/secure/csml/SwapInAdfResponse;->fromResponseApdu(Lcom/android/server/uwb/secure/iso7816/ResponseApdu;)Lcom/android/server/uwb/secure/csml/SwapInAdfResponse;

    move-result-object p1

    .line 216
    invoke-virtual {p1}, Lcom/android/server/uwb/secure/csml/FiRaResponse;->isSuccess()Z

    move-result p2

    if-eqz p2, :cond_24

    iget-object p2, p1, Lcom/android/server/uwb/secure/csml/SwapInAdfResponse;->slotIdentifier:Ljava/util/Optional;

    invoke-virtual {p2}, Ljava/util/Optional;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_24

    .line 219
    iget-object p1, p1, Lcom/android/server/uwb/secure/csml/SwapInAdfResponse;->slotIdentifier:Ljava/util/Optional;

    iput-object p1, p0, Lcom/android/server/uwb/secure/FiRaSecureChannel;->mDynamicSlotIdentifier:Ljava/util/Optional;

    const/4 p0, 0x1

    return p0

    :catch_22
    move-exception p1

    goto :goto_30

    .line 217
    :cond_24
    new-instance p2, Ljava/lang/IllegalStateException;

    iget-object p1, p1, Lcom/android/server/uwb/secure/csml/FiRaResponse;->statusWord:Lcom/android/server/uwb/secure/iso7816/StatusWord;

    invoke-virtual {p1}, Lcom/android/server/uwb/secure/iso7816/StatusWord;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p2
    :try_end_30
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_30} :catch_22
    .catch Ljava/lang/IllegalStateException; {:try_start_4 .. :try_end_30} :catch_22

    .line 223
    :goto_30
    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "error on swapping in ADF: "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/server/uwb/secure/FiRaSecureChannel;->logw(Ljava/lang/String;)V

    const/4 p0, 0x0

    return p0
.end method

.method terminateLocally()V
    .registers 3

    .line 425
    iget-object v0, p0, Lcom/android/server/uwb/secure/FiRaSecureChannel;->mWorkHandler:Landroid/os/Handler;

    new-instance v1, Lcom/android/server/uwb/secure/FiRaSecureChannel$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0}, Lcom/android/server/uwb/secure/FiRaSecureChannel$$ExternalSyntheticLambda3;-><init>(Lcom/android/server/uwb/secure/FiRaSecureChannel;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
