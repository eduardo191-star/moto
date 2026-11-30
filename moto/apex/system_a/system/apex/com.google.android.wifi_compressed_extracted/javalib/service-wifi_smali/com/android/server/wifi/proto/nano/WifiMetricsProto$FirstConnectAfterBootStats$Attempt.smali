.class public final Lcom/android/server/wifi/proto/nano/WifiMetricsProto$FirstConnectAfterBootStats$Attempt;
.super Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;
.source "WifiMetricsProto.java"


# instance fields
.field public isSuccess:Z

.field public timestampSinceBootMillis:J


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 23229
    invoke-direct {p0}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;-><init>()V

    .line 23230
    invoke-virtual {p0}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$FirstConnectAfterBootStats$Attempt;->clear()Lcom/android/server/wifi/proto/nano/WifiMetricsProto$FirstConnectAfterBootStats$Attempt;

    return-void
.end method


# virtual methods
.method public clear()Lcom/android/server/wifi/proto/nano/WifiMetricsProto$FirstConnectAfterBootStats$Attempt;
    .registers 3

    const-wide/16 v0, 0x0

    .line 23234
    iput-wide v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$FirstConnectAfterBootStats$Attempt;->timestampSinceBootMillis:J

    const/4 v0, 0x0

    .line 23235
    iput-boolean v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$FirstConnectAfterBootStats$Attempt;->isSuccess:Z

    const/4 v0, -0x1

    .line 23236
    iput v0, p0, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->cachedSize:I

    return-object p0
.end method

.method protected computeSerializedSize()I
    .registers 6

    .line 23254
    invoke-super {p0}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->computeSerializedSize()I

    move-result v0

    .line 23255
    iget-wide v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$FirstConnectAfterBootStats$Attempt;->timestampSinceBootMillis:J

    const-wide/16 v3, 0x0

    cmp-long v3, v1, v3

    if-eqz v3, :cond_12

    const/4 v3, 0x1

    .line 23257
    invoke-static {v3, v1, v2}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt64Size(IJ)I

    move-result v1

    add-int/2addr v0, v1

    .line 23259
    :cond_12
    iget-boolean p0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$FirstConnectAfterBootStats$Attempt;->isSuccess:Z

    if-eqz p0, :cond_1c

    const/4 v1, 0x2

    .line 23261
    invoke-static {v1, p0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeBoolSize(IZ)I

    move-result p0

    add-int/2addr v0, p0

    :cond_1c
    return v0
.end method

.method public writeTo(Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;)V
    .registers 6

    .line 23243
    iget-wide v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$FirstConnectAfterBootStats$Attempt;->timestampSinceBootMillis:J

    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-eqz v2, :cond_c

    const/4 v2, 0x1

    .line 23244
    invoke-virtual {p1, v2, v0, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt64(IJ)V

    .line 23246
    :cond_c
    iget-boolean v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$FirstConnectAfterBootStats$Attempt;->isSuccess:Z

    if-eqz v0, :cond_14

    const/4 v1, 0x2

    .line 23247
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeBool(IZ)V

    .line 23249
    :cond_14
    invoke-super {p0, p1}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->writeTo(Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;)V

    return-void
.end method
