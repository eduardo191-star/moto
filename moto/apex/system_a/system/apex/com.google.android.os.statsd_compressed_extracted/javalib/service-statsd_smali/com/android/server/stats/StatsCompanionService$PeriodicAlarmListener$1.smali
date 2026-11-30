.class Lcom/android/server/stats/StatsCompanionService$PeriodicAlarmListener$1;
.super Ljava/lang/Object;
.source "StatsCompanionService.java"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic val$statsd:Landroid/os/IStatsd;


# direct methods
.method constructor <init>(Lcom/android/server/stats/StatsCompanionService$PeriodicAlarmListener;Landroid/os/IStatsd;)V
    .registers 3

    .line 465
    iput-object p2, p0, Lcom/android/server/stats/StatsCompanionService$PeriodicAlarmListener$1;->val$statsd:Landroid/os/IStatsd;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 469
    :try_start_0
    iget-object p0, p0, Lcom/android/server/stats/StatsCompanionService$PeriodicAlarmListener$1;->val$statsd:Landroid/os/IStatsd;

    invoke-interface {p0}, Landroid/os/IStatsd;->informAlarmForSubscriberTriggeringFired()V
    :try_end_5
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_5} :catch_6

    return-void

    :catch_6
    move-exception p0

    .line 471
    const-string v0, "StatsCompanionService"

    const-string v1, "Failed to inform statsd of periodic alarm firing."

    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method
