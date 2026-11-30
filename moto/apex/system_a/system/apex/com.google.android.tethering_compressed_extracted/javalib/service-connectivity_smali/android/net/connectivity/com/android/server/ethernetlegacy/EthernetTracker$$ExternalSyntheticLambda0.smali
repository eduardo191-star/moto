.class public final synthetic Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;

.field public final synthetic f$1:Z


# direct methods
.method public synthetic constructor <init>(Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;Z)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker$$ExternalSyntheticLambda0;->f$0:Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;

    iput-boolean p2, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker$$ExternalSyntheticLambda0;->f$1:Z

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker$$ExternalSyntheticLambda0;->f$0:Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;

    iget-boolean p0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker$$ExternalSyntheticLambda0;->f$1:Z

    invoke-static {v0, p0}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->$r8$lambda$JgFQMFcYxPdpjwvO18pZYcZvTfM(Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;Z)V

    return-void
.end method
