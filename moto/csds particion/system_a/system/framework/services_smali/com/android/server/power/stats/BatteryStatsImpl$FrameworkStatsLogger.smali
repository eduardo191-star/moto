.class public Lcom/android/server/power/stats/BatteryStatsImpl$FrameworkStatsLogger;
.super Ljava/lang/Object;
.source "BatteryStatsImpl.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/power/stats/BatteryStatsImpl;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "FrameworkStatsLogger"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 1859
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public batteryLevelChanged(I)V
    .registers 3
    .param p1, "level"    # I

    .line 1925
    const/16 v0, 0x1e

    invoke-static {v0, p1}, Lcom/android/internal/util/FrameworkStatsLog;->write(II)V

    .line 1926
    return-void
.end method

.method public batterySaverModeChanged(Z)V
    .registers 4
    .param p1, "enabled"    # Z

    .line 1902
    nop

    .line 1903
    if-eqz p1, :cond_5

    .line 1904
    const/4 v0, 0x1

    goto :goto_6

    .line 1905
    :cond_5
    const/4 v0, 0x0

    .line 1902
    :goto_6
    const/16 v1, 0x14

    invoke-static {v1, v0}, Lcom/android/internal/util/FrameworkStatsLog;->write(II)V

    .line 1906
    return-void
.end method

.method public chargingStateChanged(I)V
    .registers 3
    .param p1, "status"    # I

    .line 1917
    const/16 v0, 0x1f

    invoke-static {v0, p1}, Lcom/android/internal/util/FrameworkStatsLog;->write(II)V

    .line 1918
    return-void
.end method

.method public deviceIdleModeStateChanged(I)V
    .registers 3
    .param p1, "mode"    # I

    .line 1913
    const/16 v0, 0x15

    invoke-static {v0, p1}, Lcom/android/internal/util/FrameworkStatsLog;->write(II)V

    .line 1914
    return-void
.end method

.method public deviceIdlingModeStateChanged(I)V
    .registers 3
    .param p1, "mode"    # I

    .line 1909
    const/16 v0, 0x16

    invoke-static {v0, p1}, Lcom/android/internal/util/FrameworkStatsLog;->write(II)V

    .line 1910
    return-void
.end method

.method public gpsScanStateChanged(ILandroid/os/WorkSource$WorkChain;Z)V
    .registers 8
    .param p1, "uid"    # I
    .param p2, "workChain"    # Landroid/os/WorkSource$WorkChain;
    .param p3, "stateOn"    # Z

    .line 1889
    if-eqz p3, :cond_4

    .line 1890
    const/4 v0, 0x1

    goto :goto_5

    .line 1891
    :cond_4
    const/4 v0, 0x0

    :goto_5
    nop

    .line 1892
    .local v0, "event":I
    const/4 v1, 0x6

    if-eqz p2, :cond_16

    .line 1893
    nop

    .line 1894
    invoke-virtual {p2}, Landroid/os/WorkSource$WorkChain;->getUids()[I

    move-result-object v2

    invoke-virtual {p2}, Landroid/os/WorkSource$WorkChain;->getTags()[Ljava/lang/String;

    move-result-object v3

    .line 1893
    invoke-static {v1, v2, v3, v0}, Lcom/android/internal/util/FrameworkStatsLog;->write(I[I[Ljava/lang/String;I)V

    goto :goto_1a

    .line 1896
    :cond_16
    const/4 v2, 0x0

    invoke-static {v1, p1, v2, v0}, Lcom/android/internal/util/FrameworkStatsLog;->write_non_chained(IILjava/lang/String;I)V

    .line 1899
    :goto_1a
    return-void
.end method

.method public kernelWakeupReported(JLjava/lang/String;J)V
    .registers 12
    .param p1, "deltaUptimeUs"    # J
    .param p3, "lastWakeupReason"    # Ljava/lang/String;
    .param p4, "lastWakeupElapsedTimeMs"    # J

    .line 1884
    const/16 v0, 0x24

    move-object v1, p3

    move-wide v2, p1

    move-wide v4, p4

    invoke-static/range {v0 .. v5}, Lcom/android/internal/util/FrameworkStatsLog;->write(ILjava/lang/String;JJ)V

    .line 1886
    return-void
.end method

.method public phoneServiceStateChanged(III)V
    .registers 5
    .param p1, "state"    # I
    .param p2, "simState"    # I
    .param p3, "strengthBin"    # I

    .line 1929
    const/16 v0, 0x5e

    invoke-static {v0, p1, p2, p3}, Lcom/android/internal/util/FrameworkStatsLog;->write(IIII)V

    .line 1931
    return-void
.end method

.method public phoneSignalStrengthChanged(I)V
    .registers 3
    .param p1, "strengthBin"    # I

    .line 1934
    const/16 v0, 0x28

    invoke-static {v0, p1}, Lcom/android/internal/util/FrameworkStatsLog;->write(II)V

    .line 1936
    return-void
.end method

.method public pluggedStateChanged(I)V
    .registers 3
    .param p1, "plugType"    # I

    .line 1921
    const/16 v0, 0x20

    invoke-static {v0, p1}, Lcom/android/internal/util/FrameworkStatsLog;->write(II)V

    .line 1922
    return-void
.end method

.method public uidProcessStateChanged(II)V
    .registers 5
    .param p1, "uid"    # I
    .param p2, "state"    # I

    .line 1864
    nop

    .line 1865
    invoke-static {p2}, Landroid/app/ActivityManager;->processStateAmToProto(I)I

    move-result v0

    .line 1864
    const/16 v1, 0x1b

    invoke-static {v1, p1, v0}, Lcom/android/internal/util/FrameworkStatsLog;->write(III)V

    .line 1866
    return-void
.end method

.method public wakelockStateChanged(ILandroid/os/WorkSource$WorkChain;Ljava/lang/String;IZI)V
    .registers 21
    .param p1, "uid"    # I
    .param p2, "wc"    # Landroid/os/WorkSource$WorkChain;
    .param p3, "name"    # Ljava/lang/String;
    .param p4, "procState"    # I
    .param p5, "acquired"    # Z
    .param p6, "powerManagerWakeLockLevel"    # I

    .line 1870
    if-eqz p5, :cond_5

    .line 1871
    const/4 v0, 0x1

    move v6, v0

    goto :goto_7

    .line 1872
    :cond_5
    const/4 v0, 0x0

    move v6, v0

    :goto_7
    nop

    .line 1873
    .local v6, "event":I
    if-eqz p2, :cond_1e

    .line 1874
    invoke-virtual/range {p2 .. p2}, Landroid/os/WorkSource$WorkChain;->getUids()[I

    move-result-object v2

    .line 1875
    invoke-virtual/range {p2 .. p2}, Landroid/os/WorkSource$WorkChain;->getTags()[Ljava/lang/String;

    move-result-object v3

    .line 1874
    const/16 v1, 0xa

    move/from16 v4, p6

    move-object/from16 v5, p3

    move/from16 v7, p4

    invoke-static/range {v1 .. v7}, Lcom/android/internal/util/FrameworkStatsLog;->write(I[I[Ljava/lang/String;ILjava/lang/String;II)V

    goto :goto_2c

    .line 1877
    :cond_1e
    const/16 v7, 0xa

    const/4 v9, 0x0

    move v8, p1

    move/from16 v10, p6

    move-object/from16 v11, p3

    move v12, v6

    move/from16 v13, p4

    invoke-static/range {v7 .. v13}, Lcom/android/internal/util/FrameworkStatsLog;->write_non_chained(IILjava/lang/String;ILjava/lang/String;II)V

    .line 1880
    :goto_2c
    return-void
.end method

.method public writeCommitSysConfigFile(Ljava/lang/String;J)V
    .registers 4
    .param p1, "fileName"    # Ljava/lang/String;
    .param p2, "durationMs"    # J

    .line 1942
    invoke-static {p1, p2, p3}, Lcom/android/internal/logging/EventLogTags;->writeCommitSysConfigFile(Ljava/lang/String;J)V

    .line 1944
    return-void
.end method
