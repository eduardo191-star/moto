.class public abstract Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStats;
.super Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;
.source "WifiMetricsProto.java"


# static fields
.field private static volatile _emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStats;


# direct methods
.method public static emptyArray()[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStats;
    .registers 2

    .line 16020
    sget-object v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStats;->_emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStats;

    if-nez v0, :cond_17

    .line 16021
    sget-object v0, Lcom/android/wifi/x/com/google/protobuf/nano/InternalNano;->LAZY_INIT_LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 16023
    :try_start_7
    sget-object v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStats;->_emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStats;

    if-nez v1, :cond_13

    const/4 v1, 0x0

    .line 16024
    new-array v1, v1, [Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStats;

    sput-object v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStats;->_emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStats;

    goto :goto_13

    :catchall_11
    move-exception v1

    goto :goto_15

    .line 16026
    :cond_13
    :goto_13
    monitor-exit v0

    goto :goto_17

    :goto_15
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_7 .. :try_end_16} :catchall_11

    throw v1

    .line 16028
    :cond_17
    :goto_17
    sget-object v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStats;->_emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStats;

    return-object v0
.end method
