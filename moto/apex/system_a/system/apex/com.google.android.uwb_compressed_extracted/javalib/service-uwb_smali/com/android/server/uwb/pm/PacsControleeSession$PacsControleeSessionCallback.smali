.class public Lcom/android/server/uwb/pm/PacsControleeSession$PacsControleeSessionCallback;
.super Ljava/lang/Object;
.source "PacsControleeSession.java"

# interfaces
.implements Lcom/android/server/uwb/secure/SecureSession$Callback;


# instance fields
.field public final mPacsControleeSession:Lcom/android/server/uwb/pm/PacsControleeSession;


# direct methods
.method public constructor <init>(Lcom/android/server/uwb/pm/PacsControleeSession;)V
    .registers 2

    .line 265
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 266
    iput-object p1, p0, Lcom/android/server/uwb/pm/PacsControleeSession$PacsControleeSessionCallback;->mPacsControleeSession:Lcom/android/server/uwb/pm/PacsControleeSession;

    return-void
.end method


# virtual methods
.method public onSessionAborted()V
    .registers 3

    .line 279
    const-string v0, "PacsControleeSession"

    const-string v1, "Secure Session aborted"

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 280
    iget-object p0, p0, Lcom/android/server/uwb/pm/PacsControleeSession$PacsControleeSessionCallback;->mPacsControleeSession:Lcom/android/server/uwb/pm/PacsControleeSession;

    invoke-virtual {p0}, Lcom/android/server/uwb/pm/RangingSessionController;->stopSession()V

    return-void
.end method

.method public onSessionDataReady(ILjava/util/Optional;Z)V
    .registers 5

    .line 273
    iget-object p0, p0, Lcom/android/server/uwb/pm/PacsControleeSession$PacsControleeSessionCallback;->mPacsControleeSession:Lcom/android/server/uwb/pm/PacsControleeSession;

    const/4 p3, 0x0

    .line 274
    invoke-virtual {p2}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object p2

    const/16 v0, 0x191

    .line 273
    invoke-virtual {p0, v0, p1, p3, p2}, Lcom/android/x/uwb/com/android/internal/util/StateMachine;->sendMessage(IIILjava/lang/Object;)V

    return-void
.end method

.method public onSessionTerminated()V
    .registers 2

    .line 285
    const-string p0, "PacsControleeSession"

    const-string v0, "Secure Session terminated"

    invoke-static {p0, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method
