.class final Lcom/android/server/vibrator/VibratorManagerService$VibratorManagerRecords;
.super Ljava/lang/Object;
.source "VibratorManagerService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/vibrator/VibratorManagerService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "VibratorManagerRecords"
.end annotation


# instance fields
.field private final mAggregatedVibrationHistory:Lcom/android/server/vibrator/VibratorManagerService$VibrationRecords;

.field private final mRecentVibrations:Lcom/android/server/vibrator/VibratorManagerService$VibrationRecords;


# direct methods
.method constructor <init>(III)V
    .registers 6
    .param p1, "recentVibrationSizeLimit"    # I
    .param p2, "aggregationSizeLimit"    # I
    .param p3, "aggregationTimeLimit"    # I

    .line 1897
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1898
    new-instance v0, Lcom/android/server/vibrator/VibratorManagerService$VibrationRecords;

    invoke-direct {v0, p2, p3}, Lcom/android/server/vibrator/VibratorManagerService$VibrationRecords;-><init>(II)V

    iput-object v0, p0, Lcom/android/server/vibrator/VibratorManagerService$VibratorManagerRecords;->mAggregatedVibrationHistory:Lcom/android/server/vibrator/VibratorManagerService$VibrationRecords;

    .line 1901
    new-instance v0, Lcom/android/server/vibrator/VibratorManagerService$VibrationRecords;

    const/4 v1, 0x0

    invoke-direct {v0, p1, v1}, Lcom/android/server/vibrator/VibratorManagerService$VibrationRecords;-><init>(II)V

    iput-object v0, p0, Lcom/android/server/vibrator/VibratorManagerService$VibratorManagerRecords;->mRecentVibrations:Lcom/android/server/vibrator/VibratorManagerService$VibrationRecords;

    .line 1903
    return-void
.end method


# virtual methods
.method declared-synchronized dump(Landroid/util/IndentingPrintWriter;)V
    .registers 3
    .param p1, "pw"    # Landroid/util/IndentingPrintWriter;

    monitor-enter p0

    .line 1915
    :try_start_1
    const-string v0, "Recent vibrations:"

    invoke-virtual {p1, v0}, Landroid/util/IndentingPrintWriter;->println(Ljava/lang/String;)V

    .line 1916
    invoke-virtual {p1}, Landroid/util/IndentingPrintWriter;->increaseIndent()Landroid/util/IndentingPrintWriter;

    .line 1917
    iget-object v0, p0, Lcom/android/server/vibrator/VibratorManagerService$VibratorManagerRecords;->mRecentVibrations:Lcom/android/server/vibrator/VibratorManagerService$VibrationRecords;

    invoke-virtual {v0, p1}, Lcom/android/server/vibrator/GroupedAggregatedLogRecords;->dump(Landroid/util/IndentingPrintWriter;)V

    .line 1918
    invoke-virtual {p1}, Landroid/util/IndentingPrintWriter;->decreaseIndent()Landroid/util/IndentingPrintWriter;

    .line 1920
    invoke-virtual {p1}, Landroid/util/IndentingPrintWriter;->println()V

    .line 1921
    invoke-virtual {p1}, Landroid/util/IndentingPrintWriter;->println()V

    .line 1922
    const-string v0, "Aggregated vibration history:"

    invoke-virtual {p1, v0}, Landroid/util/IndentingPrintWriter;->println(Ljava/lang/String;)V

    .line 1923
    invoke-virtual {p1}, Landroid/util/IndentingPrintWriter;->increaseIndent()Landroid/util/IndentingPrintWriter;

    .line 1924
    iget-object v0, p0, Lcom/android/server/vibrator/VibratorManagerService$VibratorManagerRecords;->mAggregatedVibrationHistory:Lcom/android/server/vibrator/VibratorManagerService$VibrationRecords;

    invoke-virtual {v0, p1}, Lcom/android/server/vibrator/GroupedAggregatedLogRecords;->dump(Landroid/util/IndentingPrintWriter;)V

    .line 1925
    invoke-virtual {p1}, Landroid/util/IndentingPrintWriter;->decreaseIndent()Landroid/util/IndentingPrintWriter;
    :try_end_27
    .catchall {:try_start_1 .. :try_end_27} :catchall_29

    .line 1926
    monitor-exit p0

    return-void

    .line 1914
    .end local p0    # "this":Lcom/android/server/vibrator/VibratorManagerService$VibratorManagerRecords;
    .end local p1    # "pw":Landroid/util/IndentingPrintWriter;
    :catchall_29
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method declared-synchronized dump(Landroid/util/proto/ProtoOutputStream;)V
    .registers 3
    .param p1, "proto"    # Landroid/util/proto/ProtoOutputStream;

    monitor-enter p0

    .line 1929
    :try_start_1
    iget-object v0, p0, Lcom/android/server/vibrator/VibratorManagerService$VibratorManagerRecords;->mRecentVibrations:Lcom/android/server/vibrator/VibratorManagerService$VibrationRecords;

    invoke-virtual {v0, p1}, Lcom/android/server/vibrator/GroupedAggregatedLogRecords;->dump(Landroid/util/proto/ProtoOutputStream;)V
    :try_end_6
    .catchall {:try_start_1 .. :try_end_6} :catchall_8

    .line 1930
    monitor-exit p0

    return-void

    .line 1928
    .end local p0    # "this":Lcom/android/server/vibrator/VibratorManagerService$VibratorManagerRecords;
    .end local p1    # "proto":Landroid/util/proto/ProtoOutputStream;
    :catchall_8
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method declared-synchronized record(Lcom/android/server/vibrator/Vibration$DebugInfo;)V
    .registers 5
    .param p1, "info"    # Lcom/android/server/vibrator/Vibration$DebugInfo;

    monitor-enter p0

    .line 1906
    :try_start_1
    iget-object v0, p0, Lcom/android/server/vibrator/VibratorManagerService$VibratorManagerRecords;->mRecentVibrations:Lcom/android/server/vibrator/VibratorManagerService$VibrationRecords;

    new-instance v1, Lcom/android/server/vibrator/VibratorManagerService$VibrationRecord;

    invoke-direct {v1, p1}, Lcom/android/server/vibrator/VibratorManagerService$VibrationRecord;-><init>(Lcom/android/server/vibrator/Vibration$DebugInfo;)V

    .line 1907
    invoke-virtual {v0, v1}, Lcom/android/server/vibrator/GroupedAggregatedLogRecords;->add(Lcom/android/server/vibrator/GroupedAggregatedLogRecords$SingleLogRecord;)Lcom/android/server/vibrator/GroupedAggregatedLogRecords$AggregatedLogRecord;

    move-result-object v0

    .line 1908
    .local v0, "droppedRecord":Lcom/android/server/vibrator/GroupedAggregatedLogRecords$AggregatedLogRecord;, "Lcom/android/server/vibrator/GroupedAggregatedLogRecords$AggregatedLogRecord<Lcom/android/server/vibrator/VibratorManagerService$VibrationRecord;>;"
    if-eqz v0, :cond_1c

    .line 1910
    iget-object v1, p0, Lcom/android/server/vibrator/VibratorManagerService$VibratorManagerRecords;->mAggregatedVibrationHistory:Lcom/android/server/vibrator/VibratorManagerService$VibrationRecords;

    invoke-virtual {v0}, Lcom/android/server/vibrator/GroupedAggregatedLogRecords$AggregatedLogRecord;->getLatest()Lcom/android/server/vibrator/GroupedAggregatedLogRecords$SingleLogRecord;

    move-result-object v2

    check-cast v2, Lcom/android/server/vibrator/VibratorManagerService$VibrationRecord;

    invoke-virtual {v1, v2}, Lcom/android/server/vibrator/GroupedAggregatedLogRecords;->add(Lcom/android/server/vibrator/GroupedAggregatedLogRecords$SingleLogRecord;)Lcom/android/server/vibrator/GroupedAggregatedLogRecords$AggregatedLogRecord;
    :try_end_19
    .catchall {:try_start_1 .. :try_end_19} :catchall_1a

    goto :goto_1c

    .line 1905
    .end local v0    # "droppedRecord":Lcom/android/server/vibrator/GroupedAggregatedLogRecords$AggregatedLogRecord;, "Lcom/android/server/vibrator/GroupedAggregatedLogRecords$AggregatedLogRecord<Lcom/android/server/vibrator/VibratorManagerService$VibrationRecord;>;"
    .end local p0    # "this":Lcom/android/server/vibrator/VibratorManagerService$VibratorManagerRecords;
    .end local p1    # "info":Lcom/android/server/vibrator/Vibration$DebugInfo;
    :catchall_1a
    move-exception p1

    goto :goto_1e

    .line 1912
    .restart local v0    # "droppedRecord":Lcom/android/server/vibrator/GroupedAggregatedLogRecords$AggregatedLogRecord;, "Lcom/android/server/vibrator/GroupedAggregatedLogRecords$AggregatedLogRecord<Lcom/android/server/vibrator/VibratorManagerService$VibrationRecord;>;"
    .restart local p1    # "info":Lcom/android/server/vibrator/Vibration$DebugInfo;
    :cond_1c
    :goto_1c
    monitor-exit p0

    return-void

    .line 1905
    .end local v0    # "droppedRecord":Lcom/android/server/vibrator/GroupedAggregatedLogRecords$AggregatedLogRecord;, "Lcom/android/server/vibrator/GroupedAggregatedLogRecords$AggregatedLogRecord<Lcom/android/server/vibrator/VibratorManagerService$VibrationRecord;>;"
    .end local p1    # "info":Lcom/android/server/vibrator/Vibration$DebugInfo;
    :goto_1e
    monitor-exit p0

    throw p1
.end method
