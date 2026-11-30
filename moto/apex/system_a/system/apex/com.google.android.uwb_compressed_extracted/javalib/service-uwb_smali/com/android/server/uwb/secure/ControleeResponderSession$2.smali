.class Lcom/android/server/uwb/secure/ControleeResponderSession$2;
.super Ljava/lang/Object;
.source "ControleeResponderSession.java"

# interfaces
.implements Lcom/android/server/uwb/secure/FiRaSecureChannel$ExternalRequestCallback;


# instance fields
.field final synthetic this$0:Lcom/android/server/uwb/secure/ControleeResponderSession;


# direct methods
.method constructor <init>(Lcom/android/server/uwb/secure/ControleeResponderSession;)V
    .registers 2

    .line 111
    iput-object p1, p0, Lcom/android/server/uwb/secure/ControleeResponderSession$2;->this$0:Lcom/android/server/uwb/secure/ControleeResponderSession;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFailure()V
    .registers 3

    .line 131
    iget-object v0, p0, Lcom/android/server/uwb/secure/ControleeResponderSession$2;->this$0:Lcom/android/server/uwb/secure/ControleeResponderSession;

    const-string v1, "failed to get session data from applet."

    invoke-static {v0, v1}, Lcom/android/server/uwb/secure/ControleeResponderSession;->-$$Nest$mlogw(Lcom/android/server/uwb/secure/ControleeResponderSession;Ljava/lang/String;)V

    .line 132
    iget-object v0, p0, Lcom/android/server/uwb/secure/ControleeResponderSession$2;->this$0:Lcom/android/server/uwb/secure/ControleeResponderSession;

    invoke-virtual {v0}, Lcom/android/server/uwb/secure/ResponderSession;->terminateSession()V

    .line 133
    iget-object p0, p0, Lcom/android/server/uwb/secure/ControleeResponderSession$2;->this$0:Lcom/android/server/uwb/secure/ControleeResponderSession;

    iget-object p0, p0, Lcom/android/server/uwb/secure/SecureSession;->mSessionCallback:Lcom/android/server/uwb/secure/SecureSession$Callback;

    invoke-interface {p0}, Lcom/android/server/uwb/secure/SecureSession$Callback;->onSessionAborted()V

    return-void
.end method

.method public onSuccess([B)V
    .registers 4

    .line 114
    iget-object v0, p0, Lcom/android/server/uwb/secure/ControleeResponderSession$2;->this$0:Lcom/android/server/uwb/secure/ControleeResponderSession;

    const-string v1, "success to get session data from local FiRa applet."

    invoke-static {v0, v1}, Lcom/android/server/uwb/secure/ControleeResponderSession;->-$$Nest$mlogd(Lcom/android/server/uwb/secure/ControleeResponderSession;Ljava/lang/String;)V

    .line 115
    invoke-static {p1}, Lcom/android/server/uwb/secure/csml/CsmlUtil;->isSessionDataDo([B)Z

    move-result v0

    .line 121
    iget-object v1, p0, Lcom/android/server/uwb/secure/ControleeResponderSession$2;->this$0:Lcom/android/server/uwb/secure/ControleeResponderSession;

    if-nez v0, :cond_21

    .line 116
    const-string p1, "session data is expected from applet."

    invoke-static {v1, p1}, Lcom/android/server/uwb/secure/ControleeResponderSession;->-$$Nest$mlogw(Lcom/android/server/uwb/secure/ControleeResponderSession;Ljava/lang/String;)V

    .line 117
    iget-object p1, p0, Lcom/android/server/uwb/secure/ControleeResponderSession$2;->this$0:Lcom/android/server/uwb/secure/ControleeResponderSession;

    invoke-virtual {p1}, Lcom/android/server/uwb/secure/ResponderSession;->terminateSession()V

    .line 118
    iget-object p0, p0, Lcom/android/server/uwb/secure/ControleeResponderSession$2;->this$0:Lcom/android/server/uwb/secure/ControleeResponderSession;

    iget-object p0, p0, Lcom/android/server/uwb/secure/SecureSession;->mSessionCallback:Lcom/android/server/uwb/secure/SecureSession$Callback;

    invoke-interface {p0}, Lcom/android/server/uwb/secure/SecureSession$Callback;->onSessionAborted()V

    return-void

    .line 122
    :cond_21
    invoke-static {p1}, Lcom/android/server/uwb/secure/iso7816/TlvParser;->parseOneTlv([B)Lcom/android/server/uwb/secure/iso7816/TlvDatum;

    move-result-object p1

    iget-object p1, p1, Lcom/android/server/uwb/secure/iso7816/TlvDatum;->value:[B

    .line 121
    invoke-static {p1}, Lcom/android/server/uwb/secure/csml/SessionData;->fromBytes([B)Lcom/android/server/uwb/secure/csml/SessionData;

    move-result-object p1

    iput-object p1, v1, Lcom/android/server/uwb/secure/SecureSession;->mSessionData:Lcom/android/server/uwb/secure/csml/SessionData;

    .line 123
    iget-object p1, p0, Lcom/android/server/uwb/secure/ControleeResponderSession$2;->this$0:Lcom/android/server/uwb/secure/ControleeResponderSession;

    iget-object v0, p1, Lcom/android/server/uwb/secure/SecureSession;->mSessionCallback:Lcom/android/server/uwb/secure/SecureSession$Callback;

    iget-object p1, p1, Lcom/android/server/uwb/secure/SecureSession;->mUniqueSessionId:Ljava/util/Optional;

    .line 124
    invoke-virtual {p1}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    iget-object p0, p0, Lcom/android/server/uwb/secure/ControleeResponderSession$2;->this$0:Lcom/android/server/uwb/secure/ControleeResponderSession;

    iget-object p0, p0, Lcom/android/server/uwb/secure/SecureSession;->mSessionData:Lcom/android/server/uwb/secure/csml/SessionData;

    .line 125
    invoke-static {p0}, Ljava/util/Optional;->of(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p0

    const/4 v1, 0x0

    .line 123
    invoke-interface {v0, p1, p0, v1}, Lcom/android/server/uwb/secure/SecureSession$Callback;->onSessionDataReady(ILjava/util/Optional;Z)V

    return-void
.end method
