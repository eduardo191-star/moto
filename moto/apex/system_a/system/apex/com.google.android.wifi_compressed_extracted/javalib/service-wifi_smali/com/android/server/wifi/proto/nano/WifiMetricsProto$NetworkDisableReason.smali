.class public final Lcom/android/server/wifi/proto/nano/WifiMetricsProto$NetworkDisableReason;
.super Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;
.source "WifiMetricsProto.java"


# instance fields
.field public bssidDisableReasons:[I

.field public configPermanentlyDisabled:Z

.field public configTemporarilyDisabled:Z

.field public disableReason:I


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 21246
    invoke-direct {p0}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;-><init>()V

    .line 21247
    invoke-virtual {p0}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$NetworkDisableReason;->clear()Lcom/android/server/wifi/proto/nano/WifiMetricsProto$NetworkDisableReason;

    return-void
.end method


# virtual methods
.method public clear()Lcom/android/server/wifi/proto/nano/WifiMetricsProto$NetworkDisableReason;
    .registers 2

    const/4 v0, 0x0

    .line 21251
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$NetworkDisableReason;->disableReason:I

    .line 21252
    iput-boolean v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$NetworkDisableReason;->configTemporarilyDisabled:Z

    .line 21253
    iput-boolean v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$NetworkDisableReason;->configPermanentlyDisabled:Z

    .line 21254
    sget-object v0, Lcom/android/wifi/x/com/google/protobuf/nano/WireFormatNano;->EMPTY_INT_ARRAY:[I

    iput-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$NetworkDisableReason;->bssidDisableReasons:[I

    const/4 v0, -0x1

    .line 21255
    iput v0, p0, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->cachedSize:I

    return-object p0
.end method

.method protected computeSerializedSize()I
    .registers 6

    .line 21281
    invoke-super {p0}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->computeSerializedSize()I

    move-result v0

    .line 21282
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$NetworkDisableReason;->disableReason:I

    if-eqz v1, :cond_e

    const/4 v2, 0x1

    .line 21284
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 21286
    :cond_e
    iget-boolean v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$NetworkDisableReason;->configTemporarilyDisabled:Z

    if-eqz v1, :cond_18

    const/4 v2, 0x2

    .line 21288
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeBoolSize(IZ)I

    move-result v1

    add-int/2addr v0, v1

    .line 21290
    :cond_18
    iget-boolean v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$NetworkDisableReason;->configPermanentlyDisabled:Z

    if-eqz v1, :cond_22

    const/4 v2, 0x3

    .line 21292
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeBoolSize(IZ)I

    move-result v1

    add-int/2addr v0, v1

    .line 21294
    :cond_22
    iget-object v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$NetworkDisableReason;->bssidDisableReasons:[I

    if-eqz v1, :cond_3d

    array-length v1, v1

    if-lez v1, :cond_3d

    const/4 v1, 0x0

    move v2, v1

    .line 21296
    :goto_2b
    iget-object v3, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$NetworkDisableReason;->bssidDisableReasons:[I

    array-length v4, v3

    if-ge v1, v4, :cond_3a

    .line 21297
    aget v3, v3, v1

    .line 21299
    invoke-static {v3}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32SizeNoTag(I)I

    move-result v3

    add-int/2addr v2, v3

    add-int/lit8 v1, v1, 0x1

    goto :goto_2b

    :cond_3a
    add-int/2addr v0, v2

    .line 21302
    array-length p0, v3

    add-int/2addr v0, p0

    :cond_3d
    return v0
.end method

.method public writeTo(Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;)V
    .registers 5

    .line 21262
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$NetworkDisableReason;->disableReason:I

    if-eqz v0, :cond_8

    const/4 v1, 0x1

    .line 21263
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 21265
    :cond_8
    iget-boolean v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$NetworkDisableReason;->configTemporarilyDisabled:Z

    if-eqz v0, :cond_10

    const/4 v1, 0x2

    .line 21266
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeBool(IZ)V

    .line 21268
    :cond_10
    iget-boolean v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$NetworkDisableReason;->configPermanentlyDisabled:Z

    if-eqz v0, :cond_18

    const/4 v1, 0x3

    .line 21269
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeBool(IZ)V

    .line 21271
    :cond_18
    iget-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$NetworkDisableReason;->bssidDisableReasons:[I

    if-eqz v0, :cond_2e

    array-length v0, v0

    if-lez v0, :cond_2e

    const/4 v0, 0x0

    .line 21272
    :goto_20
    iget-object v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$NetworkDisableReason;->bssidDisableReasons:[I

    array-length v2, v1

    if-ge v0, v2, :cond_2e

    const/4 v2, 0x4

    .line 21273
    aget v1, v1, v0

    invoke-virtual {p1, v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_20

    .line 21276
    :cond_2e
    invoke-super {p0, p1}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->writeTo(Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;)V

    return-void
.end method
