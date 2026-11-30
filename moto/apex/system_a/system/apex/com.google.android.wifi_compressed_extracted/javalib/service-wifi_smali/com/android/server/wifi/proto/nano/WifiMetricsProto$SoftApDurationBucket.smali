.class public abstract Lcom/android/server/wifi/proto/nano/WifiMetricsProto$SoftApDurationBucket;
.super Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;
.source "WifiMetricsProto.java"


# static fields
.field private static volatile _emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$SoftApDurationBucket;


# direct methods
.method public static emptyArray()[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$SoftApDurationBucket;
    .registers 2

    .line 6859
    sget-object v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$SoftApDurationBucket;->_emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$SoftApDurationBucket;

    if-nez v0, :cond_17

    .line 6860
    sget-object v0, Lcom/android/wifi/x/com/google/protobuf/nano/InternalNano;->LAZY_INIT_LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 6862
    :try_start_7
    sget-object v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$SoftApDurationBucket;->_emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$SoftApDurationBucket;

    if-nez v1, :cond_13

    const/4 v1, 0x0

    .line 6863
    new-array v1, v1, [Lcom/android/server/wifi/proto/nano/WifiMetricsProto$SoftApDurationBucket;

    sput-object v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$SoftApDurationBucket;->_emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$SoftApDurationBucket;

    goto :goto_13

    :catchall_11
    move-exception v1

    goto :goto_15

    .line 6865
    :cond_13
    :goto_13
    monitor-exit v0

    goto :goto_17

    :goto_15
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_7 .. :try_end_16} :catchall_11

    throw v1

    .line 6867
    :cond_17
    :goto_17
    sget-object v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$SoftApDurationBucket;->_emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$SoftApDurationBucket;

    return-object v0
.end method
