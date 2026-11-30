.class public final Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiNetworkSuggestionApiLog$SuggestionAppCount;
.super Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;
.source "WifiMetricsProto.java"


# static fields
.field private static volatile _emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiNetworkSuggestionApiLog$SuggestionAppCount;


# instance fields
.field public appType:I

.field public count:I


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 19612
    invoke-direct {p0}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;-><init>()V

    .line 19613
    invoke-virtual {p0}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiNetworkSuggestionApiLog$SuggestionAppCount;->clear()Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiNetworkSuggestionApiLog$SuggestionAppCount;

    return-void
.end method

.method public static emptyArray()[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiNetworkSuggestionApiLog$SuggestionAppCount;
    .registers 2

    .line 19595
    sget-object v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiNetworkSuggestionApiLog$SuggestionAppCount;->_emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiNetworkSuggestionApiLog$SuggestionAppCount;

    if-nez v0, :cond_17

    .line 19596
    sget-object v0, Lcom/android/wifi/x/com/google/protobuf/nano/InternalNano;->LAZY_INIT_LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 19598
    :try_start_7
    sget-object v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiNetworkSuggestionApiLog$SuggestionAppCount;->_emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiNetworkSuggestionApiLog$SuggestionAppCount;

    if-nez v1, :cond_13

    const/4 v1, 0x0

    .line 19599
    new-array v1, v1, [Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiNetworkSuggestionApiLog$SuggestionAppCount;

    sput-object v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiNetworkSuggestionApiLog$SuggestionAppCount;->_emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiNetworkSuggestionApiLog$SuggestionAppCount;

    goto :goto_13

    :catchall_11
    move-exception v1

    goto :goto_15

    .line 19601
    :cond_13
    :goto_13
    monitor-exit v0

    goto :goto_17

    :goto_15
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_7 .. :try_end_16} :catchall_11

    throw v1

    .line 19603
    :cond_17
    :goto_17
    sget-object v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiNetworkSuggestionApiLog$SuggestionAppCount;->_emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiNetworkSuggestionApiLog$SuggestionAppCount;

    return-object v0
.end method


# virtual methods
.method public clear()Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiNetworkSuggestionApiLog$SuggestionAppCount;
    .registers 2

    const/4 v0, 0x0

    .line 19617
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiNetworkSuggestionApiLog$SuggestionAppCount;->appType:I

    .line 19618
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiNetworkSuggestionApiLog$SuggestionAppCount;->count:I

    const/4 v0, -0x1

    .line 19619
    iput v0, p0, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->cachedSize:I

    return-object p0
.end method

.method protected computeSerializedSize()I
    .registers 4

    .line 19637
    invoke-super {p0}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->computeSerializedSize()I

    move-result v0

    .line 19638
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiNetworkSuggestionApiLog$SuggestionAppCount;->appType:I

    if-eqz v1, :cond_e

    const/4 v2, 0x1

    .line 19640
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 19642
    :cond_e
    iget p0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiNetworkSuggestionApiLog$SuggestionAppCount;->count:I

    if-eqz p0, :cond_18

    const/4 v1, 0x2

    .line 19644
    invoke-static {v1, p0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result p0

    add-int/2addr v0, p0

    :cond_18
    return v0
.end method

.method public writeTo(Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;)V
    .registers 4

    .line 19626
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiNetworkSuggestionApiLog$SuggestionAppCount;->appType:I

    if-eqz v0, :cond_8

    const/4 v1, 0x1

    .line 19627
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 19629
    :cond_8
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiNetworkSuggestionApiLog$SuggestionAppCount;->count:I

    if-eqz v0, :cond_10

    const/4 v1, 0x2

    .line 19630
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 19632
    :cond_10
    invoke-super {p0, p1}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->writeTo(Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;)V

    return-void
.end method
