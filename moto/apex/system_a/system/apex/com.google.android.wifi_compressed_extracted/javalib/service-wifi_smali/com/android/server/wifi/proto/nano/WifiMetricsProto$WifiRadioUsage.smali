.class public final Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRadioUsage;
.super Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;
.source "WifiMetricsProto.java"


# instance fields
.field public loggingDurationMs:J

.field public scanTimeMs:J


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 11930
    invoke-direct {p0}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;-><init>()V

    .line 11931
    invoke-virtual {p0}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRadioUsage;->clear()Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRadioUsage;

    return-void
.end method


# virtual methods
.method public clear()Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRadioUsage;
    .registers 3

    const-wide/16 v0, 0x0

    .line 11935
    iput-wide v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRadioUsage;->loggingDurationMs:J

    .line 11936
    iput-wide v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRadioUsage;->scanTimeMs:J

    const/4 v0, -0x1

    .line 11937
    iput v0, p0, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->cachedSize:I

    return-object p0
.end method

.method protected computeSerializedSize()I
    .registers 7

    .line 11955
    invoke-super {p0}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->computeSerializedSize()I

    move-result v0

    .line 11956
    iget-wide v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRadioUsage;->loggingDurationMs:J

    const-wide/16 v3, 0x0

    cmp-long v5, v1, v3

    if-eqz v5, :cond_12

    const/4 v5, 0x1

    .line 11958
    invoke-static {v5, v1, v2}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt64Size(IJ)I

    move-result v1

    add-int/2addr v0, v1

    .line 11960
    :cond_12
    iget-wide v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRadioUsage;->scanTimeMs:J

    cmp-long p0, v1, v3

    if-eqz p0, :cond_1e

    const/4 p0, 0x2

    .line 11962
    invoke-static {p0, v1, v2}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt64Size(IJ)I

    move-result p0

    add-int/2addr v0, p0

    :cond_1e
    return v0
.end method

.method public writeTo(Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;)V
    .registers 7

    .line 11944
    iget-wide v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRadioUsage;->loggingDurationMs:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-eqz v4, :cond_c

    const/4 v4, 0x1

    .line 11945
    invoke-virtual {p1, v4, v0, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt64(IJ)V

    .line 11947
    :cond_c
    iget-wide v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRadioUsage;->scanTimeMs:J

    cmp-long v2, v0, v2

    if-eqz v2, :cond_16

    const/4 v2, 0x2

    .line 11948
    invoke-virtual {p1, v2, v0, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt64(IJ)V

    .line 11950
    :cond_16
    invoke-super {p0, p1}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->writeTo(Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;)V

    return-void
.end method
