.class public final synthetic Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimePerCarrier$Builder;


# direct methods
.method public synthetic constructor <init>(Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimePerCarrier$Builder;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker$$ExternalSyntheticLambda1;->f$0:Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimePerCarrier$Builder;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 2

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker$$ExternalSyntheticLambda1;->f$0:Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimePerCarrier$Builder;

    check-cast p1, Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimeForCarrier$Builder;

    invoke-static {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;->$r8$lambda$AHX3JXmmgUfbt0h3oEQsRvaceUA(Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimePerCarrier$Builder;Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimeForCarrier$Builder;)V

    return-void
.end method
