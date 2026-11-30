.class public Lcom/android/server/uwb/secure/ControllerResponderSession;
.super Lcom/android/server/uwb/secure/ResponderSession;
.source "ControllerResponderSession.java"


# direct methods
.method static bridge synthetic -$$Nest$mgenerateAndPutSessionDataToApplet(Lcom/android/server/uwb/secure/ControllerResponderSession;Lcom/android/server/uwb/secure/csml/ControleeInfo;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/uwb/secure/ControllerResponderSession;->generateAndPutSessionDataToApplet(Lcom/android/server/uwb/secure/csml/ControleeInfo;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mlogw(Lcom/android/server/uwb/secure/ControllerResponderSession;Ljava/lang/String;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/uwb/secure/ControllerResponderSession;->logw(Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Landroid/os/Looper;Lcom/android/server/uwb/secure/FiRaSecureChannel;Lcom/android/server/uwb/secure/SecureSession$Callback;Lcom/android/server/uwb/pm/RunningProfileSessionInfo;)V
    .registers 5

    .line 50
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/server/uwb/secure/ResponderSession;-><init>(Landroid/os/Looper;Lcom/android/server/uwb/secure/FiRaSecureChannel;Lcom/android/server/uwb/secure/SecureSession$Callback;Lcom/android/server/uwb/pm/RunningProfileSessionInfo;)V

    const/4 p1, 0x1

    .line 51
    iput-boolean p1, p0, Lcom/android/server/uwb/secure/SecureSession;->mIsController:Z

    return-void
.end method

.method private generateAndPutSessionDataToApplet(Lcom/android/server/uwb/secure/csml/ControleeInfo;)V
    .registers 9

    .line 118
    :try_start_0
    iget-object v0, p0, Lcom/android/server/uwb/secure/SecureSession;->mRunningProfileSessionInfo:Lcom/android/server/uwb/pm/RunningProfileSessionInfo;

    iget-object v1, v0, Lcom/android/server/uwb/pm/RunningProfileSessionInfo;->uwbCapability:Lcom/android/server/uwb/secure/csml/UwbCapability;

    iget-object v3, v0, Lcom/android/server/uwb/pm/RunningProfileSessionInfo;->sharedPrimarySessionId:Ljava/util/Optional;

    iget-object v4, v0, Lcom/android/server/uwb/pm/RunningProfileSessionInfo;->sharedPrimarySessionKeyInfo:Ljava/util/Optional;

    iget-object v0, p0, Lcom/android/server/uwb/secure/SecureSession;->mUniqueSessionId:Ljava/util/Optional;

    .line 123
    invoke-virtual {v0}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v5

    iget-boolean v0, p0, Lcom/android/server/uwb/secure/SecureSession;->mIsDefaultUniqueSessionId:Z

    xor-int/lit8 v6, v0, 0x1

    move-object v2, p1

    .line 118
    invoke-static/range {v1 .. v6}, Lcom/android/server/uwb/secure/csml/CsmlUtil;->generateSessionData(Lcom/android/server/uwb/secure/csml/UwbCapability;Lcom/android/server/uwb/secure/csml/ControleeInfo;Ljava/util/Optional;Ljava/util/Optional;IZ)Lcom/android/server/uwb/secure/csml/SessionData;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/uwb/secure/SecureSession;->mSessionData:Lcom/android/server/uwb/secure/csml/SessionData;
    :try_end_1f
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_1f} :catch_20

    goto :goto_3b

    :catch_20
    move-exception v0

    move-object p1, v0

    .line 126
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Uwb capability may not be compatible: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/server/uwb/secure/ControllerResponderSession;->logw(Ljava/lang/String;)V

    .line 127
    invoke-virtual {p0}, Lcom/android/server/uwb/secure/ResponderSession;->terminateSession()V

    .line 128
    iget-object p1, p0, Lcom/android/server/uwb/secure/SecureSession;->mSessionCallback:Lcom/android/server/uwb/secure/SecureSession$Callback;

    invoke-interface {p1}, Lcom/android/server/uwb/secure/SecureSession$Callback;->onSessionAborted()V

    .line 132
    :goto_3b
    new-instance p1, Lcom/android/server/uwb/secure/iso7816/TlvDatum;

    sget-object v0, Lcom/android/server/uwb/secure/csml/CsmlUtil;->SESSION_DATA_DO_TAG:Lcom/android/server/uwb/secure/iso7816/TlvDatum$Tag;

    iget-object v1, p0, Lcom/android/server/uwb/secure/SecureSession;->mSessionData:Lcom/android/server/uwb/secure/csml/SessionData;

    .line 134
    invoke-virtual {v1}, Lcom/android/server/uwb/secure/csml/SessionData;->toBytes()[B

    move-result-object v1

    invoke-direct {p1, v0, v1}, Lcom/android/server/uwb/secure/iso7816/TlvDatum;-><init>(Lcom/android/server/uwb/secure/iso7816/TlvDatum$Tag;[B)V

    .line 133
    invoke-static {p1}, Lcom/android/server/uwb/secure/csml/CsmlUtil;->constructGetOrPutDoTlv(Lcom/android/server/uwb/secure/iso7816/TlvDatum;)Lcom/android/server/uwb/secure/iso7816/TlvDatum;

    move-result-object p1

    invoke-static {p1}, Lcom/android/server/uwb/secure/csml/PutDoCommand;->build(Lcom/android/server/uwb/secure/iso7816/TlvDatum;)Lcom/android/server/uwb/secure/csml/PutDoCommand;

    move-result-object p1

    .line 135
    iget-object v0, p0, Lcom/android/server/uwb/secure/SecureSession;->mFiRaSecureChannel:Lcom/android/server/uwb/secure/FiRaSecureChannel;

    new-instance v1, Lcom/android/server/uwb/secure/ControllerResponderSession$2;

    invoke-direct {v1, p0}, Lcom/android/server/uwb/secure/ControllerResponderSession$2;-><init>(Lcom/android/server/uwb/secure/ControllerResponderSession;)V

    invoke-virtual {v0, p1, v1}, Lcom/android/server/uwb/secure/FiRaSecureChannel;->sendLocalFiRaCommand(Lcom/android/server/uwb/secure/csml/FiRaCommand;Lcom/android/server/uwb/secure/FiRaSecureChannel$ExternalRequestCallback;)V

    return-void
.end method

.method private handleControleeInfoAvailable(Lcom/android/server/uwb/secure/csml/DispatchResponse$ControleeInfoAvailableNotification;)V
    .registers 4

    .line 87
    iget-object v0, p1, Lcom/android/server/uwb/secure/csml/DispatchResponse$ControleeInfoAvailableNotification;->arbitraryData:[B

    invoke-static {v0}, Lcom/android/server/uwb/secure/csml/CsmlUtil;->isControleeInfoDo([B)Z

    move-result v0

    if-eqz v0, :cond_18

    .line 88
    iget-object p1, p1, Lcom/android/server/uwb/secure/csml/DispatchResponse$ControleeInfoAvailableNotification;->arbitraryData:[B

    .line 89
    invoke-static {p1}, Lcom/android/server/uwb/secure/iso7816/TlvParser;->parseOneTlv([B)Lcom/android/server/uwb/secure/iso7816/TlvDatum;

    move-result-object p1

    iget-object p1, p1, Lcom/android/server/uwb/secure/iso7816/TlvDatum;->value:[B

    invoke-static {p1}, Lcom/android/server/uwb/secure/csml/ControleeInfo;->fromBytes([B)Lcom/android/server/uwb/secure/csml/ControleeInfo;

    move-result-object p1

    .line 91
    invoke-direct {p0, p1}, Lcom/android/server/uwb/secure/ControllerResponderSession;->generateAndPutSessionDataToApplet(Lcom/android/server/uwb/secure/csml/ControleeInfo;)V

    return-void

    .line 93
    :cond_18
    const-string p1, "try to get ControleeInfo from applet."

    invoke-direct {p0, p1}, Lcom/android/server/uwb/secure/ControllerResponderSession;->logd(Ljava/lang/String;)V

    .line 94
    sget-object p1, Lcom/android/server/uwb/secure/csml/CsmlUtil;->CONTROLEE_INFO_DO_TAG:Lcom/android/server/uwb/secure/iso7816/TlvDatum$Tag;

    .line 95
    invoke-static {p1}, Lcom/android/server/uwb/secure/csml/CsmlUtil;->constructGetDoTlv(Lcom/android/server/uwb/secure/iso7816/TlvDatum$Tag;)Lcom/android/server/uwb/secure/iso7816/TlvDatum;

    move-result-object p1

    invoke-static {p1}, Lcom/android/server/uwb/secure/csml/GetDoCommand;->build(Lcom/android/server/uwb/secure/iso7816/TlvDatum;)Lcom/android/server/uwb/secure/csml/GetDoCommand;

    move-result-object p1

    .line 96
    iget-object v0, p0, Lcom/android/server/uwb/secure/SecureSession;->mFiRaSecureChannel:Lcom/android/server/uwb/secure/FiRaSecureChannel;

    new-instance v1, Lcom/android/server/uwb/secure/ControllerResponderSession$1;

    invoke-direct {v1, p0}, Lcom/android/server/uwb/secure/ControllerResponderSession$1;-><init>(Lcom/android/server/uwb/secure/ControllerResponderSession;)V

    invoke-virtual {v0, p1, v1}, Lcom/android/server/uwb/secure/FiRaSecureChannel;->sendLocalFiRaCommand(Lcom/android/server/uwb/secure/csml/FiRaCommand;Lcom/android/server/uwb/secure/FiRaSecureChannel$ExternalRequestCallback;)V

    return-void
.end method

.method private handleRdsAvailable(Lcom/android/server/uwb/secure/csml/DispatchResponse$RdsAvailableNotification;)V
    .registers 4

    .line 152
    iget-object v0, p0, Lcom/android/server/uwb/secure/SecureSession;->mSessionData:Lcom/android/server/uwb/secure/csml/SessionData;

    if-nez v0, :cond_12

    .line 153
    const-string p1, "session data is not available."

    invoke-direct {p0, p1}, Lcom/android/server/uwb/secure/ControllerResponderSession;->logw(Ljava/lang/String;)V

    .line 154
    invoke-virtual {p0}, Lcom/android/server/uwb/secure/ResponderSession;->terminateSession()V

    .line 155
    iget-object p0, p0, Lcom/android/server/uwb/secure/SecureSession;->mSessionCallback:Lcom/android/server/uwb/secure/SecureSession$Callback;

    invoke-interface {p0}, Lcom/android/server/uwb/secure/SecureSession$Callback;->onSessionAborted()V

    return-void

    .line 158
    :cond_12
    iget-object v0, p0, Lcom/android/server/uwb/secure/SecureSession;->mUniqueSessionId:Ljava/util/Optional;

    invoke-virtual {v0}, Ljava/util/Optional;->isPresent()Z

    move-result v0

    if-eqz v0, :cond_49

    iget-object v0, p0, Lcom/android/server/uwb/secure/SecureSession;->mUniqueSessionId:Ljava/util/Optional;

    invoke-virtual {v0}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iget v1, p1, Lcom/android/server/uwb/secure/csml/DispatchResponse$RdsAvailableNotification;->sessionId:I

    if-eq v0, v1, :cond_49

    .line 159
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "unique session id was present, shouldn\'t be updated as "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p1, Lcom/android/server/uwb/secure/csml/DispatchResponse$RdsAvailableNotification;->sessionId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/server/uwb/secure/ControllerResponderSession;->logw(Ljava/lang/String;)V

    .line 161
    iget p1, p1, Lcom/android/server/uwb/secure/csml/DispatchResponse$RdsAvailableNotification;->sessionId:I

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {p1}, Ljava/util/Optional;->of(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/uwb/secure/SecureSession;->mUniqueSessionId:Ljava/util/Optional;

    .line 163
    :cond_49
    iget-object p1, p0, Lcom/android/server/uwb/secure/SecureSession;->mSessionCallback:Lcom/android/server/uwb/secure/SecureSession$Callback;

    iget-object v0, p0, Lcom/android/server/uwb/secure/SecureSession;->mUniqueSessionId:Ljava/util/Optional;

    invoke-virtual {v0}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iget-object p0, p0, Lcom/android/server/uwb/secure/SecureSession;->mSessionData:Lcom/android/server/uwb/secure/csml/SessionData;

    .line 164
    invoke-static {p0}, Ljava/util/Optional;->of(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p0

    const/4 v1, 0x0

    .line 163
    invoke-interface {p1, v0, p0, v1}, Lcom/android/server/uwb/secure/SecureSession$Callback;->onSessionDataReady(ILjava/util/Optional;Z)V

    return-void
.end method

.method private logd(Ljava/lang/String;)V
    .registers 2

    .line 173
    const-string p0, "ControllerResponder"

    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private logw(Ljava/lang/String;)V
    .registers 2

    .line 177
    const-string p0, "ControllerResponder"

    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method


# virtual methods
.method protected onDispatchResponseReceived(Lcom/android/server/uwb/secure/csml/DispatchResponse;)Z
    .registers 7

    .line 58
    iget-object p1, p1, Lcom/android/server/uwb/secure/csml/DispatchResponse;->notifications:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const/4 v0, 0x0

    move-object v1, v0

    :goto_8
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_38

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/uwb/secure/csml/DispatchResponse$Notification;

    .line 59
    iget v3, v2, Lcom/android/server/uwb/secure/csml/DispatchResponse$Notification;->notificationEventId:I

    const/4 v4, 0x2

    if-eq v3, v4, :cond_34

    const/4 v4, 0x4

    if-eq v3, v4, :cond_30

    .line 69
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Unexpected notification from dispatch response: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, v2, Lcom/android/server/uwb/secure/csml/DispatchResponse$Notification;->notificationEventId:I

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/android/server/uwb/secure/ControllerResponderSession;->logw(Ljava/lang/String;)V

    goto :goto_8

    .line 65
    :cond_30
    check-cast v2, Lcom/android/server/uwb/secure/csml/DispatchResponse$ControleeInfoAvailableNotification;

    move-object v0, v2

    goto :goto_8

    .line 62
    :cond_34
    check-cast v2, Lcom/android/server/uwb/secure/csml/DispatchResponse$RdsAvailableNotification;

    move-object v1, v2

    goto :goto_8

    :cond_38
    const/4 p1, 0x1

    if-eqz v0, :cond_3f

    .line 75
    invoke-direct {p0, v0}, Lcom/android/server/uwb/secure/ControllerResponderSession;->handleControleeInfoAvailable(Lcom/android/server/uwb/secure/csml/DispatchResponse$ControleeInfoAvailableNotification;)V

    return p1

    :cond_3f
    if-eqz v1, :cond_45

    .line 79
    invoke-direct {p0, v1}, Lcom/android/server/uwb/secure/ControllerResponderSession;->handleRdsAvailable(Lcom/android/server/uwb/secure/csml/DispatchResponse$RdsAvailableNotification;)V

    return p1

    :cond_45
    const/4 p0, 0x0

    return p0
.end method

.method protected onUnsolicitedDataToHostReceived([B)V
    .registers 4

    .line 169
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "unsolicited data received: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Lcom/android/server/uwb/util/DataTypeConversionUtil;->byteArrayToHexString([B)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/server/uwb/secure/ControllerResponderSession;->logd(Ljava/lang/String;)V

    return-void
.end method
