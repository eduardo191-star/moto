.class Lcom/android/server/uwb/secure/ControllerResponderSession$2;
.super Ljava/lang/Object;
.source "ControllerResponderSession.java"

# interfaces
.implements Lcom/android/server/uwb/secure/FiRaSecureChannel$ExternalRequestCallback;


# instance fields
.field final synthetic this$0:Lcom/android/server/uwb/secure/ControllerResponderSession;


# direct methods
.method constructor <init>(Lcom/android/server/uwb/secure/ControllerResponderSession;)V
    .registers 2

    .line 136
    iput-object p1, p0, Lcom/android/server/uwb/secure/ControllerResponderSession$2;->this$0:Lcom/android/server/uwb/secure/ControllerResponderSession;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFailure()V
    .registers 3

    .line 144
    iget-object v0, p0, Lcom/android/server/uwb/secure/ControllerResponderSession$2;->this$0:Lcom/android/server/uwb/secure/ControllerResponderSession;

    const-string v1, "failed to put session data to applet."

    invoke-static {v0, v1}, Lcom/android/server/uwb/secure/ControllerResponderSession;->-$$Nest$mlogw(Lcom/android/server/uwb/secure/ControllerResponderSession;Ljava/lang/String;)V

    .line 145
    iget-object v0, p0, Lcom/android/server/uwb/secure/ControllerResponderSession$2;->this$0:Lcom/android/server/uwb/secure/ControllerResponderSession;

    invoke-virtual {v0}, Lcom/android/server/uwb/secure/ResponderSession;->terminateSession()V

    .line 146
    iget-object p0, p0, Lcom/android/server/uwb/secure/ControllerResponderSession$2;->this$0:Lcom/android/server/uwb/secure/ControllerResponderSession;

    iget-object p0, p0, Lcom/android/server/uwb/secure/SecureSession;->mSessionCallback:Lcom/android/server/uwb/secure/SecureSession$Callback;

    invoke-interface {p0}, Lcom/android/server/uwb/secure/SecureSession$Callback;->onSessionAborted()V

    return-void
.end method

.method public onSuccess([B)V
    .registers 2

    .line 0
    return-void
.end method
