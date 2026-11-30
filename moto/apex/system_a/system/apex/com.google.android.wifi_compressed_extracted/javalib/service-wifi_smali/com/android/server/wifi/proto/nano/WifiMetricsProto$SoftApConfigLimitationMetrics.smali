.class public final Lcom/android/server/wifi/proto/nano/WifiMetricsProto$SoftApConfigLimitationMetrics;
.super Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;
.source "WifiMetricsProto.java"


# instance fields
.field public maxClientSettingWhenReachHistogram:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$Int32Count;

.field public numClientControlByUserResetToDefault:I

.field public numMaxClientSettingResetToDefault:I

.field public numSecurityTypeResetToDefault:I


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 22119
    invoke-direct {p0}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;-><init>()V

    .line 22120
    invoke-virtual {p0}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$SoftApConfigLimitationMetrics;->clear()Lcom/android/server/wifi/proto/nano/WifiMetricsProto$SoftApConfigLimitationMetrics;

    return-void
.end method


# virtual methods
.method public clear()Lcom/android/server/wifi/proto/nano/WifiMetricsProto$SoftApConfigLimitationMetrics;
    .registers 2

    const/4 v0, 0x0

    .line 22124
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$SoftApConfigLimitationMetrics;->numSecurityTypeResetToDefault:I

    .line 22125
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$SoftApConfigLimitationMetrics;->numMaxClientSettingResetToDefault:I

    .line 22126
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$SoftApConfigLimitationMetrics;->numClientControlByUserResetToDefault:I

    .line 22127
    invoke-static {}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$Int32Count;->emptyArray()[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$Int32Count;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$SoftApConfigLimitationMetrics;->maxClientSettingWhenReachHistogram:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$Int32Count;

    const/4 v0, -0x1

    .line 22128
    iput v0, p0, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->cachedSize:I

    return-object p0
.end method

.method protected computeSerializedSize()I
    .registers 5

    .line 22157
    invoke-super {p0}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->computeSerializedSize()I

    move-result v0

    .line 22158
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$SoftApConfigLimitationMetrics;->numSecurityTypeResetToDefault:I

    if-eqz v1, :cond_e

    const/4 v2, 0x1

    .line 22160
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 22162
    :cond_e
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$SoftApConfigLimitationMetrics;->numMaxClientSettingResetToDefault:I

    if-eqz v1, :cond_18

    const/4 v2, 0x2

    .line 22164
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 22166
    :cond_18
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$SoftApConfigLimitationMetrics;->numClientControlByUserResetToDefault:I

    if-eqz v1, :cond_22

    const/4 v2, 0x3

    .line 22168
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 22170
    :cond_22
    iget-object v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$SoftApConfigLimitationMetrics;->maxClientSettingWhenReachHistogram:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$Int32Count;

    if-eqz v1, :cond_3c

    array-length v1, v1

    if-lez v1, :cond_3c

    const/4 v1, 0x0

    .line 22171
    :goto_2a
    iget-object v2, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$SoftApConfigLimitationMetrics;->maxClientSettingWhenReachHistogram:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$Int32Count;

    array-length v3, v2

    if-ge v1, v3, :cond_3c

    .line 22172
    aget-object v2, v2, v1

    if-eqz v2, :cond_39

    const/4 v3, 0x4

    .line 22175
    invoke-static {v3, v2}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeMessageSize(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)I

    move-result v2

    add-int/2addr v0, v2

    :cond_39
    add-int/lit8 v1, v1, 0x1

    goto :goto_2a

    :cond_3c
    return v0
.end method

.method public writeTo(Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;)V
    .registers 5

    .line 22135
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$SoftApConfigLimitationMetrics;->numSecurityTypeResetToDefault:I

    if-eqz v0, :cond_8

    const/4 v1, 0x1

    .line 22136
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 22138
    :cond_8
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$SoftApConfigLimitationMetrics;->numMaxClientSettingResetToDefault:I

    if-eqz v0, :cond_10

    const/4 v1, 0x2

    .line 22139
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 22141
    :cond_10
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$SoftApConfigLimitationMetrics;->numClientControlByUserResetToDefault:I

    if-eqz v0, :cond_18

    const/4 v1, 0x3

    .line 22142
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 22144
    :cond_18
    iget-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$SoftApConfigLimitationMetrics;->maxClientSettingWhenReachHistogram:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$Int32Count;

    if-eqz v0, :cond_30

    array-length v0, v0

    if-lez v0, :cond_30

    const/4 v0, 0x0

    .line 22145
    :goto_20
    iget-object v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$SoftApConfigLimitationMetrics;->maxClientSettingWhenReachHistogram:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$Int32Count;

    array-length v2, v1

    if-ge v0, v2, :cond_30

    .line 22146
    aget-object v1, v1, v0

    if-eqz v1, :cond_2d

    const/4 v2, 0x4

    .line 22148
    invoke-virtual {p1, v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeMessage(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)V

    :cond_2d
    add-int/lit8 v0, v0, 0x1

    goto :goto_20

    .line 22152
    :cond_30
    invoke-super {p0, p1}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->writeTo(Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;)V

    return-void
.end method
