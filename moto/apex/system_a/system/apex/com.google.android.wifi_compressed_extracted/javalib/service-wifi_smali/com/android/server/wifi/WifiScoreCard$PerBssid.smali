.class final Lcom/android/server/wifi/WifiScoreCard$PerBssid;
.super Lcom/android/server/wifi/WifiScoreCard$MemoryStoreAccessBase;
.source "WifiScoreCard.java"


# instance fields
.field public bandwidthStatsCount:[[[I

.field public bandwidthStatsValue:[[[J

.field public final blocklistStreakCount:[I

.field public final bssid:Landroid/net/MacAddress;

.field public changed:Z

.field public id:I

.field public lastConnectionTimestampMs:J

.field private mNetworkAgentId:I

.field private mNetworkConfigId:I

.field private mSecurityType:Lcom/android/server/wifi/proto/WifiScoreCardProto$SecurityType;

.field private final mSignalForEventAndFrequency:Ljava/util/Map;

.field public referenced:Z

.field public final ssid:Ljava/lang/String;

.field final synthetic this$0:Lcom/android/server/wifi/WifiScoreCard;


# direct methods
.method static bridge synthetic -$$Nest$fgetmNetworkAgentId(Lcom/android/server/wifi/WifiScoreCard$PerBssid;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/server/wifi/WifiScoreCard$PerBssid;->mNetworkAgentId:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmNetworkConfigId(Lcom/android/server/wifi/WifiScoreCard$PerBssid;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/server/wifi/WifiScoreCard$PerBssid;->mNetworkConfigId:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fputmNetworkAgentId(Lcom/android/server/wifi/WifiScoreCard$PerBssid;I)V
    .registers 2

    .line 0
    iput p1, p0, Lcom/android/server/wifi/WifiScoreCard$PerBssid;->mNetworkAgentId:I

    return-void
.end method

.method constructor <init>(Lcom/android/server/wifi/WifiScoreCard;Ljava/lang/String;Landroid/net/MacAddress;)V
    .registers 10

    .line 781
    iput-object p1, p0, Lcom/android/server/wifi/WifiScoreCard$PerBssid;->this$0:Lcom/android/server/wifi/WifiScoreCard;

    .line 782
    invoke-static {p1}, Lcom/android/server/wifi/WifiScoreCard;->-$$Nest$fgetmL2KeySeed(Lcom/android/server/wifi/WifiScoreCard;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p3, p1}, Lcom/android/server/wifi/WifiScoreCard;->computeHashLong(Ljava/lang/String;Landroid/net/MacAddress;Ljava/lang/String;)J

    move-result-wide v0

    invoke-direct {p0, v0, v1}, Lcom/android/server/wifi/WifiScoreCard$MemoryStoreAccessBase;-><init>(J)V

    const/16 p1, 0xf

    .line 764
    new-array p1, p1, [I

    iput-object p1, p0, Lcom/android/server/wifi/WifiScoreCard$PerBssid;->blocklistStreakCount:[I

    const/4 p1, 0x3

    .line 766
    new-array v0, p1, [I

    const/4 v1, 0x2

    const/4 v2, 0x5

    aput v2, v0, v1

    const/4 v3, 0x1

    aput v1, v0, v3

    const/4 v4, 0x0

    aput v1, v0, v4

    sget-object v5, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    invoke-static {v5, v0}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [[[J

    iput-object v0, p0, Lcom/android/server/wifi/WifiScoreCard$PerBssid;->bandwidthStatsValue:[[[J

    .line 768
    new-array p1, p1, [I

    aput v2, p1, v1

    aput v1, p1, v3

    aput v1, p1, v4

    sget-object v0, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-static {v0, p1}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [[[I

    iput-object p1, p0, Lcom/android/server/wifi/WifiScoreCard$PerBssid;->bandwidthStatsCount:[[[I

    const/4 p1, 0x0

    .line 775
    iput-object p1, p0, Lcom/android/server/wifi/WifiScoreCard$PerBssid;->mSecurityType:Lcom/android/server/wifi/proto/WifiScoreCardProto$SecurityType;

    const/high16 p1, -0x80000000

    .line 776
    iput p1, p0, Lcom/android/server/wifi/WifiScoreCard$PerBssid;->mNetworkAgentId:I

    .line 777
    iput p1, p0, Lcom/android/server/wifi/WifiScoreCard$PerBssid;->mNetworkConfigId:I

    .line 778
    new-instance p1, Landroid/util/ArrayMap;

    invoke-direct {p1}, Landroid/util/ArrayMap;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/WifiScoreCard$PerBssid;->mSignalForEventAndFrequency:Ljava/util/Map;

    .line 783
    iput-object p2, p0, Lcom/android/server/wifi/WifiScoreCard$PerBssid;->ssid:Ljava/lang/String;

    .line 784
    iput-object p3, p0, Lcom/android/server/wifi/WifiScoreCard$PerBssid;->bssid:Landroid/net/MacAddress;

    .line 785
    invoke-virtual {p0}, Lcom/android/server/wifi/WifiScoreCard$MemoryStoreAccessBase;->idFromLong()I

    move-result p1

    iput p1, p0, Lcom/android/server/wifi/WifiScoreCard$PerBssid;->id:I

    .line 786
    iput-boolean v4, p0, Lcom/android/server/wifi/WifiScoreCard$PerBssid;->changed:Z

    .line 787
    iput-boolean v4, p0, Lcom/android/server/wifi/WifiScoreCard$PerBssid;->referenced:Z

    return-void
.end method


# virtual methods
.method public estimatePercentInternetAvailability()I
    .registers 10

    .line 924
    iget-object p0, p0, Lcom/android/server/wifi/WifiScoreCard$PerBssid;->mSignalForEventAndFrequency:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v0, 0x2

    const/4 v1, 0x1

    move v3, v0

    move v2, v1

    :cond_e
    :goto_e
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_3d

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/server/wifi/WifiScoreCard$PerSignal;

    .line 925
    sget-object v5, Lcom/android/server/wifi/WifiScoreCard$1;->$SwitchMap$com$android$server$wifi$proto$WifiScoreCardProto$Event:[I

    iget-object v6, v4, Lcom/android/server/wifi/WifiScoreCard$PerSignal;->event:Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;

    invoke-virtual {v6}, Ljava/lang/Enum;->ordinal()I

    move-result v6

    aget v5, v5, v6

    if-eq v5, v1, :cond_33

    if-eq v5, v0, :cond_29

    goto :goto_e

    .line 932
    :cond_29
    iget-object v4, v4, Lcom/android/server/wifi/WifiScoreCard$PerSignal;->elapsedMs:Lcom/android/server/wifi/WifiScoreCard$PerUnivariateStatistic;

    if-eqz v4, :cond_e

    int-to-long v5, v2

    .line 933
    iget-wide v7, v4, Lcom/android/server/wifi/WifiScoreCard$PerUnivariateStatistic;->count:J

    add-long/2addr v5, v7

    long-to-int v2, v5

    goto :goto_e

    .line 927
    :cond_33
    iget-object v4, v4, Lcom/android/server/wifi/WifiScoreCard$PerSignal;->elapsedMs:Lcom/android/server/wifi/WifiScoreCard$PerUnivariateStatistic;

    if-eqz v4, :cond_e

    int-to-long v5, v3

    .line 928
    iget-wide v3, v4, Lcom/android/server/wifi/WifiScoreCard$PerUnivariateStatistic;->count:J

    add-long/2addr v5, v3

    long-to-int v3, v5

    goto :goto_e

    :cond_3d
    int-to-float p0, v2

    const/high16 v0, 0x42c80000    # 100.0f

    mul-float/2addr p0, v0

    int-to-float v0, v3

    div-float/2addr p0, v0

    .line 942
    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    const/4 v0, 0x0

    invoke-static {p0, v0}, Ljava/lang/Math;->max(II)I

    move-result p0

    const/16 v0, 0x64

    invoke-static {p0, v0}, Ljava/lang/Math;->min(II)I

    move-result p0

    return p0
.end method

.method finishPendingRead()V
    .registers 3

    .line 901
    invoke-virtual {p0}, Lcom/android/server/wifi/WifiScoreCard$MemoryStoreAccessBase;->finishPendingReadBytes()[B

    move-result-object v0

    if-nez v0, :cond_7

    return-void

    .line 905
    :cond_7
    :try_start_7
    invoke-static {v0}, Lcom/android/server/wifi/proto/WifiScoreCardProto$AccessPoint;->parseFrom([B)Lcom/android/server/wifi/proto/WifiScoreCardProto$AccessPoint;

    move-result-object v0
    :try_end_b
    .catch Lcom/android/wifi/x/com/google/protobuf/InvalidProtocolBufferException; {:try_start_7 .. :try_end_b} :catch_f

    .line 910
    invoke-virtual {p0, v0}, Lcom/android/server/wifi/WifiScoreCard$PerBssid;->merge(Lcom/android/server/wifi/proto/WifiScoreCardProto$AccessPoint;)Lcom/android/server/wifi/WifiScoreCard$PerBssid;

    return-void

    :catch_f
    move-exception p0

    .line 907
    const-string v0, "WifiScoreCard"

    const-string v1, "Failed to deserialize"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method lookupSignal(Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;I)Lcom/android/server/wifi/WifiScoreCard$PerSignal;
    .registers 6

    .line 811
    invoke-virtual {p0}, Lcom/android/server/wifi/WifiScoreCard$PerBssid;->finishPendingRead()V

    .line 812
    new-instance v0, Landroid/util/Pair;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-direct {v0, p1, v1}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 813
    iget-object v1, p0, Lcom/android/server/wifi/WifiScoreCard$PerBssid;->mSignalForEventAndFrequency:Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/wifi/WifiScoreCard$PerSignal;

    if-nez v1, :cond_22

    .line 815
    new-instance v1, Lcom/android/server/wifi/WifiScoreCard$PerSignal;

    iget-object v2, p0, Lcom/android/server/wifi/WifiScoreCard$PerBssid;->this$0:Lcom/android/server/wifi/WifiScoreCard;

    invoke-direct {v1, v2, p1, p2}, Lcom/android/server/wifi/WifiScoreCard$PerSignal;-><init>(Lcom/android/server/wifi/WifiScoreCard;Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;I)V

    .line 816
    iget-object p0, p0, Lcom/android/server/wifi/WifiScoreCard$PerBssid;->mSignalForEventAndFrequency:Ljava/util/Map;

    invoke-interface {p0, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_22
    return-object v1
.end method

.method merge(Lcom/android/server/wifi/proto/WifiScoreCardProto$AccessPoint;)Lcom/android/server/wifi/WifiScoreCard$PerBssid;
    .registers 11

    .line 858
    invoke-virtual {p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$AccessPoint;->hasId()Z

    move-result v0

    if-eqz v0, :cond_10

    iget v0, p0, Lcom/android/server/wifi/WifiScoreCard$PerBssid;->id:I

    invoke-virtual {p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$AccessPoint;->getId()I

    move-result v1

    if-eq v0, v1, :cond_10

    goto/16 :goto_be

    .line 861
    :cond_10
    invoke-virtual {p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$AccessPoint;->hasSecurityType()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_59

    .line 862
    invoke-virtual {p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$AccessPoint;->getSecurityType()Lcom/android/server/wifi/proto/WifiScoreCardProto$SecurityType;

    move-result-object v0

    .line 863
    iget-object v2, p0, Lcom/android/server/wifi/WifiScoreCard$PerBssid;->mSecurityType:Lcom/android/server/wifi/proto/WifiScoreCardProto$SecurityType;

    if-nez v2, :cond_22

    .line 864
    iput-object v0, p0, Lcom/android/server/wifi/WifiScoreCard$PerBssid;->mSecurityType:Lcom/android/server/wifi/proto/WifiScoreCardProto$SecurityType;

    goto :goto_59

    .line 865
    :cond_22
    invoke-virtual {v2, v0}, Ljava/lang/Enum;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_59

    .line 866
    iget-object v2, p0, Lcom/android/server/wifi/WifiScoreCard$PerBssid;->this$0:Lcom/android/server/wifi/WifiScoreCard;

    invoke-static {v2}, Lcom/android/server/wifi/WifiScoreCard;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/WifiScoreCard;)Z

    move-result v2

    if-eqz v2, :cond_57

    .line 867
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "ID: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v3, p0, Lcom/android/server/wifi/WifiScoreCard$PerBssid;->id:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, "SecurityType changed: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " to "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/android/server/wifi/WifiScoreCard$PerBssid;->mSecurityType:Lcom/android/server/wifi/proto/WifiScoreCardProto$SecurityType;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "WifiScoreCard"

    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 870
    :cond_57
    iput-boolean v1, p0, Lcom/android/server/wifi/WifiScoreCard$PerBssid;->changed:Z

    .line 873
    :cond_59
    :goto_59
    invoke-virtual {p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$AccessPoint;->getEventStatsList()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_61
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_ab

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/wifi/proto/WifiScoreCardProto$Signal;

    .line 874
    new-instance v3, Landroid/util/Pair;

    invoke-virtual {v2}, Lcom/android/server/wifi/proto/WifiScoreCardProto$Signal;->getEvent()Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;

    move-result-object v4

    invoke-virtual {v2}, Lcom/android/server/wifi/proto/WifiScoreCardProto$Signal;->getFrequency()I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-direct {v3, v4, v5}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 875
    iget-object v4, p0, Lcom/android/server/wifi/WifiScoreCard$PerBssid;->mSignalForEventAndFrequency:Ljava/util/Map;

    invoke-interface {v4, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/server/wifi/WifiScoreCard$PerSignal;

    if-nez v4, :cond_a5

    .line 877
    iget-object v4, p0, Lcom/android/server/wifi/WifiScoreCard$PerBssid;->mSignalForEventAndFrequency:Ljava/util/Map;

    new-instance v5, Lcom/android/server/wifi/WifiScoreCard$PerSignal;

    iget-object v6, p0, Lcom/android/server/wifi/WifiScoreCard$PerBssid;->this$0:Lcom/android/server/wifi/WifiScoreCard;

    iget-object v7, v3, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v7, Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;

    iget-object v8, v3, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v8, Ljava/lang/Integer;

    .line 878
    invoke-virtual {v8}, Ljava/lang/Integer;->intValue()I

    move-result v8

    invoke-direct {v5, v6, v7, v8}, Lcom/android/server/wifi/WifiScoreCard$PerSignal;-><init>(Lcom/android/server/wifi/WifiScoreCard;Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;I)V

    invoke-virtual {v5, v2}, Lcom/android/server/wifi/WifiScoreCard$PerSignal;->merge(Lcom/android/server/wifi/proto/WifiScoreCardProto$Signal;)Lcom/android/server/wifi/WifiScoreCard$PerSignal;

    move-result-object v2

    .line 877
    invoke-interface {v4, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_61

    .line 881
    :cond_a5
    invoke-virtual {v4, v2}, Lcom/android/server/wifi/WifiScoreCard$PerSignal;->merge(Lcom/android/server/wifi/proto/WifiScoreCardProto$Signal;)Lcom/android/server/wifi/WifiScoreCard$PerSignal;

    .line 882
    iput-boolean v1, p0, Lcom/android/server/wifi/WifiScoreCard$PerBssid;->changed:Z

    goto :goto_61

    .line 885
    :cond_ab
    invoke-virtual {p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$AccessPoint;->hasBandwidthStatsAll()Z

    move-result v0

    if-eqz v0, :cond_be

    .line 886
    iget-object v0, p0, Lcom/android/server/wifi/WifiScoreCard$PerBssid;->this$0:Lcom/android/server/wifi/WifiScoreCard;

    invoke-virtual {p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$AccessPoint;->getBandwidthStatsAll()Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAll;

    move-result-object p1

    iget-object v1, p0, Lcom/android/server/wifi/WifiScoreCard$PerBssid;->bandwidthStatsValue:[[[J

    iget-object v2, p0, Lcom/android/server/wifi/WifiScoreCard$PerBssid;->bandwidthStatsCount:[[[I

    invoke-static {v0, p1, v1, v2}, Lcom/android/server/wifi/WifiScoreCard;->-$$Nest$mmergeBandwidthStatsAll(Lcom/android/server/wifi/WifiScoreCard;Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAll;[[[J[[[I)V

    :cond_be
    :goto_be
    return-object p0
.end method

.method setNetworkConfigId(I)V
    .registers 2

    if-ltz p1, :cond_4

    .line 834
    iput p1, p0, Lcom/android/server/wifi/WifiScoreCard$PerBssid;->mNetworkConfigId:I

    :cond_4
    return-void
.end method

.method setSecurityType(Lcom/android/server/wifi/proto/WifiScoreCardProto$SecurityType;)V
    .registers 3

    .line 825
    invoke-virtual {p0}, Lcom/android/server/wifi/WifiScoreCard$PerBssid;->finishPendingRead()V

    .line 826
    iget-object v0, p0, Lcom/android/server/wifi/WifiScoreCard$PerBssid;->mSecurityType:Lcom/android/server/wifi/proto/WifiScoreCardProto$SecurityType;

    invoke-static {p1, v0}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_10

    .line 827
    iput-object p1, p0, Lcom/android/server/wifi/WifiScoreCard$PerBssid;->mSecurityType:Lcom/android/server/wifi/proto/WifiScoreCardProto$SecurityType;

    const/4 p1, 0x1

    .line 828
    iput-boolean p1, p0, Lcom/android/server/wifi/WifiScoreCard$PerBssid;->changed:Z

    :cond_10
    return-void
.end method

.method toAccessPoint(Z)Lcom/android/server/wifi/proto/WifiScoreCardProto$AccessPoint;
    .registers 4

    .line 841
    invoke-virtual {p0}, Lcom/android/server/wifi/WifiScoreCard$PerBssid;->finishPendingRead()V

    .line 842
    invoke-static {}, Lcom/android/server/wifi/proto/WifiScoreCardProto$AccessPoint;->newBuilder()Lcom/android/server/wifi/proto/WifiScoreCardProto$AccessPoint$Builder;

    move-result-object v0

    .line 843
    iget v1, p0, Lcom/android/server/wifi/WifiScoreCard$PerBssid;->id:I

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$AccessPoint$Builder;->setId(I)Lcom/android/server/wifi/proto/WifiScoreCardProto$AccessPoint$Builder;

    if-nez p1, :cond_1b

    .line 845
    iget-object p1, p0, Lcom/android/server/wifi/WifiScoreCard$PerBssid;->bssid:Landroid/net/MacAddress;

    invoke-virtual {p1}, Landroid/net/MacAddress;->toByteArray()[B

    move-result-object p1

    invoke-static {p1}, Lcom/android/wifi/x/com/google/protobuf/ByteString;->copyFrom([B)Lcom/android/wifi/x/com/google/protobuf/ByteString;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$AccessPoint$Builder;->setBssid(Lcom/android/wifi/x/com/google/protobuf/ByteString;)Lcom/android/server/wifi/proto/WifiScoreCardProto$AccessPoint$Builder;

    .line 847
    :cond_1b
    iget-object p1, p0, Lcom/android/server/wifi/WifiScoreCard$PerBssid;->mSecurityType:Lcom/android/server/wifi/proto/WifiScoreCardProto$SecurityType;

    if-eqz p1, :cond_22

    .line 848
    invoke-virtual {v0, p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$AccessPoint$Builder;->setSecurityType(Lcom/android/server/wifi/proto/WifiScoreCardProto$SecurityType;)Lcom/android/server/wifi/proto/WifiScoreCardProto$AccessPoint$Builder;

    .line 850
    :cond_22
    iget-object p1, p0, Lcom/android/server/wifi/WifiScoreCard$PerBssid;->mSignalForEventAndFrequency:Ljava/util/Map;

    invoke-interface {p1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_2c
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_40

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/wifi/WifiScoreCard$PerSignal;

    .line 851
    invoke-virtual {v1}, Lcom/android/server/wifi/WifiScoreCard$PerSignal;->toSignal()Lcom/android/server/wifi/proto/WifiScoreCardProto$Signal;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$AccessPoint$Builder;->addEventStats(Lcom/android/server/wifi/proto/WifiScoreCardProto$Signal;)Lcom/android/server/wifi/proto/WifiScoreCardProto$AccessPoint$Builder;

    goto :goto_2c

    .line 853
    :cond_40
    iget-object p1, p0, Lcom/android/server/wifi/WifiScoreCard$PerBssid;->this$0:Lcom/android/server/wifi/WifiScoreCard;

    iget-object v1, p0, Lcom/android/server/wifi/WifiScoreCard$PerBssid;->bandwidthStatsValue:[[[J

    iget-object p0, p0, Lcom/android/server/wifi/WifiScoreCard$PerBssid;->bandwidthStatsCount:[[[I

    invoke-static {p1, v1, p0}, Lcom/android/server/wifi/WifiScoreCard;->-$$Nest$mtoBandwidthStatsAll(Lcom/android/server/wifi/WifiScoreCard;[[[J[[[I)Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAll;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/android/server/wifi/proto/WifiScoreCardProto$AccessPoint$Builder;->setBandwidthStatsAll(Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAll;)Lcom/android/server/wifi/proto/WifiScoreCardProto$AccessPoint$Builder;

    .line 855
    invoke-virtual {v0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;

    move-result-object p0

    check-cast p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$AccessPoint;

    return-object p0
.end method

.method updateEventStats(Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;IIILjava/lang/String;)V
    .registers 9

    .line 791
    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/WifiScoreCard$PerBssid;->lookupSignal(Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;I)Lcom/android/server/wifi/WifiScoreCard$PerSignal;

    move-result-object p1

    const/16 p2, -0x7f

    const/4 v0, 0x1

    if-eq p3, p2, :cond_11

    .line 793
    iget-object p2, p1, Lcom/android/server/wifi/WifiScoreCard$PerSignal;->rssi:Lcom/android/server/wifi/WifiScoreCard$PerUnivariateStatistic;

    int-to-double v1, p3

    invoke-virtual {p2, v1, v2}, Lcom/android/server/wifi/WifiScoreCard$PerUnivariateStatistic;->update(D)V

    .line 794
    iput-boolean v0, p0, Lcom/android/server/wifi/WifiScoreCard$PerBssid;->changed:Z

    :cond_11
    if-lez p4, :cond_1b

    .line 797
    iget-object p2, p1, Lcom/android/server/wifi/WifiScoreCard$PerSignal;->linkspeed:Lcom/android/server/wifi/WifiScoreCard$PerUnivariateStatistic;

    int-to-double p3, p4

    invoke-virtual {p2, p3, p4}, Lcom/android/server/wifi/WifiScoreCard$PerUnivariateStatistic;->update(D)V

    .line 798
    iput-boolean v0, p0, Lcom/android/server/wifi/WifiScoreCard$PerBssid;->changed:Z

    .line 800
    :cond_1b
    iget-object p2, p0, Lcom/android/server/wifi/WifiScoreCard$PerBssid;->this$0:Lcom/android/server/wifi/WifiScoreCard;

    invoke-static {p2, p5}, Lcom/android/server/wifi/WifiScoreCard;->-$$Nest$mgetIfaceInfo(Lcom/android/server/wifi/WifiScoreCard;Ljava/lang/String;)Lcom/android/server/wifi/WifiScoreCard$IfaceInfo;

    move-result-object p2

    .line 801
    iget-object p3, p1, Lcom/android/server/wifi/WifiScoreCard$PerSignal;->elapsedMs:Lcom/android/server/wifi/WifiScoreCard$PerUnivariateStatistic;

    if-eqz p3, :cond_48

    iget-wide p3, p2, Lcom/android/server/wifi/WifiScoreCard$IfaceInfo;->tsConnectionAttemptStart:J

    const-wide/16 v1, -0x1

    cmp-long p3, p3, v1

    if-lez p3, :cond_48

    .line 802
    iget-object p3, p0, Lcom/android/server/wifi/WifiScoreCard$PerBssid;->this$0:Lcom/android/server/wifi/WifiScoreCard;

    invoke-static {p3}, Lcom/android/server/wifi/WifiScoreCard;->-$$Nest$fgetmClock(Lcom/android/server/wifi/WifiScoreCard;)Lcom/android/server/wifi/Clock;

    move-result-object p3

    .line 803
    invoke-virtual {p3}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide p3

    iget-wide v1, p2, Lcom/android/server/wifi/WifiScoreCard$IfaceInfo;->tsConnectionAttemptStart:J

    sub-long/2addr p3, v1

    const-wide/16 v1, 0x0

    cmp-long p2, p3, v1

    if-ltz p2, :cond_48

    .line 805
    iget-object p1, p1, Lcom/android/server/wifi/WifiScoreCard$PerSignal;->elapsedMs:Lcom/android/server/wifi/WifiScoreCard$PerUnivariateStatistic;

    long-to-double p2, p3

    invoke-virtual {p1, p2, p3}, Lcom/android/server/wifi/WifiScoreCard$PerUnivariateStatistic;->update(D)V

    .line 806
    iput-boolean v0, p0, Lcom/android/server/wifi/WifiScoreCard$PerBssid;->changed:Z

    :cond_48
    return-void
.end method
