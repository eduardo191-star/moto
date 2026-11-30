.class public Landroid/net/connectivity/com/android/metrics/DefaultNetworkRematchMetrics;
.super Ljava/lang/Object;
.source "DefaultNetworkRematchMetrics.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/connectivity/com/android/metrics/DefaultNetworkRematchMetrics$Dependencies;
    }
.end annotation


# instance fields
.field private final mBuilder:Landroid/net/connectivity/com/android/metrics/DefaultNetworkRematchInfoList$Builder;

.field private final mDeps:Landroid/net/connectivity/com/android/metrics/DefaultNetworkRematchMetrics$Dependencies;

.field private final mSessionId:J


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 58
    new-instance v0, Landroid/net/connectivity/com/android/metrics/DefaultNetworkRematchMetrics$Dependencies;

    invoke-direct {v0}, Landroid/net/connectivity/com/android/metrics/DefaultNetworkRematchMetrics$Dependencies;-><init>()V

    invoke-direct {p0, v0}, Landroid/net/connectivity/com/android/metrics/DefaultNetworkRematchMetrics;-><init>(Landroid/net/connectivity/com/android/metrics/DefaultNetworkRematchMetrics$Dependencies;)V

    return-void
.end method

.method constructor <init>(Landroid/net/connectivity/com/android/metrics/DefaultNetworkRematchMetrics$Dependencies;)V
    .registers 4

    .line 62
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 54
    invoke-static {}, Landroid/net/connectivity/com/android/metrics/DefaultNetworkRematchInfoList;->newBuilder()Landroid/net/connectivity/com/android/metrics/DefaultNetworkRematchInfoList$Builder;

    move-result-object v0

    iput-object v0, p0, Landroid/net/connectivity/com/android/metrics/DefaultNetworkRematchMetrics;->mBuilder:Landroid/net/connectivity/com/android/metrics/DefaultNetworkRematchInfoList$Builder;

    .line 55
    new-instance v0, Ljava/util/Random;

    invoke-direct {v0}, Ljava/util/Random;-><init>()V

    invoke-virtual {v0}, Ljava/util/Random;->nextLong()J

    move-result-wide v0

    iput-wide v0, p0, Landroid/net/connectivity/com/android/metrics/DefaultNetworkRematchMetrics;->mSessionId:J

    .line 63
    iput-object p1, p0, Landroid/net/connectivity/com/android/metrics/DefaultNetworkRematchMetrics;->mDeps:Landroid/net/connectivity/com/android/metrics/DefaultNetworkRematchMetrics$Dependencies;

    return-void
.end method

.method private getDefaultNetworkRematchInfo(Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;J)Landroid/net/connectivity/com/android/metrics/DefaultNetworkRematchInfo;
    .registers 8

    .line 143
    invoke-static {}, Landroid/net/connectivity/com/android/metrics/DefaultNetworkRematchInfo;->newBuilder()Landroid/net/connectivity/com/android/metrics/DefaultNetworkRematchInfo$Builder;

    move-result-object p0

    if-eqz p2, :cond_14

    .line 145
    invoke-static {p2}, Landroid/net/connectivity/com/android/metrics/DefaultNetworkRematchMetrics;->getNetworkDescription(Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;)Landroid/net/connectivity/com/android/metrics/NetworkDescription;

    move-result-object p2

    invoke-virtual {p0, p2}, Landroid/net/connectivity/com/android/metrics/DefaultNetworkRematchInfo$Builder;->setOldNetwork(Landroid/net/connectivity/com/android/metrics/NetworkDescription;)Landroid/net/connectivity/com/android/metrics/DefaultNetworkRematchInfo$Builder;

    const-wide/16 v0, 0x3e8

    .line 146
    div-long/2addr p4, v0

    long-to-int p2, p4

    invoke-virtual {p0, p2}, Landroid/net/connectivity/com/android/metrics/DefaultNetworkRematchInfo$Builder;->setTimeDurationOnOldNetworkSec(I)Landroid/net/connectivity/com/android/metrics/DefaultNetworkRematchInfo$Builder;

    :cond_14
    if-eqz p3, :cond_1d

    .line 150
    invoke-static {p3}, Landroid/net/connectivity/com/android/metrics/DefaultNetworkRematchMetrics;->getNetworkDescription(Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;)Landroid/net/connectivity/com/android/metrics/NetworkDescription;

    move-result-object p2

    invoke-virtual {p0, p2}, Landroid/net/connectivity/com/android/metrics/DefaultNetworkRematchInfo$Builder;->setNewNetwork(Landroid/net/connectivity/com/android/metrics/NetworkDescription;)Landroid/net/connectivity/com/android/metrics/DefaultNetworkRematchInfo$Builder;

    .line 152
    :cond_1d
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;->getUids()Ljava/util/Set;

    move-result-object p1

    invoke-static {p1}, Landroid/net/connectivity/com/android/metrics/DefaultNetworkRematchMetrics;->getUidRangesProto(Ljava/util/Set;)Landroid/net/connectivity/com/android/metrics/UidRanges;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/metrics/DefaultNetworkRematchInfo$Builder;->setUidRanges(Landroid/net/connectivity/com/android/metrics/UidRanges;)Landroid/net/connectivity/com/android/metrics/DefaultNetworkRematchInfo$Builder;

    .line 153
    invoke-virtual {p0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->build()Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;

    move-result-object p0

    check-cast p0, Landroid/net/connectivity/com/android/metrics/DefaultNetworkRematchInfo;

    return-object p0
.end method

.method public static getMeteredState(Landroid/net/NetworkCapabilities;)Landroid/net/connectivity/android/stats/connectivity/MeteredState;
    .registers 2

    const/16 v0, 0x19

    .line 183
    invoke-virtual {p0, v0}, Landroid/net/NetworkCapabilities;->hasCapability(I)Z

    move-result v0

    if-eqz v0, :cond_b

    .line 184
    sget-object p0, Landroid/net/connectivity/android/stats/connectivity/MeteredState;->METERED_TEMPORARILY_UNMETERED:Landroid/net/connectivity/android/stats/connectivity/MeteredState;

    return-object p0

    :cond_b
    const/16 v0, 0xb

    .line 186
    invoke-virtual {p0, v0}, Landroid/net/NetworkCapabilities;->hasCapability(I)Z

    move-result p0

    if-eqz p0, :cond_16

    .line 187
    sget-object p0, Landroid/net/connectivity/android/stats/connectivity/MeteredState;->METERED_NO:Landroid/net/connectivity/android/stats/connectivity/MeteredState;

    return-object p0

    .line 189
    :cond_16
    sget-object p0, Landroid/net/connectivity/android/stats/connectivity/MeteredState;->METERED_YES:Landroid/net/connectivity/android/stats/connectivity/MeteredState;

    return-object p0
.end method

.method public static getNetworkDescription(Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;)Landroid/net/connectivity/com/android/metrics/NetworkDescription;
    .registers 5

    .line 164
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->getCapsNoCopy()Landroid/net/NetworkCapabilities;

    move-result-object v0

    .line 165
    invoke-static {}, Landroid/net/connectivity/com/android/metrics/NetworkDescription;->newBuilder()Landroid/net/connectivity/com/android/metrics/NetworkDescription$Builder;

    move-result-object v1

    .line 166
    invoke-virtual {v0}, Landroid/net/NetworkCapabilities;->getTransportTypesInternal()J

    move-result-wide v2

    long-to-int v2, v2

    invoke-virtual {v1, v2}, Landroid/net/connectivity/com/android/metrics/NetworkDescription$Builder;->setTransportTypes(I)Landroid/net/connectivity/com/android/metrics/NetworkDescription$Builder;

    .line 167
    invoke-static {v0}, Landroid/net/connectivity/com/android/metrics/DefaultNetworkRematchMetrics;->getMeteredState(Landroid/net/NetworkCapabilities;)Landroid/net/connectivity/android/stats/connectivity/MeteredState;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/net/connectivity/com/android/metrics/NetworkDescription$Builder;->setMeteredState(Landroid/net/connectivity/android/stats/connectivity/MeteredState;)Landroid/net/connectivity/com/android/metrics/NetworkDescription$Builder;

    .line 168
    invoke-static {v0}, Landroid/net/connectivity/com/android/metrics/DefaultNetworkRematchMetrics;->getValidatedState(Landroid/net/NetworkCapabilities;)Landroid/net/connectivity/android/stats/connectivity/ValidatedState;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/net/connectivity/com/android/metrics/NetworkDescription$Builder;->setValidatedState(Landroid/net/connectivity/android/stats/connectivity/ValidatedState;)Landroid/net/connectivity/com/android/metrics/NetworkDescription$Builder;

    .line 169
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->getScore()Landroid/net/connectivity/com/android/server/connectivity/FullScore;

    move-result-object p0

    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/FullScore;->getPoliciesInternal()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Landroid/net/connectivity/com/android/metrics/NetworkDescription$Builder;->setScorePolicies(J)Landroid/net/connectivity/com/android/metrics/NetworkDescription$Builder;

    .line 170
    invoke-virtual {v0}, Landroid/net/NetworkCapabilities;->getCapabilitiesInternal()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Landroid/net/connectivity/com/android/metrics/NetworkDescription$Builder;->setCapabilities(J)Landroid/net/connectivity/com/android/metrics/NetworkDescription$Builder;

    .line 171
    invoke-virtual {v0}, Landroid/net/NetworkCapabilities;->getEnterpriseIdsInternal()I

    move-result p0

    invoke-virtual {v1, p0}, Landroid/net/connectivity/com/android/metrics/NetworkDescription$Builder;->setEnterpriseId(I)Landroid/net/connectivity/com/android/metrics/NetworkDescription$Builder;

    .line 172
    invoke-virtual {v1}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->build()Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;

    move-result-object p0

    check-cast p0, Landroid/net/connectivity/com/android/metrics/NetworkDescription;

    return-object p0
.end method

.method public static getUidRangesProto(Ljava/util/Set;)Landroid/net/connectivity/com/android/metrics/UidRanges;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Landroid/net/UidRange;",
            ">;)",
            "Landroid/net/connectivity/com/android/metrics/UidRanges;"
        }
    .end annotation

    .line 220
    invoke-static {}, Landroid/net/connectivity/com/android/metrics/UidRanges;->newBuilder()Landroid/net/connectivity/com/android/metrics/UidRanges$Builder;

    move-result-object v0

    .line 221
    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_8
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2c

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/UidRange;

    .line 222
    invoke-static {}, Landroid/net/connectivity/com/android/metrics/UidRange;->newBuilder()Landroid/net/connectivity/com/android/metrics/UidRange$Builder;

    move-result-object v2

    .line 223
    iget v3, v1, Landroid/net/UidRange;->start:I

    invoke-virtual {v2, v3}, Landroid/net/connectivity/com/android/metrics/UidRange$Builder;->setBegin(I)Landroid/net/connectivity/com/android/metrics/UidRange$Builder;

    .line 224
    iget v1, v1, Landroid/net/UidRange;->stop:I

    invoke-virtual {v2, v1}, Landroid/net/connectivity/com/android/metrics/UidRange$Builder;->setEnd(I)Landroid/net/connectivity/com/android/metrics/UidRange$Builder;

    .line 225
    invoke-virtual {v2}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->build()Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;

    move-result-object v1

    check-cast v1, Landroid/net/connectivity/com/android/metrics/UidRange;

    invoke-virtual {v0, v1}, Landroid/net/connectivity/com/android/metrics/UidRanges$Builder;->addUidRange(Landroid/net/connectivity/com/android/metrics/UidRange;)Landroid/net/connectivity/com/android/metrics/UidRanges$Builder;

    goto :goto_8

    .line 227
    :cond_2c
    invoke-virtual {v0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->build()Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;

    move-result-object p0

    check-cast p0, Landroid/net/connectivity/com/android/metrics/UidRanges;

    return-object p0
.end method

.method public static getValidatedState(Landroid/net/NetworkCapabilities;)Landroid/net/connectivity/android/stats/connectivity/ValidatedState;
    .registers 2

    const/16 v0, 0x11

    .line 200
    invoke-virtual {p0, v0}, Landroid/net/NetworkCapabilities;->hasCapability(I)Z

    move-result v0

    if-eqz v0, :cond_b

    .line 201
    sget-object p0, Landroid/net/connectivity/android/stats/connectivity/ValidatedState;->VS_PORTAL:Landroid/net/connectivity/android/stats/connectivity/ValidatedState;

    return-object p0

    :cond_b
    const/16 v0, 0x18

    .line 203
    invoke-virtual {p0, v0}, Landroid/net/NetworkCapabilities;->hasCapability(I)Z

    move-result v0

    if-eqz v0, :cond_16

    .line 204
    sget-object p0, Landroid/net/connectivity/android/stats/connectivity/ValidatedState;->VS_PARTIAL:Landroid/net/connectivity/android/stats/connectivity/ValidatedState;

    return-object p0

    :cond_16
    const/16 v0, 0x10

    .line 206
    invoke-virtual {p0, v0}, Landroid/net/NetworkCapabilities;->hasCapability(I)Z

    move-result p0

    if-eqz p0, :cond_21

    .line 207
    sget-object p0, Landroid/net/connectivity/android/stats/connectivity/ValidatedState;->VS_VALID:Landroid/net/connectivity/android/stats/connectivity/ValidatedState;

    return-object p0

    .line 209
    :cond_21
    sget-object p0, Landroid/net/connectivity/android/stats/connectivity/ValidatedState;->VS_INVALID:Landroid/net/connectivity/android/stats/connectivity/ValidatedState;

    return-object p0
.end method

.method private shouldLogEvent(Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;)Z
    .registers 4

    .line 83
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;->getPreferenceOrderForNetd()I

    move-result p0

    const/16 p1, 0x28

    const/4 v0, 0x0

    if-eq p0, p1, :cond_a

    return v0

    :cond_a
    if-nez p2, :cond_d

    return v0

    .line 90
    :cond_d
    invoke-virtual {p2}, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->getCapsNoCopy()Landroid/net/NetworkCapabilities;

    move-result-object p0

    const/16 p1, 0xa

    invoke-virtual {p0, p1}, Landroid/net/NetworkCapabilities;->hasTransport(I)Z

    move-result p0

    const/4 p1, 0x1

    if-eqz p0, :cond_1b

    return p1

    .line 93
    :cond_1b
    invoke-virtual {p2}, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->getCapsNoCopy()Landroid/net/NetworkCapabilities;

    move-result-object p0

    const/16 p2, 0x26

    invoke-virtual {p0, p2}, Landroid/net/NetworkCapabilities;->hasCapability(I)Z

    move-result p0

    if-eqz p0, :cond_28

    return p1

    :cond_28
    return v0
.end method


# virtual methods
.method public addEvent(Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;J)V
    .registers 7

    .line 113
    invoke-direct {p0, p1, p2}, Landroid/net/connectivity/com/android/metrics/DefaultNetworkRematchMetrics;->shouldLogEvent(Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;)Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 117
    :cond_7
    iget-object v0, p0, Landroid/net/connectivity/com/android/metrics/DefaultNetworkRematchMetrics;->mBuilder:Landroid/net/connectivity/com/android/metrics/DefaultNetworkRematchInfoList$Builder;

    .line 118
    invoke-direct/range {p0 .. p5}, Landroid/net/connectivity/com/android/metrics/DefaultNetworkRematchMetrics;->getDefaultNetworkRematchInfo(Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;J)Landroid/net/connectivity/com/android/metrics/DefaultNetworkRematchInfo;

    move-result-object p0

    .line 117
    invoke-virtual {v0, p0}, Landroid/net/connectivity/com/android/metrics/DefaultNetworkRematchInfoList$Builder;->addDefaultNetworkRematchInfo(Landroid/net/connectivity/com/android/metrics/DefaultNetworkRematchInfo;)Landroid/net/connectivity/com/android/metrics/DefaultNetworkRematchInfoList$Builder;

    return-void
.end method

.method public writeStatsAndClear()V
    .registers 2

    const/4 v0, 0x0

    .line 125
    invoke-virtual {p0, v0}, Landroid/net/connectivity/com/android/metrics/DefaultNetworkRematchMetrics;->writeStatsAndClear(I)V

    return-void
.end method

.method public writeStatsAndClear(I)V
    .registers 6

    .line 132
    iget-object v0, p0, Landroid/net/connectivity/com/android/metrics/DefaultNetworkRematchMetrics;->mBuilder:Landroid/net/connectivity/com/android/metrics/DefaultNetworkRematchInfoList$Builder;

    invoke-virtual {v0}, Landroid/net/connectivity/com/android/metrics/DefaultNetworkRematchInfoList$Builder;->getDefaultNetworkRematchInfoCount()I

    move-result v0

    if-nez v0, :cond_9

    return-void

    .line 133
    :cond_9
    iget-object v0, p0, Landroid/net/connectivity/com/android/metrics/DefaultNetworkRematchMetrics;->mDeps:Landroid/net/connectivity/com/android/metrics/DefaultNetworkRematchMetrics$Dependencies;

    iget-wide v1, p0, Landroid/net/connectivity/com/android/metrics/DefaultNetworkRematchMetrics;->mSessionId:J

    iget-object v3, p0, Landroid/net/connectivity/com/android/metrics/DefaultNetworkRematchMetrics;->mBuilder:Landroid/net/connectivity/com/android/metrics/DefaultNetworkRematchInfoList$Builder;

    invoke-virtual {v3}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->build()Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;

    move-result-object v3

    check-cast v3, Landroid/net/connectivity/com/android/metrics/DefaultNetworkRematchInfoList;

    invoke-virtual {v0, v1, v2, p1, v3}, Landroid/net/connectivity/com/android/metrics/DefaultNetworkRematchMetrics$Dependencies;->writeStats(JILandroid/net/connectivity/com/android/metrics/DefaultNetworkRematchInfoList;)V

    .line 134
    iget-object p0, p0, Landroid/net/connectivity/com/android/metrics/DefaultNetworkRematchMetrics;->mBuilder:Landroid/net/connectivity/com/android/metrics/DefaultNetworkRematchInfoList$Builder;

    invoke-virtual {p0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->clear()Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;

    return-void
.end method
