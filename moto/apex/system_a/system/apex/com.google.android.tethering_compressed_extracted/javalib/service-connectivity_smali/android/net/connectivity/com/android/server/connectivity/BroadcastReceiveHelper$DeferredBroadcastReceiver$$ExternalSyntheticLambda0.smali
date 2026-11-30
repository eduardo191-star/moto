.class public final synthetic Landroid/net/connectivity/com/android/server/connectivity/BroadcastReceiveHelper$DeferredBroadcastReceiver$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/net/connectivity/com/android/server/connectivity/BroadcastReceiveHelper$DeferredBroadcastReceiver;

.field public final synthetic f$1:Landroid/content/Intent;


# direct methods
.method public synthetic constructor <init>(Landroid/net/connectivity/com/android/server/connectivity/BroadcastReceiveHelper$DeferredBroadcastReceiver;Landroid/content/Intent;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/BroadcastReceiveHelper$DeferredBroadcastReceiver$$ExternalSyntheticLambda0;->f$0:Landroid/net/connectivity/com/android/server/connectivity/BroadcastReceiveHelper$DeferredBroadcastReceiver;

    iput-object p2, p0, Landroid/net/connectivity/com/android/server/connectivity/BroadcastReceiveHelper$DeferredBroadcastReceiver$$ExternalSyntheticLambda0;->f$1:Landroid/content/Intent;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/BroadcastReceiveHelper$DeferredBroadcastReceiver$$ExternalSyntheticLambda0;->f$0:Landroid/net/connectivity/com/android/server/connectivity/BroadcastReceiveHelper$DeferredBroadcastReceiver;

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/BroadcastReceiveHelper$DeferredBroadcastReceiver$$ExternalSyntheticLambda0;->f$1:Landroid/content/Intent;

    invoke-static {v0, p0}, Landroid/net/connectivity/com/android/server/connectivity/BroadcastReceiveHelper$DeferredBroadcastReceiver;->$r8$lambda$K1DCt7hihZF3ghrbQUzbDRMVbk4(Landroid/net/connectivity/com/android/server/connectivity/BroadcastReceiveHelper$DeferredBroadcastReceiver;Landroid/content/Intent;)V

    return-void
.end method
