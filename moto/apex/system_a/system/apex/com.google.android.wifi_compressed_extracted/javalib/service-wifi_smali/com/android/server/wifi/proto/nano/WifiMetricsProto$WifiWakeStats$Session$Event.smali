.class public final Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiWakeStats$Session$Event;
.super Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;
.source "WifiMetricsProto.java"


# instance fields
.field public elapsedScans:I

.field public elapsedTimeMillis:J


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 10556
    invoke-direct {p0}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;-><init>()V

    .line 10557
    invoke-virtual {p0}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiWakeStats$Session$Event;->clear()Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiWakeStats$Session$Event;

    return-void
.end method


# virtual methods
.method public clear()Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiWakeStats$Session$Event;
    .registers 3

    const-wide/16 v0, 0x0

    .line 10561
    iput-wide v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiWakeStats$Session$Event;->elapsedTimeMillis:J

    const/4 v0, 0x0

    .line 10562
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiWakeStats$Session$Event;->elapsedScans:I

    const/4 v0, -0x1

    .line 10563
    iput v0, p0, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->cachedSize:I

    return-object p0
.end method

.method protected computeSerializedSize()I
    .registers 6

    .line 10581
    invoke-super {p0}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->computeSerializedSize()I

    move-result v0

    .line 10582
    iget-wide v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiWakeStats$Session$Event;->elapsedTimeMillis:J

    const-wide/16 v3, 0x0

    cmp-long v3, v1, v3

    if-eqz v3, :cond_12

    const/4 v3, 0x1

    .line 10584
    invoke-static {v3, v1, v2}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt64Size(IJ)I

    move-result v1

    add-int/2addr v0, v1

    .line 10586
    :cond_12
    iget p0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiWakeStats$Session$Event;->elapsedScans:I

    if-eqz p0, :cond_1c

    const/4 v1, 0x2

    .line 10588
    invoke-static {v1, p0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result p0

    add-int/2addr v0, p0

    :cond_1c
    return v0
.end method

.method public writeTo(Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;)V
    .registers 6

    .line 10570
    iget-wide v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiWakeStats$Session$Event;->elapsedTimeMillis:J

    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-eqz v2, :cond_c

    const/4 v2, 0x1

    .line 10571
    invoke-virtual {p1, v2, v0, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt64(IJ)V

    .line 10573
    :cond_c
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiWakeStats$Session$Event;->elapsedScans:I

    if-eqz v0, :cond_14

    const/4 v1, 0x2

    .line 10574
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 10576
    :cond_14
    invoke-super {p0, p1}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->writeTo(Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;)V

    return-void
.end method
