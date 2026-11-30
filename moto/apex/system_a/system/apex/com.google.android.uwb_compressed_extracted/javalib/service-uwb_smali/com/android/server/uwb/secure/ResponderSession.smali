.class public abstract Lcom/android/server/uwb/secure/ResponderSession;
.super Lcom/android/server/uwb/secure/SecureSession;
.source "ResponderSession.java"


# direct methods
.method public static synthetic $r8$lambda$PZ-GfgBHcq41zX-HDKGEyar8J7E(Lcom/android/server/uwb/secure/ResponderSession;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/uwb/secure/ResponderSession;->lambda$terminateSession$0()V

    return-void
.end method

.method constructor <init>(Landroid/os/Looper;Lcom/android/server/uwb/secure/FiRaSecureChannel;Lcom/android/server/uwb/secure/SecureSession$Callback;Lcom/android/server/uwb/pm/RunningProfileSessionInfo;)V
    .registers 5

    .line 43
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/server/uwb/secure/SecureSession;-><init>(Landroid/os/Looper;Lcom/android/server/uwb/secure/FiRaSecureChannel;Lcom/android/server/uwb/secure/SecureSession$Callback;Lcom/android/server/uwb/pm/RunningProfileSessionInfo;)V

    return-void
.end method

.method private synthetic lambda$terminateSession$0()V
    .registers 1

    .line 107
    iget-object p0, p0, Lcom/android/server/uwb/secure/SecureSession;->mFiRaSecureChannel:Lcom/android/server/uwb/secure/FiRaSecureChannel;

    invoke-virtual {p0}, Lcom/android/server/uwb/secure/FiRaSecureChannel;->terminateLocally()V

    return-void
.end method

.method private logd(Ljava/lang/String;)V
    .registers 2

    .line 111
    const-string p0, "ResponderSession"

    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private logw(Ljava/lang/String;)V
    .registers 2

    .line 115
    const-string p0, "ResponderSession"

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method


# virtual methods
.method protected final handleDispatchCommandFailure()V
    .registers 2

    .line 58
    const-string v0, "a dispatch command wasn\'t handled correctly."

    invoke-direct {p0, v0}, Lcom/android/server/uwb/secure/ResponderSession;->logw(Ljava/lang/String;)V

    return-void
.end method

.method protected final handleDispatchResponse(Lcom/android/server/uwb/secure/csml/DispatchResponse;)V
    .registers 6

    .line 63
    iget-object v0, p1, Lcom/android/server/uwb/secure/csml/FiRaResponse;->statusWord:Lcom/android/server/uwb/secure/iso7816/StatusWord;

    sget-object v1, Lcom/android/server/uwb/secure/iso7816/StatusWord;->SW_NO_ERROR:Lcom/android/server/uwb/secure/iso7816/StatusWord;

    invoke-virtual {v0, v1}, Lcom/android/server/uwb/secure/iso7816/StatusWord;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_26

    .line 64
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Wrong DispatchResponse sw: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p1, p1, Lcom/android/server/uwb/secure/csml/FiRaResponse;->statusWord:Lcom/android/server/uwb/secure/iso7816/StatusWord;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/server/uwb/secure/ResponderSession;->logw(Ljava/lang/String;)V

    .line 65
    invoke-virtual {p0}, Lcom/android/server/uwb/secure/ResponderSession;->terminateSession()V

    .line 66
    iget-object p0, p0, Lcom/android/server/uwb/secure/SecureSession;->mSessionCallback:Lcom/android/server/uwb/secure/SecureSession$Callback;

    invoke-interface {p0}, Lcom/android/server/uwb/secure/SecureSession$Callback;->onSessionAborted()V

    return-void

    .line 70
    :cond_26
    iget-object v0, p1, Lcom/android/server/uwb/secure/csml/DispatchResponse;->notifications:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_2c
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_5c

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/uwb/secure/csml/DispatchResponse$Notification;

    .line 71
    iget v2, v1, Lcom/android/server/uwb/secure/csml/DispatchResponse$Notification;->notificationEventId:I

    const/4 v3, 0x3

    if-eq v2, v3, :cond_51

    .line 77
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "unhandled notification from dispatch response: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, v1, Lcom/android/server/uwb/secure/csml/DispatchResponse$Notification;->notificationEventId:I

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/android/server/uwb/secure/ResponderSession;->logw(Ljava/lang/String;)V

    goto :goto_2c

    .line 73
    :cond_51
    iget-object p1, p0, Lcom/android/server/uwb/secure/SecureSession;->mFiRaSecureChannel:Lcom/android/server/uwb/secure/FiRaSecureChannel;

    invoke-virtual {p1}, Lcom/android/server/uwb/secure/FiRaSecureChannel;->cleanUpTerminatedOrAbortedSession()V

    .line 74
    iget-object p0, p0, Lcom/android/server/uwb/secure/SecureSession;->mSessionCallback:Lcom/android/server/uwb/secure/SecureSession$Callback;

    invoke-interface {p0}, Lcom/android/server/uwb/secure/SecureSession$Callback;->onSessionAborted()V

    return-void

    .line 83
    :cond_5c
    invoke-virtual {p1}, Lcom/android/server/uwb/secure/csml/DispatchResponse;->getOutboundData()Ljava/util/Optional;

    move-result-object v0

    .line 84
    invoke-virtual {v0}, Ljava/util/Optional;->isPresent()Z

    move-result v1

    if-eqz v1, :cond_83

    .line 85
    invoke-virtual {v0}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/uwb/secure/csml/DispatchResponse$OutboundData;

    iget v1, v1, Lcom/android/server/uwb/secure/csml/DispatchResponse$OutboundData;->target:I

    const/4 v2, 0x1

    if-ne v1, v2, :cond_83

    .line 86
    const-string v1, "send response back to remote."

    invoke-direct {p0, v1}, Lcom/android/server/uwb/secure/ResponderSession;->logd(Ljava/lang/String;)V

    .line 87
    iget-object v1, p0, Lcom/android/server/uwb/secure/SecureSession;->mFiRaSecureChannel:Lcom/android/server/uwb/secure/FiRaSecureChannel;

    invoke-virtual {v0}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/uwb/secure/csml/DispatchResponse$OutboundData;

    iget-object v2, v2, Lcom/android/server/uwb/secure/csml/DispatchResponse$OutboundData;->data:[B

    invoke-virtual {v1, v2}, Lcom/android/server/uwb/secure/FiRaSecureChannel;->sendRawDataToRemote([B)V

    .line 89
    :cond_83
    invoke-virtual {p0, p1}, Lcom/android/server/uwb/secure/ResponderSession;->onDispatchResponseReceived(Lcom/android/server/uwb/secure/csml/DispatchResponse;)Z

    move-result p1

    if-eqz p1, :cond_8a

    goto :goto_a5

    .line 93
    :cond_8a
    invoke-virtual {v0}, Ljava/util/Optional;->isPresent()Z

    move-result p1

    if-eqz p1, :cond_a5

    .line 94
    invoke-virtual {v0}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/server/uwb/secure/csml/DispatchResponse$OutboundData;

    iget p1, p1, Lcom/android/server/uwb/secure/csml/DispatchResponse$OutboundData;->target:I

    if-nez p1, :cond_a5

    .line 95
    invoke-virtual {v0}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/server/uwb/secure/csml/DispatchResponse$OutboundData;

    iget-object p1, p1, Lcom/android/server/uwb/secure/csml/DispatchResponse$OutboundData;->data:[B

    invoke-virtual {p0, p1}, Lcom/android/server/uwb/secure/ResponderSession;->onUnsolicitedDataToHostReceived([B)V

    :cond_a5
    :goto_a5
    return-void
.end method

.method protected handleFiRaSecureChannelEstablished()V
    .registers 1

    .line 0
    return-void
.end method

.method protected abstract onDispatchResponseReceived(Lcom/android/server/uwb/secure/csml/DispatchResponse;)Z
.end method

.method protected abstract onUnsolicitedDataToHostReceived([B)V
.end method

.method public final terminateSession()V
    .registers 3

    .line 107
    iget-object v0, p0, Lcom/android/server/uwb/secure/SecureSession;->mWorkHandler:Landroid/os/Handler;

    new-instance v1, Lcom/android/server/uwb/secure/ResponderSession$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/android/server/uwb/secure/ResponderSession$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/uwb/secure/ResponderSession;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
