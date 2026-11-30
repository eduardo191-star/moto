.class public final Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiToggleStats;
.super Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;
.source "WifiMetricsProto.java"


# instance fields
.field public numToggleOffNormal:I

.field public numToggleOffPrivileged:I

.field public numToggleOnNormal:I

.field public numToggleOnPrivileged:I


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 20241
    invoke-direct {p0}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;-><init>()V

    .line 20242
    invoke-virtual {p0}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiToggleStats;->clear()Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiToggleStats;

    return-void
.end method


# virtual methods
.method public clear()Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiToggleStats;
    .registers 2

    const/4 v0, 0x0

    .line 20246
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiToggleStats;->numToggleOnPrivileged:I

    .line 20247
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiToggleStats;->numToggleOffPrivileged:I

    .line 20248
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiToggleStats;->numToggleOnNormal:I

    .line 20249
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiToggleStats;->numToggleOffNormal:I

    const/4 v0, -0x1

    .line 20250
    iput v0, p0, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->cachedSize:I

    return-object p0
.end method

.method protected computeSerializedSize()I
    .registers 4

    .line 20274
    invoke-super {p0}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->computeSerializedSize()I

    move-result v0

    .line 20275
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiToggleStats;->numToggleOnPrivileged:I

    if-eqz v1, :cond_e

    const/4 v2, 0x1

    .line 20277
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 20279
    :cond_e
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiToggleStats;->numToggleOffPrivileged:I

    if-eqz v1, :cond_18

    const/4 v2, 0x2

    .line 20281
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 20283
    :cond_18
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiToggleStats;->numToggleOnNormal:I

    if-eqz v1, :cond_22

    const/4 v2, 0x3

    .line 20285
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 20287
    :cond_22
    iget p0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiToggleStats;->numToggleOffNormal:I

    if-eqz p0, :cond_2c

    const/4 v1, 0x4

    .line 20289
    invoke-static {v1, p0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result p0

    add-int/2addr v0, p0

    :cond_2c
    return v0
.end method

.method public writeTo(Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;)V
    .registers 4

    .line 20257
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiToggleStats;->numToggleOnPrivileged:I

    if-eqz v0, :cond_8

    const/4 v1, 0x1

    .line 20258
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 20260
    :cond_8
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiToggleStats;->numToggleOffPrivileged:I

    if-eqz v0, :cond_10

    const/4 v1, 0x2

    .line 20261
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 20263
    :cond_10
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiToggleStats;->numToggleOnNormal:I

    if-eqz v0, :cond_18

    const/4 v1, 0x3

    .line 20264
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 20266
    :cond_18
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiToggleStats;->numToggleOffNormal:I

    if-eqz v0, :cond_20

    const/4 v1, 0x4

    .line 20267
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 20269
    :cond_20
    invoke-super {p0, p1}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->writeTo(Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;)V

    return-void
.end method
