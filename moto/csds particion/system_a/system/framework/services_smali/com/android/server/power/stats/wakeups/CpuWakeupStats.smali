.class public Lcom/android/server/power/stats/wakeups/CpuWakeupStats;
.super Ljava/lang/Object;
.source "CpuWakeupStats.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/power/stats/wakeups/CpuWakeupStats$Config;,
        Lcom/android/server/power/stats/wakeups/CpuWakeupStats$WakingActivityHistory;,
        Lcom/android/server/power/stats/wakeups/CpuWakeupStats$Wakeup;
    }
.end annotation


# static fields
.field private static final SUBSYSTEM_ALARM_STRING:Ljava/lang/String; = "Alarm"

.field private static final SUBSYSTEM_CELLULAR_DATA_STRING:Ljava/lang/String; = "Cellular_data"

.field private static final SUBSYSTEM_SENSOR_STRING:Ljava/lang/String; = "Sensor"

.field private static final SUBSYSTEM_SOUND_TRIGGER_STRING:Ljava/lang/String; = "Sound_trigger"

.field private static final SUBSYSTEM_WIFI_STRING:Ljava/lang/String; = "Wifi"

.field private static final TAG:Ljava/lang/String; = "CpuWakeupStats"

.field private static final TRACE_TRACK_WAKEUP_ATTRIBUTION:Ljava/lang/String; = "wakeup_attribution"

.field private static final WAKEUP_WRITE_DELAY_MS:J


# instance fields
.field final mConfig:Lcom/android/server/power/stats/wakeups/CpuWakeupStats$Config;
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation
.end field

.field private final mHandler:Landroid/os/Handler;

.field private final mIrqDeviceMap:Lcom/android/server/power/stats/wakeups/IrqDeviceMap;

.field private final mRecentWakingActivity:Lcom/android/server/power/stats/wakeups/CpuWakeupStats$WakingActivityHistory;

.field private final mReusableUidProcStates:Landroid/util/SparseIntArray;

.field final mUidProcStates:Landroid/util/SparseIntArray;

.field final mWakeupAttribution:Landroid/util/LongSparseArray;
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/LongSparseArray<",
            "Landroid/util/SparseArray<",
            "Landroid/util/SparseIntArray;",
            ">;>;"
        }
    .end annotation
.end field

.field final mWakeupEvents:Landroid/util/LongSparseArray;
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/LongSparseArray<",
            "Lcom/android/server/power/stats/wakeups/CpuWakeupStats$Wakeup;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public static synthetic $r8$lambda$d7dhXD3GZkZXJedQxynsy4Ps-WI(Lcom/android/server/power/stats/wakeups/CpuWakeupStats;Lcom/android/server/power/stats/wakeups/CpuWakeupStats$Wakeup;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/power/stats/wakeups/CpuWakeupStats;->lambda$noteWakeupTimeAndReason$1(Lcom/android/server/power/stats/wakeups/CpuWakeupStats$Wakeup;)V

    return-void
.end method

.method public static synthetic $r8$lambda$l-D7NPzbgSwY5OseXB1GuV8c9rM(Lcom/android/server/power/stats/wakeups/CpuWakeupStats;)J
    .registers 3

    .line 0
    invoke-direct {p0}, Lcom/android/server/power/stats/wakeups/CpuWakeupStats;->lambda$new$0()J

    move-result-wide v0

    return-wide v0
.end method

.method static constructor <clinit>()V
    .registers 3

    .line 68
    sget-object v0, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v1, 0x1e

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/TimeUnit;->toMillis(J)J

    move-result-wide v0

    sput-wide v0, Lcom/android/server/power/stats/wakeups/CpuWakeupStats;->WAKEUP_WRITE_DELAY_MS:J

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;ILandroid/os/Handler;)V
    .registers 6
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "mapRes"    # I
    .param p3, "handler"    # Landroid/os/Handler;

    .line 87
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 72
    new-instance v0, Lcom/android/server/power/stats/wakeups/CpuWakeupStats$Config;

    invoke-direct {v0}, Lcom/android/server/power/stats/wakeups/CpuWakeupStats$Config;-><init>()V

    iput-object v0, p0, Lcom/android/server/power/stats/wakeups/CpuWakeupStats;->mConfig:Lcom/android/server/power/stats/wakeups/CpuWakeupStats$Config;

    .line 76
    new-instance v0, Landroid/util/LongSparseArray;

    invoke-direct {v0}, Landroid/util/LongSparseArray;-><init>()V

    iput-object v0, p0, Lcom/android/server/power/stats/wakeups/CpuWakeupStats;->mWakeupEvents:Landroid/util/LongSparseArray;

    .line 80
    new-instance v0, Landroid/util/LongSparseArray;

    invoke-direct {v0}, Landroid/util/LongSparseArray;-><init>()V

    iput-object v0, p0, Lcom/android/server/power/stats/wakeups/CpuWakeupStats;->mWakeupAttribution:Landroid/util/LongSparseArray;

    .line 84
    new-instance v0, Landroid/util/SparseIntArray;

    invoke-direct {v0}, Landroid/util/SparseIntArray;-><init>()V

    iput-object v0, p0, Lcom/android/server/power/stats/wakeups/CpuWakeupStats;->mUidProcStates:Landroid/util/SparseIntArray;

    .line 85
    new-instance v0, Landroid/util/SparseIntArray;

    const/4 v1, 0x4

    invoke-direct {v0, v1}, Landroid/util/SparseIntArray;-><init>(I)V

    iput-object v0, p0, Lcom/android/server/power/stats/wakeups/CpuWakeupStats;->mReusableUidProcStates:Landroid/util/SparseIntArray;

    .line 88
    invoke-static {p1, p2}, Lcom/android/server/power/stats/wakeups/IrqDeviceMap;->getInstance(Landroid/content/Context;I)Lcom/android/server/power/stats/wakeups/IrqDeviceMap;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/power/stats/wakeups/CpuWakeupStats;->mIrqDeviceMap:Lcom/android/server/power/stats/wakeups/IrqDeviceMap;

    .line 89
    new-instance v0, Lcom/android/server/power/stats/wakeups/CpuWakeupStats$WakingActivityHistory;

    new-instance v1, Lcom/android/server/power/stats/wakeups/CpuWakeupStats$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lcom/android/server/power/stats/wakeups/CpuWakeupStats$$ExternalSyntheticLambda1;-><init>(Lcom/android/server/power/stats/wakeups/CpuWakeupStats;)V

    invoke-direct {v0, v1}, Lcom/android/server/power/stats/wakeups/CpuWakeupStats$WakingActivityHistory;-><init>(Ljava/util/function/LongSupplier;)V

    iput-object v0, p0, Lcom/android/server/power/stats/wakeups/CpuWakeupStats;->mRecentWakingActivity:Lcom/android/server/power/stats/wakeups/CpuWakeupStats$WakingActivityHistory;

    .line 91
    iput-object p3, p0, Lcom/android/server/power/stats/wakeups/CpuWakeupStats;->mHandler:Landroid/os/Handler;

    .line 92
    return-void
.end method

.method private declared-synchronized attemptAttributionFor(Lcom/android/server/power/stats/wakeups/CpuWakeupStats$Wakeup;)V
    .registers 20
    .param p1, "wakeup"    # Lcom/android/server/power/stats/wakeups/CpuWakeupStats$Wakeup;

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    monitor-enter p0

    .line 249
    :try_start_5
    iget-object v2, v0, Lcom/android/server/power/stats/wakeups/CpuWakeupStats$Wakeup;->mResponsibleSubsystems:Landroid/util/SparseBooleanArray;

    .line 251
    .local v2, "subsystems":Landroid/util/SparseBooleanArray;
    iget-object v3, v1, Lcom/android/server/power/stats/wakeups/CpuWakeupStats;->mWakeupAttribution:Landroid/util/LongSparseArray;

    iget-wide v4, v0, Lcom/android/server/power/stats/wakeups/CpuWakeupStats$Wakeup;->mElapsedMillis:J

    invoke-virtual {v3, v4, v5}, Landroid/util/LongSparseArray;->get(J)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/util/SparseArray;

    .line 252
    .local v3, "attribution":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Landroid/util/SparseIntArray;>;"
    if-nez v3, :cond_23

    .line 253
    new-instance v4, Landroid/util/SparseArray;

    invoke-direct {v4}, Landroid/util/SparseArray;-><init>()V

    move-object v3, v4

    .line 254
    iget-object v4, v1, Lcom/android/server/power/stats/wakeups/CpuWakeupStats;->mWakeupAttribution:Landroid/util/LongSparseArray;

    iget-wide v5, v0, Lcom/android/server/power/stats/wakeups/CpuWakeupStats$Wakeup;->mElapsedMillis:J

    invoke-virtual {v4, v5, v6, v3}, Landroid/util/LongSparseArray;->put(JLjava/lang/Object;)V

    goto :goto_23

    .line 248
    .end local v2    # "subsystems":Landroid/util/SparseBooleanArray;
    .end local v3    # "attribution":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Landroid/util/SparseIntArray;>;"
    .end local p0    # "this":Lcom/android/server/power/stats/wakeups/CpuWakeupStats;
    .end local p1    # "wakeup":Lcom/android/server/power/stats/wakeups/CpuWakeupStats$Wakeup;
    :catchall_21
    move-exception v0

    goto :goto_4d

    .line 256
    .restart local v2    # "subsystems":Landroid/util/SparseBooleanArray;
    .restart local v3    # "attribution":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Landroid/util/SparseIntArray;>;"
    .restart local p1    # "wakeup":Lcom/android/server/power/stats/wakeups/CpuWakeupStats$Wakeup;
    :cond_23
    :goto_23
    iget-object v4, v1, Lcom/android/server/power/stats/wakeups/CpuWakeupStats;->mConfig:Lcom/android/server/power/stats/wakeups/CpuWakeupStats$Config;

    iget-wide v4, v4, Lcom/android/server/power/stats/wakeups/CpuWakeupStats$Config;->WAKEUP_MATCHING_WINDOW_MS:J

    .line 258
    .local v4, "matchingWindowMillis":J
    const/4 v6, 0x0

    .local v6, "subsystemIdx":I
    :goto_28
    invoke-virtual {v2}, Landroid/util/SparseBooleanArray;->size()I

    move-result v7

    if-ge v6, v7, :cond_4a

    .line 259
    invoke-virtual {v2, v6}, Landroid/util/SparseBooleanArray;->keyAt(I)I

    move-result v7

    .line 263
    .local v7, "subsystem":I
    iget-wide v8, v0, Lcom/android/server/power/stats/wakeups/CpuWakeupStats$Wakeup;->mElapsedMillis:J

    sub-long v14, v8, v4

    .line 264
    .local v14, "startTime":J
    iget-wide v8, v0, Lcom/android/server/power/stats/wakeups/CpuWakeupStats$Wakeup;->mElapsedMillis:J

    add-long v16, v8, v4

    .line 266
    .local v16, "endTime":J
    iget-object v8, v1, Lcom/android/server/power/stats/wakeups/CpuWakeupStats;->mRecentWakingActivity:Lcom/android/server/power/stats/wakeups/CpuWakeupStats$WakingActivityHistory;

    move v9, v7

    move-wide v10, v14

    move-wide/from16 v12, v16

    invoke-virtual/range {v8 .. v13}, Lcom/android/server/power/stats/wakeups/CpuWakeupStats$WakingActivityHistory;->removeBetween(IJJ)Landroid/util/SparseIntArray;

    move-result-object v8

    .line 268
    .local v8, "uidsToBlame":Landroid/util/SparseIntArray;
    invoke-virtual {v3, v7, v8}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V
    :try_end_47
    .catchall {:try_start_5 .. :try_end_47} :catchall_21

    .line 258
    .end local v7    # "subsystem":I
    .end local v8    # "uidsToBlame":Landroid/util/SparseIntArray;
    .end local v14    # "startTime":J
    .end local v16    # "endTime":J
    add-int/lit8 v6, v6, 0x1

    goto :goto_28

    :cond_4a
    nop

    .line 270
    .end local v6    # "subsystemIdx":I
    monitor-exit p0

    return-void

    .line 248
    .end local v2    # "subsystems":Landroid/util/SparseBooleanArray;
    .end local v3    # "attribution":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Landroid/util/SparseIntArray;>;"
    .end local v4    # "matchingWindowMillis":J
    .end local p1    # "wakeup":Lcom/android/server/power/stats/wakeups/CpuWakeupStats$Wakeup;
    :goto_4d
    monitor-exit p0

    throw v0
.end method

.method private declared-synchronized attemptAttributionWith(IJLandroid/util/SparseIntArray;)Z
    .registers 20
    .param p1, "subsystem"    # I
    .param p2, "activityElapsed"    # J
    .param p4, "uidProcStates"    # Landroid/util/SparseIntArray;

    move-object v1, p0

    move/from16 v0, p1

    move-object/from16 v2, p4

    monitor-enter p0

    .line 274
    :try_start_6
    iget-object v3, v1, Lcom/android/server/power/stats/wakeups/CpuWakeupStats;->mConfig:Lcom/android/server/power/stats/wakeups/CpuWakeupStats$Config;

    iget-wide v3, v3, Lcom/android/server/power/stats/wakeups/CpuWakeupStats$Config;->WAKEUP_MATCHING_WINDOW_MS:J

    .line 276
    .local v3, "matchingWindowMillis":J
    iget-object v5, v1, Lcom/android/server/power/stats/wakeups/CpuWakeupStats;->mWakeupEvents:Landroid/util/LongSparseArray;

    sub-long v6, p2, v3

    invoke-virtual {v5, v6, v7}, Landroid/util/LongSparseArray;->firstIndexOnOrAfter(J)I

    move-result v5

    .line 278
    .local v5, "startIdx":I
    iget-object v6, v1, Lcom/android/server/power/stats/wakeups/CpuWakeupStats;->mWakeupEvents:Landroid/util/LongSparseArray;

    add-long v7, p2, v3

    invoke-virtual {v6, v7, v8}, Landroid/util/LongSparseArray;->lastIndexOnOrBefore(J)I

    move-result v6

    .line 281
    .local v6, "endIdx":I
    move v7, v5

    .local v7, "wakeupIdx":I
    :goto_1b
    if-gt v7, v6, :cond_75

    .line 282
    iget-object v8, v1, Lcom/android/server/power/stats/wakeups/CpuWakeupStats;->mWakeupEvents:Landroid/util/LongSparseArray;

    invoke-virtual {v8, v7}, Landroid/util/LongSparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/android/server/power/stats/wakeups/CpuWakeupStats$Wakeup;

    .line 283
    .local v8, "wakeup":Lcom/android/server/power/stats/wakeups/CpuWakeupStats$Wakeup;
    iget-object v9, v8, Lcom/android/server/power/stats/wakeups/CpuWakeupStats$Wakeup;->mResponsibleSubsystems:Landroid/util/SparseBooleanArray;

    .line 284
    .local v9, "subsystems":Landroid/util/SparseBooleanArray;
    invoke-virtual {v9, v0}, Landroid/util/SparseBooleanArray;->get(I)Z

    move-result v10

    if-eqz v10, :cond_71

    .line 287
    iget-object v10, v1, Lcom/android/server/power/stats/wakeups/CpuWakeupStats;->mWakeupAttribution:Landroid/util/LongSparseArray;

    iget-wide v11, v8, Lcom/android/server/power/stats/wakeups/CpuWakeupStats$Wakeup;->mElapsedMillis:J

    invoke-virtual {v10, v11, v12}, Landroid/util/LongSparseArray;->get(J)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Landroid/util/SparseArray;

    .line 289
    .local v10, "attribution":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Landroid/util/SparseIntArray;>;"
    if-nez v10, :cond_49

    .line 290
    new-instance v11, Landroid/util/SparseArray;

    invoke-direct {v11}, Landroid/util/SparseArray;-><init>()V

    move-object v10, v11

    .line 291
    iget-object v11, v1, Lcom/android/server/power/stats/wakeups/CpuWakeupStats;->mWakeupAttribution:Landroid/util/LongSparseArray;

    iget-wide v12, v8, Lcom/android/server/power/stats/wakeups/CpuWakeupStats$Wakeup;->mElapsedMillis:J

    invoke-virtual {v11, v12, v13, v10}, Landroid/util/LongSparseArray;->put(JLjava/lang/Object;)V

    goto :goto_49

    .line 273
    .end local v3    # "matchingWindowMillis":J
    .end local v5    # "startIdx":I
    .end local v6    # "endIdx":I
    .end local v7    # "wakeupIdx":I
    .end local v8    # "wakeup":Lcom/android/server/power/stats/wakeups/CpuWakeupStats$Wakeup;
    .end local v9    # "subsystems":Landroid/util/SparseBooleanArray;
    .end local v10    # "attribution":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Landroid/util/SparseIntArray;>;"
    .end local p0    # "this":Lcom/android/server/power/stats/wakeups/CpuWakeupStats;
    .end local p1    # "subsystem":I
    .end local p2    # "activityElapsed":J
    .end local p4    # "uidProcStates":Landroid/util/SparseIntArray;
    :catchall_47
    move-exception v0

    goto :goto_79

    .line 293
    .restart local v3    # "matchingWindowMillis":J
    .restart local v5    # "startIdx":I
    .restart local v6    # "endIdx":I
    .restart local v7    # "wakeupIdx":I
    .restart local v8    # "wakeup":Lcom/android/server/power/stats/wakeups/CpuWakeupStats$Wakeup;
    .restart local v9    # "subsystems":Landroid/util/SparseBooleanArray;
    .restart local v10    # "attribution":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Landroid/util/SparseIntArray;>;"
    .restart local p1    # "subsystem":I
    .restart local p2    # "activityElapsed":J
    .restart local p4    # "uidProcStates":Landroid/util/SparseIntArray;
    :cond_49
    :goto_49
    invoke-virtual {v10, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Landroid/util/SparseIntArray;

    .line 294
    .local v11, "uidsToBlame":Landroid/util/SparseIntArray;
    if-nez v11, :cond_59

    .line 295
    invoke-virtual/range {p4 .. p4}, Landroid/util/SparseIntArray;->clone()Landroid/util/SparseIntArray;

    move-result-object v12

    invoke-virtual {v10, v0, v12}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    goto :goto_6e

    .line 297
    :cond_59
    const/4 v12, 0x0

    .local v12, "i":I
    :goto_5a
    invoke-virtual/range {p4 .. p4}, Landroid/util/SparseIntArray;->size()I

    move-result v13

    if-ge v12, v13, :cond_6e

    .line 298
    invoke-virtual {v2, v12}, Landroid/util/SparseIntArray;->keyAt(I)I

    move-result v13

    invoke-virtual {v2, v12}, Landroid/util/SparseIntArray;->valueAt(I)I

    move-result v14

    invoke-virtual {v11, v13, v14}, Landroid/util/SparseIntArray;->put(II)V
    :try_end_6b
    .catchall {:try_start_6 .. :try_end_6b} :catchall_47

    .line 297
    add-int/lit8 v12, v12, 0x1

    goto :goto_5a

    .line 301
    .end local v12    # "i":I
    :cond_6e
    :goto_6e
    monitor-exit p0

    const/4 v12, 0x1

    return v12

    .line 284
    .end local v10    # "attribution":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Landroid/util/SparseIntArray;>;"
    .end local v11    # "uidsToBlame":Landroid/util/SparseIntArray;
    :cond_71
    nop

    .line 281
    .end local v8    # "wakeup":Lcom/android/server/power/stats/wakeups/CpuWakeupStats$Wakeup;
    .end local v9    # "subsystems":Landroid/util/SparseBooleanArray;
    add-int/lit8 v7, v7, 0x1

    goto :goto_1b

    :cond_75
    nop

    .line 304
    .end local v7    # "wakeupIdx":I
    monitor-exit p0

    const/4 v7, 0x0

    return v7

    .line 273
    .end local v3    # "matchingWindowMillis":J
    .end local v5    # "startIdx":I
    .end local v6    # "endIdx":I
    .end local p1    # "subsystem":I
    .end local p2    # "activityElapsed":J
    .end local p4    # "uidProcStates":Landroid/util/SparseIntArray;
    :goto_79
    monitor-exit p0

    throw v0
.end method

.method private synthetic lambda$new$0()J
    .registers 3

    .line 90
    iget-object v0, p0, Lcom/android/server/power/stats/wakeups/CpuWakeupStats;->mConfig:Lcom/android/server/power/stats/wakeups/CpuWakeupStats$Config;

    iget-wide v0, v0, Lcom/android/server/power/stats/wakeups/CpuWakeupStats$Config;->WAKING_ACTIVITY_RETENTION_MS:J

    return-wide v0
.end method

.method private synthetic lambda$noteWakeupTimeAndReason$1(Lcom/android/server/power/stats/wakeups/CpuWakeupStats$Wakeup;)V
    .registers 2
    .param p1, "parsedWakeup"    # Lcom/android/server/power/stats/wakeups/CpuWakeupStats$Wakeup;

    .line 229
    invoke-direct {p0, p1}, Lcom/android/server/power/stats/wakeups/CpuWakeupStats;->logWakeupAttribution(Lcom/android/server/power/stats/wakeups/CpuWakeupStats$Wakeup;)V

    return-void
.end method

.method private declared-synchronized logWakeupAttribution(Lcom/android/server/power/stats/wakeups/CpuWakeupStats$Wakeup;)V
    .registers 21
    .param p1, "wakeupToLog"    # Lcom/android/server/power/stats/wakeups/CpuWakeupStats$Wakeup;

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    monitor-enter p0

    .line 129
    :try_start_5
    iget-object v2, v0, Lcom/android/server/power/stats/wakeups/CpuWakeupStats$Wakeup;->mDevices:[Lcom/android/server/power/stats/wakeups/CpuWakeupStats$Wakeup$IrqDevice;

    invoke-static {v2}, Lcom/android/internal/util/ArrayUtils;->isEmpty([Ljava/lang/Object;)Z

    move-result v2

    const-wide/32 v3, 0x20000

    if-eqz v2, :cond_39

    .line 130
    iget-wide v9, v0, Lcom/android/server/power/stats/wakeups/CpuWakeupStats$Wakeup;->mElapsedMillis:J

    const/4 v11, 0x0

    const/16 v5, 0x24c

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-static/range {v5 .. v11}, Lcom/android/internal/util/FrameworkStatsLog;->write(III[IJ[I)V

    .line 136
    const-string/jumbo v2, "wakeup_attribution"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    iget-wide v6, v0, Lcom/android/server/power/stats/wakeups/CpuWakeupStats$Wakeup;->mElapsedMillis:J

    invoke-virtual {v5, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v6, " --"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v3, v4, v2, v5}, Landroid/os/Trace;->instantForTrack(JLjava/lang/String;Ljava/lang/String;)V
    :try_end_34
    .catchall {:try_start_5 .. :try_end_34} :catchall_36

    .line 138
    monitor-exit p0

    return-void

    .line 128
    .end local p0    # "this":Lcom/android/server/power/stats/wakeups/CpuWakeupStats;
    .end local p1    # "wakeupToLog":Lcom/android/server/power/stats/wakeups/CpuWakeupStats$Wakeup;
    :catchall_36
    move-exception v0

    goto/16 :goto_10a

    .line 141
    .restart local p1    # "wakeupToLog":Lcom/android/server/power/stats/wakeups/CpuWakeupStats$Wakeup;
    :cond_39
    :try_start_39
    iget-object v2, v1, Lcom/android/server/power/stats/wakeups/CpuWakeupStats;->mWakeupAttribution:Landroid/util/LongSparseArray;

    iget-wide v5, v0, Lcom/android/server/power/stats/wakeups/CpuWakeupStats$Wakeup;->mElapsedMillis:J

    invoke-virtual {v2, v5, v6}, Landroid/util/LongSparseArray;->get(J)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/util/SparseArray;

    .line 143
    .local v2, "wakeupAttribution":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Landroid/util/SparseIntArray;>;"
    if-nez v2, :cond_5d

    .line 146
    const-string v3, "CpuWakeupStats"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Unexpected null attribution found for "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Slog;->wtf(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_5b
    .catchall {:try_start_39 .. :try_end_5b} :catchall_36

    .line 147
    monitor-exit p0

    return-void

    .line 150
    :cond_5d
    :try_start_5d
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    .line 152
    .local v5, "traceEventBuilder":Ljava/lang/StringBuilder;
    const/4 v6, 0x0

    .local v6, "i":I
    :goto_63
    invoke-virtual {v2}, Landroid/util/SparseArray;->size()I

    move-result v7

    if-ge v6, v7, :cond_f6

    .line 153
    invoke-virtual {v2, v6}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v7

    .line 154
    .local v7, "subsystem":I
    invoke-virtual {v2, v6}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroid/util/SparseIntArray;

    .line 158
    .local v8, "uidProcStates":Landroid/util/SparseIntArray;
    if-eqz v8, :cond_7b

    invoke-virtual {v8}, Landroid/util/SparseIntArray;->size()I

    move-result v9

    if-nez v9, :cond_7c

    :cond_7b
    goto :goto_9b

    .line 161
    :cond_7c
    invoke-virtual {v8}, Landroid/util/SparseIntArray;->size()I

    move-result v9

    .line 162
    .local v9, "numUids":I
    new-array v10, v9, [I

    .line 163
    .local v10, "uids":[I
    new-array v11, v9, [I

    .line 164
    .local v11, "procStatesProto":[I
    const/4 v12, 0x0

    .local v12, "j":I
    :goto_85
    if-ge v12, v9, :cond_a0

    .line 165
    invoke-virtual {v8, v12}, Landroid/util/SparseIntArray;->keyAt(I)I

    move-result v13

    aput v13, v10, v12

    .line 166
    nop

    .line 167
    invoke-virtual {v8, v12}, Landroid/util/SparseIntArray;->valueAt(I)I

    move-result v13

    .line 166
    invoke-static {v13}, Landroid/app/ActivityManager;->processStateAmToProto(I)I

    move-result v13

    aput v13, v11, v12

    .line 164
    add-int/lit8 v12, v12, 0x1

    goto :goto_85

    .line 159
    .end local v9    # "numUids":I
    .end local v10    # "uids":[I
    .end local v11    # "procStatesProto":[I
    .end local v12    # "j":I
    :goto_9b
    const/4 v9, 0x0

    new-array v9, v9, [I

    move-object v11, v9

    .restart local v11    # "procStatesProto":[I
    move-object v10, v9

    .line 170
    .restart local v10    # "uids":[I
    :cond_a0
    iget v9, v0, Lcom/android/server/power/stats/wakeups/CpuWakeupStats$Wakeup;->mType:I

    .line 171
    invoke-static {v9}, Lcom/android/server/power/stats/wakeups/CpuWakeupStats;->typeToStatsType(I)I

    move-result v13

    .line 172
    invoke-static {v7}, Lcom/android/server/power/stats/wakeups/CpuWakeupStats;->subsystemToStatsReason(I)I

    move-result v14

    iget-wide v3, v0, Lcom/android/server/power/stats/wakeups/CpuWakeupStats$Wakeup;->mElapsedMillis:J

    .line 170
    const/16 v12, 0x24c

    move-object v15, v10

    move-wide/from16 v16, v3

    move-object/from16 v18, v11

    invoke-static/range {v12 .. v18}, Lcom/android/internal/util/FrameworkStatsLog;->write(III[IJ[I)V

    .line 177
    const-wide/32 v3, 0x20000

    invoke-static {v3, v4}, Landroid/os/Trace;->isTagEnabled(J)Z

    move-result v9

    if-eqz v9, :cond_ef

    .line 178
    if-nez v6, :cond_d7

    .line 179
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-wide v12, v0, Lcom/android/server/power/stats/wakeups/CpuWakeupStats$Wakeup;->mElapsedMillis:J

    invoke-virtual {v3, v12, v13}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v4, " "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 181
    :cond_d7
    invoke-static {v7}, Lcom/android/server/power/stats/wakeups/CpuWakeupStats;->subsystemToString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 182
    const-string v3, ":"

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 183
    invoke-static {v10}, Ljava/util/Arrays;->toString([I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 184
    const-string v3, " "

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 152
    .end local v7    # "subsystem":I
    .end local v8    # "uidProcStates":Landroid/util/SparseIntArray;
    .end local v10    # "uids":[I
    .end local v11    # "procStatesProto":[I
    :cond_ef
    add-int/lit8 v6, v6, 0x1

    const-wide/32 v3, 0x20000

    goto/16 :goto_63

    :cond_f6
    nop

    .line 187
    .end local v6    # "i":I
    const-string/jumbo v3, "wakeup_attribution"

    .line 188
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    .line 187
    const-wide/32 v6, 0x20000

    invoke-static {v6, v7, v3, v4}, Landroid/os/Trace;->instantForTrack(JLjava/lang/String;Ljava/lang/String;)V
    :try_end_108
    .catchall {:try_start_5d .. :try_end_108} :catchall_36

    .line 189
    monitor-exit p0

    return-void

    .line 128
    .end local v2    # "wakeupAttribution":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Landroid/util/SparseIntArray;>;"
    .end local v5    # "traceEventBuilder":Ljava/lang/StringBuilder;
    .end local p1    # "wakeupToLog":Lcom/android/server/power/stats/wakeups/CpuWakeupStats$Wakeup;
    :goto_10a
    monitor-exit p0

    throw v0
.end method

.method static stringToKnownSubsystem(Ljava/lang/String;)I
    .registers 7
    .param p0, "rawSubsystem"    # Ljava/lang/String;

    .line 504
    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    const/4 v1, 0x3

    const/4 v2, 0x4

    const/4 v3, 0x2

    const/4 v4, 0x1

    const/4 v5, -0x1

    sparse-switch v0, :sswitch_data_4a

    :cond_c
    goto :goto_3f

    :sswitch_d
    const-string v0, "Alarm"

    invoke-virtual {p0, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c

    const/4 v0, 0x0

    goto :goto_40

    :sswitch_17
    const-string v0, "Wifi"

    invoke-virtual {p0, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c

    move v0, v4

    goto :goto_40

    :sswitch_21
    const-string v0, "Sound_trigger"

    invoke-virtual {p0, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c

    move v0, v3

    goto :goto_40

    :sswitch_2b
    const-string v0, "Cellular_data"

    invoke-virtual {p0, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c

    move v0, v2

    goto :goto_40

    :sswitch_35
    const-string v0, "Sensor"

    invoke-virtual {p0, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c

    move v0, v1

    goto :goto_40

    :goto_3f
    move v0, v5

    :goto_40
    packed-switch v0, :pswitch_data_60

    .line 516
    return v5

    .line 514
    :pswitch_44
    const/4 v0, 0x5

    return v0

    .line 512
    :pswitch_46
    return v2

    .line 510
    :pswitch_47
    return v1

    .line 508
    :pswitch_48
    return v3

    .line 506
    :pswitch_49
    return v4

    :sswitch_data_4a
    .sparse-switch
        -0x6c9ac026 -> :sswitch_35
        -0x41b3aec1 -> :sswitch_2b
        -0x194b8998 -> :sswitch_21
        0x292335 -> :sswitch_17
        0x3c68a31 -> :sswitch_d
    .end sparse-switch

    :pswitch_data_60
    .packed-switch 0x0
        :pswitch_49
        :pswitch_48
        :pswitch_47
        :pswitch_46
        :pswitch_44
    .end packed-switch
.end method

.method private static subsystemToStatsReason(I)I
    .registers 2
    .param p0, "subsystem"    # I

    .line 113
    packed-switch p0, :pswitch_data_10

    .line 125
    const/4 v0, 0x0

    return v0

    .line 123
    :pswitch_5
    const/4 v0, 0x5

    return v0

    .line 121
    :pswitch_7
    const/4 v0, 0x4

    return v0

    .line 119
    :pswitch_9
    const/4 v0, 0x3

    return v0

    .line 117
    :pswitch_b
    const/4 v0, 0x2

    return v0

    .line 115
    :pswitch_d
    const/4 v0, 0x1

    return v0

    nop

    :pswitch_data_10
    .packed-switch 0x1
        :pswitch_d
        :pswitch_b
        :pswitch_9
        :pswitch_7
        :pswitch_5
    .end packed-switch
.end method

.method static subsystemToString(I)Ljava/lang/String;
    .registers 2
    .param p0, "subsystem"    # I

    .line 520
    packed-switch p0, :pswitch_data_18

    .line 534
    :pswitch_3
    const-string v0, "N/A"

    return-object v0

    .line 530
    :pswitch_6
    const-string v0, "Cellular_data"

    return-object v0

    .line 528
    :pswitch_9
    const-string v0, "Sensor"

    return-object v0

    .line 526
    :pswitch_c
    const-string v0, "Sound_trigger"

    return-object v0

    .line 524
    :pswitch_f
    const-string v0, "Wifi"

    return-object v0

    .line 522
    :pswitch_12
    const-string v0, "Alarm"

    return-object v0

    .line 532
    :pswitch_15
    const-string v0, "Unknown"

    return-object v0

    :pswitch_data_18
    .packed-switch -0x1
        :pswitch_15
        :pswitch_3
        :pswitch_12
        :pswitch_f
        :pswitch_c
        :pswitch_9
        :pswitch_6
    .end packed-switch
.end method

.method private static typeToStatsType(I)I
    .registers 2
    .param p0, "wakeupType"    # I

    .line 103
    packed-switch p0, :pswitch_data_a

    .line 109
    const/4 v0, 0x0

    return v0

    .line 105
    :pswitch_5
    const/4 v0, 0x2

    return v0

    .line 107
    :pswitch_7
    const/4 v0, 0x1

    return v0

    nop

    :pswitch_data_a
    .packed-switch 0x1
        :pswitch_7
        :pswitch_5
    .end packed-switch
.end method


# virtual methods
.method public declared-synchronized dump(Landroid/util/IndentingPrintWriter;J)V
    .registers 20
    .param p1, "pw"    # Landroid/util/IndentingPrintWriter;
    .param p2, "nowElapsed"    # J

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    move-wide/from16 v2, p2

    monitor-enter p0

    .line 309
    :try_start_7
    const-string v4, "CPU wakeup stats:"

    invoke-virtual {v0, v4}, Landroid/util/IndentingPrintWriter;->println(Ljava/lang/String;)V

    .line 310
    invoke-virtual/range {p1 .. p1}, Landroid/util/IndentingPrintWriter;->increaseIndent()Landroid/util/IndentingPrintWriter;

    .line 312
    iget-object v4, v1, Lcom/android/server/power/stats/wakeups/CpuWakeupStats;->mConfig:Lcom/android/server/power/stats/wakeups/CpuWakeupStats$Config;

    invoke-virtual {v4, v0}, Lcom/android/server/power/stats/wakeups/CpuWakeupStats$Config;->dump(Landroid/util/IndentingPrintWriter;)V

    .line 313
    invoke-virtual/range {p1 .. p1}, Landroid/util/IndentingPrintWriter;->println()V

    .line 315
    iget-object v4, v1, Lcom/android/server/power/stats/wakeups/CpuWakeupStats;->mIrqDeviceMap:Lcom/android/server/power/stats/wakeups/IrqDeviceMap;

    invoke-virtual {v4, v0}, Lcom/android/server/power/stats/wakeups/IrqDeviceMap;->dump(Landroid/util/IndentingPrintWriter;)V

    .line 316
    invoke-virtual/range {p1 .. p1}, Landroid/util/IndentingPrintWriter;->println()V

    .line 318
    iget-object v4, v1, Lcom/android/server/power/stats/wakeups/CpuWakeupStats;->mRecentWakingActivity:Lcom/android/server/power/stats/wakeups/CpuWakeupStats$WakingActivityHistory;

    invoke-virtual {v4, v0, v2, v3}, Lcom/android/server/power/stats/wakeups/CpuWakeupStats$WakingActivityHistory;->dump(Landroid/util/IndentingPrintWriter;J)V

    .line 319
    invoke-virtual/range {p1 .. p1}, Landroid/util/IndentingPrintWriter;->println()V

    .line 321
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Current proc-state map ("

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, v1, Lcom/android/server/power/stats/wakeups/CpuWakeupStats;->mUidProcStates:Landroid/util/SparseIntArray;

    invoke-virtual {v5}, Landroid/util/SparseIntArray;->size()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, "):"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Landroid/util/IndentingPrintWriter;->println(Ljava/lang/String;)V

    .line 322
    invoke-virtual/range {p1 .. p1}, Landroid/util/IndentingPrintWriter;->increaseIndent()Landroid/util/IndentingPrintWriter;

    .line 323
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_4a
    iget-object v5, v1, Lcom/android/server/power/stats/wakeups/CpuWakeupStats;->mUidProcStates:Landroid/util/SparseIntArray;

    invoke-virtual {v5}, Landroid/util/SparseIntArray;->size()I

    move-result v5

    if-ge v4, v5, :cond_87

    .line 324
    if-lez v4, :cond_5d

    .line 325
    const-string v5, ", "

    invoke-virtual {v0, v5}, Landroid/util/IndentingPrintWriter;->print(Ljava/lang/String;)V

    goto :goto_5d

    .line 308
    .end local v4    # "i":I
    .end local p0    # "this":Lcom/android/server/power/stats/wakeups/CpuWakeupStats;
    .end local p1    # "pw":Landroid/util/IndentingPrintWriter;
    .end local p2    # "nowElapsed":J
    :catchall_5a
    move-exception v0

    goto/16 :goto_1f6

    .line 327
    .restart local v4    # "i":I
    .restart local p1    # "pw":Landroid/util/IndentingPrintWriter;
    .restart local p2    # "nowElapsed":J
    :cond_5d
    :goto_5d
    iget-object v5, v1, Lcom/android/server/power/stats/wakeups/CpuWakeupStats;->mUidProcStates:Landroid/util/SparseIntArray;

    invoke-virtual {v5, v4}, Landroid/util/SparseIntArray;->keyAt(I)I

    move-result v5

    invoke-static {v0, v5}, Landroid/os/UserHandle;->formatUid(Ljava/io/PrintWriter;I)V

    .line 328
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, ":"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, v1, Lcom/android/server/power/stats/wakeups/CpuWakeupStats;->mUidProcStates:Landroid/util/SparseIntArray;

    invoke-virtual {v6, v4}, Landroid/util/SparseIntArray;->valueAt(I)I

    move-result v6

    invoke-static {v6}, Landroid/app/ActivityManager;->procStateToString(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Landroid/util/IndentingPrintWriter;->print(Ljava/lang/String;)V

    .line 323
    add-int/lit8 v4, v4, 0x1

    goto :goto_4a

    :cond_87
    nop

    .line 330
    .end local v4    # "i":I
    invoke-virtual/range {p1 .. p1}, Landroid/util/IndentingPrintWriter;->println()V

    .line 331
    invoke-virtual/range {p1 .. p1}, Landroid/util/IndentingPrintWriter;->decreaseIndent()Landroid/util/IndentingPrintWriter;

    .line 332
    invoke-virtual/range {p1 .. p1}, Landroid/util/IndentingPrintWriter;->println()V

    .line 334
    new-instance v4, Landroid/util/SparseLongArray;

    invoke-direct {v4}, Landroid/util/SparseLongArray;-><init>()V

    .line 335
    .local v4, "attributionStats":Landroid/util/SparseLongArray;
    const-string v5, "Wakeup events:"

    invoke-virtual {v0, v5}, Landroid/util/IndentingPrintWriter;->println(Ljava/lang/String;)V

    .line 336
    invoke-virtual/range {p1 .. p1}, Landroid/util/IndentingPrintWriter;->increaseIndent()Landroid/util/IndentingPrintWriter;

    .line 337
    iget-object v5, v1, Lcom/android/server/power/stats/wakeups/CpuWakeupStats;->mWakeupEvents:Landroid/util/LongSparseArray;

    invoke-virtual {v5}, Landroid/util/LongSparseArray;->size()I

    move-result v5

    add-int/lit8 v5, v5, -0x1

    .local v5, "i":I
    :goto_a6
    if-ltz v5, :cond_176

    .line 338
    iget-object v6, v1, Lcom/android/server/power/stats/wakeups/CpuWakeupStats;->mWakeupEvents:Landroid/util/LongSparseArray;

    invoke-virtual {v6, v5}, Landroid/util/LongSparseArray;->keyAt(I)J

    move-result-wide v6

    invoke-static {v6, v7, v2, v3, v0}, Landroid/util/TimeUtils;->formatDuration(JJLjava/io/PrintWriter;)V

    .line 339
    const-string v6, ":"

    invoke-virtual {v0, v6}, Landroid/util/IndentingPrintWriter;->println(Ljava/lang/String;)V

    .line 341
    invoke-virtual/range {p1 .. p1}, Landroid/util/IndentingPrintWriter;->increaseIndent()Landroid/util/IndentingPrintWriter;

    .line 342
    iget-object v6, v1, Lcom/android/server/power/stats/wakeups/CpuWakeupStats;->mWakeupEvents:Landroid/util/LongSparseArray;

    invoke-virtual {v6, v5}, Landroid/util/LongSparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/android/server/power/stats/wakeups/CpuWakeupStats$Wakeup;

    .line 343
    .local v6, "wakeup":Lcom/android/server/power/stats/wakeups/CpuWakeupStats$Wakeup;
    invoke-virtual {v0, v6}, Landroid/util/IndentingPrintWriter;->println(Ljava/lang/Object;)V

    .line 344
    const-string v7, "Attribution: "

    invoke-virtual {v0, v7}, Landroid/util/IndentingPrintWriter;->print(Ljava/lang/String;)V

    .line 345
    iget-object v7, v1, Lcom/android/server/power/stats/wakeups/CpuWakeupStats;->mWakeupAttribution:Landroid/util/LongSparseArray;

    iget-wide v8, v6, Lcom/android/server/power/stats/wakeups/CpuWakeupStats$Wakeup;->mElapsedMillis:J

    invoke-virtual {v7, v8, v9}, Landroid/util/LongSparseArray;->get(J)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/util/SparseArray;

    .line 347
    .local v7, "attribution":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Landroid/util/SparseIntArray;>;"
    if-nez v7, :cond_dc

    .line 348
    const-string v8, "N/A"

    invoke-virtual {v0, v8}, Landroid/util/IndentingPrintWriter;->println(Ljava/lang/String;)V

    goto/16 :goto_16c

    .line 350
    :cond_dc
    const/4 v8, 0x0

    .local v8, "subsystemIdx":I
    :goto_dd
    invoke-virtual {v7}, Landroid/util/SparseArray;->size()I

    move-result v9

    if-ge v8, v9, :cond_168

    .line 351
    if-lez v8, :cond_ea

    .line 352
    const-string v9, ", "

    invoke-virtual {v0, v9}, Landroid/util/IndentingPrintWriter;->print(Ljava/lang/String;)V

    .line 354
    :cond_ea
    invoke-virtual {v7, v8}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v9

    .line 355
    const/4 v10, 0x0

    invoke-static {v10, v10}, Lcom/android/internal/util/IntPair;->of(II)J

    move-result-wide v10

    .line 354
    invoke-virtual {v4, v9, v10, v11}, Landroid/util/SparseLongArray;->get(IJ)J

    move-result-wide v9

    .line 356
    .local v9, "counters":J
    invoke-static {v9, v10}, Lcom/android/internal/util/IntPair;->first(J)I

    move-result v11

    .line 357
    .local v11, "attributed":I
    invoke-static {v9, v10}, Lcom/android/internal/util/IntPair;->second(J)I

    move-result v12

    add-int/lit8 v12, v12, 0x1

    .line 359
    .local v12, "total":I
    invoke-virtual {v7, v8}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v13

    invoke-static {v13}, Lcom/android/server/power/stats/wakeups/CpuWakeupStats;->subsystemToString(I)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v0, v13}, Landroid/util/IndentingPrintWriter;->print(Ljava/lang/String;)V

    .line 360
    const-string v13, " ["

    invoke-virtual {v0, v13}, Landroid/util/IndentingPrintWriter;->print(Ljava/lang/String;)V

    .line 361
    invoke-virtual {v7, v8}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Landroid/util/SparseIntArray;

    .line 362
    .local v13, "uidProcStates":Landroid/util/SparseIntArray;
    if-eqz v13, :cond_152

    .line 363
    const/4 v14, 0x0

    .local v14, "uidIdx":I
    :goto_11a
    invoke-virtual {v13}, Landroid/util/SparseIntArray;->size()I

    move-result v15

    if-ge v14, v15, :cond_14f

    .line 364
    if-lez v14, :cond_127

    .line 365
    const-string v15, ", "

    invoke-virtual {v0, v15}, Landroid/util/IndentingPrintWriter;->print(Ljava/lang/String;)V

    .line 367
    :cond_127
    invoke-virtual {v13, v14}, Landroid/util/SparseIntArray;->keyAt(I)I

    move-result v15

    invoke-static {v0, v15}, Landroid/os/UserHandle;->formatUid(Ljava/io/PrintWriter;I)V

    .line 368
    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " "

    invoke-virtual {v15, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 369
    invoke-virtual {v13, v14}, Landroid/util/SparseIntArray;->valueAt(I)I

    move-result v2

    .line 368
    invoke-static {v2}, Landroid/app/ActivityManager;->procStateToString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v15, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/util/IndentingPrintWriter;->print(Ljava/lang/String;)V

    .line 363
    add-int/lit8 v14, v14, 0x1

    move-wide/from16 v2, p2

    goto :goto_11a

    :cond_14f
    nop

    .line 371
    .end local v14    # "uidIdx":I
    add-int/lit8 v11, v11, 0x1

    .line 373
    :cond_152
    const-string v2, "]"

    invoke-virtual {v0, v2}, Landroid/util/IndentingPrintWriter;->print(Ljava/lang/String;)V

    .line 375
    invoke-virtual {v7, v8}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v2

    .line 376
    invoke-static {v11, v12}, Lcom/android/internal/util/IntPair;->of(II)J

    move-result-wide v14

    .line 375
    invoke-virtual {v4, v2, v14, v15}, Landroid/util/SparseLongArray;->put(IJ)V

    .line 350
    .end local v9    # "counters":J
    .end local v11    # "attributed":I
    .end local v12    # "total":I
    .end local v13    # "uidProcStates":Landroid/util/SparseIntArray;
    add-int/lit8 v8, v8, 0x1

    move-wide/from16 v2, p2

    goto/16 :goto_dd

    :cond_168
    nop

    .line 378
    .end local v8    # "subsystemIdx":I
    invoke-virtual/range {p1 .. p1}, Landroid/util/IndentingPrintWriter;->println()V

    .line 380
    :goto_16c
    invoke-virtual/range {p1 .. p1}, Landroid/util/IndentingPrintWriter;->decreaseIndent()Landroid/util/IndentingPrintWriter;

    .line 337
    nop

    .end local v6    # "wakeup":Lcom/android/server/power/stats/wakeups/CpuWakeupStats$Wakeup;
    .end local v7    # "attribution":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Landroid/util/SparseIntArray;>;"
    add-int/lit8 v5, v5, -0x1

    move-wide/from16 v2, p2

    goto/16 :goto_a6

    :cond_176
    nop

    .line 382
    .end local v5    # "i":I
    invoke-virtual/range {p1 .. p1}, Landroid/util/IndentingPrintWriter;->decreaseIndent()Landroid/util/IndentingPrintWriter;

    .line 384
    const-string v2, "Attribution stats:"

    invoke-virtual {v0, v2}, Landroid/util/IndentingPrintWriter;->println(Ljava/lang/String;)V

    .line 385
    invoke-virtual/range {p1 .. p1}, Landroid/util/IndentingPrintWriter;->increaseIndent()Landroid/util/IndentingPrintWriter;

    .line 386
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_183
    invoke-virtual {v4}, Landroid/util/SparseLongArray;->size()I

    move-result v3

    if-ge v2, v3, :cond_1d0

    .line 387
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Subsystem "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Landroid/util/SparseLongArray;->keyAt(I)I

    move-result v5

    invoke-static {v5}, Lcom/android/server/power/stats/wakeups/CpuWakeupStats;->subsystemToString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/util/IndentingPrintWriter;->print(Ljava/lang/String;)V

    .line 388
    const-string v3, ": "

    invoke-virtual {v0, v3}, Landroid/util/IndentingPrintWriter;->print(Ljava/lang/String;)V

    .line 389
    invoke-virtual {v4, v2}, Landroid/util/SparseLongArray;->valueAt(I)J

    move-result-wide v5

    .line 390
    .local v5, "ratio":J
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v5, v6}, Lcom/android/internal/util/IntPair;->first(J)I

    move-result v7

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, "/"

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v5, v6}, Lcom/android/internal/util/IntPair;->second(J)I

    move-result v7

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/util/IndentingPrintWriter;->println(Ljava/lang/String;)V

    .line 386
    .end local v5    # "ratio":J
    add-int/lit8 v2, v2, 0x1

    goto :goto_183

    :cond_1d0
    nop

    .line 392
    .end local v2    # "i":I
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Total: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, v1, Lcom/android/server/power/stats/wakeups/CpuWakeupStats;->mWakeupEvents:Landroid/util/LongSparseArray;

    invoke-virtual {v3}, Landroid/util/LongSparseArray;->size()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/util/IndentingPrintWriter;->println(Ljava/lang/String;)V

    .line 393
    invoke-virtual/range {p1 .. p1}, Landroid/util/IndentingPrintWriter;->decreaseIndent()Landroid/util/IndentingPrintWriter;

    .line 395
    invoke-virtual/range {p1 .. p1}, Landroid/util/IndentingPrintWriter;->decreaseIndent()Landroid/util/IndentingPrintWriter;

    .line 396
    invoke-virtual/range {p1 .. p1}, Landroid/util/IndentingPrintWriter;->println()V
    :try_end_1f4
    .catchall {:try_start_7 .. :try_end_1f4} :catchall_5a

    .line 397
    monitor-exit p0

    return-void

    .line 308
    .end local v4    # "attributionStats":Landroid/util/SparseLongArray;
    .end local p1    # "pw":Landroid/util/IndentingPrintWriter;
    .end local p2    # "nowElapsed":J
    :goto_1f6
    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized noteUidProcessState(II)V
    .registers 4
    .param p1, "uid"    # I
    .param p2, "state"    # I

    monitor-enter p0

    .line 202
    :try_start_1
    iget-object v0, p0, Lcom/android/server/power/stats/wakeups/CpuWakeupStats;->mUidProcStates:Landroid/util/SparseIntArray;

    invoke-virtual {v0, p1, p2}, Landroid/util/SparseIntArray;->put(II)V
    :try_end_6
    .catchall {:try_start_1 .. :try_end_6} :catchall_8

    .line 203
    monitor-exit p0

    return-void

    .line 201
    .end local p0    # "this":Lcom/android/server/power/stats/wakeups/CpuWakeupStats;
    .end local p1    # "uid":I
    .end local p2    # "state":I
    :catchall_8
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized noteWakeupTimeAndReason(JJLjava/lang/String;)V
    .registers 14
    .param p1, "elapsedRealtime"    # J
    .param p3, "uptime"    # J
    .param p5, "rawReason"    # Ljava/lang/String;

    monitor-enter p0

    .line 208
    :try_start_1
    iget-object v5, p0, Lcom/android/server/power/stats/wakeups/CpuWakeupStats;->mIrqDeviceMap:Lcom/android/server/power/stats/wakeups/IrqDeviceMap;

    move-object v0, p5

    move-wide v1, p1

    move-wide v3, p3

    invoke-static/range {v0 .. v5}, Lcom/android/server/power/stats/wakeups/CpuWakeupStats$Wakeup;->parseWakeup(Ljava/lang/String;JJLcom/android/server/power/stats/wakeups/IrqDeviceMap;)Lcom/android/server/power/stats/wakeups/CpuWakeupStats$Wakeup;

    move-result-object v0
    :try_end_a
    .catchall {:try_start_1 .. :try_end_a} :catchall_2d

    .line 210
    .local v0, "parsedWakeup":Lcom/android/server/power/stats/wakeups/CpuWakeupStats$Wakeup;
    if-nez v0, :cond_e

    .line 212
    monitor-exit p0

    return-void

    .line 214
    :cond_e
    :try_start_e
    iget-object v1, p0, Lcom/android/server/power/stats/wakeups/CpuWakeupStats;->mWakeupEvents:Landroid/util/LongSparseArray;

    invoke-virtual {v1, p1, p2, v0}, Landroid/util/LongSparseArray;->put(JLjava/lang/Object;)V

    .line 215
    invoke-direct {p0, v0}, Lcom/android/server/power/stats/wakeups/CpuWakeupStats;->attemptAttributionFor(Lcom/android/server/power/stats/wakeups/CpuWakeupStats$Wakeup;)V

    .line 220
    iget-object v1, p0, Lcom/android/server/power/stats/wakeups/CpuWakeupStats;->mConfig:Lcom/android/server/power/stats/wakeups/CpuWakeupStats$Config;

    iget-wide v1, v1, Lcom/android/server/power/stats/wakeups/CpuWakeupStats$Config;->WAKEUP_STATS_RETENTION_MS:J

    .line 221
    .local v1, "retentionDuration":J
    iget-object v3, p0, Lcom/android/server/power/stats/wakeups/CpuWakeupStats;->mWakeupEvents:Landroid/util/LongSparseArray;

    sub-long v4, p1, v1

    invoke-virtual {v3, v4, v5}, Landroid/util/LongSparseArray;->lastIndexOnOrBefore(J)I

    move-result v3

    .line 222
    .local v3, "lastIdx":I
    move v4, v3

    .local v4, "i":I
    :goto_23
    if-ltz v4, :cond_2f

    .line 223
    iget-object v5, p0, Lcom/android/server/power/stats/wakeups/CpuWakeupStats;->mWakeupEvents:Landroid/util/LongSparseArray;

    invoke-virtual {v5, v4}, Landroid/util/LongSparseArray;->removeAt(I)V

    .line 222
    add-int/lit8 v4, v4, -0x1

    goto :goto_23

    .line 207
    .end local v0    # "parsedWakeup":Lcom/android/server/power/stats/wakeups/CpuWakeupStats$Wakeup;
    .end local v1    # "retentionDuration":J
    .end local v3    # "lastIdx":I
    .end local v4    # "i":I
    .end local p0    # "this":Lcom/android/server/power/stats/wakeups/CpuWakeupStats;
    .end local p1    # "elapsedRealtime":J
    .end local p3    # "uptime":J
    .end local p5    # "rawReason":Ljava/lang/String;
    :catchall_2d
    move-exception p1

    goto :goto_53

    .line 222
    .restart local v0    # "parsedWakeup":Lcom/android/server/power/stats/wakeups/CpuWakeupStats$Wakeup;
    .restart local v1    # "retentionDuration":J
    .restart local v3    # "lastIdx":I
    .restart local v4    # "i":I
    .restart local p1    # "elapsedRealtime":J
    .restart local p3    # "uptime":J
    .restart local p5    # "rawReason":Ljava/lang/String;
    :cond_2f
    nop

    .line 225
    .end local v4    # "i":I
    iget-object v4, p0, Lcom/android/server/power/stats/wakeups/CpuWakeupStats;->mWakeupAttribution:Landroid/util/LongSparseArray;

    sub-long v5, p1, v1

    invoke-virtual {v4, v5, v6}, Landroid/util/LongSparseArray;->lastIndexOnOrBefore(J)I

    move-result v4

    move v3, v4

    .line 226
    nop

    .restart local v4    # "i":I
    :goto_3a
    if-ltz v4, :cond_44

    .line 227
    iget-object v5, p0, Lcom/android/server/power/stats/wakeups/CpuWakeupStats;->mWakeupAttribution:Landroid/util/LongSparseArray;

    invoke-virtual {v5, v4}, Landroid/util/LongSparseArray;->removeAt(I)V

    .line 226
    add-int/lit8 v4, v4, -0x1

    goto :goto_3a

    :cond_44
    nop

    .line 229
    .end local v4    # "i":I
    iget-object v4, p0, Lcom/android/server/power/stats/wakeups/CpuWakeupStats;->mHandler:Landroid/os/Handler;

    new-instance v5, Lcom/android/server/power/stats/wakeups/CpuWakeupStats$$ExternalSyntheticLambda0;

    invoke-direct {v5, p0, v0}, Lcom/android/server/power/stats/wakeups/CpuWakeupStats$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/power/stats/wakeups/CpuWakeupStats;Lcom/android/server/power/stats/wakeups/CpuWakeupStats$Wakeup;)V

    sget-wide v6, Lcom/android/server/power/stats/wakeups/CpuWakeupStats;->WAKEUP_WRITE_DELAY_MS:J

    invoke-virtual {v4, v5, v6, v7}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_51
    .catchall {:try_start_e .. :try_end_51} :catchall_2d

    .line 230
    monitor-exit p0

    return-void

    .line 207
    .end local v0    # "parsedWakeup":Lcom/android/server/power/stats/wakeups/CpuWakeupStats$Wakeup;
    .end local v1    # "retentionDuration":J
    .end local v3    # "lastIdx":I
    .end local p1    # "elapsedRealtime":J
    .end local p3    # "uptime":J
    .end local p5    # "rawReason":Ljava/lang/String;
    :goto_53
    monitor-exit p0

    throw p1
.end method

.method public varargs declared-synchronized noteWakingActivity(IJ[I)V
    .registers 11
    .param p1, "subsystem"    # I
    .param p2, "elapsedRealtime"    # J
    .param p4, "uids"    # [I

    monitor-enter p0

    .line 234
    if-nez p4, :cond_5

    .line 235
    monitor-exit p0

    return-void

    .line 237
    :cond_5
    :try_start_5
    iget-object v0, p0, Lcom/android/server/power/stats/wakeups/CpuWakeupStats;->mReusableUidProcStates:Landroid/util/SparseIntArray;

    invoke-virtual {v0}, Landroid/util/SparseIntArray;->clear()V

    .line 238
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_b
    array-length v1, p4

    if-ge v0, v1, :cond_23

    .line 239
    iget-object v1, p0, Lcom/android/server/power/stats/wakeups/CpuWakeupStats;->mReusableUidProcStates:Landroid/util/SparseIntArray;

    aget v2, p4, v0

    iget-object v3, p0, Lcom/android/server/power/stats/wakeups/CpuWakeupStats;->mUidProcStates:Landroid/util/SparseIntArray;

    aget v4, p4, v0

    .line 240
    const/4 v5, -0x1

    invoke-virtual {v3, v4, v5}, Landroid/util/SparseIntArray;->get(II)I

    move-result v3

    .line 239
    invoke-virtual {v1, v2, v3}, Landroid/util/SparseIntArray;->put(II)V

    .line 238
    add-int/lit8 v0, v0, 0x1

    goto :goto_b

    .line 233
    .end local v0    # "i":I
    .end local p0    # "this":Lcom/android/server/power/stats/wakeups/CpuWakeupStats;
    .end local p1    # "subsystem":I
    .end local p2    # "elapsedRealtime":J
    .end local p4    # "uids":[I
    :catchall_21
    move-exception p1

    goto :goto_35

    .line 238
    .restart local v0    # "i":I
    .restart local p1    # "subsystem":I
    .restart local p2    # "elapsedRealtime":J
    .restart local p4    # "uids":[I
    :cond_23
    nop

    .line 242
    .end local v0    # "i":I
    iget-object v0, p0, Lcom/android/server/power/stats/wakeups/CpuWakeupStats;->mReusableUidProcStates:Landroid/util/SparseIntArray;

    invoke-direct {p0, p1, p2, p3, v0}, Lcom/android/server/power/stats/wakeups/CpuWakeupStats;->attemptAttributionWith(IJLandroid/util/SparseIntArray;)Z

    move-result v0

    if-nez v0, :cond_33

    .line 243
    iget-object v0, p0, Lcom/android/server/power/stats/wakeups/CpuWakeupStats;->mRecentWakingActivity:Lcom/android/server/power/stats/wakeups/CpuWakeupStats$WakingActivityHistory;

    iget-object v1, p0, Lcom/android/server/power/stats/wakeups/CpuWakeupStats;->mReusableUidProcStates:Landroid/util/SparseIntArray;

    invoke-virtual {v0, p1, p2, p3, v1}, Lcom/android/server/power/stats/wakeups/CpuWakeupStats$WakingActivityHistory;->recordActivity(IJLandroid/util/SparseIntArray;)V
    :try_end_33
    .catchall {:try_start_5 .. :try_end_33} :catchall_21

    .line 246
    :cond_33
    monitor-exit p0

    return-void

    .line 233
    .end local p1    # "subsystem":I
    .end local p2    # "elapsedRealtime":J
    .end local p4    # "uids":[I
    :goto_35
    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized onUidRemoved(I)V
    .registers 3
    .param p1, "uid"    # I

    monitor-enter p0

    .line 195
    :try_start_1
    iget-object v0, p0, Lcom/android/server/power/stats/wakeups/CpuWakeupStats;->mUidProcStates:Landroid/util/SparseIntArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseIntArray;->delete(I)V
    :try_end_6
    .catchall {:try_start_1 .. :try_end_6} :catchall_8

    .line 196
    monitor-exit p0

    return-void

    .line 194
    .end local p0    # "this":Lcom/android/server/power/stats/wakeups/CpuWakeupStats;
    .end local p1    # "uid":I
    :catchall_8
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized systemServicesReady()V
    .registers 4

    monitor-enter p0

    .line 99
    :try_start_1
    iget-object v0, p0, Lcom/android/server/power/stats/wakeups/CpuWakeupStats;->mConfig:Lcom/android/server/power/stats/wakeups/CpuWakeupStats$Config;

    new-instance v1, Landroid/os/HandlerExecutor;

    iget-object v2, p0, Lcom/android/server/power/stats/wakeups/CpuWakeupStats;->mHandler:Landroid/os/Handler;

    invoke-direct {v1, v2}, Landroid/os/HandlerExecutor;-><init>(Landroid/os/Handler;)V

    invoke-virtual {v0, v1}, Lcom/android/server/power/stats/wakeups/CpuWakeupStats$Config;->register(Ljava/util/concurrent/Executor;)V
    :try_end_d
    .catchall {:try_start_1 .. :try_end_d} :catchall_f

    .line 100
    monitor-exit p0

    return-void

    .line 98
    .end local p0    # "this":Lcom/android/server/power/stats/wakeups/CpuWakeupStats;
    :catchall_f
    move-exception v0

    monitor-exit p0

    throw v0
.end method
