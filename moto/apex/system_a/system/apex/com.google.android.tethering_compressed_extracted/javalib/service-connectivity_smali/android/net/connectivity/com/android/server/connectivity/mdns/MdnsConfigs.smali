.class public abstract Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsConfigs;
.super Ljava/lang/Object;
.source "MdnsConfigs.java"


# direct methods
.method public static alwaysAskForUnicastResponseInEachBurst()Z
    .registers 1

    .line 0
    const/4 v0, 0x0

    return v0
.end method

.method public static castShellEmulatorMdnsPorts()[Ljava/lang/String;
    .registers 1

    const/4 v0, 0x0

    .line 26
    new-array v0, v0, [Ljava/lang/String;

    return-object v0
.end method

.method public static initialTimeBetweenBurstsMs()J
    .registers 2

    .line 0
    const-wide/16 v0, 0x1388

    return-wide v0
.end method

.method public static queriesPerBurst()I
    .registers 1

    .line 0
    const/4 v0, 0x3

    return v0
.end method

.method public static queriesPerBurstPassive()I
    .registers 1

    .line 0
    const/4 v0, 0x1

    return v0
.end method

.method public static removeServiceAfterTtlExpires()Z
    .registers 1

    .line 0
    const/4 v0, 0x0

    return v0
.end method

.method public static timeBetweenBurstsMs()J
    .registers 2

    .line 0
    const-wide/16 v0, 0x4e20

    return-wide v0
.end method

.method public static timeBetweenQueriesInBurstMs()J
    .registers 2

    .line 0
    const-wide/16 v0, 0x3e8

    return-wide v0
.end method
