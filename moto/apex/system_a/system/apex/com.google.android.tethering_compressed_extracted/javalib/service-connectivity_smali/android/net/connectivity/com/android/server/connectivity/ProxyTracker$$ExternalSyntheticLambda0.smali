.class public final synthetic Landroid/net/connectivity/com/android/server/connectivity/ProxyTracker$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/net/connectivity/com/android/server/connectivity/ProxyTracker;

.field public final synthetic f$1:Landroid/net/ProxyInfo;


# direct methods
.method public synthetic constructor <init>(Landroid/net/connectivity/com/android/server/connectivity/ProxyTracker;Landroid/net/ProxyInfo;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/ProxyTracker$$ExternalSyntheticLambda0;->f$0:Landroid/net/connectivity/com/android/server/connectivity/ProxyTracker;

    iput-object p2, p0, Landroid/net/connectivity/com/android/server/connectivity/ProxyTracker$$ExternalSyntheticLambda0;->f$1:Landroid/net/ProxyInfo;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/ProxyTracker$$ExternalSyntheticLambda0;->f$0:Landroid/net/connectivity/com/android/server/connectivity/ProxyTracker;

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/ProxyTracker$$ExternalSyntheticLambda0;->f$1:Landroid/net/ProxyInfo;

    invoke-static {v0, p0}, Landroid/net/connectivity/com/android/server/connectivity/ProxyTracker;->$r8$lambda$6m8vCCVcNTPAS6JlLktjvATV4ik(Landroid/net/connectivity/com/android/server/connectivity/ProxyTracker;Landroid/net/ProxyInfo;)V

    return-void
.end method
