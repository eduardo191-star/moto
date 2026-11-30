.class public final synthetic Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker$$ExternalSyntheticLambda9;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;

.field public final synthetic f$1:Landroid/net/IEthernetServiceListener;

.field public final synthetic f$2:Z


# direct methods
.method public synthetic constructor <init>(Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;Landroid/net/IEthernetServiceListener;Z)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker$$ExternalSyntheticLambda9;->f$0:Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;

    iput-object p2, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker$$ExternalSyntheticLambda9;->f$1:Landroid/net/IEthernetServiceListener;

    iput-boolean p3, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker$$ExternalSyntheticLambda9;->f$2:Z

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker$$ExternalSyntheticLambda9;->f$0:Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker$$ExternalSyntheticLambda9;->f$1:Landroid/net/IEthernetServiceListener;

    iget-boolean p0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker$$ExternalSyntheticLambda9;->f$2:Z

    invoke-static {v0, v1, p0}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->$r8$lambda$T-3mt5HSlRNW7-tLmajhy-ZUr4o(Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;Landroid/net/IEthernetServiceListener;Z)V

    return-void
.end method
