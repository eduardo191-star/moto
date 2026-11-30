.class public final synthetic Landroid/net/connectivity/com/android/server/connectivity/mdns/DiscoveryExecutor$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/Scheduler;

.field public final synthetic f$1:Ljava/lang/Runnable;

.field public final synthetic f$2:J


# direct methods
.method public synthetic constructor <init>(Landroid/net/connectivity/com/android/server/connectivity/mdns/Scheduler;Ljava/lang/Runnable;J)V
    .registers 5

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/DiscoveryExecutor$$ExternalSyntheticLambda0;->f$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/Scheduler;

    iput-object p2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/DiscoveryExecutor$$ExternalSyntheticLambda0;->f$1:Ljava/lang/Runnable;

    iput-wide p3, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/DiscoveryExecutor$$ExternalSyntheticLambda0;->f$2:J

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 5

    .line 0
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/DiscoveryExecutor$$ExternalSyntheticLambda0;->f$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/Scheduler;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/DiscoveryExecutor$$ExternalSyntheticLambda0;->f$1:Ljava/lang/Runnable;

    iget-wide v2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/DiscoveryExecutor$$ExternalSyntheticLambda0;->f$2:J

    invoke-static {v0, v1, v2, v3}, Landroid/net/connectivity/com/android/server/connectivity/mdns/DiscoveryExecutor;->$r8$lambda$Fa4pRwVfxriLLpqIsrorcjM52T4(Landroid/net/connectivity/com/android/server/connectivity/mdns/Scheduler;Ljava/lang/Runnable;J)V

    return-void
.end method
