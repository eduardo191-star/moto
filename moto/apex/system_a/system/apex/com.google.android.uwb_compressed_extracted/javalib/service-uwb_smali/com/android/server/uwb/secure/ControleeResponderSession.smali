.class public Lcom/android/server/uwb/secure/ControleeResponderSession;
.super Lcom/android/server/uwb/secure/ResponderSession;
.source "ControleeResponderSession.java"


# direct methods
.method static bridge synthetic -$$Nest$mlogd(Lcom/android/server/uwb/secure/ControleeResponderSession;Ljava/lang/String;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/uwb/secure/ControleeResponderSession;->logd(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mlogw(Lcom/android/server/uwb/secure/ControleeResponderSession;Ljava/lang/String;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/uwb/secure/ControleeResponderSession;->logw(Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Landroid/os/Looper;Lcom/android/server/uwb/secure/FiRaSecureChannel;Lcom/android/server/uwb/secure/SecureSession$Callback;Lcom/android/server/uwb/pm/RunningProfileSessionInfo;)V
    .registers 5

    .line 49
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/server/uwb/secure/ResponderSession;-><init>(Landroid/os/Looper;Lcom/android/server/uwb/secure/FiRaSecureChannel;Lcom/android/server/uwb/secure/SecureSession$Callback;Lcom/android/server/uwb/pm/RunningProfileSessionInfo;)V

    return-void
.end method

.method private logd(Ljava/lang/String;)V
    .registers 2

    .line 149
    const-string p0, "ControleeResponder"

    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private logw(Ljava/lang/String;)V
    .registers 2

    .line 153
    const-string p0, "ControleeResponder"

    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method


# virtual methods
.method protected handleFiRaSecureChannelEstablished()V
    .registers 4

    .line 54
    invoke-super {p0}, Lcom/android/server/uwb/secure/ResponderSession;->handleFiRaSecureChannelEstablished()V

    .line 56
    new-instance v0, Lcom/android/server/uwb/secure/iso7816/TlvDatum;

    sget-object v1, Lcom/android/server/uwb/secure/csml/CsmlUtil;->CONTROLEE_INFO_DO_TAG:Lcom/android/server/uwb/secure/iso7816/TlvDatum$Tag;

    iget-object v2, p0, Lcom/android/server/uwb/secure/SecureSession;->mRunningProfileSessionInfo:Lcom/android/server/uwb/pm/RunningProfileSessionInfo;

    iget-object v2, v2, Lcom/android/server/uwb/pm/RunningProfileSessionInfo;->controleeInfo:Ljava/util/Optional;

    .line 59
    invoke-virtual {v2}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/uwb/secure/csml/ControleeInfo;

    invoke-virtual {v2}, Lcom/android/server/uwb/secure/csml/ControleeInfo;->toBytes()[B

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lcom/android/server/uwb/secure/iso7816/TlvDatum;-><init>(Lcom/android/server/uwb/secure/iso7816/TlvDatum$Tag;[B)V

    .line 57
    invoke-static {v0}, Lcom/android/server/uwb/secure/csml/CsmlUtil;->constructGetOrPutDoTlv(Lcom/android/server/uwb/secure/iso7816/TlvDatum;)Lcom/android/server/uwb/secure/iso7816/TlvDatum;

    move-result-object v0

    .line 56
    invoke-static {v0}, Lcom/android/server/uwb/secure/csml/PutDoCommand;->build(Lcom/android/server/uwb/secure/iso7816/TlvDatum;)Lcom/android/server/uwb/secure/csml/PutDoCommand;

    move-result-object v0

    .line 60
    iget-object v1, p0, Lcom/android/server/uwb/secure/SecureSession;->mFiRaSecureChannel:Lcom/android/server/uwb/secure/FiRaSecureChannel;

    new-instance v2, Lcom/android/server/uwb/secure/ControleeResponderSession$1;

    invoke-direct {v2, p0}, Lcom/android/server/uwb/secure/ControleeResponderSession$1;-><init>(Lcom/android/server/uwb/secure/ControleeResponderSession;)V

    invoke-virtual {v1, v0, v2}, Lcom/android/server/uwb/secure/FiRaSecureChannel;->sendLocalFiRaCommand(Lcom/android/server/uwb/secure/csml/FiRaCommand;Lcom/android/server/uwb/secure/FiRaSecureChannel$ExternalRequestCallback;)V

    return-void
.end method

.method protected onDispatchResponseReceived(Lcom/android/server/uwb/secure/csml/DispatchResponse;)Z
    .registers 6

    .line 79
    iget-object p1, p1, Lcom/android/server/uwb/secure/csml/DispatchResponse;->notifications:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const/4 v0, 0x0

    :goto_7
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_30

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/uwb/secure/csml/DispatchResponse$Notification;

    .line 80
    iget v2, v1, Lcom/android/server/uwb/secure/csml/DispatchResponse$Notification;->notificationEventId:I

    const/4 v3, 0x2

    if-eq v2, v3, :cond_2c

    .line 86
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Unexpected notification from dispatch response: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, v1, Lcom/android/server/uwb/secure/csml/DispatchResponse$Notification;->notificationEventId:I

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/android/server/uwb/secure/ControleeResponderSession;->logw(Ljava/lang/String;)V

    goto :goto_7

    .line 83
    :cond_2c
    check-cast v1, Lcom/android/server/uwb/secure/csml/DispatchResponse$RdsAvailableNotification;

    move-object v0, v1

    goto :goto_7

    :cond_30
    const/4 p1, 0x0

    if-eqz v0, :cond_b8

    .line 92
    iget-boolean v1, p0, Lcom/android/server/uwb/secure/SecureSession;->mIsDefaultUniqueSessionId:Z

    if-eqz v1, :cond_4c

    iget-object v1, p0, Lcom/android/server/uwb/secure/SecureSession;->mUniqueSessionId:Ljava/util/Optional;

    invoke-virtual {v1}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    iget v2, v0, Lcom/android/server/uwb/secure/csml/DispatchResponse$RdsAvailableNotification;->sessionId:I

    if-eq v1, v2, :cond_4c

    .line 93
    const-string v1, "The default session Id is changed, which is not expected."

    invoke-direct {p0, v1}, Lcom/android/server/uwb/secure/ControleeResponderSession;->logw(Ljava/lang/String;)V

    .line 95
    :cond_4c
    iget v1, v0, Lcom/android/server/uwb/secure/csml/DispatchResponse$RdsAvailableNotification;->sessionId:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Optional;->of(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object v1

    iput-object v1, p0, Lcom/android/server/uwb/secure/SecureSession;->mUniqueSessionId:Ljava/util/Optional;

    .line 97
    iget-object v1, v0, Lcom/android/server/uwb/secure/csml/DispatchResponse$RdsAvailableNotification;->arbitraryData:Ljava/util/Optional;

    invoke-virtual {v1}, Ljava/util/Optional;->isPresent()Z

    move-result v1

    if-eqz v1, :cond_9f

    iget-object v1, v0, Lcom/android/server/uwb/secure/csml/DispatchResponse$RdsAvailableNotification;->arbitraryData:Ljava/util/Optional;

    .line 98
    invoke-virtual {v1}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [B

    invoke-static {v1}, Lcom/android/server/uwb/secure/csml/CsmlUtil;->isSessionDataDo([B)Z

    move-result v1

    if-eqz v1, :cond_9f

    .line 99
    const-string v1, "SessionData is in RDS available notification."

    invoke-direct {p0, v1}, Lcom/android/server/uwb/secure/ControleeResponderSession;->logd(Ljava/lang/String;)V

    .line 100
    iget-object v0, v0, Lcom/android/server/uwb/secure/csml/DispatchResponse$RdsAvailableNotification;->arbitraryData:Ljava/util/Optional;

    .line 101
    invoke-virtual {v0}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    invoke-static {v0}, Lcom/android/server/uwb/secure/iso7816/TlvParser;->parseOneTlv([B)Lcom/android/server/uwb/secure/iso7816/TlvDatum;

    move-result-object v0

    iget-object v0, v0, Lcom/android/server/uwb/secure/iso7816/TlvDatum;->value:[B

    .line 100
    invoke-static {v0}, Lcom/android/server/uwb/secure/csml/SessionData;->fromBytes([B)Lcom/android/server/uwb/secure/csml/SessionData;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/uwb/secure/SecureSession;->mSessionData:Lcom/android/server/uwb/secure/csml/SessionData;

    .line 102
    iget-object v0, p0, Lcom/android/server/uwb/secure/SecureSession;->mSessionCallback:Lcom/android/server/uwb/secure/SecureSession$Callback;

    iget-object v1, p0, Lcom/android/server/uwb/secure/SecureSession;->mUniqueSessionId:Ljava/util/Optional;

    .line 103
    invoke-virtual {v1}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    iget-object p0, p0, Lcom/android/server/uwb/secure/SecureSession;->mSessionData:Lcom/android/server/uwb/secure/csml/SessionData;

    .line 104
    invoke-static {p0}, Ljava/util/Optional;->of(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p0

    .line 102
    invoke-interface {v0, v1, p0, p1}, Lcom/android/server/uwb/secure/SecureSession$Callback;->onSessionDataReady(ILjava/util/Optional;Z)V

    goto :goto_b6

    .line 107
    :cond_9f
    const-string p1, "try to read SessionData in applet."

    invoke-direct {p0, p1}, Lcom/android/server/uwb/secure/ControleeResponderSession;->logd(Ljava/lang/String;)V

    .line 109
    invoke-static {}, Lcom/android/server/uwb/secure/csml/CsmlUtil;->constructSessionDataGetDoTlv()Lcom/android/server/uwb/secure/iso7816/TlvDatum;

    move-result-object p1

    invoke-static {p1}, Lcom/android/server/uwb/secure/csml/GetDoCommand;->build(Lcom/android/server/uwb/secure/iso7816/TlvDatum;)Lcom/android/server/uwb/secure/csml/GetDoCommand;

    move-result-object p1

    .line 110
    iget-object v0, p0, Lcom/android/server/uwb/secure/SecureSession;->mFiRaSecureChannel:Lcom/android/server/uwb/secure/FiRaSecureChannel;

    new-instance v1, Lcom/android/server/uwb/secure/ControleeResponderSession$2;

    invoke-direct {v1, p0}, Lcom/android/server/uwb/secure/ControleeResponderSession$2;-><init>(Lcom/android/server/uwb/secure/ControleeResponderSession;)V

    invoke-virtual {v0, p1, v1}, Lcom/android/server/uwb/secure/FiRaSecureChannel;->sendLocalFiRaCommand(Lcom/android/server/uwb/secure/csml/FiRaCommand;Lcom/android/server/uwb/secure/FiRaSecureChannel$ExternalRequestCallback;)V

    :goto_b6
    const/4 p0, 0x1

    return p0

    :cond_b8
    return p1
.end method

.method protected onUnsolicitedDataToHostReceived([B)V
    .registers 4

    .line 145
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "unsolicited data received: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Lcom/android/server/uwb/util/DataTypeConversionUtil;->byteArrayToHexString([B)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/server/uwb/secure/ControleeResponderSession;->logd(Ljava/lang/String;)V

    return-void
.end method
