.class public final synthetic Landroid/net/connectivity/com/android/server/net/NetworkStatsSubscriptionsMonitor$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Predicate;


# instance fields
.field public final synthetic f$0:Landroid/util/Pair;


# direct methods
.method public synthetic constructor <init>(Landroid/util/Pair;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsSubscriptionsMonitor$$ExternalSyntheticLambda1;->f$0:Landroid/util/Pair;

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .registers 2

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsSubscriptionsMonitor$$ExternalSyntheticLambda1;->f$0:Landroid/util/Pair;

    check-cast p1, Landroid/net/connectivity/com/android/server/net/NetworkStatsSubscriptionsMonitor$RatTypeListener;

    invoke-static {p0, p1}, Landroid/net/connectivity/com/android/server/net/NetworkStatsSubscriptionsMonitor;->$r8$lambda$Bhpwpo813jtbbH7RpQMLGuPPBXY(Landroid/util/Pair;Landroid/net/connectivity/com/android/server/net/NetworkStatsSubscriptionsMonitor$RatTypeListener;)Z

    move-result p0

    return p0
.end method
