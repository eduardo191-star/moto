.class public final Lcom/android/server/wifi/proto/nano/WifiMetricsProto$TargetNetworkInfo;
.super Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;
.source "WifiMetricsProto.java"


# instance fields
.field public isEphemeral:Z

.field public isPasspoint:Z


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 21123
    invoke-direct {p0}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;-><init>()V

    .line 21124
    invoke-virtual {p0}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$TargetNetworkInfo;->clear()Lcom/android/server/wifi/proto/nano/WifiMetricsProto$TargetNetworkInfo;

    return-void
.end method


# virtual methods
.method public clear()Lcom/android/server/wifi/proto/nano/WifiMetricsProto$TargetNetworkInfo;
    .registers 2

    const/4 v0, 0x0

    .line 21128
    iput-boolean v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$TargetNetworkInfo;->isEphemeral:Z

    .line 21129
    iput-boolean v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$TargetNetworkInfo;->isPasspoint:Z

    const/4 v0, -0x1

    .line 21130
    iput v0, p0, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->cachedSize:I

    return-object p0
.end method

.method protected computeSerializedSize()I
    .registers 4

    .line 21148
    invoke-super {p0}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->computeSerializedSize()I

    move-result v0

    .line 21149
    iget-boolean v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$TargetNetworkInfo;->isEphemeral:Z

    if-eqz v1, :cond_e

    const/4 v2, 0x1

    .line 21151
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeBoolSize(IZ)I

    move-result v1

    add-int/2addr v0, v1

    .line 21153
    :cond_e
    iget-boolean p0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$TargetNetworkInfo;->isPasspoint:Z

    if-eqz p0, :cond_18

    const/4 v1, 0x2

    .line 21155
    invoke-static {v1, p0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeBoolSize(IZ)I

    move-result p0

    add-int/2addr v0, p0

    :cond_18
    return v0
.end method

.method public writeTo(Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;)V
    .registers 4

    .line 21137
    iget-boolean v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$TargetNetworkInfo;->isEphemeral:Z

    if-eqz v0, :cond_8

    const/4 v1, 0x1

    .line 21138
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeBool(IZ)V

    .line 21140
    :cond_8
    iget-boolean v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$TargetNetworkInfo;->isPasspoint:Z

    if-eqz v0, :cond_10

    const/4 v1, 0x2

    .line 21141
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeBool(IZ)V

    .line 21143
    :cond_10
    invoke-super {p0, p1}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->writeTo(Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;)V

    return-void
.end method
