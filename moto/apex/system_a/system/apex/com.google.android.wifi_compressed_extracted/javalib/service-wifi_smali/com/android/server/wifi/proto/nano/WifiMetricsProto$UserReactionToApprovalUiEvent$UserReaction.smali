.class public final Lcom/android/server/wifi/proto/nano/WifiMetricsProto$UserReactionToApprovalUiEvent$UserReaction;
.super Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;
.source "WifiMetricsProto.java"


# static fields
.field private static volatile _emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$UserReactionToApprovalUiEvent$UserReaction;


# instance fields
.field public isDialog:Z

.field public userAction:I


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 22857
    invoke-direct {p0}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;-><init>()V

    .line 22858
    invoke-virtual {p0}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$UserReactionToApprovalUiEvent$UserReaction;->clear()Lcom/android/server/wifi/proto/nano/WifiMetricsProto$UserReactionToApprovalUiEvent$UserReaction;

    return-void
.end method

.method public static emptyArray()[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$UserReactionToApprovalUiEvent$UserReaction;
    .registers 2

    .line 22840
    sget-object v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$UserReactionToApprovalUiEvent$UserReaction;->_emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$UserReactionToApprovalUiEvent$UserReaction;

    if-nez v0, :cond_17

    .line 22841
    sget-object v0, Lcom/android/wifi/x/com/google/protobuf/nano/InternalNano;->LAZY_INIT_LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 22843
    :try_start_7
    sget-object v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$UserReactionToApprovalUiEvent$UserReaction;->_emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$UserReactionToApprovalUiEvent$UserReaction;

    if-nez v1, :cond_13

    const/4 v1, 0x0

    .line 22844
    new-array v1, v1, [Lcom/android/server/wifi/proto/nano/WifiMetricsProto$UserReactionToApprovalUiEvent$UserReaction;

    sput-object v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$UserReactionToApprovalUiEvent$UserReaction;->_emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$UserReactionToApprovalUiEvent$UserReaction;

    goto :goto_13

    :catchall_11
    move-exception v1

    goto :goto_15

    .line 22846
    :cond_13
    :goto_13
    monitor-exit v0

    goto :goto_17

    :goto_15
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_7 .. :try_end_16} :catchall_11

    throw v1

    .line 22848
    :cond_17
    :goto_17
    sget-object v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$UserReactionToApprovalUiEvent$UserReaction;->_emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$UserReactionToApprovalUiEvent$UserReaction;

    return-object v0
.end method


# virtual methods
.method public clear()Lcom/android/server/wifi/proto/nano/WifiMetricsProto$UserReactionToApprovalUiEvent$UserReaction;
    .registers 2

    const/4 v0, 0x0

    .line 22862
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$UserReactionToApprovalUiEvent$UserReaction;->userAction:I

    .line 22863
    iput-boolean v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$UserReactionToApprovalUiEvent$UserReaction;->isDialog:Z

    const/4 v0, -0x1

    .line 22864
    iput v0, p0, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->cachedSize:I

    return-object p0
.end method

.method protected computeSerializedSize()I
    .registers 4

    .line 22882
    invoke-super {p0}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->computeSerializedSize()I

    move-result v0

    .line 22883
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$UserReactionToApprovalUiEvent$UserReaction;->userAction:I

    if-eqz v1, :cond_e

    const/4 v2, 0x1

    .line 22885
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 22887
    :cond_e
    iget-boolean p0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$UserReactionToApprovalUiEvent$UserReaction;->isDialog:Z

    if-eqz p0, :cond_18

    const/4 v1, 0x2

    .line 22889
    invoke-static {v1, p0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeBoolSize(IZ)I

    move-result p0

    add-int/2addr v0, p0

    :cond_18
    return v0
.end method

.method public writeTo(Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;)V
    .registers 4

    .line 22871
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$UserReactionToApprovalUiEvent$UserReaction;->userAction:I

    if-eqz v0, :cond_8

    const/4 v1, 0x1

    .line 22872
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 22874
    :cond_8
    iget-boolean v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$UserReactionToApprovalUiEvent$UserReaction;->isDialog:Z

    if-eqz v0, :cond_10

    const/4 v1, 0x2

    .line 22875
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeBool(IZ)V

    .line 22877
    :cond_10
    invoke-super {p0, p1}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->writeTo(Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;)V

    return-void
.end method
