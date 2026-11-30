.class public final Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RouterFingerPrint;
.super Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;
.source "WifiMetricsProto.java"


# instance fields
.field public authPhase2Method:I

.field public authentication:I

.field public channelInfo:I

.field public dtim:I

.field public eapMethod:I

.field public hidden:Z

.field public isPasspointHomeProvider:Z

.field public maxSupportedRxLinkSpeedMbps:I

.field public maxSupportedTxLinkSpeedMbps:I

.field public ocspType:I

.field public passpoint:Z

.field public pmkCacheEnabled:Z

.field public roamType:I

.field public routerTechnology:I

.field public supportsIpv6:Z


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 5444
    invoke-direct {p0}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;-><init>()V

    .line 5445
    invoke-virtual {p0}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RouterFingerPrint;->clear()Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RouterFingerPrint;

    return-void
.end method


# virtual methods
.method public clear()Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RouterFingerPrint;
    .registers 2

    const/4 v0, 0x0

    .line 5449
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RouterFingerPrint;->roamType:I

    .line 5450
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RouterFingerPrint;->channelInfo:I

    .line 5451
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RouterFingerPrint;->dtim:I

    .line 5452
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RouterFingerPrint;->authentication:I

    .line 5453
    iput-boolean v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RouterFingerPrint;->hidden:Z

    .line 5454
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RouterFingerPrint;->routerTechnology:I

    .line 5455
    iput-boolean v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RouterFingerPrint;->supportsIpv6:Z

    .line 5456
    iput-boolean v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RouterFingerPrint;->passpoint:Z

    .line 5457
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RouterFingerPrint;->eapMethod:I

    .line 5458
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RouterFingerPrint;->authPhase2Method:I

    .line 5459
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RouterFingerPrint;->ocspType:I

    .line 5460
    iput-boolean v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RouterFingerPrint;->pmkCacheEnabled:Z

    .line 5461
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RouterFingerPrint;->maxSupportedTxLinkSpeedMbps:I

    .line 5462
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RouterFingerPrint;->maxSupportedRxLinkSpeedMbps:I

    .line 5463
    iput-boolean v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RouterFingerPrint;->isPasspointHomeProvider:Z

    const/4 v0, -0x1

    .line 5464
    iput v0, p0, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->cachedSize:I

    return-object p0
.end method

.method protected computeSerializedSize()I
    .registers 4

    .line 5521
    invoke-super {p0}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->computeSerializedSize()I

    move-result v0

    .line 5522
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RouterFingerPrint;->roamType:I

    if-eqz v1, :cond_e

    const/4 v2, 0x1

    .line 5524
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 5526
    :cond_e
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RouterFingerPrint;->channelInfo:I

    if-eqz v1, :cond_18

    const/4 v2, 0x2

    .line 5528
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 5530
    :cond_18
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RouterFingerPrint;->dtim:I

    if-eqz v1, :cond_22

    const/4 v2, 0x3

    .line 5532
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 5534
    :cond_22
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RouterFingerPrint;->authentication:I

    if-eqz v1, :cond_2c

    const/4 v2, 0x4

    .line 5536
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 5538
    :cond_2c
    iget-boolean v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RouterFingerPrint;->hidden:Z

    if-eqz v1, :cond_36

    const/4 v2, 0x5

    .line 5540
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeBoolSize(IZ)I

    move-result v1

    add-int/2addr v0, v1

    .line 5542
    :cond_36
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RouterFingerPrint;->routerTechnology:I

    if-eqz v1, :cond_40

    const/4 v2, 0x6

    .line 5544
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 5546
    :cond_40
    iget-boolean v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RouterFingerPrint;->supportsIpv6:Z

    if-eqz v1, :cond_4a

    const/4 v2, 0x7

    .line 5548
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeBoolSize(IZ)I

    move-result v1

    add-int/2addr v0, v1

    .line 5550
    :cond_4a
    iget-boolean v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RouterFingerPrint;->passpoint:Z

    if-eqz v1, :cond_55

    const/16 v2, 0x8

    .line 5552
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeBoolSize(IZ)I

    move-result v1

    add-int/2addr v0, v1

    .line 5554
    :cond_55
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RouterFingerPrint;->eapMethod:I

    if-eqz v1, :cond_60

    const/16 v2, 0x9

    .line 5556
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 5558
    :cond_60
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RouterFingerPrint;->authPhase2Method:I

    if-eqz v1, :cond_6b

    const/16 v2, 0xa

    .line 5560
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 5562
    :cond_6b
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RouterFingerPrint;->ocspType:I

    if-eqz v1, :cond_76

    const/16 v2, 0xb

    .line 5564
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 5566
    :cond_76
    iget-boolean v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RouterFingerPrint;->pmkCacheEnabled:Z

    if-eqz v1, :cond_81

    const/16 v2, 0xc

    .line 5568
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeBoolSize(IZ)I

    move-result v1

    add-int/2addr v0, v1

    .line 5570
    :cond_81
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RouterFingerPrint;->maxSupportedTxLinkSpeedMbps:I

    if-eqz v1, :cond_8c

    const/16 v2, 0xd

    .line 5572
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 5574
    :cond_8c
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RouterFingerPrint;->maxSupportedRxLinkSpeedMbps:I

    if-eqz v1, :cond_97

    const/16 v2, 0xe

    .line 5576
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 5578
    :cond_97
    iget-boolean p0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RouterFingerPrint;->isPasspointHomeProvider:Z

    if-eqz p0, :cond_a2

    const/16 v1, 0xf

    .line 5580
    invoke-static {v1, p0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeBoolSize(IZ)I

    move-result p0

    add-int/2addr v0, p0

    :cond_a2
    return v0
.end method

.method public writeTo(Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;)V
    .registers 4

    .line 5471
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RouterFingerPrint;->roamType:I

    if-eqz v0, :cond_8

    const/4 v1, 0x1

    .line 5472
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 5474
    :cond_8
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RouterFingerPrint;->channelInfo:I

    if-eqz v0, :cond_10

    const/4 v1, 0x2

    .line 5475
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 5477
    :cond_10
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RouterFingerPrint;->dtim:I

    if-eqz v0, :cond_18

    const/4 v1, 0x3

    .line 5478
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 5480
    :cond_18
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RouterFingerPrint;->authentication:I

    if-eqz v0, :cond_20

    const/4 v1, 0x4

    .line 5481
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 5483
    :cond_20
    iget-boolean v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RouterFingerPrint;->hidden:Z

    if-eqz v0, :cond_28

    const/4 v1, 0x5

    .line 5484
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeBool(IZ)V

    .line 5486
    :cond_28
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RouterFingerPrint;->routerTechnology:I

    if-eqz v0, :cond_30

    const/4 v1, 0x6

    .line 5487
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 5489
    :cond_30
    iget-boolean v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RouterFingerPrint;->supportsIpv6:Z

    if-eqz v0, :cond_38

    const/4 v1, 0x7

    .line 5490
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeBool(IZ)V

    .line 5492
    :cond_38
    iget-boolean v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RouterFingerPrint;->passpoint:Z

    if-eqz v0, :cond_41

    const/16 v1, 0x8

    .line 5493
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeBool(IZ)V

    .line 5495
    :cond_41
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RouterFingerPrint;->eapMethod:I

    if-eqz v0, :cond_4a

    const/16 v1, 0x9

    .line 5496
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 5498
    :cond_4a
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RouterFingerPrint;->authPhase2Method:I

    if-eqz v0, :cond_53

    const/16 v1, 0xa

    .line 5499
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 5501
    :cond_53
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RouterFingerPrint;->ocspType:I

    if-eqz v0, :cond_5c

    const/16 v1, 0xb

    .line 5502
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 5504
    :cond_5c
    iget-boolean v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RouterFingerPrint;->pmkCacheEnabled:Z

    if-eqz v0, :cond_65

    const/16 v1, 0xc

    .line 5505
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeBool(IZ)V

    .line 5507
    :cond_65
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RouterFingerPrint;->maxSupportedTxLinkSpeedMbps:I

    if-eqz v0, :cond_6e

    const/16 v1, 0xd

    .line 5508
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 5510
    :cond_6e
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RouterFingerPrint;->maxSupportedRxLinkSpeedMbps:I

    if-eqz v0, :cond_77

    const/16 v1, 0xe

    .line 5511
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 5513
    :cond_77
    iget-boolean v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RouterFingerPrint;->isPasspointHomeProvider:Z

    if-eqz v0, :cond_80

    const/16 v1, 0xf

    .line 5514
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeBool(IZ)V

    .line 5516
    :cond_80
    invoke-super {p0, p1}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->writeTo(Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;)V

    return-void
.end method
