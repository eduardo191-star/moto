.class Landroid/net/connectivity/com/android/server/net/NetworkStatsService$DefaultNetworkStatsSettings;
.super Ljava/lang/Object;
.source "NetworkStatsService.java"

# interfaces
.implements Landroid/net/connectivity/com/android/server/net/NetworkStatsService$NetworkStatsSettings;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/net/NetworkStatsService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "DefaultNetworkStatsSettings"
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 3567
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getAugmentEnabled()Z
    .registers 1

    .line 0
    const/4 p0, 0x1

    return p0
.end method

.method public getBroadcastNetworkStatsUpdateDelayMs()J
    .registers 3

    .line 0
    const-wide/16 v0, 0x3e8

    return-wide v0
.end method

.method public getCombineSubtypeEnabled()Z
    .registers 1

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method public getGlobalAlertBytes(J)J
    .registers 3

    .line 0
    return-wide p1
.end method

.method public getPollDelay()J
    .registers 3

    .line 0
    const-wide/16 v0, 0x3e8

    return-wide v0
.end method

.method public getPollInterval()J
    .registers 3

    .line 0
    const-wide/32 v0, 0x1b7740

    return-wide v0
.end method

.method public getSampleEnabled()Z
    .registers 1

    .line 0
    const/4 p0, 0x1

    return p0
.end method

.method public getUidConfig()Landroid/net/connectivity/com/android/server/net/NetworkStatsService$NetworkStatsSettings$Config;
    .registers 8

    .line 3599
    new-instance v0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$NetworkStatsSettings$Config;

    const-wide/32 v3, 0x4d3f6400

    const-wide v5, 0x1cf7c5800L

    const-wide/32 v1, 0x6ddd00

    invoke-direct/range {v0 .. v6}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$NetworkStatsSettings$Config;-><init>(JJJ)V

    return-object v0
.end method

.method public getUidPersistBytes(J)J
    .registers 3

    .line 0
    return-wide p1
.end method

.method public getUidTagConfig()Landroid/net/connectivity/com/android/server/net/NetworkStatsService$NetworkStatsSettings$Config;
    .registers 8

    .line 3603
    new-instance v0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$NetworkStatsSettings$Config;

    const-wide/32 v3, 0x19bfcc00

    const-wide/32 v5, 0x4d3f6400

    const-wide/32 v1, 0x6ddd00

    invoke-direct/range {v0 .. v6}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$NetworkStatsSettings$Config;-><init>(JJJ)V

    return-object v0
.end method

.method public getUidTagPersistBytes(J)J
    .registers 3

    .line 0
    return-wide p1
.end method

.method public getXtConfig()Landroid/net/connectivity/com/android/server/net/NetworkStatsService$NetworkStatsSettings$Config;
    .registers 8

    .line 3595
    new-instance v0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$NetworkStatsSettings$Config;

    const-wide/32 v3, 0x4d3f6400

    const-wide v5, 0x1cf7c5800L

    const-wide/32 v1, 0x36ee80

    invoke-direct/range {v0 .. v6}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$NetworkStatsSettings$Config;-><init>(JJJ)V

    return-object v0
.end method

.method public getXtPersistBytes(J)J
    .registers 3

    .line 0
    return-wide p1
.end method
