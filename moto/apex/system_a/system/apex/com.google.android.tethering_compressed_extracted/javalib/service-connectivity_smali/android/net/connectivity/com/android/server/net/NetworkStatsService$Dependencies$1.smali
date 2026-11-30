.class Landroid/net/connectivity/com/android/server/net/NetworkStatsService$Dependencies$1;
.super Landroid/database/ContentObserver;
.source "NetworkStatsService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Landroid/net/connectivity/com/android/server/net/NetworkStatsService$Dependencies;->makeContentObserver(Landroid/os/Handler;Landroid/net/connectivity/com/android/server/net/NetworkStatsService$NetworkStatsSettings;Landroid/net/connectivity/com/android/server/net/NetworkStatsSubscriptionsMonitor;)Landroid/database/ContentObserver;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$monitor:Landroid/net/connectivity/com/android/server/net/NetworkStatsSubscriptionsMonitor;

.field final synthetic val$settings:Landroid/net/connectivity/com/android/server/net/NetworkStatsService$NetworkStatsSettings;


# direct methods
.method constructor <init>(Landroid/net/connectivity/com/android/server/net/NetworkStatsService$Dependencies;Landroid/os/Handler;Landroid/net/connectivity/com/android/server/net/NetworkStatsService$NetworkStatsSettings;Landroid/net/connectivity/com/android/server/net/NetworkStatsSubscriptionsMonitor;)V
    .registers 5

    .line 837
    iput-object p3, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$Dependencies$1;->val$settings:Landroid/net/connectivity/com/android/server/net/NetworkStatsService$NetworkStatsSettings;

    iput-object p4, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$Dependencies$1;->val$monitor:Landroid/net/connectivity/com/android/server/net/NetworkStatsSubscriptionsMonitor;

    invoke-direct {p0, p2}, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V

    return-void
.end method


# virtual methods
.method public onChange(ZLandroid/net/Uri;)V
    .registers 3

    .line 840
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$Dependencies$1;->val$settings:Landroid/net/connectivity/com/android/server/net/NetworkStatsService$NetworkStatsSettings;

    invoke-interface {p1}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$NetworkStatsSettings;->getCombineSubtypeEnabled()Z

    move-result p1

    .line 843
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$Dependencies$1;->val$monitor:Landroid/net/connectivity/com/android/server/net/NetworkStatsSubscriptionsMonitor;

    if-nez p1, :cond_e

    .line 841
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/net/NetworkStatsSubscriptionsMonitor;->start()V

    return-void

    .line 843
    :cond_e
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/net/NetworkStatsSubscriptionsMonitor;->stop()V

    return-void
.end method
