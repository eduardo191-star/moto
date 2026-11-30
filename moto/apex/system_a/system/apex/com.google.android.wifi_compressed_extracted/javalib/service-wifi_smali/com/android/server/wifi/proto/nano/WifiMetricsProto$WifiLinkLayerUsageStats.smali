.class public final Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiLinkLayerUsageStats;
.super Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;
.source "WifiMetricsProto.java"


# instance fields
.field public loggingDurationMs:J

.field public radioBackgroundScanTimeMs:J

.field public radioHs20ScanTimeMs:J

.field public radioNanScanTimeMs:J

.field public radioOnTimeMs:J

.field public radioPnoScanTimeMs:J

.field public radioRoamScanTimeMs:J

.field public radioRxTimeMs:J

.field public radioScanTimeMs:J

.field public radioStats:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RadioStats;

.field public radioTxTimeMs:J


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 12956
    invoke-direct {p0}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;-><init>()V

    .line 12957
    invoke-virtual {p0}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiLinkLayerUsageStats;->clear()Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiLinkLayerUsageStats;

    return-void
.end method


# virtual methods
.method public clear()Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiLinkLayerUsageStats;
    .registers 3

    const-wide/16 v0, 0x0

    .line 12961
    iput-wide v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiLinkLayerUsageStats;->loggingDurationMs:J

    .line 12962
    iput-wide v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiLinkLayerUsageStats;->radioOnTimeMs:J

    .line 12963
    iput-wide v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiLinkLayerUsageStats;->radioTxTimeMs:J

    .line 12964
    iput-wide v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiLinkLayerUsageStats;->radioRxTimeMs:J

    .line 12965
    iput-wide v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiLinkLayerUsageStats;->radioScanTimeMs:J

    .line 12966
    iput-wide v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiLinkLayerUsageStats;->radioNanScanTimeMs:J

    .line 12967
    iput-wide v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiLinkLayerUsageStats;->radioBackgroundScanTimeMs:J

    .line 12968
    iput-wide v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiLinkLayerUsageStats;->radioRoamScanTimeMs:J

    .line 12969
    iput-wide v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiLinkLayerUsageStats;->radioPnoScanTimeMs:J

    .line 12970
    iput-wide v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiLinkLayerUsageStats;->radioHs20ScanTimeMs:J

    .line 12971
    invoke-static {}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RadioStats;->emptyArray()[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RadioStats;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiLinkLayerUsageStats;->radioStats:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RadioStats;

    const/4 v0, -0x1

    .line 12972
    iput v0, p0, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->cachedSize:I

    return-object p0
.end method

.method protected computeSerializedSize()I
    .registers 7

    .line 13022
    invoke-super {p0}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->computeSerializedSize()I

    move-result v0

    .line 13023
    iget-wide v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiLinkLayerUsageStats;->loggingDurationMs:J

    const-wide/16 v3, 0x0

    cmp-long v5, v1, v3

    if-eqz v5, :cond_12

    const/4 v5, 0x1

    .line 13025
    invoke-static {v5, v1, v2}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt64Size(IJ)I

    move-result v1

    add-int/2addr v0, v1

    .line 13027
    :cond_12
    iget-wide v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiLinkLayerUsageStats;->radioOnTimeMs:J

    cmp-long v5, v1, v3

    if-eqz v5, :cond_1e

    const/4 v5, 0x2

    .line 13029
    invoke-static {v5, v1, v2}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt64Size(IJ)I

    move-result v1

    add-int/2addr v0, v1

    .line 13031
    :cond_1e
    iget-wide v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiLinkLayerUsageStats;->radioTxTimeMs:J

    cmp-long v5, v1, v3

    if-eqz v5, :cond_2a

    const/4 v5, 0x3

    .line 13033
    invoke-static {v5, v1, v2}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt64Size(IJ)I

    move-result v1

    add-int/2addr v0, v1

    .line 13035
    :cond_2a
    iget-wide v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiLinkLayerUsageStats;->radioRxTimeMs:J

    cmp-long v5, v1, v3

    if-eqz v5, :cond_36

    const/4 v5, 0x4

    .line 13037
    invoke-static {v5, v1, v2}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt64Size(IJ)I

    move-result v1

    add-int/2addr v0, v1

    .line 13039
    :cond_36
    iget-wide v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiLinkLayerUsageStats;->radioScanTimeMs:J

    cmp-long v5, v1, v3

    if-eqz v5, :cond_42

    const/4 v5, 0x5

    .line 13041
    invoke-static {v5, v1, v2}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt64Size(IJ)I

    move-result v1

    add-int/2addr v0, v1

    .line 13043
    :cond_42
    iget-wide v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiLinkLayerUsageStats;->radioNanScanTimeMs:J

    cmp-long v5, v1, v3

    if-eqz v5, :cond_4e

    const/4 v5, 0x6

    .line 13045
    invoke-static {v5, v1, v2}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt64Size(IJ)I

    move-result v1

    add-int/2addr v0, v1

    .line 13047
    :cond_4e
    iget-wide v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiLinkLayerUsageStats;->radioBackgroundScanTimeMs:J

    cmp-long v5, v1, v3

    if-eqz v5, :cond_5a

    const/4 v5, 0x7

    .line 13049
    invoke-static {v5, v1, v2}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt64Size(IJ)I

    move-result v1

    add-int/2addr v0, v1

    .line 13051
    :cond_5a
    iget-wide v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiLinkLayerUsageStats;->radioRoamScanTimeMs:J

    cmp-long v5, v1, v3

    if-eqz v5, :cond_67

    const/16 v5, 0x8

    .line 13053
    invoke-static {v5, v1, v2}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt64Size(IJ)I

    move-result v1

    add-int/2addr v0, v1

    .line 13055
    :cond_67
    iget-wide v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiLinkLayerUsageStats;->radioPnoScanTimeMs:J

    cmp-long v5, v1, v3

    if-eqz v5, :cond_74

    const/16 v5, 0x9

    .line 13057
    invoke-static {v5, v1, v2}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt64Size(IJ)I

    move-result v1

    add-int/2addr v0, v1

    .line 13059
    :cond_74
    iget-wide v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiLinkLayerUsageStats;->radioHs20ScanTimeMs:J

    cmp-long v3, v1, v3

    if-eqz v3, :cond_81

    const/16 v3, 0xa

    .line 13061
    invoke-static {v3, v1, v2}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt64Size(IJ)I

    move-result v1

    add-int/2addr v0, v1

    .line 13063
    :cond_81
    iget-object v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiLinkLayerUsageStats;->radioStats:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RadioStats;

    if-eqz v1, :cond_9c

    array-length v1, v1

    if-lez v1, :cond_9c

    const/4 v1, 0x0

    .line 13064
    :goto_89
    iget-object v2, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiLinkLayerUsageStats;->radioStats:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RadioStats;

    array-length v3, v2

    if-ge v1, v3, :cond_9c

    .line 13065
    aget-object v2, v2, v1

    if-eqz v2, :cond_99

    const/16 v3, 0xb

    .line 13068
    invoke-static {v3, v2}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeMessageSize(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)I

    move-result v2

    add-int/2addr v0, v2

    :cond_99
    add-int/lit8 v1, v1, 0x1

    goto :goto_89

    :cond_9c
    return v0
.end method

.method public writeTo(Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;)V
    .registers 7

    .line 12979
    iget-wide v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiLinkLayerUsageStats;->loggingDurationMs:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-eqz v4, :cond_c

    const/4 v4, 0x1

    .line 12980
    invoke-virtual {p1, v4, v0, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt64(IJ)V

    .line 12982
    :cond_c
    iget-wide v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiLinkLayerUsageStats;->radioOnTimeMs:J

    cmp-long v4, v0, v2

    if-eqz v4, :cond_16

    const/4 v4, 0x2

    .line 12983
    invoke-virtual {p1, v4, v0, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt64(IJ)V

    .line 12985
    :cond_16
    iget-wide v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiLinkLayerUsageStats;->radioTxTimeMs:J

    cmp-long v4, v0, v2

    if-eqz v4, :cond_20

    const/4 v4, 0x3

    .line 12986
    invoke-virtual {p1, v4, v0, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt64(IJ)V

    .line 12988
    :cond_20
    iget-wide v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiLinkLayerUsageStats;->radioRxTimeMs:J

    cmp-long v4, v0, v2

    if-eqz v4, :cond_2a

    const/4 v4, 0x4

    .line 12989
    invoke-virtual {p1, v4, v0, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt64(IJ)V

    .line 12991
    :cond_2a
    iget-wide v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiLinkLayerUsageStats;->radioScanTimeMs:J

    cmp-long v4, v0, v2

    if-eqz v4, :cond_34

    const/4 v4, 0x5

    .line 12992
    invoke-virtual {p1, v4, v0, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt64(IJ)V

    .line 12994
    :cond_34
    iget-wide v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiLinkLayerUsageStats;->radioNanScanTimeMs:J

    cmp-long v4, v0, v2

    if-eqz v4, :cond_3e

    const/4 v4, 0x6

    .line 12995
    invoke-virtual {p1, v4, v0, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt64(IJ)V

    .line 12997
    :cond_3e
    iget-wide v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiLinkLayerUsageStats;->radioBackgroundScanTimeMs:J

    cmp-long v4, v0, v2

    if-eqz v4, :cond_48

    const/4 v4, 0x7

    .line 12998
    invoke-virtual {p1, v4, v0, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt64(IJ)V

    .line 13000
    :cond_48
    iget-wide v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiLinkLayerUsageStats;->radioRoamScanTimeMs:J

    cmp-long v4, v0, v2

    if-eqz v4, :cond_53

    const/16 v4, 0x8

    .line 13001
    invoke-virtual {p1, v4, v0, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt64(IJ)V

    .line 13003
    :cond_53
    iget-wide v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiLinkLayerUsageStats;->radioPnoScanTimeMs:J

    cmp-long v4, v0, v2

    if-eqz v4, :cond_5e

    const/16 v4, 0x9

    .line 13004
    invoke-virtual {p1, v4, v0, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt64(IJ)V

    .line 13006
    :cond_5e
    iget-wide v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiLinkLayerUsageStats;->radioHs20ScanTimeMs:J

    cmp-long v2, v0, v2

    if-eqz v2, :cond_69

    const/16 v2, 0xa

    .line 13007
    invoke-virtual {p1, v2, v0, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt64(IJ)V

    .line 13009
    :cond_69
    iget-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiLinkLayerUsageStats;->radioStats:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RadioStats;

    if-eqz v0, :cond_82

    array-length v0, v0

    if-lez v0, :cond_82

    const/4 v0, 0x0

    .line 13010
    :goto_71
    iget-object v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiLinkLayerUsageStats;->radioStats:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RadioStats;

    array-length v2, v1

    if-ge v0, v2, :cond_82

    .line 13011
    aget-object v1, v1, v0

    if-eqz v1, :cond_7f

    const/16 v2, 0xb

    .line 13013
    invoke-virtual {p1, v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeMessage(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)V

    :cond_7f
    add-int/lit8 v0, v0, 0x1

    goto :goto_71

    .line 13017
    :cond_82
    invoke-super {p0, p1}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->writeTo(Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;)V

    return-void
.end method
