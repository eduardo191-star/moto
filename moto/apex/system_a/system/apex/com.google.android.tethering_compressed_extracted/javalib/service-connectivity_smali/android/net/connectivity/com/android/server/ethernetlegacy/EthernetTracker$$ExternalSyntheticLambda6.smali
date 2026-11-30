.class public final synthetic Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker$$ExternalSyntheticLambda6;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Landroid/net/IpConfiguration;


# direct methods
.method public synthetic constructor <init>(Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;Ljava/lang/String;Landroid/net/IpConfiguration;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker$$ExternalSyntheticLambda6;->f$0:Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;

    iput-object p2, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker$$ExternalSyntheticLambda6;->f$1:Ljava/lang/String;

    iput-object p3, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker$$ExternalSyntheticLambda6;->f$2:Landroid/net/IpConfiguration;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker$$ExternalSyntheticLambda6;->f$0:Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker$$ExternalSyntheticLambda6;->f$1:Ljava/lang/String;

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker$$ExternalSyntheticLambda6;->f$2:Landroid/net/IpConfiguration;

    invoke-static {v0, v1, p0}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->$r8$lambda$jXjkwUlqoxOf4VMbSqUswFKxxtw(Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;Ljava/lang/String;Landroid/net/IpConfiguration;)V

    return-void
.end method
