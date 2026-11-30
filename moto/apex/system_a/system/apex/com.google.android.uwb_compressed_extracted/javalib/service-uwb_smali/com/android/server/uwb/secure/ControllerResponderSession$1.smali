.class Lcom/android/server/uwb/secure/ControllerResponderSession$1;
.super Ljava/lang/Object;
.source "ControllerResponderSession.java"

# interfaces
.implements Lcom/android/server/uwb/secure/FiRaSecureChannel$ExternalRequestCallback;


# instance fields
.field final synthetic this$0:Lcom/android/server/uwb/secure/ControllerResponderSession;


# direct methods
.method constructor <init>(Lcom/android/server/uwb/secure/ControllerResponderSession;)V
    .registers 2

    .line 97
    iput-object p1, p0, Lcom/android/server/uwb/secure/ControllerResponderSession$1;->this$0:Lcom/android/server/uwb/secure/ControllerResponderSession;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFailure()V
    .registers 3

    .line 108
    iget-object v0, p0, Lcom/android/server/uwb/secure/ControllerResponderSession$1;->this$0:Lcom/android/server/uwb/secure/ControllerResponderSession;

    const-string v1, "ControleeInfo is not available in applet."

    invoke-static {v0, v1}, Lcom/android/server/uwb/secure/ControllerResponderSession;->-$$Nest$mlogw(Lcom/android/server/uwb/secure/ControllerResponderSession;Ljava/lang/String;)V

    .line 109
    iget-object v0, p0, Lcom/android/server/uwb/secure/ControllerResponderSession$1;->this$0:Lcom/android/server/uwb/secure/ControllerResponderSession;

    invoke-virtual {v0}, Lcom/android/server/uwb/secure/ResponderSession;->terminateSession()V

    .line 110
    iget-object p0, p0, Lcom/android/server/uwb/secure/ControllerResponderSession$1;->this$0:Lcom/android/server/uwb/secure/ControllerResponderSession;

    iget-object p0, p0, Lcom/android/server/uwb/secure/SecureSession;->mSessionCallback:Lcom/android/server/uwb/secure/SecureSession$Callback;

    invoke-interface {p0}, Lcom/android/server/uwb/secure/SecureSession$Callback;->onSessionAborted()V

    return-void
.end method

.method public onSuccess([B)V
    .registers 2

    .line 102
    invoke-static {p1}, Lcom/android/server/uwb/secure/iso7816/TlvParser;->parseOneTlv([B)Lcom/android/server/uwb/secure/iso7816/TlvDatum;

    move-result-object p1

    iget-object p1, p1, Lcom/android/server/uwb/secure/iso7816/TlvDatum;->value:[B

    .line 101
    invoke-static {p1}, Lcom/android/server/uwb/secure/csml/ControleeInfo;->fromBytes([B)Lcom/android/server/uwb/secure/csml/ControleeInfo;

    move-result-object p1

    .line 103
    iget-object p0, p0, Lcom/android/server/uwb/secure/ControllerResponderSession$1;->this$0:Lcom/android/server/uwb/secure/ControllerResponderSession;

    invoke-static {p0, p1}, Lcom/android/server/uwb/secure/ControllerResponderSession;->-$$Nest$mgenerateAndPutSessionDataToApplet(Lcom/android/server/uwb/secure/ControllerResponderSession;Lcom/android/server/uwb/secure/csml/ControleeInfo;)V

    return-void
.end method
