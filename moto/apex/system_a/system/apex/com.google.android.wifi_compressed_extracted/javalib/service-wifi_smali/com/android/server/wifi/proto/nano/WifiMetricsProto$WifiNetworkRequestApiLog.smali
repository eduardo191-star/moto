.class public final Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiNetworkRequestApiLog;
.super Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;
.source "WifiMetricsProto.java"


# instance fields
.field public concurrentConnectionDurationSecHistogram:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;

.field public connectionDurationSecOnPrimaryIfaceHistogram:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;

.field public connectionDurationSecOnSecondaryIfaceHistogram:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;

.field public networkMatchSizeHistogram:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;

.field public numApps:I

.field public numConcurrentConnection:I

.field public numConnectOnPrimaryIface:I

.field public numConnectOnSecondaryIface:I

.field public numConnectSuccessOnPrimaryIface:I

.field public numConnectSuccessOnSecondaryIface:I

.field public numRequest:I

.field public numUserApprovalBypass:I

.field public numUserReject:I


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 19268
    invoke-direct {p0}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;-><init>()V

    .line 19269
    invoke-virtual {p0}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiNetworkRequestApiLog;->clear()Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiNetworkRequestApiLog;

    return-void
.end method


# virtual methods
.method public clear()Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiNetworkRequestApiLog;
    .registers 3

    const/4 v0, 0x0

    .line 19273
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiNetworkRequestApiLog;->numRequest:I

    .line 19274
    invoke-static {}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;->emptyArray()[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;

    move-result-object v1

    iput-object v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiNetworkRequestApiLog;->networkMatchSizeHistogram:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;

    .line 19275
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiNetworkRequestApiLog;->numUserApprovalBypass:I

    .line 19276
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiNetworkRequestApiLog;->numUserReject:I

    .line 19277
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiNetworkRequestApiLog;->numApps:I

    .line 19278
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiNetworkRequestApiLog;->numConnectOnPrimaryIface:I

    .line 19279
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiNetworkRequestApiLog;->numConnectSuccessOnPrimaryIface:I

    .line 19280
    invoke-static {}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;->emptyArray()[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;

    move-result-object v1

    iput-object v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiNetworkRequestApiLog;->connectionDurationSecOnPrimaryIfaceHistogram:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;

    .line 19281
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiNetworkRequestApiLog;->numConnectOnSecondaryIface:I

    .line 19282
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiNetworkRequestApiLog;->numConnectSuccessOnSecondaryIface:I

    .line 19283
    invoke-static {}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;->emptyArray()[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;

    move-result-object v1

    iput-object v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiNetworkRequestApiLog;->connectionDurationSecOnSecondaryIfaceHistogram:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;

    .line 19284
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiNetworkRequestApiLog;->numConcurrentConnection:I

    .line 19285
    invoke-static {}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;->emptyArray()[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiNetworkRequestApiLog;->concurrentConnectionDurationSecHistogram:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;

    const/4 v0, -0x1

    .line 19286
    iput v0, p0, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->cachedSize:I

    return-object p0
.end method

.method protected computeSerializedSize()I
    .registers 6

    .line 19357
    invoke-super {p0}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->computeSerializedSize()I

    move-result v0

    .line 19358
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiNetworkRequestApiLog;->numRequest:I

    if-eqz v1, :cond_e

    const/4 v2, 0x1

    .line 19360
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 19362
    :cond_e
    iget-object v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiNetworkRequestApiLog;->networkMatchSizeHistogram:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;

    const/4 v2, 0x0

    if-eqz v1, :cond_29

    array-length v1, v1

    if-lez v1, :cond_29

    move v1, v2

    .line 19363
    :goto_17
    iget-object v3, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiNetworkRequestApiLog;->networkMatchSizeHistogram:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;

    array-length v4, v3

    if-ge v1, v4, :cond_29

    .line 19364
    aget-object v3, v3, v1

    if-eqz v3, :cond_26

    const/4 v4, 0x2

    .line 19367
    invoke-static {v4, v3}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeMessageSize(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)I

    move-result v3

    add-int/2addr v0, v3

    :cond_26
    add-int/lit8 v1, v1, 0x1

    goto :goto_17

    .line 19371
    :cond_29
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiNetworkRequestApiLog;->numConnectSuccessOnPrimaryIface:I

    if-eqz v1, :cond_33

    const/4 v3, 0x3

    .line 19373
    invoke-static {v3, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 19375
    :cond_33
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiNetworkRequestApiLog;->numUserApprovalBypass:I

    if-eqz v1, :cond_3d

    const/4 v3, 0x4

    .line 19377
    invoke-static {v3, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 19379
    :cond_3d
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiNetworkRequestApiLog;->numUserReject:I

    if-eqz v1, :cond_47

    const/4 v3, 0x5

    .line 19381
    invoke-static {v3, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 19383
    :cond_47
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiNetworkRequestApiLog;->numApps:I

    if-eqz v1, :cond_51

    const/4 v3, 0x6

    .line 19385
    invoke-static {v3, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 19387
    :cond_51
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiNetworkRequestApiLog;->numConnectOnPrimaryIface:I

    if-eqz v1, :cond_5b

    const/4 v3, 0x7

    .line 19389
    invoke-static {v3, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 19391
    :cond_5b
    iget-object v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiNetworkRequestApiLog;->connectionDurationSecOnPrimaryIfaceHistogram:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;

    if-eqz v1, :cond_76

    array-length v1, v1

    if-lez v1, :cond_76

    move v1, v2

    .line 19392
    :goto_63
    iget-object v3, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiNetworkRequestApiLog;->connectionDurationSecOnPrimaryIfaceHistogram:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;

    array-length v4, v3

    if-ge v1, v4, :cond_76

    .line 19393
    aget-object v3, v3, v1

    if-eqz v3, :cond_73

    const/16 v4, 0x8

    .line 19396
    invoke-static {v4, v3}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeMessageSize(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)I

    move-result v3

    add-int/2addr v0, v3

    :cond_73
    add-int/lit8 v1, v1, 0x1

    goto :goto_63

    .line 19400
    :cond_76
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiNetworkRequestApiLog;->numConnectOnSecondaryIface:I

    if-eqz v1, :cond_81

    const/16 v3, 0x9

    .line 19402
    invoke-static {v3, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 19404
    :cond_81
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiNetworkRequestApiLog;->numConnectSuccessOnSecondaryIface:I

    if-eqz v1, :cond_8c

    const/16 v3, 0xa

    .line 19406
    invoke-static {v3, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 19408
    :cond_8c
    iget-object v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiNetworkRequestApiLog;->connectionDurationSecOnSecondaryIfaceHistogram:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;

    if-eqz v1, :cond_a7

    array-length v1, v1

    if-lez v1, :cond_a7

    move v1, v2

    .line 19409
    :goto_94
    iget-object v3, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiNetworkRequestApiLog;->connectionDurationSecOnSecondaryIfaceHistogram:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;

    array-length v4, v3

    if-ge v1, v4, :cond_a7

    .line 19410
    aget-object v3, v3, v1

    if-eqz v3, :cond_a4

    const/16 v4, 0xb

    .line 19413
    invoke-static {v4, v3}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeMessageSize(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)I

    move-result v3

    add-int/2addr v0, v3

    :cond_a4
    add-int/lit8 v1, v1, 0x1

    goto :goto_94

    .line 19417
    :cond_a7
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiNetworkRequestApiLog;->numConcurrentConnection:I

    if-eqz v1, :cond_b2

    const/16 v3, 0xc

    .line 19419
    invoke-static {v3, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 19421
    :cond_b2
    iget-object v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiNetworkRequestApiLog;->concurrentConnectionDurationSecHistogram:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;

    if-eqz v1, :cond_cc

    array-length v1, v1

    if-lez v1, :cond_cc

    .line 19422
    :goto_b9
    iget-object v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiNetworkRequestApiLog;->concurrentConnectionDurationSecHistogram:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;

    array-length v3, v1

    if-ge v2, v3, :cond_cc

    .line 19423
    aget-object v1, v1, v2

    if-eqz v1, :cond_c9

    const/16 v3, 0xd

    .line 19426
    invoke-static {v3, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeMessageSize(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)I

    move-result v1

    add-int/2addr v0, v1

    :cond_c9
    add-int/lit8 v2, v2, 0x1

    goto :goto_b9

    :cond_cc
    return v0
.end method

.method public writeTo(Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;)V
    .registers 6

    .line 19293
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiNetworkRequestApiLog;->numRequest:I

    if-eqz v0, :cond_8

    const/4 v1, 0x1

    .line 19294
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 19296
    :cond_8
    iget-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiNetworkRequestApiLog;->networkMatchSizeHistogram:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;

    const/4 v1, 0x0

    if-eqz v0, :cond_21

    array-length v0, v0

    if-lez v0, :cond_21

    move v0, v1

    .line 19297
    :goto_11
    iget-object v2, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiNetworkRequestApiLog;->networkMatchSizeHistogram:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;

    array-length v3, v2

    if-ge v0, v3, :cond_21

    .line 19298
    aget-object v2, v2, v0

    if-eqz v2, :cond_1e

    const/4 v3, 0x2

    .line 19300
    invoke-virtual {p1, v3, v2}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeMessage(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)V

    :cond_1e
    add-int/lit8 v0, v0, 0x1

    goto :goto_11

    .line 19304
    :cond_21
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiNetworkRequestApiLog;->numConnectSuccessOnPrimaryIface:I

    if-eqz v0, :cond_29

    const/4 v2, 0x3

    .line 19305
    invoke-virtual {p1, v2, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 19307
    :cond_29
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiNetworkRequestApiLog;->numUserApprovalBypass:I

    if-eqz v0, :cond_31

    const/4 v2, 0x4

    .line 19308
    invoke-virtual {p1, v2, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 19310
    :cond_31
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiNetworkRequestApiLog;->numUserReject:I

    if-eqz v0, :cond_39

    const/4 v2, 0x5

    .line 19311
    invoke-virtual {p1, v2, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 19313
    :cond_39
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiNetworkRequestApiLog;->numApps:I

    if-eqz v0, :cond_41

    const/4 v2, 0x6

    .line 19314
    invoke-virtual {p1, v2, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 19316
    :cond_41
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiNetworkRequestApiLog;->numConnectOnPrimaryIface:I

    if-eqz v0, :cond_49

    const/4 v2, 0x7

    .line 19317
    invoke-virtual {p1, v2, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 19319
    :cond_49
    iget-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiNetworkRequestApiLog;->connectionDurationSecOnPrimaryIfaceHistogram:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;

    if-eqz v0, :cond_62

    array-length v0, v0

    if-lez v0, :cond_62

    move v0, v1

    .line 19320
    :goto_51
    iget-object v2, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiNetworkRequestApiLog;->connectionDurationSecOnPrimaryIfaceHistogram:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;

    array-length v3, v2

    if-ge v0, v3, :cond_62

    .line 19321
    aget-object v2, v2, v0

    if-eqz v2, :cond_5f

    const/16 v3, 0x8

    .line 19323
    invoke-virtual {p1, v3, v2}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeMessage(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)V

    :cond_5f
    add-int/lit8 v0, v0, 0x1

    goto :goto_51

    .line 19327
    :cond_62
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiNetworkRequestApiLog;->numConnectOnSecondaryIface:I

    if-eqz v0, :cond_6b

    const/16 v2, 0x9

    .line 19328
    invoke-virtual {p1, v2, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 19330
    :cond_6b
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiNetworkRequestApiLog;->numConnectSuccessOnSecondaryIface:I

    if-eqz v0, :cond_74

    const/16 v2, 0xa

    .line 19331
    invoke-virtual {p1, v2, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 19333
    :cond_74
    iget-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiNetworkRequestApiLog;->connectionDurationSecOnSecondaryIfaceHistogram:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;

    if-eqz v0, :cond_8d

    array-length v0, v0

    if-lez v0, :cond_8d

    move v0, v1

    .line 19334
    :goto_7c
    iget-object v2, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiNetworkRequestApiLog;->connectionDurationSecOnSecondaryIfaceHistogram:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;

    array-length v3, v2

    if-ge v0, v3, :cond_8d

    .line 19335
    aget-object v2, v2, v0

    if-eqz v2, :cond_8a

    const/16 v3, 0xb

    .line 19337
    invoke-virtual {p1, v3, v2}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeMessage(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)V

    :cond_8a
    add-int/lit8 v0, v0, 0x1

    goto :goto_7c

    .line 19341
    :cond_8d
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiNetworkRequestApiLog;->numConcurrentConnection:I

    if-eqz v0, :cond_96

    const/16 v2, 0xc

    .line 19342
    invoke-virtual {p1, v2, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 19344
    :cond_96
    iget-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiNetworkRequestApiLog;->concurrentConnectionDurationSecHistogram:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;

    if-eqz v0, :cond_ae

    array-length v0, v0

    if-lez v0, :cond_ae

    .line 19345
    :goto_9d
    iget-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiNetworkRequestApiLog;->concurrentConnectionDurationSecHistogram:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;

    array-length v2, v0

    if-ge v1, v2, :cond_ae

    .line 19346
    aget-object v0, v0, v1

    if-eqz v0, :cond_ab

    const/16 v2, 0xd

    .line 19348
    invoke-virtual {p1, v2, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeMessage(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)V

    :cond_ab
    add-int/lit8 v1, v1, 0x1

    goto :goto_9d

    .line 19352
    :cond_ae
    invoke-super {p0, p1}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->writeTo(Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;)V

    return-void
.end method
