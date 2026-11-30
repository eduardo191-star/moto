.class final Lcom/android/server/wifi/WifiHealthMonitor$WifiSystemInfoStats;
.super Lcom/android/server/wifi/WifiScoreCard$MemoryStoreAccessBase;
.source "WifiHealthMonitor.java"


# instance fields
.field private mChanged:Z

.field private mCurrScanStats:Lcom/android/server/wifi/WifiHealthMonitor$ScanStats;

.field private mCurrSoftwareBuildInfo:Lcom/android/server/wifi/WifiHealthMonitor$WifiSoftwareBuildInfo;

.field private mMobilityState:I

.field private mPrevScanStats:Lcom/android/server/wifi/WifiHealthMonitor$ScanStats;

.field private mPrevSoftwareBuildInfo:Lcom/android/server/wifi/WifiHealthMonitor$WifiSoftwareBuildInfo;

.field private mScanFailure:I

.field final synthetic this$0:Lcom/android/server/wifi/WifiHealthMonitor;


# direct methods
.method public static synthetic $r8$lambda$NKuZJGR1B2pRYgW47DE47mvJM3Y(Lcom/android/server/wifi/WifiHealthMonitor$WifiSystemInfoStats;[B)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiHealthMonitor$WifiSystemInfoStats;->lambda$readFromMemory$0([B)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mfinishPendingRead(Lcom/android/server/wifi/WifiHealthMonitor$WifiSystemInfoStats;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/WifiHealthMonitor$WifiSystemInfoStats;->finishPendingRead()V

    return-void
.end method

.method constructor <init>(Lcom/android/server/wifi/WifiHealthMonitor;Ljava/lang/String;)V
    .registers 5

    .line 754
    iput-object p1, p0, Lcom/android/server/wifi/WifiHealthMonitor$WifiSystemInfoStats;->this$0:Lcom/android/server/wifi/WifiHealthMonitor;

    .line 755
    const-string v0, "02:00:00:00:00:00"

    .line 756
    invoke-static {v0}, Landroid/net/MacAddress;->fromString(Ljava/lang/String;)Landroid/net/MacAddress;

    move-result-object v0

    .line 755
    const-string v1, ""

    invoke-static {v1, v0, p2}, Lcom/android/server/wifi/WifiScoreCard;->computeHashLong(Ljava/lang/String;Landroid/net/MacAddress;Ljava/lang/String;)J

    move-result-wide v0

    invoke-direct {p0, v0, v1}, Lcom/android/server/wifi/WifiScoreCard$MemoryStoreAccessBase;-><init>(J)V

    .line 749
    new-instance p2, Lcom/android/server/wifi/WifiHealthMonitor$ScanStats;

    invoke-direct {p2, p1}, Lcom/android/server/wifi/WifiHealthMonitor$ScanStats;-><init>(Lcom/android/server/wifi/WifiHealthMonitor;)V

    iput-object p2, p0, Lcom/android/server/wifi/WifiHealthMonitor$WifiSystemInfoStats;->mCurrScanStats:Lcom/android/server/wifi/WifiHealthMonitor$ScanStats;

    .line 750
    new-instance p2, Lcom/android/server/wifi/WifiHealthMonitor$ScanStats;

    invoke-direct {p2, p1}, Lcom/android/server/wifi/WifiHealthMonitor$ScanStats;-><init>(Lcom/android/server/wifi/WifiHealthMonitor;)V

    iput-object p2, p0, Lcom/android/server/wifi/WifiHealthMonitor$WifiSystemInfoStats;->mPrevScanStats:Lcom/android/server/wifi/WifiHealthMonitor$ScanStats;

    const/4 p1, 0x0

    .line 753
    iput-boolean p1, p0, Lcom/android/server/wifi/WifiHealthMonitor$WifiSystemInfoStats;->mChanged:Z

    return-void
.end method

.method private finishPendingRead()V
    .registers 3

    .line 825
    invoke-virtual {p0}, Lcom/android/server/wifi/WifiScoreCard$MemoryStoreAccessBase;->finishPendingReadBytes()[B

    move-result-object v0

    if-nez v0, :cond_e

    .line 827
    iget-object p0, p0, Lcom/android/server/wifi/WifiHealthMonitor$WifiSystemInfoStats;->this$0:Lcom/android/server/wifi/WifiHealthMonitor;

    const-string v0, "Fail to read systemInfoStats from memory"

    invoke-static {p0, v0}, Lcom/android/server/wifi/WifiHealthMonitor;->-$$Nest$mlogd(Lcom/android/server/wifi/WifiHealthMonitor;Ljava/lang/String;)V

    return-void

    .line 832
    :cond_e
    :try_start_e
    invoke-static {v0}, Lcom/android/server/wifi/proto/WifiScoreCardProto$SystemInfoStats;->parseFrom([B)Lcom/android/server/wifi/proto/WifiScoreCardProto$SystemInfoStats;

    move-result-object v0
    :try_end_12
    .catch Lcom/android/wifi/x/com/google/protobuf/InvalidProtocolBufferException; {:try_start_e .. :try_end_12} :catch_16

    .line 837
    invoke-direct {p0, v0}, Lcom/android/server/wifi/WifiHealthMonitor$WifiSystemInfoStats;->readFromMemory(Lcom/android/server/wifi/proto/WifiScoreCardProto$SystemInfoStats;)V

    return-void

    :catch_16
    move-exception p0

    .line 834
    const-string v0, "WifiHealthMonitor"

    const-string v1, "Failed to deserialize"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method private synthetic lambda$readFromMemory$0([B)V
    .registers 2

    .line 817
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiScoreCard$MemoryStoreAccessBase;->readBackListener([B)V

    return-void
.end method

.method private readFromMemory(Lcom/android/server/wifi/proto/WifiScoreCardProto$SystemInfoStats;)V
    .registers 4

    .line 841
    invoke-virtual {p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$SystemInfoStats;->hasCurrSoftwareBuildInfo()Z

    move-result v0

    if-eqz v0, :cond_10

    .line 843
    invoke-virtual {p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$SystemInfoStats;->getCurrSoftwareBuildInfo()Lcom/android/server/wifi/proto/WifiScoreCardProto$SoftwareBuildInfo;

    move-result-object v0

    .line 842
    invoke-virtual {p0, v0}, Lcom/android/server/wifi/WifiHealthMonitor$WifiSystemInfoStats;->fromSoftwareBuildInfo(Lcom/android/server/wifi/proto/WifiScoreCardProto$SoftwareBuildInfo;)Lcom/android/server/wifi/WifiHealthMonitor$WifiSoftwareBuildInfo;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/wifi/WifiHealthMonitor$WifiSystemInfoStats;->mCurrSoftwareBuildInfo:Lcom/android/server/wifi/WifiHealthMonitor$WifiSoftwareBuildInfo;

    .line 845
    :cond_10
    invoke-virtual {p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$SystemInfoStats;->hasPrevSoftwareBuildInfo()Z

    move-result v0

    if-eqz v0, :cond_20

    .line 847
    invoke-virtual {p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$SystemInfoStats;->getPrevSoftwareBuildInfo()Lcom/android/server/wifi/proto/WifiScoreCardProto$SoftwareBuildInfo;

    move-result-object v0

    .line 846
    invoke-virtual {p0, v0}, Lcom/android/server/wifi/WifiHealthMonitor$WifiSystemInfoStats;->fromSoftwareBuildInfo(Lcom/android/server/wifi/proto/WifiScoreCardProto$SoftwareBuildInfo;)Lcom/android/server/wifi/WifiHealthMonitor$WifiSoftwareBuildInfo;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/wifi/WifiHealthMonitor$WifiSystemInfoStats;->mPrevSoftwareBuildInfo:Lcom/android/server/wifi/WifiHealthMonitor$WifiSoftwareBuildInfo;

    .line 849
    :cond_20
    invoke-virtual {p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$SystemInfoStats;->hasNumBssidLastScan2G()Z

    move-result v0

    if-eqz v0, :cond_2f

    .line 850
    iget-object v0, p0, Lcom/android/server/wifi/WifiHealthMonitor$WifiSystemInfoStats;->mPrevScanStats:Lcom/android/server/wifi/WifiHealthMonitor$ScanStats;

    invoke-virtual {p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$SystemInfoStats;->getNumBssidLastScan2G()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/WifiHealthMonitor$ScanStats;->setNumBssidLastScan2g(I)V

    .line 852
    :cond_2f
    invoke-virtual {p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$SystemInfoStats;->hasNumBssidLastScanAbove2G()Z

    move-result v0

    if-eqz v0, :cond_3e

    .line 853
    iget-object v0, p0, Lcom/android/server/wifi/WifiHealthMonitor$WifiSystemInfoStats;->mPrevScanStats:Lcom/android/server/wifi/WifiHealthMonitor$ScanStats;

    .line 854
    invoke-virtual {p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$SystemInfoStats;->getNumBssidLastScanAbove2G()I

    move-result v1

    .line 853
    invoke-virtual {v0, v1}, Lcom/android/server/wifi/WifiHealthMonitor$ScanStats;->setNumBssidLastScanAbove2g(I)V

    .line 856
    :cond_3e
    invoke-virtual {p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$SystemInfoStats;->hasLastScanTimeMs()Z

    move-result v0

    if-eqz v0, :cond_4d

    .line 857
    iget-object p0, p0, Lcom/android/server/wifi/WifiHealthMonitor$WifiSystemInfoStats;->mPrevScanStats:Lcom/android/server/wifi/WifiHealthMonitor$ScanStats;

    invoke-virtual {p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$SystemInfoStats;->getLastScanTimeMs()J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Lcom/android/server/wifi/WifiHealthMonitor$ScanStats;->setLastScanTimeMs(J)V

    :cond_4d
    return-void
.end method

.method private toSoftwareBuildInfo(Lcom/android/server/wifi/WifiHealthMonitor$WifiSoftwareBuildInfo;)Lcom/android/server/wifi/proto/WifiScoreCardProto$SoftwareBuildInfo;
    .registers 4

    .line 884
    invoke-static {}, Lcom/android/server/wifi/proto/WifiScoreCardProto$SoftwareBuildInfo;->newBuilder()Lcom/android/server/wifi/proto/WifiScoreCardProto$SoftwareBuildInfo$Builder;

    move-result-object p0

    .line 885
    invoke-virtual {p1}, Lcom/android/server/wifi/WifiHealthMonitor$WifiSoftwareBuildInfo;->getOsBuildVersion()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/server/wifi/proto/WifiScoreCardProto$SoftwareBuildInfo$Builder;->setOsBuildVersion(Ljava/lang/String;)Lcom/android/server/wifi/proto/WifiScoreCardProto$SoftwareBuildInfo$Builder;

    .line 886
    invoke-virtual {p1}, Lcom/android/server/wifi/WifiHealthMonitor$WifiSoftwareBuildInfo;->getWifiStackVersion()J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$SoftwareBuildInfo$Builder;->setWifiStackVersion(J)Lcom/android/server/wifi/proto/WifiScoreCardProto$SoftwareBuildInfo$Builder;

    .line 887
    invoke-virtual {p1}, Lcom/android/server/wifi/WifiHealthMonitor$WifiSoftwareBuildInfo;->getWifiDriverVersion()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/server/wifi/proto/WifiScoreCardProto$SoftwareBuildInfo$Builder;->setWifiDriverVersion(Ljava/lang/String;)Lcom/android/server/wifi/proto/WifiScoreCardProto$SoftwareBuildInfo$Builder;

    .line 888
    invoke-virtual {p1}, Lcom/android/server/wifi/WifiHealthMonitor$WifiSoftwareBuildInfo;->getWifiFirmwareVersion()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$SoftwareBuildInfo$Builder;->setWifiFirmwareVersion(Ljava/lang/String;)Lcom/android/server/wifi/proto/WifiScoreCardProto$SoftwareBuildInfo$Builder;

    .line 889
    invoke-virtual {p0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;

    move-result-object p0

    check-cast p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$SoftwareBuildInfo;

    return-object p0
.end method


# virtual methods
.method clearAll()V
    .registers 2

    const/4 v0, 0x0

    .line 785
    iput-object v0, p0, Lcom/android/server/wifi/WifiHealthMonitor$WifiSystemInfoStats;->mCurrSoftwareBuildInfo:Lcom/android/server/wifi/WifiHealthMonitor$WifiSoftwareBuildInfo;

    .line 786
    iput-object v0, p0, Lcom/android/server/wifi/WifiHealthMonitor$WifiSystemInfoStats;->mPrevSoftwareBuildInfo:Lcom/android/server/wifi/WifiHealthMonitor$WifiSoftwareBuildInfo;

    .line 787
    iget-object v0, p0, Lcom/android/server/wifi/WifiHealthMonitor$WifiSystemInfoStats;->mCurrScanStats:Lcom/android/server/wifi/WifiHealthMonitor$ScanStats;

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiHealthMonitor$ScanStats;->clear()V

    .line 788
    iget-object v0, p0, Lcom/android/server/wifi/WifiHealthMonitor$WifiSystemInfoStats;->mPrevScanStats:Lcom/android/server/wifi/WifiHealthMonitor$ScanStats;

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiHealthMonitor$ScanStats;->clear()V

    const/4 v0, 0x1

    .line 789
    iput-boolean v0, p0, Lcom/android/server/wifi/WifiHealthMonitor$WifiSystemInfoStats;->mChanged:Z

    return-void
.end method

.method detectSwBuildChange(Lcom/android/server/wifi/WifiHealthMonitor$WifiSoftwareBuildInfo;)Z
    .registers 5

    .line 799
    iget-object v0, p0, Lcom/android/server/wifi/WifiHealthMonitor$WifiSystemInfoStats;->mCurrSoftwareBuildInfo:Lcom/android/server/wifi/WifiHealthMonitor$WifiSoftwareBuildInfo;

    if-nez v0, :cond_6

    const/4 p0, 0x0

    return p0

    .line 803
    :cond_6
    iget-object v0, p0, Lcom/android/server/wifi/WifiHealthMonitor$WifiSystemInfoStats;->this$0:Lcom/android/server/wifi/WifiHealthMonitor;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, " from Memory: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/android/server/wifi/WifiHealthMonitor$WifiSystemInfoStats;->mCurrSoftwareBuildInfo:Lcom/android/server/wifi/WifiHealthMonitor$WifiSoftwareBuildInfo;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/android/server/wifi/WifiHealthMonitor;->-$$Nest$mlogd(Lcom/android/server/wifi/WifiHealthMonitor;Ljava/lang/String;)V

    .line 804
    iget-object v0, p0, Lcom/android/server/wifi/WifiHealthMonitor$WifiSystemInfoStats;->this$0:Lcom/android/server/wifi/WifiHealthMonitor;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, " from SW: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/android/server/wifi/WifiHealthMonitor;->-$$Nest$mlogd(Lcom/android/server/wifi/WifiHealthMonitor;Ljava/lang/String;)V

    .line 805
    iget-object p0, p0, Lcom/android/server/wifi/WifiHealthMonitor$WifiSystemInfoStats;->mCurrSoftwareBuildInfo:Lcom/android/server/wifi/WifiHealthMonitor$WifiSoftwareBuildInfo;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiHealthMonitor$WifiSoftwareBuildInfo;->equals(Ljava/lang/Object;)Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method fromSoftwareBuildInfo(Lcom/android/server/wifi/proto/WifiScoreCardProto$SoftwareBuildInfo;)Lcom/android/server/wifi/WifiHealthMonitor$WifiSoftwareBuildInfo;
    .registers 11

    .line 894
    invoke-virtual {p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$SoftwareBuildInfo;->hasOsBuildVersion()Z

    move-result v0

    const-string v1, "NA"

    if-eqz v0, :cond_e

    .line 895
    invoke-virtual {p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$SoftwareBuildInfo;->getOsBuildVersion()Ljava/lang/String;

    move-result-object v0

    move-object v4, v0

    goto :goto_f

    :cond_e
    move-object v4, v1

    .line 896
    :goto_f
    invoke-virtual {p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$SoftwareBuildInfo;->hasWifiStackVersion()Z

    move-result v0

    if-eqz v0, :cond_1b

    .line 897
    invoke-virtual {p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$SoftwareBuildInfo;->getWifiStackVersion()J

    move-result-wide v2

    :goto_19
    move-wide v5, v2

    goto :goto_1e

    :cond_1b
    const-wide/16 v2, 0x0

    goto :goto_19

    .line 898
    :goto_1e
    invoke-virtual {p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$SoftwareBuildInfo;->hasWifiDriverVersion()Z

    move-result v0

    if-eqz v0, :cond_2a

    .line 899
    invoke-virtual {p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$SoftwareBuildInfo;->getWifiDriverVersion()Ljava/lang/String;

    move-result-object v0

    move-object v7, v0

    goto :goto_2b

    :cond_2a
    move-object v7, v1

    .line 900
    :goto_2b
    invoke-virtual {p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$SoftwareBuildInfo;->hasWifiFirmwareVersion()Z

    move-result v0

    if-eqz v0, :cond_35

    .line 901
    invoke-virtual {p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$SoftwareBuildInfo;->getWifiFirmwareVersion()Ljava/lang/String;

    move-result-object v1

    :cond_35
    move-object v8, v1

    .line 902
    new-instance v2, Lcom/android/server/wifi/WifiHealthMonitor$WifiSoftwareBuildInfo;

    iget-object v3, p0, Lcom/android/server/wifi/WifiHealthMonitor$WifiSystemInfoStats;->this$0:Lcom/android/server/wifi/WifiHealthMonitor;

    invoke-direct/range {v2 .. v8}, Lcom/android/server/wifi/WifiHealthMonitor$WifiSoftwareBuildInfo;-><init>(Lcom/android/server/wifi/WifiHealthMonitor;Ljava/lang/String;JLjava/lang/String;Ljava/lang/String;)V

    return-object v2
.end method

.method getCurrScanStats()Lcom/android/server/wifi/WifiHealthMonitor$ScanStats;
    .registers 1

    .line 760
    iget-object p0, p0, Lcom/android/server/wifi/WifiHealthMonitor$WifiSystemInfoStats;->mCurrScanStats:Lcom/android/server/wifi/WifiHealthMonitor$ScanStats;

    return-object p0
.end method

.method getCurrSoftwareBuildInfo()Lcom/android/server/wifi/WifiHealthMonitor$WifiSoftwareBuildInfo;
    .registers 1

    .line 777
    iget-object p0, p0, Lcom/android/server/wifi/WifiHealthMonitor$WifiSystemInfoStats;->mCurrSoftwareBuildInfo:Lcom/android/server/wifi/WifiHealthMonitor$WifiSoftwareBuildInfo;

    return-object p0
.end method

.method getScanFailure()I
    .registers 1

    .line 948
    iget p0, p0, Lcom/android/server/wifi/WifiHealthMonitor$WifiSystemInfoStats;->mScanFailure:I

    return p0
.end method

.method postBootAbnormalScanDetection(Lcom/android/server/wifi/WifiHealthMonitor$ScanStats;)V
    .registers 13

    .line 914
    iget-object v0, p0, Lcom/android/server/wifi/WifiHealthMonitor$WifiSystemInfoStats;->mPrevScanStats:Lcom/android/server/wifi/WifiHealthMonitor$ScanStats;

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiHealthMonitor$ScanStats;->getLastScanTimeMs()J

    move-result-wide v0

    .line 915
    invoke-virtual {p1}, Lcom/android/server/wifi/WifiHealthMonitor$ScanStats;->getLastScanTimeMs()J

    move-result-wide v2

    .line 916
    iget-object v4, p0, Lcom/android/server/wifi/WifiHealthMonitor$WifiSystemInfoStats;->this$0:Lcom/android/server/wifi/WifiHealthMonitor;

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, " preBootScanTimeMs: "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Lcom/android/server/wifi/WifiHealthMonitor;->-$$Nest$mlogd(Lcom/android/server/wifi/WifiHealthMonitor;Ljava/lang/String;)V

    .line 917
    iget-object v4, p0, Lcom/android/server/wifi/WifiHealthMonitor$WifiSystemInfoStats;->this$0:Lcom/android/server/wifi/WifiHealthMonitor;

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, " postBootScanTimeMs: "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Lcom/android/server/wifi/WifiHealthMonitor;->-$$Nest$mlogd(Lcom/android/server/wifi/WifiHealthMonitor;Ljava/lang/String;)V

    .line 918
    iget-object v4, p0, Lcom/android/server/wifi/WifiHealthMonitor$WifiSystemInfoStats;->mPrevScanStats:Lcom/android/server/wifi/WifiHealthMonitor$ScanStats;

    invoke-virtual {v4}, Lcom/android/server/wifi/WifiHealthMonitor$ScanStats;->getNumBssidLastScan2g()I

    move-result v4

    .line 919
    iget-object v5, p0, Lcom/android/server/wifi/WifiHealthMonitor$WifiSystemInfoStats;->mPrevScanStats:Lcom/android/server/wifi/WifiHealthMonitor$ScanStats;

    invoke-virtual {v5}, Lcom/android/server/wifi/WifiHealthMonitor$ScanStats;->getNumBssidLastScanAbove2g()I

    move-result v5

    .line 920
    invoke-virtual {p1}, Lcom/android/server/wifi/WifiHealthMonitor$ScanStats;->getNumBssidLastScan2g()I

    move-result v6

    .line 921
    invoke-virtual {p1}, Lcom/android/server/wifi/WifiHealthMonitor$ScanStats;->getNumBssidLastScanAbove2g()I

    move-result p1

    .line 922
    iget-object v7, p0, Lcom/android/server/wifi/WifiHealthMonitor$WifiSystemInfoStats;->this$0:Lcom/android/server/wifi/WifiHealthMonitor;

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, " preBootScan 2G count: "

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v9, ", Above2G count: "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Lcom/android/server/wifi/WifiHealthMonitor;->-$$Nest$mlogd(Lcom/android/server/wifi/WifiHealthMonitor;Ljava/lang/String;)V

    .line 924
    iget-object v7, p0, Lcom/android/server/wifi/WifiHealthMonitor$WifiSystemInfoStats;->this$0:Lcom/android/server/wifi/WifiHealthMonitor;

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v10, " postBootScan 2G count: "

    invoke-direct {v8, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Lcom/android/server/wifi/WifiHealthMonitor;->-$$Nest$mlogd(Lcom/android/server/wifi/WifiHealthMonitor;Ljava/lang/String;)V

    const/4 v7, 0x0

    .line 926
    iput v7, p0, Lcom/android/server/wifi/WifiHealthMonitor$WifiSystemInfoStats;->mScanFailure:I

    const-wide/16 v7, -0x1

    cmp-long v9, v2, v7

    if-eqz v9, :cond_b4

    cmp-long v7, v0, v7

    if-nez v7, :cond_86

    goto :goto_b4

    :cond_86
    sub-long/2addr v2, v0

    const-wide/32 v0, 0xea60

    cmp-long v0, v2, v0

    if-lez v0, :cond_8f

    goto :goto_b4

    :cond_8f
    const/4 v0, 0x2

    if-nez v4, :cond_97

    if-lt v6, v0, :cond_97

    const/4 v1, 0x1

    .line 932
    iput v1, p0, Lcom/android/server/wifi/WifiHealthMonitor$WifiSystemInfoStats;->mScanFailure:I

    :cond_97
    if-nez v5, :cond_a0

    if-lt p1, v0, :cond_a0

    .line 936
    iget v1, p0, Lcom/android/server/wifi/WifiHealthMonitor$WifiSystemInfoStats;->mScanFailure:I

    add-int/2addr v1, v0

    iput v1, p0, Lcom/android/server/wifi/WifiHealthMonitor$WifiSystemInfoStats;->mScanFailure:I

    :cond_a0
    if-nez v6, :cond_aa

    if-lt v4, v0, :cond_aa

    .line 939
    iget v1, p0, Lcom/android/server/wifi/WifiHealthMonitor$WifiSystemInfoStats;->mScanFailure:I

    add-int/lit8 v1, v1, 0x4

    iput v1, p0, Lcom/android/server/wifi/WifiHealthMonitor$WifiSystemInfoStats;->mScanFailure:I

    :cond_aa
    if-nez p1, :cond_b4

    if-lt v5, v0, :cond_b4

    .line 943
    iget p1, p0, Lcom/android/server/wifi/WifiHealthMonitor$WifiSystemInfoStats;->mScanFailure:I

    add-int/lit8 p1, p1, 0x8

    iput p1, p0, Lcom/android/server/wifi/WifiHealthMonitor$WifiSystemInfoStats;->mScanFailure:I

    :cond_b4
    :goto_b4
    return-void
.end method

.method readFromMemory()V
    .registers 4

    .line 815
    iget-object v0, p0, Lcom/android/server/wifi/WifiHealthMonitor$WifiSystemInfoStats;->this$0:Lcom/android/server/wifi/WifiHealthMonitor;

    invoke-static {v0}, Lcom/android/server/wifi/WifiHealthMonitor;->-$$Nest$fgetmMemoryStore(Lcom/android/server/wifi/WifiHealthMonitor;)Lcom/android/server/wifi/WifiScoreCard$MemoryStore;

    move-result-object v0

    if-eqz v0, :cond_1c

    .line 816
    iget-object v0, p0, Lcom/android/server/wifi/WifiHealthMonitor$WifiSystemInfoStats;->this$0:Lcom/android/server/wifi/WifiHealthMonitor;

    invoke-static {v0}, Lcom/android/server/wifi/WifiHealthMonitor;->-$$Nest$fgetmMemoryStore(Lcom/android/server/wifi/WifiHealthMonitor;)Lcom/android/server/wifi/WifiScoreCard$MemoryStore;

    move-result-object v0

    invoke-virtual {p0}, Lcom/android/server/wifi/WifiScoreCard$MemoryStoreAccessBase;->getL2Key()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/android/server/wifi/WifiHealthMonitor$WifiSystemInfoStats$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0}, Lcom/android/server/wifi/WifiHealthMonitor$WifiSystemInfoStats$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/wifi/WifiHealthMonitor$WifiSystemInfoStats;)V

    const-string p0, "systemInfoData"

    invoke-interface {v0, v1, p0, v2}, Lcom/android/server/wifi/WifiScoreCard$MemoryStore;->read(Ljava/lang/String;Ljava/lang/String;Lcom/android/server/wifi/WifiScoreCard$BlobListener;)V

    :cond_1c
    return-void
.end method

.method setChanged(Z)V
    .registers 2

    .line 764
    iput-boolean p1, p0, Lcom/android/server/wifi/WifiHealthMonitor$WifiSystemInfoStats;->mChanged:Z

    return-void
.end method

.method setCurrSoftwareBuildInfo(Lcom/android/server/wifi/WifiHealthMonitor$WifiSoftwareBuildInfo;)V
    .registers 2

    .line 768
    iput-object p1, p0, Lcom/android/server/wifi/WifiHealthMonitor$WifiSystemInfoStats;->mCurrSoftwareBuildInfo:Lcom/android/server/wifi/WifiHealthMonitor$WifiSoftwareBuildInfo;

    const/4 p1, 0x1

    .line 769
    iput-boolean p1, p0, Lcom/android/server/wifi/WifiHealthMonitor$WifiSystemInfoStats;->mChanged:Z

    return-void
.end method

.method setMobilityState(I)V
    .registers 2

    .line 773
    iput p1, p0, Lcom/android/server/wifi/WifiHealthMonitor$WifiSystemInfoStats;->mMobilityState:I

    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 953
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 954
    iget-object v1, p0, Lcom/android/server/wifi/WifiHealthMonitor$WifiSystemInfoStats;->mCurrSoftwareBuildInfo:Lcom/android/server/wifi/WifiHealthMonitor$WifiSoftwareBuildInfo;

    if-eqz v1, :cond_13

    .line 955
    const-string v1, "current SW build: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 956
    iget-object v1, p0, Lcom/android/server/wifi/WifiHealthMonitor$WifiSystemInfoStats;->mCurrSoftwareBuildInfo:Lcom/android/server/wifi/WifiHealthMonitor$WifiSoftwareBuildInfo;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 958
    :cond_13
    iget-object v1, p0, Lcom/android/server/wifi/WifiHealthMonitor$WifiSystemInfoStats;->mPrevSoftwareBuildInfo:Lcom/android/server/wifi/WifiHealthMonitor$WifiSoftwareBuildInfo;

    if-eqz v1, :cond_21

    .line 959
    const-string v1, "\nprevious SW build: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 961
    iget-object v1, p0, Lcom/android/server/wifi/WifiHealthMonitor$WifiSystemInfoStats;->mPrevSoftwareBuildInfo:Lcom/android/server/wifi/WifiHealthMonitor$WifiSoftwareBuildInfo;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 963
    :cond_21
    const-string v1, "\ncurrScanStats: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 965
    iget-object v1, p0, Lcom/android/server/wifi/WifiHealthMonitor$WifiSystemInfoStats;->mCurrScanStats:Lcom/android/server/wifi/WifiHealthMonitor$ScanStats;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 966
    const-string v1, "\nprevScanStats: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 968
    iget-object p0, p0, Lcom/android/server/wifi/WifiHealthMonitor$WifiSystemInfoStats;->mPrevScanStats:Lcom/android/server/wifi/WifiHealthMonitor$ScanStats;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 969
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method toSystemInfoStats()Lcom/android/server/wifi/proto/WifiScoreCardProto$SystemInfoStats;
    .registers 4

    .line 869
    invoke-static {}, Lcom/android/server/wifi/proto/WifiScoreCardProto$SystemInfoStats;->newBuilder()Lcom/android/server/wifi/proto/WifiScoreCardProto$SystemInfoStats$Builder;

    move-result-object v0

    .line 870
    iget-object v1, p0, Lcom/android/server/wifi/WifiHealthMonitor$WifiSystemInfoStats;->mCurrSoftwareBuildInfo:Lcom/android/server/wifi/WifiHealthMonitor$WifiSoftwareBuildInfo;

    if-eqz v1, :cond_f

    .line 871
    invoke-direct {p0, v1}, Lcom/android/server/wifi/WifiHealthMonitor$WifiSystemInfoStats;->toSoftwareBuildInfo(Lcom/android/server/wifi/WifiHealthMonitor$WifiSoftwareBuildInfo;)Lcom/android/server/wifi/proto/WifiScoreCardProto$SoftwareBuildInfo;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$SystemInfoStats$Builder;->setCurrSoftwareBuildInfo(Lcom/android/server/wifi/proto/WifiScoreCardProto$SoftwareBuildInfo;)Lcom/android/server/wifi/proto/WifiScoreCardProto$SystemInfoStats$Builder;

    .line 873
    :cond_f
    iget-object v1, p0, Lcom/android/server/wifi/WifiHealthMonitor$WifiSystemInfoStats;->mPrevSoftwareBuildInfo:Lcom/android/server/wifi/WifiHealthMonitor$WifiSoftwareBuildInfo;

    if-eqz v1, :cond_1a

    .line 874
    invoke-direct {p0, v1}, Lcom/android/server/wifi/WifiHealthMonitor$WifiSystemInfoStats;->toSoftwareBuildInfo(Lcom/android/server/wifi/WifiHealthMonitor$WifiSoftwareBuildInfo;)Lcom/android/server/wifi/proto/WifiScoreCardProto$SoftwareBuildInfo;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$SystemInfoStats$Builder;->setPrevSoftwareBuildInfo(Lcom/android/server/wifi/proto/WifiScoreCardProto$SoftwareBuildInfo;)Lcom/android/server/wifi/proto/WifiScoreCardProto$SystemInfoStats$Builder;

    .line 876
    :cond_1a
    iget-object v1, p0, Lcom/android/server/wifi/WifiHealthMonitor$WifiSystemInfoStats;->mCurrScanStats:Lcom/android/server/wifi/WifiHealthMonitor$ScanStats;

    invoke-virtual {v1}, Lcom/android/server/wifi/WifiHealthMonitor$ScanStats;->getLastScanTimeMs()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/android/server/wifi/proto/WifiScoreCardProto$SystemInfoStats$Builder;->setLastScanTimeMs(J)Lcom/android/server/wifi/proto/WifiScoreCardProto$SystemInfoStats$Builder;

    .line 877
    iget-object v1, p0, Lcom/android/server/wifi/WifiHealthMonitor$WifiSystemInfoStats;->mCurrScanStats:Lcom/android/server/wifi/WifiHealthMonitor$ScanStats;

    invoke-virtual {v1}, Lcom/android/server/wifi/WifiHealthMonitor$ScanStats;->getNumBssidLastScan2g()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$SystemInfoStats$Builder;->setNumBssidLastScan2G(I)Lcom/android/server/wifi/proto/WifiScoreCardProto$SystemInfoStats$Builder;

    .line 878
    iget-object p0, p0, Lcom/android/server/wifi/WifiHealthMonitor$WifiSystemInfoStats;->mCurrScanStats:Lcom/android/server/wifi/WifiHealthMonitor$ScanStats;

    invoke-virtual {p0}, Lcom/android/server/wifi/WifiHealthMonitor$ScanStats;->getNumBssidLastScanAbove2g()I

    move-result p0

    invoke-virtual {v0, p0}, Lcom/android/server/wifi/proto/WifiScoreCardProto$SystemInfoStats$Builder;->setNumBssidLastScanAbove2G(I)Lcom/android/server/wifi/proto/WifiScoreCardProto$SystemInfoStats$Builder;

    .line 879
    invoke-virtual {v0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;

    move-result-object p0

    check-cast p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$SystemInfoStats;

    return-object p0
.end method

.method updateBuildInfoAfterSwBuildChange(Lcom/android/server/wifi/WifiHealthMonitor$WifiSoftwareBuildInfo;)V
    .registers 5

    .line 809
    new-instance v0, Lcom/android/server/wifi/WifiHealthMonitor$WifiSoftwareBuildInfo;

    iget-object v1, p0, Lcom/android/server/wifi/WifiHealthMonitor$WifiSystemInfoStats;->this$0:Lcom/android/server/wifi/WifiHealthMonitor;

    iget-object v2, p0, Lcom/android/server/wifi/WifiHealthMonitor$WifiSystemInfoStats;->mCurrSoftwareBuildInfo:Lcom/android/server/wifi/WifiHealthMonitor$WifiSoftwareBuildInfo;

    invoke-direct {v0, v1, v2}, Lcom/android/server/wifi/WifiHealthMonitor$WifiSoftwareBuildInfo;-><init>(Lcom/android/server/wifi/WifiHealthMonitor;Lcom/android/server/wifi/WifiHealthMonitor$WifiSoftwareBuildInfo;)V

    iput-object v0, p0, Lcom/android/server/wifi/WifiHealthMonitor$WifiSystemInfoStats;->mPrevSoftwareBuildInfo:Lcom/android/server/wifi/WifiHealthMonitor$WifiSoftwareBuildInfo;

    .line 810
    new-instance v0, Lcom/android/server/wifi/WifiHealthMonitor$WifiSoftwareBuildInfo;

    iget-object v1, p0, Lcom/android/server/wifi/WifiHealthMonitor$WifiSystemInfoStats;->this$0:Lcom/android/server/wifi/WifiHealthMonitor;

    invoke-direct {v0, v1, p1}, Lcom/android/server/wifi/WifiHealthMonitor$WifiSoftwareBuildInfo;-><init>(Lcom/android/server/wifi/WifiHealthMonitor;Lcom/android/server/wifi/WifiHealthMonitor$WifiSoftwareBuildInfo;)V

    iput-object v0, p0, Lcom/android/server/wifi/WifiHealthMonitor$WifiSystemInfoStats;->mCurrSoftwareBuildInfo:Lcom/android/server/wifi/WifiHealthMonitor$WifiSoftwareBuildInfo;

    const/4 p1, 0x1

    .line 811
    iput-boolean p1, p0, Lcom/android/server/wifi/WifiHealthMonitor$WifiSystemInfoStats;->mChanged:Z

    return-void
.end method

.method writeToMemory()V
    .registers 5

    .line 862
    iget-object v0, p0, Lcom/android/server/wifi/WifiHealthMonitor$WifiSystemInfoStats;->this$0:Lcom/android/server/wifi/WifiHealthMonitor;

    invoke-static {v0}, Lcom/android/server/wifi/WifiHealthMonitor;->-$$Nest$fgetmMemoryStore(Lcom/android/server/wifi/WifiHealthMonitor;)Lcom/android/server/wifi/WifiScoreCard$MemoryStore;

    move-result-object v0

    if-eqz v0, :cond_27

    iget-boolean v0, p0, Lcom/android/server/wifi/WifiHealthMonitor$WifiSystemInfoStats;->mChanged:Z

    if-nez v0, :cond_d

    goto :goto_27

    .line 863
    :cond_d
    invoke-virtual {p0}, Lcom/android/server/wifi/WifiHealthMonitor$WifiSystemInfoStats;->toSystemInfoStats()Lcom/android/server/wifi/proto/WifiScoreCardProto$SystemInfoStats;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/wifi/x/com/google/protobuf/AbstractMessageLite;->toByteArray()[B

    move-result-object v0

    .line 864
    iget-object v1, p0, Lcom/android/server/wifi/WifiHealthMonitor$WifiSystemInfoStats;->this$0:Lcom/android/server/wifi/WifiHealthMonitor;

    invoke-static {v1}, Lcom/android/server/wifi/WifiHealthMonitor;->-$$Nest$fgetmMemoryStore(Lcom/android/server/wifi/WifiHealthMonitor;)Lcom/android/server/wifi/WifiScoreCard$MemoryStore;

    move-result-object v1

    invoke-virtual {p0}, Lcom/android/server/wifi/WifiScoreCard$MemoryStoreAccessBase;->getL2Key()Ljava/lang/String;

    move-result-object v2

    const-string v3, "systemInfoData"

    invoke-interface {v1, v2, v3, v0}, Lcom/android/server/wifi/WifiScoreCard$MemoryStore;->write(Ljava/lang/String;Ljava/lang/String;[B)V

    const/4 v0, 0x0

    .line 865
    iput-boolean v0, p0, Lcom/android/server/wifi/WifiHealthMonitor$WifiSystemInfoStats;->mChanged:Z

    :cond_27
    :goto_27
    return-void
.end method
