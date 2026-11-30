.class public final Lcom/android/server/stats/StatsCompanionService$ShutdownEventReceiver;
.super Landroid/content/BroadcastReceiver;
.source "StatsCompanionService.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 479
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 3

    .line 485
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_7

    goto :goto_28

    .line 488
    :cond_7
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p0

    const-string p1, "android.intent.action.REBOOT"

    invoke-virtual {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_29

    .line 489
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p0

    const-string p1, "android.intent.action.ACTION_SHUTDOWN"

    invoke-virtual {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_28

    .line 490
    invoke-virtual {p2}, Landroid/content/Intent;->getFlags()I

    move-result p0

    const/high16 p1, 0x10000000

    and-int/2addr p0, p1

    if-nez p0, :cond_29

    :cond_28
    :goto_28
    return-void

    .line 497
    :cond_29
    invoke-static {}, Lcom/android/server/stats/StatsCompanionService;->-$$Nest$smgetStatsdNonblocking()Landroid/os/IStatsd;

    move-result-object p0

    .line 498
    const-string p1, "StatsCompanionService"

    if-nez p0, :cond_37

    .line 499
    const-string p0, "Could not access statsd to inform it of a shutdown event."

    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 504
    :cond_37
    :try_start_37
    invoke-interface {p0}, Landroid/os/IStatsd;->informDeviceShutdown()V
    :try_end_3a
    .catch Ljava/lang/Exception; {:try_start_37 .. :try_end_3a} :catch_3b

    return-void

    :catch_3b
    move-exception p0

    .line 506
    const-string p2, "Failed to inform statsd of a shutdown event."

    invoke-static {p1, p2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method
