.class public final Lcom/android/server/wifi/proto/nano/WifiMetricsProto$FirstConnectAfterBootStats;
.super Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;
.source "WifiMetricsProto.java"


# instance fields
.field public firstL2Connection:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$FirstConnectAfterBootStats$Attempt;

.field public firstL3Connection:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$FirstConnectAfterBootStats$Attempt;

.field public firstNetworkSelection:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$FirstConnectAfterBootStats$Attempt;

.field public wifiEnabledAtBoot:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$FirstConnectAfterBootStats$Attempt;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 23331
    invoke-direct {p0}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;-><init>()V

    .line 23332
    invoke-virtual {p0}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$FirstConnectAfterBootStats;->clear()Lcom/android/server/wifi/proto/nano/WifiMetricsProto$FirstConnectAfterBootStats;

    return-void
.end method


# virtual methods
.method public clear()Lcom/android/server/wifi/proto/nano/WifiMetricsProto$FirstConnectAfterBootStats;
    .registers 2

    const/4 v0, 0x0

    .line 23336
    iput-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$FirstConnectAfterBootStats;->wifiEnabledAtBoot:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$FirstConnectAfterBootStats$Attempt;

    .line 23337
    iput-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$FirstConnectAfterBootStats;->firstNetworkSelection:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$FirstConnectAfterBootStats$Attempt;

    .line 23338
    iput-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$FirstConnectAfterBootStats;->firstL2Connection:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$FirstConnectAfterBootStats$Attempt;

    .line 23339
    iput-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$FirstConnectAfterBootStats;->firstL3Connection:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$FirstConnectAfterBootStats$Attempt;

    const/4 v0, -0x1

    .line 23340
    iput v0, p0, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->cachedSize:I

    return-object p0
.end method

.method protected computeSerializedSize()I
    .registers 4

    .line 23364
    invoke-super {p0}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->computeSerializedSize()I

    move-result v0

    .line 23365
    iget-object v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$FirstConnectAfterBootStats;->wifiEnabledAtBoot:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$FirstConnectAfterBootStats$Attempt;

    if-eqz v1, :cond_e

    const/4 v2, 0x1

    .line 23367
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeMessageSize(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)I

    move-result v1

    add-int/2addr v0, v1

    .line 23369
    :cond_e
    iget-object v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$FirstConnectAfterBootStats;->firstNetworkSelection:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$FirstConnectAfterBootStats$Attempt;

    if-eqz v1, :cond_18

    const/4 v2, 0x2

    .line 23371
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeMessageSize(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)I

    move-result v1

    add-int/2addr v0, v1

    .line 23373
    :cond_18
    iget-object v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$FirstConnectAfterBootStats;->firstL2Connection:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$FirstConnectAfterBootStats$Attempt;

    if-eqz v1, :cond_22

    const/4 v2, 0x3

    .line 23375
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeMessageSize(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)I

    move-result v1

    add-int/2addr v0, v1

    .line 23377
    :cond_22
    iget-object p0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$FirstConnectAfterBootStats;->firstL3Connection:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$FirstConnectAfterBootStats$Attempt;

    if-eqz p0, :cond_2c

    const/4 v1, 0x4

    .line 23379
    invoke-static {v1, p0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeMessageSize(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)I

    move-result p0

    add-int/2addr v0, p0

    :cond_2c
    return v0
.end method

.method public writeTo(Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;)V
    .registers 4

    .line 23347
    iget-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$FirstConnectAfterBootStats;->wifiEnabledAtBoot:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$FirstConnectAfterBootStats$Attempt;

    if-eqz v0, :cond_8

    const/4 v1, 0x1

    .line 23348
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeMessage(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)V

    .line 23350
    :cond_8
    iget-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$FirstConnectAfterBootStats;->firstNetworkSelection:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$FirstConnectAfterBootStats$Attempt;

    if-eqz v0, :cond_10

    const/4 v1, 0x2

    .line 23351
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeMessage(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)V

    .line 23353
    :cond_10
    iget-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$FirstConnectAfterBootStats;->firstL2Connection:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$FirstConnectAfterBootStats$Attempt;

    if-eqz v0, :cond_18

    const/4 v1, 0x3

    .line 23354
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeMessage(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)V

    .line 23356
    :cond_18
    iget-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$FirstConnectAfterBootStats;->firstL3Connection:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$FirstConnectAfterBootStats$Attempt;

    if-eqz v0, :cond_20

    const/4 v1, 0x4

    .line 23357
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeMessage(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)V

    .line 23359
    :cond_20
    invoke-super {p0, p1}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->writeTo(Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;)V

    return-void
.end method
