.class public final Lcom/android/server/wifi/proto/nano/WifiMetricsProto$BssidBlocklistStats;
.super Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;
.source "WifiMetricsProto.java"


# instance fields
.field public bssidBlocklistPerReasonCount:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$Int32Count;

.field public highMovementMultipleScansFeatureEnabled:Z

.field public networkSelectionFilteredBssidCount:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$Int32Count;

.field public numHighMovementConnectionSkipped:I

.field public numHighMovementConnectionStarted:I

.field public wifiConfigBlocklistPerReasonCount:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$Int32Count;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 12245
    invoke-direct {p0}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;-><init>()V

    .line 12246
    invoke-virtual {p0}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$BssidBlocklistStats;->clear()Lcom/android/server/wifi/proto/nano/WifiMetricsProto$BssidBlocklistStats;

    return-void
.end method


# virtual methods
.method public clear()Lcom/android/server/wifi/proto/nano/WifiMetricsProto$BssidBlocklistStats;
    .registers 2

    .line 12250
    invoke-static {}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$Int32Count;->emptyArray()[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$Int32Count;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$BssidBlocklistStats;->networkSelectionFilteredBssidCount:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$Int32Count;

    const/4 v0, 0x0

    .line 12251
    iput-boolean v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$BssidBlocklistStats;->highMovementMultipleScansFeatureEnabled:Z

    .line 12252
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$BssidBlocklistStats;->numHighMovementConnectionSkipped:I

    .line 12253
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$BssidBlocklistStats;->numHighMovementConnectionStarted:I

    .line 12254
    invoke-static {}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$Int32Count;->emptyArray()[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$Int32Count;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$BssidBlocklistStats;->bssidBlocklistPerReasonCount:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$Int32Count;

    .line 12255
    invoke-static {}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$Int32Count;->emptyArray()[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$Int32Count;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$BssidBlocklistStats;->wifiConfigBlocklistPerReasonCount:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$Int32Count;

    const/4 v0, -0x1

    .line 12256
    iput v0, p0, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->cachedSize:I

    return-object p0
.end method

.method protected computeSerializedSize()I
    .registers 6

    .line 12301
    invoke-super {p0}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->computeSerializedSize()I

    move-result v0

    .line 12302
    iget-object v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$BssidBlocklistStats;->networkSelectionFilteredBssidCount:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$Int32Count;

    const/4 v2, 0x0

    if-eqz v1, :cond_1f

    array-length v1, v1

    if-lez v1, :cond_1f

    move v1, v2

    .line 12303
    :goto_d
    iget-object v3, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$BssidBlocklistStats;->networkSelectionFilteredBssidCount:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$Int32Count;

    array-length v4, v3

    if-ge v1, v4, :cond_1f

    .line 12304
    aget-object v3, v3, v1

    if-eqz v3, :cond_1c

    const/4 v4, 0x1

    .line 12307
    invoke-static {v4, v3}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeMessageSize(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)I

    move-result v3

    add-int/2addr v0, v3

    :cond_1c
    add-int/lit8 v1, v1, 0x1

    goto :goto_d

    .line 12311
    :cond_1f
    iget-boolean v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$BssidBlocklistStats;->highMovementMultipleScansFeatureEnabled:Z

    if-eqz v1, :cond_29

    const/4 v3, 0x2

    .line 12313
    invoke-static {v3, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeBoolSize(IZ)I

    move-result v1

    add-int/2addr v0, v1

    .line 12315
    :cond_29
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$BssidBlocklistStats;->numHighMovementConnectionSkipped:I

    if-eqz v1, :cond_33

    const/4 v3, 0x3

    .line 12317
    invoke-static {v3, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 12319
    :cond_33
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$BssidBlocklistStats;->numHighMovementConnectionStarted:I

    if-eqz v1, :cond_3d

    const/4 v3, 0x4

    .line 12321
    invoke-static {v3, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 12323
    :cond_3d
    iget-object v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$BssidBlocklistStats;->bssidBlocklistPerReasonCount:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$Int32Count;

    if-eqz v1, :cond_57

    array-length v1, v1

    if-lez v1, :cond_57

    move v1, v2

    .line 12324
    :goto_45
    iget-object v3, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$BssidBlocklistStats;->bssidBlocklistPerReasonCount:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$Int32Count;

    array-length v4, v3

    if-ge v1, v4, :cond_57

    .line 12325
    aget-object v3, v3, v1

    if-eqz v3, :cond_54

    const/4 v4, 0x5

    .line 12328
    invoke-static {v4, v3}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeMessageSize(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)I

    move-result v3

    add-int/2addr v0, v3

    :cond_54
    add-int/lit8 v1, v1, 0x1

    goto :goto_45

    .line 12332
    :cond_57
    iget-object v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$BssidBlocklistStats;->wifiConfigBlocklistPerReasonCount:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$Int32Count;

    if-eqz v1, :cond_70

    array-length v1, v1

    if-lez v1, :cond_70

    .line 12333
    :goto_5e
    iget-object v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$BssidBlocklistStats;->wifiConfigBlocklistPerReasonCount:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$Int32Count;

    array-length v3, v1

    if-ge v2, v3, :cond_70

    .line 12334
    aget-object v1, v1, v2

    if-eqz v1, :cond_6d

    const/4 v3, 0x6

    .line 12337
    invoke-static {v3, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeMessageSize(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)I

    move-result v1

    add-int/2addr v0, v1

    :cond_6d
    add-int/lit8 v2, v2, 0x1

    goto :goto_5e

    :cond_70
    return v0
.end method

.method public writeTo(Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;)V
    .registers 6

    .line 12263
    iget-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$BssidBlocklistStats;->networkSelectionFilteredBssidCount:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$Int32Count;

    const/4 v1, 0x0

    if-eqz v0, :cond_19

    array-length v0, v0

    if-lez v0, :cond_19

    move v0, v1

    .line 12264
    :goto_9
    iget-object v2, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$BssidBlocklistStats;->networkSelectionFilteredBssidCount:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$Int32Count;

    array-length v3, v2

    if-ge v0, v3, :cond_19

    .line 12265
    aget-object v2, v2, v0

    if-eqz v2, :cond_16

    const/4 v3, 0x1

    .line 12267
    invoke-virtual {p1, v3, v2}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeMessage(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)V

    :cond_16
    add-int/lit8 v0, v0, 0x1

    goto :goto_9

    .line 12271
    :cond_19
    iget-boolean v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$BssidBlocklistStats;->highMovementMultipleScansFeatureEnabled:Z

    if-eqz v0, :cond_21

    const/4 v2, 0x2

    .line 12272
    invoke-virtual {p1, v2, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeBool(IZ)V

    .line 12274
    :cond_21
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$BssidBlocklistStats;->numHighMovementConnectionSkipped:I

    if-eqz v0, :cond_29

    const/4 v2, 0x3

    .line 12275
    invoke-virtual {p1, v2, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 12277
    :cond_29
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$BssidBlocklistStats;->numHighMovementConnectionStarted:I

    if-eqz v0, :cond_31

    const/4 v2, 0x4

    .line 12278
    invoke-virtual {p1, v2, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 12280
    :cond_31
    iget-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$BssidBlocklistStats;->bssidBlocklistPerReasonCount:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$Int32Count;

    if-eqz v0, :cond_49

    array-length v0, v0

    if-lez v0, :cond_49

    move v0, v1

    .line 12281
    :goto_39
    iget-object v2, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$BssidBlocklistStats;->bssidBlocklistPerReasonCount:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$Int32Count;

    array-length v3, v2

    if-ge v0, v3, :cond_49

    .line 12282
    aget-object v2, v2, v0

    if-eqz v2, :cond_46

    const/4 v3, 0x5

    .line 12284
    invoke-virtual {p1, v3, v2}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeMessage(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)V

    :cond_46
    add-int/lit8 v0, v0, 0x1

    goto :goto_39

    .line 12288
    :cond_49
    iget-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$BssidBlocklistStats;->wifiConfigBlocklistPerReasonCount:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$Int32Count;

    if-eqz v0, :cond_60

    array-length v0, v0

    if-lez v0, :cond_60

    .line 12289
    :goto_50
    iget-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$BssidBlocklistStats;->wifiConfigBlocklistPerReasonCount:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$Int32Count;

    array-length v2, v0

    if-ge v1, v2, :cond_60

    .line 12290
    aget-object v0, v0, v1

    if-eqz v0, :cond_5d

    const/4 v2, 0x6

    .line 12292
    invoke-virtual {p1, v2, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeMessage(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)V

    :cond_5d
    add-int/lit8 v1, v1, 0x1

    goto :goto_50

    .line 12296
    :cond_60
    invoke-super {p0, p1}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->writeTo(Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;)V

    return-void
.end method
