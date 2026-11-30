.class public Landroid/net/connectivity/com/android/server/BpfNetMaps$Dependencies;
.super Ljava/lang/Object;
.source "BpfNetMaps.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/BpfNetMaps;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Dependencies"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 583
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public buildStatsEvent(III)Landroid/util/StatsEvent;
    .registers 4

    const/16 p0, 0x27b1

    .line 616
    invoke-static {p0, p1, p2, p3}, Landroid/net/connectivity/com/android/server/ConnectivityStatsLog;->buildStatsEvent(IIII)Landroid/util/StatsEvent;

    move-result-object p0

    return-object p0
.end method

.method public getIfIndex(Ljava/lang/String;)I
    .registers 2

    .line 588
    invoke-static {p1}, Landroid/system/Os;->if_nametoindex(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method public getIfName(I)Ljava/lang/String;
    .registers 2

    .line 595
    invoke-static {p1}, Landroid/system/Os;->if_indextoname(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public isAccessLocalNetworkPermissionEnabled()Z
    .registers 1

    .line 641
    invoke-static {}, Landroid/net/connectivity/com/android/modules/utils/build/SdkLevel;->isAtLeastB()Z

    move-result p0

    if-eqz p0, :cond_e

    invoke-static {}, Landroid/net/connectivity/android/permission/flags/Flags;->accessLocalNetworkPermissionEnabled()Z

    move-result p0

    if-eqz p0, :cond_e

    const/4 p0, 0x1

    return p0

    :cond_e
    const/4 p0, 0x0

    return p0
.end method

.method public isPermissionMapUidMigrationEnabled()Z
    .registers 1

    .line 0
    const/4 p0, 0x1

    return p0
.end method

.method public synchronizeKernelRCU()I
    .registers 1

    .line 604
    :try_start_0
    invoke-static {}, Landroid/net/connectivity/com/android/net/module/util/BpfMap;->synchronizeKernelRCU()V
    :try_end_3
    .catch Landroid/system/ErrnoException; {:try_start_0 .. :try_end_3} :catch_5

    const/4 p0, 0x0

    return p0

    :catch_5
    move-exception p0

    .line 606
    iget p0, p0, Landroid/system/ErrnoException;->errno:I

    neg-int p0, p0

    return p0
.end method

.method public terribleError(I)V
    .registers 2

    const/16 p0, 0x3d3

    .line 659
    invoke-static {p0, p1}, Landroid/net/connectivity/com/android/server/ConnectivityStatsLog;->write(II)V

    return-void
.end method

.method public writeStats(II)V
    .registers 9

    const/4 v2, 0x0

    int-to-long v4, p2

    const/16 v0, 0x46b

    const/16 v1, 0x3e8

    move v3, p1

    .line 648
    invoke-static/range {v0 .. v5}, Landroid/net/connectivity/com/android/server/ConnectivityStatsLog;->write_non_chained(IILjava/lang/String;IJ)V

    return-void
.end method
