.class public final synthetic Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;

.field public final synthetic f$1:Landroid/net/connectivity/android/net/ITetheredInterfaceCallback;


# direct methods
.method public synthetic constructor <init>(Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;Landroid/net/connectivity/android/net/ITetheredInterfaceCallback;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker$$ExternalSyntheticLambda5;->f$0:Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;

    iput-object p2, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker$$ExternalSyntheticLambda5;->f$1:Landroid/net/connectivity/android/net/ITetheredInterfaceCallback;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker$$ExternalSyntheticLambda5;->f$0:Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker$$ExternalSyntheticLambda5;->f$1:Landroid/net/connectivity/android/net/ITetheredInterfaceCallback;

    invoke-static {v0, p0}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->$r8$lambda$G_XWDEq50GyscS_-jdcmuU5yhAQ(Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;Landroid/net/connectivity/android/net/ITetheredInterfaceCallback;)V

    return-void
.end method
