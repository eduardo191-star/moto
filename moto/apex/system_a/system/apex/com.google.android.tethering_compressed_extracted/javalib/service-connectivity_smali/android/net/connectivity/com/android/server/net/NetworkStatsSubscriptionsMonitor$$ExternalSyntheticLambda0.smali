.class public final synthetic Landroid/net/connectivity/com/android/server/net/NetworkStatsSubscriptionsMonitor$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Predicate;


# instance fields
.field public final synthetic f$0:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/String;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsSubscriptionsMonitor$$ExternalSyntheticLambda0;->f$0:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .registers 2

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsSubscriptionsMonitor$$ExternalSyntheticLambda0;->f$0:Ljava/lang/String;

    check-cast p1, Landroid/net/connectivity/com/android/server/net/NetworkStatsSubscriptionsMonitor$RatTypeListener;

    invoke-static {p0, p1}, Landroid/net/connectivity/com/android/server/net/NetworkStatsSubscriptionsMonitor;->$r8$lambda$c3vMIiLmCoTQYItXy4cAUbuA6Uw(Ljava/lang/String;Landroid/net/connectivity/com/android/server/net/NetworkStatsSubscriptionsMonitor$RatTypeListener;)Z

    move-result p0

    return p0
.end method
