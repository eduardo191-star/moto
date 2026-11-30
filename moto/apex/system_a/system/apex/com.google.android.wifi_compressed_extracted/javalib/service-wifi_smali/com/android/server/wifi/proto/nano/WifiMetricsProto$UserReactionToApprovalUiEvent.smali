.class public final Lcom/android/server/wifi/proto/nano/WifiMetricsProto$UserReactionToApprovalUiEvent;
.super Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;
.source "WifiMetricsProto.java"


# instance fields
.field public userApprovalAppUiReaction:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$UserReactionToApprovalUiEvent$UserReaction;

.field public userApprovalCarrierUiReaction:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$UserReactionToApprovalUiEvent$UserReaction;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 22961
    invoke-direct {p0}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;-><init>()V

    .line 22962
    invoke-virtual {p0}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$UserReactionToApprovalUiEvent;->clear()Lcom/android/server/wifi/proto/nano/WifiMetricsProto$UserReactionToApprovalUiEvent;

    return-void
.end method


# virtual methods
.method public clear()Lcom/android/server/wifi/proto/nano/WifiMetricsProto$UserReactionToApprovalUiEvent;
    .registers 2

    .line 22966
    invoke-static {}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$UserReactionToApprovalUiEvent$UserReaction;->emptyArray()[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$UserReactionToApprovalUiEvent$UserReaction;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$UserReactionToApprovalUiEvent;->userApprovalAppUiReaction:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$UserReactionToApprovalUiEvent$UserReaction;

    .line 22967
    invoke-static {}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$UserReactionToApprovalUiEvent$UserReaction;->emptyArray()[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$UserReactionToApprovalUiEvent$UserReaction;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$UserReactionToApprovalUiEvent;->userApprovalCarrierUiReaction:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$UserReactionToApprovalUiEvent$UserReaction;

    const/4 v0, -0x1

    .line 22968
    iput v0, p0, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->cachedSize:I

    return-object p0
.end method

.method protected computeSerializedSize()I
    .registers 6

    .line 22996
    invoke-super {p0}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->computeSerializedSize()I

    move-result v0

    .line 22997
    iget-object v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$UserReactionToApprovalUiEvent;->userApprovalAppUiReaction:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$UserReactionToApprovalUiEvent$UserReaction;

    const/4 v2, 0x0

    if-eqz v1, :cond_1f

    array-length v1, v1

    if-lez v1, :cond_1f

    move v1, v2

    .line 22998
    :goto_d
    iget-object v3, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$UserReactionToApprovalUiEvent;->userApprovalAppUiReaction:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$UserReactionToApprovalUiEvent$UserReaction;

    array-length v4, v3

    if-ge v1, v4, :cond_1f

    .line 22999
    aget-object v3, v3, v1

    if-eqz v3, :cond_1c

    const/4 v4, 0x1

    .line 23002
    invoke-static {v4, v3}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeMessageSize(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)I

    move-result v3

    add-int/2addr v0, v3

    :cond_1c
    add-int/lit8 v1, v1, 0x1

    goto :goto_d

    .line 23006
    :cond_1f
    iget-object v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$UserReactionToApprovalUiEvent;->userApprovalCarrierUiReaction:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$UserReactionToApprovalUiEvent$UserReaction;

    if-eqz v1, :cond_38

    array-length v1, v1

    if-lez v1, :cond_38

    .line 23007
    :goto_26
    iget-object v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$UserReactionToApprovalUiEvent;->userApprovalCarrierUiReaction:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$UserReactionToApprovalUiEvent$UserReaction;

    array-length v3, v1

    if-ge v2, v3, :cond_38

    .line 23008
    aget-object v1, v1, v2

    if-eqz v1, :cond_35

    const/4 v3, 0x2

    .line 23011
    invoke-static {v3, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeMessageSize(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)I

    move-result v1

    add-int/2addr v0, v1

    :cond_35
    add-int/lit8 v2, v2, 0x1

    goto :goto_26

    :cond_38
    return v0
.end method

.method public writeTo(Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;)V
    .registers 6

    .line 22975
    iget-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$UserReactionToApprovalUiEvent;->userApprovalAppUiReaction:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$UserReactionToApprovalUiEvent$UserReaction;

    const/4 v1, 0x0

    if-eqz v0, :cond_19

    array-length v0, v0

    if-lez v0, :cond_19

    move v0, v1

    .line 22976
    :goto_9
    iget-object v2, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$UserReactionToApprovalUiEvent;->userApprovalAppUiReaction:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$UserReactionToApprovalUiEvent$UserReaction;

    array-length v3, v2

    if-ge v0, v3, :cond_19

    .line 22977
    aget-object v2, v2, v0

    if-eqz v2, :cond_16

    const/4 v3, 0x1

    .line 22979
    invoke-virtual {p1, v3, v2}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeMessage(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)V

    :cond_16
    add-int/lit8 v0, v0, 0x1

    goto :goto_9

    .line 22983
    :cond_19
    iget-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$UserReactionToApprovalUiEvent;->userApprovalCarrierUiReaction:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$UserReactionToApprovalUiEvent$UserReaction;

    if-eqz v0, :cond_30

    array-length v0, v0

    if-lez v0, :cond_30

    .line 22984
    :goto_20
    iget-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$UserReactionToApprovalUiEvent;->userApprovalCarrierUiReaction:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$UserReactionToApprovalUiEvent$UserReaction;

    array-length v2, v0

    if-ge v1, v2, :cond_30

    .line 22985
    aget-object v0, v0, v1

    if-eqz v0, :cond_2d

    const/4 v2, 0x2

    .line 22987
    invoke-virtual {p1, v2, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeMessage(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)V

    :cond_2d
    add-int/lit8 v1, v1, 0x1

    goto :goto_20

    .line 22991
    :cond_30
    invoke-super {p0, p1}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->writeTo(Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;)V

    return-void
.end method
