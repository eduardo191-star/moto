.class public final Lcom/android/server/wifi/proto/nano/WifiMetricsProto$StaEvent$ConfigInfo;
.super Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;
.source "WifiMetricsProto.java"


# instance fields
.field public allowedAuthAlgorithms:I

.field public allowedGroupCiphers:I

.field public allowedKeyManagement:I

.field public allowedPairwiseCiphers:I

.field public allowedProtocols:I

.field public hasEverConnected:Z

.field public hiddenSsid:Z

.field public isEphemeral:Z

.field public isPasspoint:Z

.field public scanFreq:I

.field public scanRssi:I


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 7221
    invoke-direct {p0}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;-><init>()V

    .line 7222
    invoke-virtual {p0}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$StaEvent$ConfigInfo;->clear()Lcom/android/server/wifi/proto/nano/WifiMetricsProto$StaEvent$ConfigInfo;

    return-void
.end method


# virtual methods
.method public clear()Lcom/android/server/wifi/proto/nano/WifiMetricsProto$StaEvent$ConfigInfo;
    .registers 2

    const/4 v0, 0x0

    .line 7226
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$StaEvent$ConfigInfo;->allowedKeyManagement:I

    .line 7227
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$StaEvent$ConfigInfo;->allowedProtocols:I

    .line 7228
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$StaEvent$ConfigInfo;->allowedAuthAlgorithms:I

    .line 7229
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$StaEvent$ConfigInfo;->allowedPairwiseCiphers:I

    .line 7230
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$StaEvent$ConfigInfo;->allowedGroupCiphers:I

    .line 7231
    iput-boolean v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$StaEvent$ConfigInfo;->hiddenSsid:Z

    .line 7232
    iput-boolean v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$StaEvent$ConfigInfo;->isPasspoint:Z

    .line 7233
    iput-boolean v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$StaEvent$ConfigInfo;->isEphemeral:Z

    .line 7234
    iput-boolean v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$StaEvent$ConfigInfo;->hasEverConnected:Z

    const/16 v0, -0x7f

    .line 7235
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$StaEvent$ConfigInfo;->scanRssi:I

    const/4 v0, -0x1

    .line 7236
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$StaEvent$ConfigInfo;->scanFreq:I

    .line 7237
    iput v0, p0, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->cachedSize:I

    return-object p0
.end method

.method protected computeSerializedSize()I
    .registers 4

    .line 7282
    invoke-super {p0}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->computeSerializedSize()I

    move-result v0

    .line 7283
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$StaEvent$ConfigInfo;->allowedKeyManagement:I

    if-eqz v1, :cond_e

    const/4 v2, 0x1

    .line 7285
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeUInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 7287
    :cond_e
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$StaEvent$ConfigInfo;->allowedProtocols:I

    if-eqz v1, :cond_18

    const/4 v2, 0x2

    .line 7289
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeUInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 7291
    :cond_18
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$StaEvent$ConfigInfo;->allowedAuthAlgorithms:I

    if-eqz v1, :cond_22

    const/4 v2, 0x3

    .line 7293
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeUInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 7295
    :cond_22
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$StaEvent$ConfigInfo;->allowedPairwiseCiphers:I

    if-eqz v1, :cond_2c

    const/4 v2, 0x4

    .line 7297
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeUInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 7299
    :cond_2c
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$StaEvent$ConfigInfo;->allowedGroupCiphers:I

    if-eqz v1, :cond_36

    const/4 v2, 0x5

    .line 7301
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeUInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 7303
    :cond_36
    iget-boolean v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$StaEvent$ConfigInfo;->hiddenSsid:Z

    if-eqz v1, :cond_40

    const/4 v2, 0x6

    .line 7305
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeBoolSize(IZ)I

    move-result v1

    add-int/2addr v0, v1

    .line 7307
    :cond_40
    iget-boolean v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$StaEvent$ConfigInfo;->isPasspoint:Z

    if-eqz v1, :cond_4a

    const/4 v2, 0x7

    .line 7309
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeBoolSize(IZ)I

    move-result v1

    add-int/2addr v0, v1

    .line 7311
    :cond_4a
    iget-boolean v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$StaEvent$ConfigInfo;->isEphemeral:Z

    if-eqz v1, :cond_55

    const/16 v2, 0x8

    .line 7313
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeBoolSize(IZ)I

    move-result v1

    add-int/2addr v0, v1

    .line 7315
    :cond_55
    iget-boolean v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$StaEvent$ConfigInfo;->hasEverConnected:Z

    if-eqz v1, :cond_60

    const/16 v2, 0x9

    .line 7317
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeBoolSize(IZ)I

    move-result v1

    add-int/2addr v0, v1

    .line 7319
    :cond_60
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$StaEvent$ConfigInfo;->scanRssi:I

    const/16 v2, -0x7f

    if-eq v1, v2, :cond_6d

    const/16 v2, 0xa

    .line 7321
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 7323
    :cond_6d
    iget p0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$StaEvent$ConfigInfo;->scanFreq:I

    const/4 v1, -0x1

    if-eq p0, v1, :cond_79

    const/16 v1, 0xb

    .line 7325
    invoke-static {v1, p0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result p0

    add-int/2addr v0, p0

    :cond_79
    return v0
.end method

.method public writeTo(Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;)V
    .registers 4

    .line 7244
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$StaEvent$ConfigInfo;->allowedKeyManagement:I

    if-eqz v0, :cond_8

    const/4 v1, 0x1

    .line 7245
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeUInt32(II)V

    .line 7247
    :cond_8
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$StaEvent$ConfigInfo;->allowedProtocols:I

    if-eqz v0, :cond_10

    const/4 v1, 0x2

    .line 7248
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeUInt32(II)V

    .line 7250
    :cond_10
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$StaEvent$ConfigInfo;->allowedAuthAlgorithms:I

    if-eqz v0, :cond_18

    const/4 v1, 0x3

    .line 7251
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeUInt32(II)V

    .line 7253
    :cond_18
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$StaEvent$ConfigInfo;->allowedPairwiseCiphers:I

    if-eqz v0, :cond_20

    const/4 v1, 0x4

    .line 7254
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeUInt32(II)V

    .line 7256
    :cond_20
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$StaEvent$ConfigInfo;->allowedGroupCiphers:I

    if-eqz v0, :cond_28

    const/4 v1, 0x5

    .line 7257
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeUInt32(II)V

    .line 7259
    :cond_28
    iget-boolean v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$StaEvent$ConfigInfo;->hiddenSsid:Z

    if-eqz v0, :cond_30

    const/4 v1, 0x6

    .line 7260
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeBool(IZ)V

    .line 7262
    :cond_30
    iget-boolean v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$StaEvent$ConfigInfo;->isPasspoint:Z

    if-eqz v0, :cond_38

    const/4 v1, 0x7

    .line 7263
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeBool(IZ)V

    .line 7265
    :cond_38
    iget-boolean v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$StaEvent$ConfigInfo;->isEphemeral:Z

    if-eqz v0, :cond_41

    const/16 v1, 0x8

    .line 7266
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeBool(IZ)V

    .line 7268
    :cond_41
    iget-boolean v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$StaEvent$ConfigInfo;->hasEverConnected:Z

    if-eqz v0, :cond_4a

    const/16 v1, 0x9

    .line 7269
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeBool(IZ)V

    .line 7271
    :cond_4a
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$StaEvent$ConfigInfo;->scanRssi:I

    const/16 v1, -0x7f

    if-eq v0, v1, :cond_55

    const/16 v1, 0xa

    .line 7272
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 7274
    :cond_55
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$StaEvent$ConfigInfo;->scanFreq:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_5f

    const/16 v1, 0xb

    .line 7275
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 7277
    :cond_5f
    invoke-super {p0, p1}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->writeTo(Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;)V

    return-void
.end method
