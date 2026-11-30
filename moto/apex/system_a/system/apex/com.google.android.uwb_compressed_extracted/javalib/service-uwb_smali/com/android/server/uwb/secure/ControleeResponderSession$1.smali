.class Lcom/android/server/uwb/secure/ControleeResponderSession$1;
.super Ljava/lang/Object;
.source "ControleeResponderSession.java"

# interfaces
.implements Lcom/android/server/uwb/secure/FiRaSecureChannel$ExternalRequestCallback;


# instance fields
.field final synthetic this$0:Lcom/android/server/uwb/secure/ControleeResponderSession;


# direct methods
.method constructor <init>(Lcom/android/server/uwb/secure/ControleeResponderSession;)V
    .registers 2

    .line 61
    iput-object p1, p0, Lcom/android/server/uwb/secure/ControleeResponderSession$1;->this$0:Lcom/android/server/uwb/secure/ControleeResponderSession;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFailure()V
    .registers 3

    .line 69
    iget-object v0, p0, Lcom/android/server/uwb/secure/ControleeResponderSession$1;->this$0:Lcom/android/server/uwb/secure/ControleeResponderSession;

    const-string v1, "failed to send controlee info to applet."

    invoke-static {v0, v1}, Lcom/android/server/uwb/secure/ControleeResponderSession;->-$$Nest$mlogw(Lcom/android/server/uwb/secure/ControleeResponderSession;Ljava/lang/String;)V

    .line 70
    iget-object v0, p0, Lcom/android/server/uwb/secure/ControleeResponderSession$1;->this$0:Lcom/android/server/uwb/secure/ControleeResponderSession;

    invoke-virtual {v0}, Lcom/android/server/uwb/secure/ResponderSession;->terminateSession()V

    .line 71
    iget-object p0, p0, Lcom/android/server/uwb/secure/ControleeResponderSession$1;->this$0:Lcom/android/server/uwb/secure/ControleeResponderSession;

    iget-object p0, p0, Lcom/android/server/uwb/secure/SecureSession;->mSessionCallback:Lcom/android/server/uwb/secure/SecureSession$Callback;

    invoke-interface {p0}, Lcom/android/server/uwb/secure/SecureSession$Callback;->onSessionAborted()V

    return-void
.end method

.method public onSuccess([B)V
    .registers 2

    .line 64
    iget-object p0, p0, Lcom/android/server/uwb/secure/ControleeResponderSession$1;->this$0:Lcom/android/server/uwb/secure/ControleeResponderSession;

    const-string p1, "controlee info is sent to applet."

    invoke-static {p0, p1}, Lcom/android/server/uwb/secure/ControleeResponderSession;->-$$Nest$mlogd(Lcom/android/server/uwb/secure/ControleeResponderSession;Ljava/lang/String;)V

    return-void
.end method
