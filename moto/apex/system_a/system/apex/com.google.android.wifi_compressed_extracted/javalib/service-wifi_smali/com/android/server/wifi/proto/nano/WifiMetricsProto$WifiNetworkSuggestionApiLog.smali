.class public final Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiNetworkSuggestionApiLog;
.super Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;
.source "WifiMetricsProto.java"


# instance fields
.field public appCountPerType:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiNetworkSuggestionApiLog$SuggestionAppCount;

.field public networkListSizeHistogram:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;

.field public numConnectFailure:I

.field public numConnectSuccess:I

.field public numModification:I

.field public numMultipleSuggestions:I

.field public numPriorityGroups:I

.field public numSavedNetworksWithConfiguredSuggestion:I

.field public userRevokeAppSuggestionPermission:I


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 19737
    invoke-direct {p0}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;-><init>()V

    .line 19738
    invoke-virtual {p0}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiNetworkSuggestionApiLog;->clear()Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiNetworkSuggestionApiLog;

    return-void
.end method


# virtual methods
.method public clear()Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiNetworkSuggestionApiLog;
    .registers 3

    const/4 v0, 0x0

    .line 19742
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiNetworkSuggestionApiLog;->numModification:I

    .line 19743
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiNetworkSuggestionApiLog;->numConnectSuccess:I

    .line 19744
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiNetworkSuggestionApiLog;->numConnectFailure:I

    .line 19745
    invoke-static {}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;->emptyArray()[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;

    move-result-object v1

    iput-object v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiNetworkSuggestionApiLog;->networkListSizeHistogram:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;

    .line 19746
    invoke-static {}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiNetworkSuggestionApiLog$SuggestionAppCount;->emptyArray()[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiNetworkSuggestionApiLog$SuggestionAppCount;

    move-result-object v1

    iput-object v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiNetworkSuggestionApiLog;->appCountPerType:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiNetworkSuggestionApiLog$SuggestionAppCount;

    .line 19747
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiNetworkSuggestionApiLog;->userRevokeAppSuggestionPermission:I

    .line 19748
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiNetworkSuggestionApiLog;->numPriorityGroups:I

    .line 19749
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiNetworkSuggestionApiLog;->numMultipleSuggestions:I

    .line 19750
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiNetworkSuggestionApiLog;->numSavedNetworksWithConfiguredSuggestion:I

    const/4 v0, -0x1

    .line 19751
    iput v0, p0, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->cachedSize:I

    return-object p0
.end method

.method protected computeSerializedSize()I
    .registers 6

    .line 19800
    invoke-super {p0}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->computeSerializedSize()I

    move-result v0

    .line 19801
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiNetworkSuggestionApiLog;->numModification:I

    if-eqz v1, :cond_e

    const/4 v2, 0x1

    .line 19803
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 19805
    :cond_e
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiNetworkSuggestionApiLog;->numConnectSuccess:I

    if-eqz v1, :cond_18

    const/4 v2, 0x2

    .line 19807
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 19809
    :cond_18
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiNetworkSuggestionApiLog;->numConnectFailure:I

    if-eqz v1, :cond_22

    const/4 v2, 0x3

    .line 19811
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 19813
    :cond_22
    iget-object v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiNetworkSuggestionApiLog;->networkListSizeHistogram:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;

    const/4 v2, 0x0

    if-eqz v1, :cond_3d

    array-length v1, v1

    if-lez v1, :cond_3d

    move v1, v2

    .line 19814
    :goto_2b
    iget-object v3, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiNetworkSuggestionApiLog;->networkListSizeHistogram:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;

    array-length v4, v3

    if-ge v1, v4, :cond_3d

    .line 19815
    aget-object v3, v3, v1

    if-eqz v3, :cond_3a

    const/4 v4, 0x4

    .line 19818
    invoke-static {v4, v3}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeMessageSize(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)I

    move-result v3

    add-int/2addr v0, v3

    :cond_3a
    add-int/lit8 v1, v1, 0x1

    goto :goto_2b

    .line 19822
    :cond_3d
    iget-object v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiNetworkSuggestionApiLog;->appCountPerType:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiNetworkSuggestionApiLog$SuggestionAppCount;

    if-eqz v1, :cond_56

    array-length v1, v1

    if-lez v1, :cond_56

    .line 19823
    :goto_44
    iget-object v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiNetworkSuggestionApiLog;->appCountPerType:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiNetworkSuggestionApiLog$SuggestionAppCount;

    array-length v3, v1

    if-ge v2, v3, :cond_56

    .line 19824
    aget-object v1, v1, v2

    if-eqz v1, :cond_53

    const/4 v3, 0x5

    .line 19827
    invoke-static {v3, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeMessageSize(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)I

    move-result v1

    add-int/2addr v0, v1

    :cond_53
    add-int/lit8 v2, v2, 0x1

    goto :goto_44

    .line 19831
    :cond_56
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiNetworkSuggestionApiLog;->userRevokeAppSuggestionPermission:I

    if-eqz v1, :cond_60

    const/4 v2, 0x6

    .line 19833
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 19835
    :cond_60
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiNetworkSuggestionApiLog;->numPriorityGroups:I

    if-eqz v1, :cond_6a

    const/4 v2, 0x7

    .line 19837
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 19839
    :cond_6a
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiNetworkSuggestionApiLog;->numMultipleSuggestions:I

    if-eqz v1, :cond_75

    const/16 v2, 0x8

    .line 19841
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 19843
    :cond_75
    iget p0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiNetworkSuggestionApiLog;->numSavedNetworksWithConfiguredSuggestion:I

    if-eqz p0, :cond_80

    const/16 v1, 0x9

    .line 19845
    invoke-static {v1, p0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result p0

    add-int/2addr v0, p0

    :cond_80
    return v0
.end method

.method public writeTo(Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;)V
    .registers 6

    .line 19758
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiNetworkSuggestionApiLog;->numModification:I

    if-eqz v0, :cond_8

    const/4 v1, 0x1

    .line 19759
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 19761
    :cond_8
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiNetworkSuggestionApiLog;->numConnectSuccess:I

    if-eqz v0, :cond_10

    const/4 v1, 0x2

    .line 19762
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 19764
    :cond_10
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiNetworkSuggestionApiLog;->numConnectFailure:I

    if-eqz v0, :cond_18

    const/4 v1, 0x3

    .line 19765
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 19767
    :cond_18
    iget-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiNetworkSuggestionApiLog;->networkListSizeHistogram:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;

    const/4 v1, 0x0

    if-eqz v0, :cond_31

    array-length v0, v0

    if-lez v0, :cond_31

    move v0, v1

    .line 19768
    :goto_21
    iget-object v2, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiNetworkSuggestionApiLog;->networkListSizeHistogram:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;

    array-length v3, v2

    if-ge v0, v3, :cond_31

    .line 19769
    aget-object v2, v2, v0

    if-eqz v2, :cond_2e

    const/4 v3, 0x4

    .line 19771
    invoke-virtual {p1, v3, v2}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeMessage(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)V

    :cond_2e
    add-int/lit8 v0, v0, 0x1

    goto :goto_21

    .line 19775
    :cond_31
    iget-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiNetworkSuggestionApiLog;->appCountPerType:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiNetworkSuggestionApiLog$SuggestionAppCount;

    if-eqz v0, :cond_48

    array-length v0, v0

    if-lez v0, :cond_48

    .line 19776
    :goto_38
    iget-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiNetworkSuggestionApiLog;->appCountPerType:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiNetworkSuggestionApiLog$SuggestionAppCount;

    array-length v2, v0

    if-ge v1, v2, :cond_48

    .line 19777
    aget-object v0, v0, v1

    if-eqz v0, :cond_45

    const/4 v2, 0x5

    .line 19779
    invoke-virtual {p1, v2, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeMessage(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)V

    :cond_45
    add-int/lit8 v1, v1, 0x1

    goto :goto_38

    .line 19783
    :cond_48
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiNetworkSuggestionApiLog;->userRevokeAppSuggestionPermission:I

    if-eqz v0, :cond_50

    const/4 v1, 0x6

    .line 19784
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 19786
    :cond_50
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiNetworkSuggestionApiLog;->numPriorityGroups:I

    if-eqz v0, :cond_58

    const/4 v1, 0x7

    .line 19787
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 19789
    :cond_58
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiNetworkSuggestionApiLog;->numMultipleSuggestions:I

    if-eqz v0, :cond_61

    const/16 v1, 0x8

    .line 19790
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 19792
    :cond_61
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiNetworkSuggestionApiLog;->numSavedNetworksWithConfiguredSuggestion:I

    if-eqz v0, :cond_6a

    const/16 v1, 0x9

    .line 19793
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 19795
    :cond_6a
    invoke-super {p0, p1}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->writeTo(Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;)V

    return-void
.end method
