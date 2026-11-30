.class public final Lcom/android/server/stats/StatsCompanionService$PullingAlarmListener;
.super Ljava/lang/Object;
.source "StatsCompanionService.java"

# interfaces
.implements Landroid/app/AlarmManager$OnAlarmListener;


# instance fields
.field private final mContext:Landroid/content/Context;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .registers 2

    .line 414
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 415
    iput-object p1, p0, Lcom/android/server/stats/StatsCompanionService$PullingAlarmListener;->mContext:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public onAlarm()V
    .registers 6

    .line 423
    invoke-static {}, Lcom/android/server/stats/StatsCompanionService;->-$$Nest$smgetStatsdNonblocking()Landroid/os/IStatsd;

    move-result-object v0

    if-nez v0, :cond_e

    .line 425
    const-string p0, "StatsCompanionService"

    const-string v0, "Could not access statsd to inform it of pulling alarm firing."

    invoke-static {p0, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 430
    :cond_e
    new-instance v1, Lcom/android/server/stats/StatsCompanionService$WakelockThread;

    iget-object v2, p0, Lcom/android/server/stats/StatsCompanionService$PullingAlarmListener;->mContext:Landroid/content/Context;

    const-class v3, Lcom/android/server/stats/StatsCompanionService$PullingAlarmListener;

    .line 431
    invoke-virtual {v3}, Ljava/lang/Class;->getCanonicalName()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Lcom/android/server/stats/StatsCompanionService$PullingAlarmListener$1;

    invoke-direct {v4, p0, v0}, Lcom/android/server/stats/StatsCompanionService$PullingAlarmListener$1;-><init>(Lcom/android/server/stats/StatsCompanionService$PullingAlarmListener;Landroid/os/IStatsd;)V

    invoke-direct {v1, v2, v3, v4}, Lcom/android/server/stats/StatsCompanionService$WakelockThread;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 441
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    return-void
.end method
