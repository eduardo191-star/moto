.class public interface abstract Landroid/net/connectivity/com/android/server/net/NetworkStatsService$NetworkStatsSettings;
.super Ljava/lang/Object;
.source "NetworkStatsService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/net/NetworkStatsService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "NetworkStatsSettings"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/connectivity/com/android/server/net/NetworkStatsService$NetworkStatsSettings$Config;
    }
.end annotation


# virtual methods
.method public abstract getAugmentEnabled()Z
.end method

.method public abstract getBroadcastNetworkStatsUpdateDelayMs()J
.end method

.method public abstract getCombineSubtypeEnabled()Z
.end method

.method public abstract getGlobalAlertBytes(J)J
.end method

.method public abstract getPollDelay()J
.end method

.method public abstract getPollInterval()J
.end method

.method public abstract getSampleEnabled()Z
.end method

.method public abstract getUidConfig()Landroid/net/connectivity/com/android/server/net/NetworkStatsService$NetworkStatsSettings$Config;
.end method

.method public abstract getUidPersistBytes(J)J
.end method

.method public abstract getUidTagConfig()Landroid/net/connectivity/com/android/server/net/NetworkStatsService$NetworkStatsSettings$Config;
.end method

.method public abstract getUidTagPersistBytes(J)J
.end method

.method public abstract getXtConfig()Landroid/net/connectivity/com/android/server/net/NetworkStatsService$NetworkStatsSettings$Config;
.end method

.method public abstract getXtPersistBytes(J)J
.end method
