.class public Lcom/android/server/uwb/pm/PacsControleeSession$PacsAdvertiseCallback;
.super Ljava/lang/Object;
.source "PacsControleeSession.java"

# interfaces
.implements Lcom/android/server/uwb/discovery/DiscoveryAdvertiseProvider$DiscoveryAdvertiseCallback;


# instance fields
.field public final mPacsControleeSession:Lcom/android/server/uwb/pm/PacsControleeSession;


# direct methods
.method public constructor <init>(Lcom/android/server/uwb/pm/PacsControleeSession;)V
    .registers 2

    .line 230
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 231
    iput-object p1, p0, Lcom/android/server/uwb/pm/PacsControleeSession$PacsAdvertiseCallback;->mPacsControleeSession:Lcom/android/server/uwb/pm/PacsControleeSession;

    return-void
.end method


# virtual methods
.method public onDiscoveryFailed(I)V
    .registers 4

    .line 236
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Advertising failed with error code: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "PacsControleeSession"

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 237
    iget-object p0, p0, Lcom/android/server/uwb/pm/PacsControleeSession$PacsAdvertiseCallback;->mPacsControleeSession:Lcom/android/server/uwb/pm/PacsControleeSession;

    const/16 p1, 0x69

    invoke-virtual {p0, p1}, Lcom/android/x/uwb/com/android/internal/util/StateMachine;->sendMessage(I)V

    return-void
.end method
