.class public final synthetic Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;


# direct methods
.method public synthetic constructor <init>(Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker$$ExternalSyntheticLambda3;->f$0:Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 2

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker$$ExternalSyntheticLambda3;->f$0:Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;

    check-cast p1, Landroid/telephony/SubscriptionManager$OnSubscriptionsChangedListener;

    invoke-static {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;->$r8$lambda$hwbGGqNe0uJ4oFwCcgN5wVCGYUs(Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;Landroid/telephony/SubscriptionManager$OnSubscriptionsChangedListener;)V

    return-void
.end method
