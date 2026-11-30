.class Lcom/android/server/uwb/secure/SecureSession$1;
.super Ljava/lang/Object;
.source "SecureSession.java"

# interfaces
.implements Lcom/android/server/uwb/secure/FiRaSecureChannel$SecureChannelCallback;


# instance fields
.field final synthetic this$0:Lcom/android/server/uwb/secure/SecureSession;


# direct methods
.method constructor <init>(Lcom/android/server/uwb/secure/SecureSession;)V
    .registers 2

    .line 54
    iput-object p1, p0, Lcom/android/server/uwb/secure/SecureSession$1;->this$0:Lcom/android/server/uwb/secure/SecureSession;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDispatchCommandFailure()V
    .registers 1

    .line 80
    iget-object p0, p0, Lcom/android/server/uwb/secure/SecureSession$1;->this$0:Lcom/android/server/uwb/secure/SecureSession;

    invoke-virtual {p0}, Lcom/android/server/uwb/secure/SecureSession;->handleDispatchCommandFailure()V

    return-void
.end method

.method public onDispatchResponseAvailable(Lcom/android/server/uwb/secure/csml/DispatchResponse;)V
    .registers 2

    .line 75
    iget-object p0, p0, Lcom/android/server/uwb/secure/SecureSession$1;->this$0:Lcom/android/server/uwb/secure/SecureSession;

    invoke-virtual {p0, p1}, Lcom/android/server/uwb/secure/SecureSession;->handleDispatchResponse(Lcom/android/server/uwb/secure/csml/DispatchResponse;)V

    return-void
.end method

.method public onEstablished(Ljava/util/Optional;)V
    .registers 4

    .line 57
    invoke-virtual {p1}, Ljava/util/Optional;->isPresent()Z

    move-result v0

    .line 60
    iget-object v1, p0, Lcom/android/server/uwb/secure/SecureSession$1;->this$0:Lcom/android/server/uwb/secure/SecureSession;

    if-eqz v0, :cond_e

    .line 58
    iput-object p1, v1, Lcom/android/server/uwb/secure/SecureSession;->mUniqueSessionId:Ljava/util/Optional;

    const/4 p1, 0x1

    .line 59
    iput-boolean p1, v1, Lcom/android/server/uwb/secure/SecureSession;->mIsDefaultUniqueSessionId:Z

    goto :goto_20

    .line 60
    :cond_e
    iget-boolean p1, v1, Lcom/android/server/uwb/secure/SecureSession;->mIsController:Z

    if-eqz p1, :cond_20

    .line 61
    invoke-static {}, Lcom/android/server/uwb/secure/csml/CsmlUtil;->generateRandomSessionId()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {p1}, Ljava/util/Optional;->of(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p1

    iput-object p1, v1, Lcom/android/server/uwb/secure/SecureSession;->mUniqueSessionId:Ljava/util/Optional;

    .line 63
    :cond_20
    :goto_20
    iget-object p0, p0, Lcom/android/server/uwb/secure/SecureSession$1;->this$0:Lcom/android/server/uwb/secure/SecureSession;

    invoke-virtual {p0}, Lcom/android/server/uwb/secure/SecureSession;->handleFiRaSecureChannelEstablished()V

    return-void
.end method

.method public onRdsAvailableAndTerminated(I)V
    .registers 4

    .line 96
    iget-object v0, p0, Lcom/android/server/uwb/secure/SecureSession$1;->this$0:Lcom/android/server/uwb/secure/SecureSession;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Optional;->of(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object v1

    iput-object v1, v0, Lcom/android/server/uwb/secure/SecureSession;->mUniqueSessionId:Ljava/util/Optional;

    .line 97
    iget-object p0, p0, Lcom/android/server/uwb/secure/SecureSession$1;->this$0:Lcom/android/server/uwb/secure/SecureSession;

    iget-object p0, p0, Lcom/android/server/uwb/secure/SecureSession;->mSessionCallback:Lcom/android/server/uwb/secure/SecureSession$Callback;

    .line 98
    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    move-result-object v0

    const/4 v1, 0x1

    .line 97
    invoke-interface {p0, p1, v0, v1}, Lcom/android/server/uwb/secure/SecureSession$Callback;->onSessionDataReady(ILjava/util/Optional;Z)V

    return-void
.end method

.method public onSeChannelClosed(Z)V
    .registers 2

    .line 0
    return-void
.end method

.method public onSetUpError(Lcom/android/server/uwb/secure/FiRaSecureChannel$SetupError;)V
    .registers 5

    .line 68
    iget-object v0, p0, Lcom/android/server/uwb/secure/SecureSession$1;->this$0:Lcom/android/server/uwb/secure/SecureSession;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "secure channel set up error: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/android/server/uwb/secure/SecureSession;->-$$Nest$mlogw(Lcom/android/server/uwb/secure/SecureSession;Ljava/lang/String;)V

    .line 69
    iget-object p1, p0, Lcom/android/server/uwb/secure/SecureSession$1;->this$0:Lcom/android/server/uwb/secure/SecureSession;

    iget-object p1, p1, Lcom/android/server/uwb/secure/SecureSession;->mFiRaSecureChannel:Lcom/android/server/uwb/secure/FiRaSecureChannel;

    invoke-virtual {p1}, Lcom/android/server/uwb/secure/FiRaSecureChannel;->cleanUpTerminatedOrAbortedSession()V

    .line 70
    iget-object p0, p0, Lcom/android/server/uwb/secure/SecureSession$1;->this$0:Lcom/android/server/uwb/secure/SecureSession;

    iget-object p0, p0, Lcom/android/server/uwb/secure/SecureSession;->mSessionCallback:Lcom/android/server/uwb/secure/SecureSession$Callback;

    invoke-interface {p0}, Lcom/android/server/uwb/secure/SecureSession$Callback;->onSessionAborted()V

    return-void
.end method

.method public onTerminated(Z)V
    .registers 5

    .line 85
    iget-object v0, p0, Lcom/android/server/uwb/secure/SecureSession$1;->this$0:Lcom/android/server/uwb/secure/SecureSession;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "session is terminated with error: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/android/server/uwb/secure/SecureSession;->-$$Nest$mlogd(Lcom/android/server/uwb/secure/SecureSession;Ljava/lang/String;)V

    .line 86
    iget-object p0, p0, Lcom/android/server/uwb/secure/SecureSession$1;->this$0:Lcom/android/server/uwb/secure/SecureSession;

    iget-object p0, p0, Lcom/android/server/uwb/secure/SecureSession;->mSessionCallback:Lcom/android/server/uwb/secure/SecureSession$Callback;

    invoke-interface {p0}, Lcom/android/server/uwb/secure/SecureSession$Callback;->onSessionTerminated()V

    return-void
.end method
