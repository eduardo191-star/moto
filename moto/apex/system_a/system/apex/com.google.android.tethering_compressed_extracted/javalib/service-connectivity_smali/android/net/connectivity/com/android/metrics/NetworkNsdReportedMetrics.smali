.class public Landroid/net/connectivity/com/android/metrics/NetworkNsdReportedMetrics;
.super Ljava/lang/Object;
.source "NetworkNsdReportedMetrics.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/connectivity/com/android/metrics/NetworkNsdReportedMetrics$Dependencies;
    }
.end annotation


# instance fields
.field private final mClientId:I

.field private final mDependencies:Landroid/net/connectivity/com/android/metrics/NetworkNsdReportedMetrics$Dependencies;

.field private final mRandom:Ljava/util/Random;

.field private final mUid:I


# direct methods
.method public constructor <init>(II)V
    .registers 4

    .line 44
    new-instance v0, Landroid/net/connectivity/com/android/metrics/NetworkNsdReportedMetrics$Dependencies;

    invoke-direct {v0}, Landroid/net/connectivity/com/android/metrics/NetworkNsdReportedMetrics$Dependencies;-><init>()V

    invoke-direct {p0, p1, v0, p2}, Landroid/net/connectivity/com/android/metrics/NetworkNsdReportedMetrics;-><init>(ILandroid/net/connectivity/com/android/metrics/NetworkNsdReportedMetrics$Dependencies;I)V

    return-void
.end method

.method constructor <init>(ILandroid/net/connectivity/com/android/metrics/NetworkNsdReportedMetrics$Dependencies;I)V
    .registers 4

    .line 48
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 49
    iput p1, p0, Landroid/net/connectivity/com/android/metrics/NetworkNsdReportedMetrics;->mClientId:I

    .line 50
    iput-object p2, p0, Landroid/net/connectivity/com/android/metrics/NetworkNsdReportedMetrics;->mDependencies:Landroid/net/connectivity/com/android/metrics/NetworkNsdReportedMetrics$Dependencies;

    .line 51
    invoke-virtual {p2}, Landroid/net/connectivity/com/android/metrics/NetworkNsdReportedMetrics$Dependencies;->makeRandomGenerator()Ljava/util/Random;

    move-result-object p1

    iput-object p1, p0, Landroid/net/connectivity/com/android/metrics/NetworkNsdReportedMetrics;->mRandom:Ljava/util/Random;

    .line 52
    iput p3, p0, Landroid/net/connectivity/com/android/metrics/NetworkNsdReportedMetrics;->mUid:I

    return-void
.end method

.method private makeReportedBuilder(ZI)Landroid/net/connectivity/com/android/metrics/NetworkNsdReported$Builder;
    .registers 5

    .line 94
    invoke-static {}, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;->newBuilder()Landroid/net/connectivity/com/android/metrics/NetworkNsdReported$Builder;

    move-result-object v0

    .line 95
    invoke-virtual {v0, p1}, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported$Builder;->setIsLegacy(Z)Landroid/net/connectivity/com/android/metrics/NetworkNsdReported$Builder;

    .line 96
    iget p1, p0, Landroid/net/connectivity/com/android/metrics/NetworkNsdReportedMetrics;->mClientId:I

    invoke-virtual {v0, p1}, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported$Builder;->setClientId(I)Landroid/net/connectivity/com/android/metrics/NetworkNsdReported$Builder;

    .line 97
    iget-object p1, p0, Landroid/net/connectivity/com/android/metrics/NetworkNsdReportedMetrics;->mRandom:Ljava/util/Random;

    const/16 v1, 0x3e8

    invoke-virtual {p1, v1}, Ljava/util/Random;->nextInt(I)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported$Builder;->setRandomNumber(I)Landroid/net/connectivity/com/android/metrics/NetworkNsdReported$Builder;

    .line 98
    invoke-virtual {v0, p2}, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported$Builder;->setTransactionId(I)Landroid/net/connectivity/com/android/metrics/NetworkNsdReported$Builder;

    .line 99
    iget p0, p0, Landroid/net/connectivity/com/android/metrics/NetworkNsdReportedMetrics;->mUid:I

    invoke-virtual {v0, p0}, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported$Builder;->setUid(I)Landroid/net/connectivity/com/android/metrics/NetworkNsdReported$Builder;

    return-object v0
.end method


# virtual methods
.method public reportServiceDiscoveryFailed(ZIJ)V
    .registers 5

    .line 182
    invoke-direct {p0, p1, p2}, Landroid/net/connectivity/com/android/metrics/NetworkNsdReportedMetrics;->makeReportedBuilder(ZI)Landroid/net/connectivity/com/android/metrics/NetworkNsdReported$Builder;

    move-result-object p1

    .line 183
    sget-object p2, Landroid/net/connectivity/android/stats/connectivity/NsdEventType;->NET_DISCOVER:Landroid/net/connectivity/android/stats/connectivity/NsdEventType;

    invoke-virtual {p1, p2}, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported$Builder;->setType(Landroid/net/connectivity/android/stats/connectivity/NsdEventType;)Landroid/net/connectivity/com/android/metrics/NetworkNsdReported$Builder;

    .line 184
    sget-object p2, Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;->MQR_SERVICE_DISCOVERY_FAILED:Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;

    invoke-virtual {p1, p2}, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported$Builder;->setQueryResult(Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;)Landroid/net/connectivity/com/android/metrics/NetworkNsdReported$Builder;

    .line 185
    invoke-virtual {p1, p3, p4}, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported$Builder;->setEventDurationMillisec(J)Landroid/net/connectivity/com/android/metrics/NetworkNsdReported$Builder;

    .line 186
    iget-object p0, p0, Landroid/net/connectivity/com/android/metrics/NetworkNsdReportedMetrics;->mDependencies:Landroid/net/connectivity/com/android/metrics/NetworkNsdReportedMetrics$Dependencies;

    invoke-virtual {p1}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->build()Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;

    move-result-object p1

    check-cast p1, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;

    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/metrics/NetworkNsdReportedMetrics$Dependencies;->statsWrite(Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;)V

    return-void
.end method

.method public reportServiceDiscoveryStarted(ZI)V
    .registers 3

    .line 167
    invoke-direct {p0, p1, p2}, Landroid/net/connectivity/com/android/metrics/NetworkNsdReportedMetrics;->makeReportedBuilder(ZI)Landroid/net/connectivity/com/android/metrics/NetworkNsdReported$Builder;

    move-result-object p1

    .line 168
    sget-object p2, Landroid/net/connectivity/android/stats/connectivity/NsdEventType;->NET_DISCOVER:Landroid/net/connectivity/android/stats/connectivity/NsdEventType;

    invoke-virtual {p1, p2}, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported$Builder;->setType(Landroid/net/connectivity/android/stats/connectivity/NsdEventType;)Landroid/net/connectivity/com/android/metrics/NetworkNsdReported$Builder;

    .line 169
    sget-object p2, Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;->MQR_SERVICE_DISCOVERY_STARTED:Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;

    invoke-virtual {p1, p2}, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported$Builder;->setQueryResult(Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;)Landroid/net/connectivity/com/android/metrics/NetworkNsdReported$Builder;

    .line 170
    iget-object p0, p0, Landroid/net/connectivity/com/android/metrics/NetworkNsdReportedMetrics;->mDependencies:Landroid/net/connectivity/com/android/metrics/NetworkNsdReportedMetrics$Dependencies;

    invoke-virtual {p1}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->build()Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;

    move-result-object p1

    check-cast p1, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;

    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/metrics/NetworkNsdReportedMetrics$Dependencies;->statsWrite(Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;)V

    return-void
.end method

.method public reportServiceDiscoveryStop(ZIJIIIIZI)V
    .registers 11

    .line 203
    invoke-direct {p0, p1, p2}, Landroid/net/connectivity/com/android/metrics/NetworkNsdReportedMetrics;->makeReportedBuilder(ZI)Landroid/net/connectivity/com/android/metrics/NetworkNsdReported$Builder;

    move-result-object p1

    .line 204
    sget-object p2, Landroid/net/connectivity/android/stats/connectivity/NsdEventType;->NET_DISCOVER:Landroid/net/connectivity/android/stats/connectivity/NsdEventType;

    invoke-virtual {p1, p2}, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported$Builder;->setType(Landroid/net/connectivity/android/stats/connectivity/NsdEventType;)Landroid/net/connectivity/com/android/metrics/NetworkNsdReported$Builder;

    .line 205
    sget-object p2, Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;->MQR_SERVICE_DISCOVERY_STOP:Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;

    invoke-virtual {p1, p2}, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported$Builder;->setQueryResult(Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;)Landroid/net/connectivity/com/android/metrics/NetworkNsdReported$Builder;

    .line 206
    invoke-virtual {p1, p3, p4}, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported$Builder;->setEventDurationMillisec(J)Landroid/net/connectivity/com/android/metrics/NetworkNsdReported$Builder;

    .line 207
    invoke-virtual {p1, p5}, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported$Builder;->setFoundCallbackCount(I)Landroid/net/connectivity/com/android/metrics/NetworkNsdReported$Builder;

    .line 208
    invoke-virtual {p1, p6}, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported$Builder;->setLostCallbackCount(I)Landroid/net/connectivity/com/android/metrics/NetworkNsdReported$Builder;

    .line 209
    invoke-virtual {p1, p7}, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported$Builder;->setFoundServiceCount(I)Landroid/net/connectivity/com/android/metrics/NetworkNsdReported$Builder;

    .line 210
    invoke-virtual {p1, p8}, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported$Builder;->setSentQueryCount(I)Landroid/net/connectivity/com/android/metrics/NetworkNsdReported$Builder;

    .line 211
    invoke-virtual {p1, p9}, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported$Builder;->setIsKnownService(Z)Landroid/net/connectivity/com/android/metrics/NetworkNsdReported$Builder;

    .line 212
    invoke-virtual {p1, p10}, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported$Builder;->setCachedServiceExpiredCount(I)Landroid/net/connectivity/com/android/metrics/NetworkNsdReported$Builder;

    .line 213
    iget-object p0, p0, Landroid/net/connectivity/com/android/metrics/NetworkNsdReportedMetrics;->mDependencies:Landroid/net/connectivity/com/android/metrics/NetworkNsdReportedMetrics$Dependencies;

    invoke-virtual {p1}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->build()Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;

    move-result-object p1

    check-cast p1, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;

    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/metrics/NetworkNsdReportedMetrics$Dependencies;->statsWrite(Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;)V

    return-void
.end method

.method public reportServiceInfoCallbackRegistered(I)V
    .registers 3

    const/4 v0, 0x0

    .line 277
    invoke-direct {p0, v0, p1}, Landroid/net/connectivity/com/android/metrics/NetworkNsdReportedMetrics;->makeReportedBuilder(ZI)Landroid/net/connectivity/com/android/metrics/NetworkNsdReported$Builder;

    move-result-object p1

    .line 278
    sget-object v0, Landroid/net/connectivity/android/stats/connectivity/NsdEventType;->NET_SERVICE_INFO_CALLBACK:Landroid/net/connectivity/android/stats/connectivity/NsdEventType;

    invoke-virtual {p1, v0}, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported$Builder;->setType(Landroid/net/connectivity/android/stats/connectivity/NsdEventType;)Landroid/net/connectivity/com/android/metrics/NetworkNsdReported$Builder;

    .line 279
    sget-object v0, Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;->MQR_SERVICE_INFO_CALLBACK_REGISTERED:Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;

    invoke-virtual {p1, v0}, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported$Builder;->setQueryResult(Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;)Landroid/net/connectivity/com/android/metrics/NetworkNsdReported$Builder;

    .line 280
    iget-object p0, p0, Landroid/net/connectivity/com/android/metrics/NetworkNsdReportedMetrics;->mDependencies:Landroid/net/connectivity/com/android/metrics/NetworkNsdReportedMetrics$Dependencies;

    invoke-virtual {p1}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->build()Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;

    move-result-object p1

    check-cast p1, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;

    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/metrics/NetworkNsdReportedMetrics$Dependencies;->statsWrite(Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;)V

    return-void
.end method

.method public reportServiceInfoCallbackRegistrationFailed(I)V
    .registers 3

    const/4 v0, 0x0

    .line 290
    invoke-direct {p0, v0, p1}, Landroid/net/connectivity/com/android/metrics/NetworkNsdReportedMetrics;->makeReportedBuilder(ZI)Landroid/net/connectivity/com/android/metrics/NetworkNsdReported$Builder;

    move-result-object p1

    .line 291
    sget-object v0, Landroid/net/connectivity/android/stats/connectivity/NsdEventType;->NET_SERVICE_INFO_CALLBACK:Landroid/net/connectivity/android/stats/connectivity/NsdEventType;

    invoke-virtual {p1, v0}, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported$Builder;->setType(Landroid/net/connectivity/android/stats/connectivity/NsdEventType;)Landroid/net/connectivity/com/android/metrics/NetworkNsdReported$Builder;

    .line 292
    sget-object v0, Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;->MQR_SERVICE_INFO_CALLBACK_REGISTRATION_FAILED:Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;

    invoke-virtual {p1, v0}, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported$Builder;->setQueryResult(Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;)Landroid/net/connectivity/com/android/metrics/NetworkNsdReported$Builder;

    .line 293
    iget-object p0, p0, Landroid/net/connectivity/com/android/metrics/NetworkNsdReportedMetrics;->mDependencies:Landroid/net/connectivity/com/android/metrics/NetworkNsdReportedMetrics$Dependencies;

    invoke-virtual {p1}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->build()Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;

    move-result-object p1

    check-cast p1, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;

    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/metrics/NetworkNsdReportedMetrics$Dependencies;->statsWrite(Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;)V

    return-void
.end method

.method public reportServiceInfoCallbackUnregistered(IJIIZII)V
    .registers 10

    const/4 v0, 0x0

    .line 310
    invoke-direct {p0, v0, p1}, Landroid/net/connectivity/com/android/metrics/NetworkNsdReportedMetrics;->makeReportedBuilder(ZI)Landroid/net/connectivity/com/android/metrics/NetworkNsdReported$Builder;

    move-result-object p1

    .line 311
    sget-object v0, Landroid/net/connectivity/android/stats/connectivity/NsdEventType;->NET_SERVICE_INFO_CALLBACK:Landroid/net/connectivity/android/stats/connectivity/NsdEventType;

    invoke-virtual {p1, v0}, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported$Builder;->setType(Landroid/net/connectivity/android/stats/connectivity/NsdEventType;)Landroid/net/connectivity/com/android/metrics/NetworkNsdReported$Builder;

    .line 312
    sget-object v0, Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;->MQR_SERVICE_INFO_CALLBACK_UNREGISTERED:Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;

    invoke-virtual {p1, v0}, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported$Builder;->setQueryResult(Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;)Landroid/net/connectivity/com/android/metrics/NetworkNsdReported$Builder;

    .line 313
    invoke-virtual {p1, p2, p3}, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported$Builder;->setEventDurationMillisec(J)Landroid/net/connectivity/com/android/metrics/NetworkNsdReported$Builder;

    .line 314
    invoke-virtual {p1, p4}, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported$Builder;->setFoundCallbackCount(I)Landroid/net/connectivity/com/android/metrics/NetworkNsdReported$Builder;

    .line 315
    invoke-virtual {p1, p5}, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported$Builder;->setLostCallbackCount(I)Landroid/net/connectivity/com/android/metrics/NetworkNsdReported$Builder;

    .line 316
    invoke-virtual {p1, p6}, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported$Builder;->setIsKnownService(Z)Landroid/net/connectivity/com/android/metrics/NetworkNsdReported$Builder;

    .line 317
    invoke-virtual {p1, p7}, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported$Builder;->setSentQueryCount(I)Landroid/net/connectivity/com/android/metrics/NetworkNsdReported$Builder;

    .line 318
    invoke-virtual {p1, p8}, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported$Builder;->setCachedServiceExpiredCount(I)Landroid/net/connectivity/com/android/metrics/NetworkNsdReported$Builder;

    .line 319
    iget-object p0, p0, Landroid/net/connectivity/com/android/metrics/NetworkNsdReportedMetrics;->mDependencies:Landroid/net/connectivity/com/android/metrics/NetworkNsdReportedMetrics$Dependencies;

    invoke-virtual {p1}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->build()Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;

    move-result-object p1

    check-cast p1, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;

    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/metrics/NetworkNsdReportedMetrics$Dependencies;->statsWrite(Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;)V

    return-void
.end method

.method public reportServiceRegistrationFailed(ZIJ)V
    .registers 5

    .line 128
    invoke-direct {p0, p1, p2}, Landroid/net/connectivity/com/android/metrics/NetworkNsdReportedMetrics;->makeReportedBuilder(ZI)Landroid/net/connectivity/com/android/metrics/NetworkNsdReported$Builder;

    move-result-object p1

    .line 129
    sget-object p2, Landroid/net/connectivity/android/stats/connectivity/NsdEventType;->NET_REGISTER:Landroid/net/connectivity/android/stats/connectivity/NsdEventType;

    invoke-virtual {p1, p2}, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported$Builder;->setType(Landroid/net/connectivity/android/stats/connectivity/NsdEventType;)Landroid/net/connectivity/com/android/metrics/NetworkNsdReported$Builder;

    .line 130
    sget-object p2, Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;->MQR_SERVICE_REGISTRATION_FAILED:Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;

    invoke-virtual {p1, p2}, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported$Builder;->setQueryResult(Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;)Landroid/net/connectivity/com/android/metrics/NetworkNsdReported$Builder;

    .line 131
    invoke-virtual {p1, p3, p4}, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported$Builder;->setEventDurationMillisec(J)Landroid/net/connectivity/com/android/metrics/NetworkNsdReported$Builder;

    .line 132
    iget-object p0, p0, Landroid/net/connectivity/com/android/metrics/NetworkNsdReportedMetrics;->mDependencies:Landroid/net/connectivity/com/android/metrics/NetworkNsdReportedMetrics$Dependencies;

    invoke-virtual {p1}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->build()Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;

    move-result-object p1

    check-cast p1, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;

    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/metrics/NetworkNsdReportedMetrics$Dependencies;->statsWrite(Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;)V

    return-void
.end method

.method public reportServiceRegistrationSucceeded(ZIJ)V
    .registers 5

    .line 112
    invoke-direct {p0, p1, p2}, Landroid/net/connectivity/com/android/metrics/NetworkNsdReportedMetrics;->makeReportedBuilder(ZI)Landroid/net/connectivity/com/android/metrics/NetworkNsdReported$Builder;

    move-result-object p1

    .line 113
    sget-object p2, Landroid/net/connectivity/android/stats/connectivity/NsdEventType;->NET_REGISTER:Landroid/net/connectivity/android/stats/connectivity/NsdEventType;

    invoke-virtual {p1, p2}, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported$Builder;->setType(Landroid/net/connectivity/android/stats/connectivity/NsdEventType;)Landroid/net/connectivity/com/android/metrics/NetworkNsdReported$Builder;

    .line 114
    sget-object p2, Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;->MQR_SERVICE_REGISTERED:Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;

    invoke-virtual {p1, p2}, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported$Builder;->setQueryResult(Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;)Landroid/net/connectivity/com/android/metrics/NetworkNsdReported$Builder;

    .line 115
    invoke-virtual {p1, p3, p4}, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported$Builder;->setEventDurationMillisec(J)Landroid/net/connectivity/com/android/metrics/NetworkNsdReported$Builder;

    .line 116
    iget-object p0, p0, Landroid/net/connectivity/com/android/metrics/NetworkNsdReportedMetrics;->mDependencies:Landroid/net/connectivity/com/android/metrics/NetworkNsdReportedMetrics$Dependencies;

    invoke-virtual {p1}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->build()Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;

    move-result-object p1

    check-cast p1, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;

    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/metrics/NetworkNsdReportedMetrics$Dependencies;->statsWrite(Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;)V

    return-void
.end method

.method public reportServiceResolutionFailed(ZIJ)V
    .registers 5

    .line 245
    invoke-direct {p0, p1, p2}, Landroid/net/connectivity/com/android/metrics/NetworkNsdReportedMetrics;->makeReportedBuilder(ZI)Landroid/net/connectivity/com/android/metrics/NetworkNsdReported$Builder;

    move-result-object p1

    .line 246
    sget-object p2, Landroid/net/connectivity/android/stats/connectivity/NsdEventType;->NET_RESOLVE:Landroid/net/connectivity/android/stats/connectivity/NsdEventType;

    invoke-virtual {p1, p2}, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported$Builder;->setType(Landroid/net/connectivity/android/stats/connectivity/NsdEventType;)Landroid/net/connectivity/com/android/metrics/NetworkNsdReported$Builder;

    .line 247
    sget-object p2, Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;->MQR_SERVICE_RESOLUTION_FAILED:Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;

    invoke-virtual {p1, p2}, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported$Builder;->setQueryResult(Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;)Landroid/net/connectivity/com/android/metrics/NetworkNsdReported$Builder;

    .line 248
    invoke-virtual {p1, p3, p4}, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported$Builder;->setEventDurationMillisec(J)Landroid/net/connectivity/com/android/metrics/NetworkNsdReported$Builder;

    .line 249
    iget-object p0, p0, Landroid/net/connectivity/com/android/metrics/NetworkNsdReportedMetrics;->mDependencies:Landroid/net/connectivity/com/android/metrics/NetworkNsdReportedMetrics$Dependencies;

    invoke-virtual {p1}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->build()Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;

    move-result-object p1

    check-cast p1, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;

    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/metrics/NetworkNsdReportedMetrics$Dependencies;->statsWrite(Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;)V

    return-void
.end method

.method public reportServiceResolutionStop(ZIJI)V
    .registers 6

    .line 262
    invoke-direct {p0, p1, p2}, Landroid/net/connectivity/com/android/metrics/NetworkNsdReportedMetrics;->makeReportedBuilder(ZI)Landroid/net/connectivity/com/android/metrics/NetworkNsdReported$Builder;

    move-result-object p1

    .line 263
    sget-object p2, Landroid/net/connectivity/android/stats/connectivity/NsdEventType;->NET_RESOLVE:Landroid/net/connectivity/android/stats/connectivity/NsdEventType;

    invoke-virtual {p1, p2}, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported$Builder;->setType(Landroid/net/connectivity/android/stats/connectivity/NsdEventType;)Landroid/net/connectivity/com/android/metrics/NetworkNsdReported$Builder;

    .line 264
    sget-object p2, Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;->MQR_SERVICE_RESOLUTION_STOP:Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;

    invoke-virtual {p1, p2}, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported$Builder;->setQueryResult(Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;)Landroid/net/connectivity/com/android/metrics/NetworkNsdReported$Builder;

    .line 265
    invoke-virtual {p1, p3, p4}, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported$Builder;->setEventDurationMillisec(J)Landroid/net/connectivity/com/android/metrics/NetworkNsdReported$Builder;

    .line 266
    invoke-virtual {p1, p5}, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported$Builder;->setSentQueryCount(I)Landroid/net/connectivity/com/android/metrics/NetworkNsdReported$Builder;

    .line 267
    iget-object p0, p0, Landroid/net/connectivity/com/android/metrics/NetworkNsdReportedMetrics;->mDependencies:Landroid/net/connectivity/com/android/metrics/NetworkNsdReportedMetrics$Dependencies;

    invoke-virtual {p1}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->build()Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;

    move-result-object p1

    check-cast p1, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;

    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/metrics/NetworkNsdReportedMetrics$Dependencies;->statsWrite(Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;)V

    return-void
.end method

.method public reportServiceResolved(ZIJZI)V
    .registers 7

    .line 227
    invoke-direct {p0, p1, p2}, Landroid/net/connectivity/com/android/metrics/NetworkNsdReportedMetrics;->makeReportedBuilder(ZI)Landroid/net/connectivity/com/android/metrics/NetworkNsdReported$Builder;

    move-result-object p1

    .line 228
    sget-object p2, Landroid/net/connectivity/android/stats/connectivity/NsdEventType;->NET_RESOLVE:Landroid/net/connectivity/android/stats/connectivity/NsdEventType;

    invoke-virtual {p1, p2}, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported$Builder;->setType(Landroid/net/connectivity/android/stats/connectivity/NsdEventType;)Landroid/net/connectivity/com/android/metrics/NetworkNsdReported$Builder;

    .line 229
    sget-object p2, Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;->MQR_SERVICE_RESOLVED:Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;

    invoke-virtual {p1, p2}, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported$Builder;->setQueryResult(Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;)Landroid/net/connectivity/com/android/metrics/NetworkNsdReported$Builder;

    .line 230
    invoke-virtual {p1, p3, p4}, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported$Builder;->setEventDurationMillisec(J)Landroid/net/connectivity/com/android/metrics/NetworkNsdReported$Builder;

    .line 231
    invoke-virtual {p1, p5}, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported$Builder;->setIsKnownService(Z)Landroid/net/connectivity/com/android/metrics/NetworkNsdReported$Builder;

    .line 232
    invoke-virtual {p1, p6}, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported$Builder;->setSentQueryCount(I)Landroid/net/connectivity/com/android/metrics/NetworkNsdReported$Builder;

    .line 233
    iget-object p0, p0, Landroid/net/connectivity/com/android/metrics/NetworkNsdReportedMetrics;->mDependencies:Landroid/net/connectivity/com/android/metrics/NetworkNsdReportedMetrics$Dependencies;

    invoke-virtual {p1}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->build()Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;

    move-result-object p1

    check-cast p1, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;

    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/metrics/NetworkNsdReportedMetrics$Dependencies;->statsWrite(Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;)V

    return-void
.end method

.method public reportServiceUnregistration(ZIJIIII)V
    .registers 9

    .line 149
    invoke-direct {p0, p1, p2}, Landroid/net/connectivity/com/android/metrics/NetworkNsdReportedMetrics;->makeReportedBuilder(ZI)Landroid/net/connectivity/com/android/metrics/NetworkNsdReported$Builder;

    move-result-object p1

    .line 150
    sget-object p2, Landroid/net/connectivity/android/stats/connectivity/NsdEventType;->NET_REGISTER:Landroid/net/connectivity/android/stats/connectivity/NsdEventType;

    invoke-virtual {p1, p2}, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported$Builder;->setType(Landroid/net/connectivity/android/stats/connectivity/NsdEventType;)Landroid/net/connectivity/com/android/metrics/NetworkNsdReported$Builder;

    .line 151
    sget-object p2, Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;->MQR_SERVICE_UNREGISTERED:Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;

    invoke-virtual {p1, p2}, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported$Builder;->setQueryResult(Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;)Landroid/net/connectivity/com/android/metrics/NetworkNsdReported$Builder;

    .line 152
    invoke-virtual {p1, p3, p4}, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported$Builder;->setEventDurationMillisec(J)Landroid/net/connectivity/com/android/metrics/NetworkNsdReported$Builder;

    .line 153
    invoke-virtual {p1, p5}, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported$Builder;->setRepliedRequestsCount(I)Landroid/net/connectivity/com/android/metrics/NetworkNsdReported$Builder;

    .line 154
    invoke-virtual {p1, p6}, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported$Builder;->setSentPacketCount(I)Landroid/net/connectivity/com/android/metrics/NetworkNsdReported$Builder;

    .line 155
    invoke-virtual {p1, p7}, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported$Builder;->setConflictDuringProbingCount(I)Landroid/net/connectivity/com/android/metrics/NetworkNsdReported$Builder;

    .line 156
    invoke-virtual {p1, p8}, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported$Builder;->setConflictAfterProbingCount(I)Landroid/net/connectivity/com/android/metrics/NetworkNsdReported$Builder;

    .line 157
    iget-object p0, p0, Landroid/net/connectivity/com/android/metrics/NetworkNsdReportedMetrics;->mDependencies:Landroid/net/connectivity/com/android/metrics/NetworkNsdReportedMetrics$Dependencies;

    invoke-virtual {p1}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->build()Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;

    move-result-object p1

    check-cast p1, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;

    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/metrics/NetworkNsdReportedMetrics$Dependencies;->statsWrite(Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;)V

    return-void
.end method
