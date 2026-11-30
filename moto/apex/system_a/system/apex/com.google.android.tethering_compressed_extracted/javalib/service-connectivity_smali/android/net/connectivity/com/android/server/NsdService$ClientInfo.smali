.class Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;
.super Ljava/lang/Object;
.source "NsdService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/NsdService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ClientInfo"
.end annotation


# instance fields
.field private final mCb:Landroid/net/connectivity/android/net/nsd/INsdManagerCallback;

.field private final mClientLogs:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

.field private final mClientRequests:Landroid/util/SparseArray;

.field private mIsOffloadEngine:Z

.field private mIsPreSClient:Z

.field private final mMetrics:Landroid/net/connectivity/com/android/metrics/NetworkNsdReportedMetrics;

.field private final mPackageName:Ljava/lang/String;

.field private final mPid:I

.field private mResolvedService:Landroid/net/nsd/NsdServiceInfo;

.field private final mUid:I

.field private final mUseJavaBackend:Z

.field final synthetic this$0:Landroid/net/connectivity/com/android/server/NsdService;


# direct methods
.method static bridge synthetic -$$Nest$fgetmClientRequests(Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;)Landroid/util/SparseArray;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->mClientRequests:Landroid/util/SparseArray;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmPackageName(Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;)Ljava/lang/String;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->mPackageName:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmPid(Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;)I
    .registers 1

    .line 0
    iget p0, p0, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->mPid:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmResolvedService(Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;)Landroid/net/nsd/NsdServiceInfo;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->mResolvedService:Landroid/net/nsd/NsdServiceInfo;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmUid(Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;)I
    .registers 1

    .line 0
    iget p0, p0, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->mUid:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmUseJavaBackend(Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->mUseJavaBackend:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fputmResolvedService(Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;Landroid/net/nsd/NsdServiceInfo;)V
    .registers 2

    .line 0
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->mResolvedService:Landroid/net/nsd/NsdServiceInfo;

    return-void
.end method

.method static bridge synthetic -$$Nest$mexpungeAllRequests(Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->expungeAllRequests()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mgetClientRequestId(Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;I)I
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->getClientRequestId(I)I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$misPreSClient(Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;)Z
    .registers 1

    .line 0
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->isPreSClient()Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mlog(Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;Ljava/lang/String;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->log(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mmarkIsOffloadEngine(Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->markIsOffloadEngine()V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetPreSClient(Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->setPreSClient()V

    return-void
.end method

.method static bridge synthetic -$$Nest$munregisterMdnsListenerFromRequest(Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;)Landroid/net/connectivity/com/android/server/NsdService$MdnsListener;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->unregisterMdnsListenerFromRequest(Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;)Landroid/net/connectivity/com/android/server/NsdService$MdnsListener;

    move-result-object p0

    return-object p0
.end method

.method private constructor <init>(Landroid/net/connectivity/com/android/server/NsdService;Landroid/net/connectivity/android/net/nsd/INsdManagerCallback;IILjava/lang/String;ZLandroid/net/connectivity/com/android/net/module/util/SharedLog;Landroid/net/connectivity/com/android/metrics/NetworkNsdReportedMetrics;)V
    .registers 9

    .line 3605
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->this$0:Landroid/net/connectivity/com/android/server/NsdService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 3588
    new-instance p1, Landroid/util/SparseArray;

    invoke-direct {p1}, Landroid/util/SparseArray;-><init>()V

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->mClientRequests:Landroid/util/SparseArray;

    const/4 p1, 0x0

    .line 3591
    iput-boolean p1, p0, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->mIsPreSClient:Z

    .line 3602
    iput-boolean p1, p0, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->mIsOffloadEngine:Z

    .line 3606
    iput-object p2, p0, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->mCb:Landroid/net/connectivity/android/net/nsd/INsdManagerCallback;

    .line 3607
    iput p3, p0, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->mUid:I

    .line 3608
    iput p4, p0, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->mPid:I

    .line 3609
    iput-object p5, p0, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->mPackageName:Ljava/lang/String;

    .line 3610
    iput-boolean p6, p0, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->mUseJavaBackend:Z

    .line 3611
    iput-object p7, p0, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->mClientLogs:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    .line 3612
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "New client. useJavaBackend="

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p7, p1}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->log(Ljava/lang/String;)V

    .line 3613
    iput-object p8, p0, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->mMetrics:Landroid/net/connectivity/com/android/metrics/NetworkNsdReportedMetrics;

    return-void
.end method

.method synthetic constructor <init>(Landroid/net/connectivity/com/android/server/NsdService;Landroid/net/connectivity/android/net/nsd/INsdManagerCallback;IILjava/lang/String;ZLandroid/net/connectivity/com/android/net/module/util/SharedLog;Landroid/net/connectivity/com/android/metrics/NetworkNsdReportedMetrics;Landroid/net/connectivity/com/android/server/NsdService-IA;)V
    .registers 10

    .line 0
    invoke-direct/range {p0 .. p8}, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;-><init>(Landroid/net/connectivity/com/android/server/NsdService;Landroid/net/connectivity/android/net/nsd/INsdManagerCallback;IILjava/lang/String;ZLandroid/net/connectivity/com/android/net/module/util/SharedLog;Landroid/net/connectivity/com/android/metrics/NetworkNsdReportedMetrics;)V

    return-void
.end method

.method private expungeAllRequests()V
    .registers 15

    .line 3669
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->mClientLogs:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    const-string v1, "Client unregistered. expungeAllRequests!"

    invoke-virtual {v0, v1}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->log(Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 3671
    :goto_8
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->mClientRequests:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v1

    .line 3764
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->mClientRequests:Landroid/util/SparseArray;

    if-ge v0, v1, :cond_1ba

    .line 3672
    invoke-virtual {v2, v0}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v1

    .line 3673
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->mClientRequests:Landroid/util/SparseArray;

    invoke-virtual {v2, v0}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;

    .line 3674
    invoke-static {v2}, Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;->-$$Nest$fgetmTransactionId(Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;)I

    move-result v5

    .line 3675
    iget-object v3, p0, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->this$0:Landroid/net/connectivity/com/android/server/NsdService;

    invoke-static {v3}, Landroid/net/connectivity/com/android/server/NsdService;->-$$Nest$fgetmTransactionIdToClientInfoMap(Landroid/net/connectivity/com/android/server/NsdService;)Landroid/util/SparseArray;

    move-result-object v3

    invoke-virtual {v3, v5}, Landroid/util/SparseArray;->remove(I)V

    .line 3676
    sget-boolean v3, Landroid/net/connectivity/com/android/server/NsdService;->DBG:Z

    if-eqz v3, :cond_58

    .line 3677
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Terminating clientRequestId "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " transactionId "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " type "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->mClientRequests:Landroid/util/SparseArray;

    .line 3679
    invoke-virtual {v4, v1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 3677
    const-string v3, "NsdService"

    invoke-static {v3, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3682
    :cond_58
    instance-of v1, v2, Landroid/net/connectivity/com/android/server/NsdService$DiscoveryManagerRequest;

    if-eqz v1, :cond_ed

    .line 3683
    invoke-direct {p0, v2}, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->unregisterMdnsListenerFromRequest(Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;)Landroid/net/connectivity/com/android/server/NsdService$MdnsListener;

    move-result-object v1

    .line 3684
    instance-of v3, v1, Landroid/net/connectivity/com/android/server/NsdService$DiscoveryListener;

    if-nez v3, :cond_bc

    instance-of v3, v1, Landroid/net/connectivity/com/android/server/NsdService$PickerListener;

    if-eqz v3, :cond_69

    goto :goto_bc

    .line 3694
    :cond_69
    instance-of v3, v1, Landroid/net/connectivity/com/android/server/NsdService$ResolutionListener;

    if-eqz v3, :cond_86

    .line 3695
    iget-object v3, p0, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->mMetrics:Landroid/net/connectivity/com/android/metrics/NetworkNsdReportedMetrics;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->this$0:Landroid/net/connectivity/com/android/server/NsdService;

    invoke-static {v1}, Landroid/net/connectivity/com/android/server/NsdService;->-$$Nest$fgetmClock(Landroid/net/connectivity/com/android/server/NsdService;)Landroid/net/connectivity/com/android/server/connectivity/mdns/util/MdnsUtils$Clock;

    move-result-object v1

    .line 3696
    invoke-virtual {v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/util/MdnsUtils$Clock;->elapsedRealtime()J

    move-result-wide v6

    invoke-virtual {v2, v6, v7}, Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;->calculateRequestDurationMs(J)J

    move-result-wide v6

    .line 3697
    invoke-virtual {v2}, Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;->getSentQueryCount()I

    move-result v8

    const/4 v4, 0x0

    .line 3695
    invoke-virtual/range {v3 .. v8}, Landroid/net/connectivity/com/android/metrics/NetworkNsdReportedMetrics;->reportServiceResolutionStop(ZIJI)V

    goto :goto_e8

    .line 3698
    :cond_86
    instance-of v1, v1, Landroid/net/connectivity/com/android/server/NsdService$ServiceInfoListener;

    if-eqz v1, :cond_b4

    .line 3699
    iget-object v3, p0, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->mMetrics:Landroid/net/connectivity/com/android/metrics/NetworkNsdReportedMetrics;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->this$0:Landroid/net/connectivity/com/android/server/NsdService;

    invoke-static {v1}, Landroid/net/connectivity/com/android/server/NsdService;->-$$Nest$fgetmClock(Landroid/net/connectivity/com/android/server/NsdService;)Landroid/net/connectivity/com/android/server/connectivity/mdns/util/MdnsUtils$Clock;

    move-result-object v1

    .line 3700
    invoke-virtual {v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/util/MdnsUtils$Clock;->elapsedRealtime()J

    move-result-wide v6

    invoke-virtual {v2, v6, v7}, Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;->calculateRequestDurationMs(J)J

    move-result-wide v6

    move v4, v5

    move-wide v5, v6

    .line 3701
    invoke-virtual {v2}, Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;->getFoundServiceCount()I

    move-result v7

    .line 3702
    invoke-virtual {v2}, Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;->getLostServiceCount()I

    move-result v8

    .line 3703
    invoke-virtual {v2}, Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;->isServiceFromCache()Z

    move-result v9

    .line 3704
    invoke-virtual {v2}, Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;->getSentQueryCount()I

    move-result v10

    .line 3705
    invoke-virtual {v2}, Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;->getCachedServiceExpiredCount()I

    move-result v11

    .line 3699
    invoke-virtual/range {v3 .. v11}, Landroid/net/connectivity/com/android/metrics/NetworkNsdReportedMetrics;->reportServiceInfoCallbackUnregistered(IJIIZII)V

    goto :goto_e8

    .line 3707
    :cond_b4
    new-instance p0, Ljava/lang/RuntimeException;

    const-string v0, "MdnsListener type not supported"

    invoke-direct {p0, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 3686
    :cond_bc
    :goto_bc
    iget-object v3, p0, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->mMetrics:Landroid/net/connectivity/com/android/metrics/NetworkNsdReportedMetrics;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->this$0:Landroid/net/connectivity/com/android/server/NsdService;

    invoke-static {v1}, Landroid/net/connectivity/com/android/server/NsdService;->-$$Nest$fgetmClock(Landroid/net/connectivity/com/android/server/NsdService;)Landroid/net/connectivity/com/android/server/connectivity/mdns/util/MdnsUtils$Clock;

    move-result-object v1

    .line 3687
    invoke-virtual {v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/util/MdnsUtils$Clock;->elapsedRealtime()J

    move-result-wide v6

    invoke-virtual {v2, v6, v7}, Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;->calculateRequestDurationMs(J)J

    move-result-wide v6

    .line 3688
    invoke-virtual {v2}, Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;->getFoundServiceCount()I

    move-result v8

    .line 3689
    invoke-virtual {v2}, Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;->getLostServiceCount()I

    move-result v9

    .line 3690
    invoke-virtual {v2}, Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;->getServicesCount()I

    move-result v10

    .line 3691
    invoke-virtual {v2}, Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;->getSentQueryCount()I

    move-result v11

    .line 3692
    invoke-virtual {v2}, Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;->isServiceFromCache()Z

    move-result v12

    .line 3693
    invoke-virtual {v2}, Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;->getCachedServiceExpiredCount()I

    move-result v13

    const/4 v4, 0x0

    .line 3686
    invoke-virtual/range {v3 .. v13}, Landroid/net/connectivity/com/android/metrics/NetworkNsdReportedMetrics;->reportServiceDiscoveryStop(ZIJIIIIZI)V

    .line 3709
    :goto_e8
    invoke-virtual {p0, v2}, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->maybeFinishDataDelivery(Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;)V

    goto/16 :goto_1ac

    .line 3713
    :cond_ed
    instance-of v1, v2, Landroid/net/connectivity/com/android/server/NsdService$AdvertiserClientRequest;

    if-eqz v1, :cond_125

    .line 3714
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->this$0:Landroid/net/connectivity/com/android/server/NsdService;

    invoke-static {v1}, Landroid/net/connectivity/com/android/server/NsdService;->-$$Nest$fgetmAdvertiser(Landroid/net/connectivity/com/android/server/NsdService;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;

    move-result-object v1

    .line 3715
    invoke-virtual {v1, v5}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;->getAdvertiserMetrics(I)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$AdvertiserMetrics;

    move-result-object v1

    .line 3716
    iget-object v3, p0, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->this$0:Landroid/net/connectivity/com/android/server/NsdService;

    invoke-static {v3}, Landroid/net/connectivity/com/android/server/NsdService;->-$$Nest$fgetmAdvertiser(Landroid/net/connectivity/com/android/server/NsdService;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;

    move-result-object v3

    invoke-virtual {v3, v5}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;->removeService(I)V

    .line 3717
    iget-object v3, p0, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->mMetrics:Landroid/net/connectivity/com/android/metrics/NetworkNsdReportedMetrics;

    iget-object v4, p0, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->this$0:Landroid/net/connectivity/com/android/server/NsdService;

    invoke-static {v4}, Landroid/net/connectivity/com/android/server/NsdService;->-$$Nest$fgetmClock(Landroid/net/connectivity/com/android/server/NsdService;)Landroid/net/connectivity/com/android/server/connectivity/mdns/util/MdnsUtils$Clock;

    move-result-object v4

    .line 3718
    invoke-virtual {v4}, Landroid/net/connectivity/com/android/server/connectivity/mdns/util/MdnsUtils$Clock;->elapsedRealtime()J

    move-result-wide v6

    invoke-virtual {v2, v6, v7}, Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;->calculateRequestDurationMs(J)J

    move-result-wide v6

    iget v8, v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$AdvertiserMetrics;->mRepliedRequestsCount:I

    iget v9, v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$AdvertiserMetrics;->mSentPacketCount:I

    iget v10, v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$AdvertiserMetrics;->mConflictDuringProbingCount:I

    iget v11, v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$AdvertiserMetrics;->mConflictAfterProbingCount:I

    const/4 v4, 0x0

    .line 3717
    invoke-virtual/range {v3 .. v11}, Landroid/net/connectivity/com/android/metrics/NetworkNsdReportedMetrics;->reportServiceUnregistration(ZIJIIII)V

    .line 3722
    invoke-virtual {p0, v2}, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->maybeFinishDataDelivery(Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;)V

    goto/16 :goto_1ac

    .line 3726
    :cond_125
    instance-of v1, v2, Landroid/net/connectivity/com/android/server/NsdService$LegacyClientRequest;

    if-eqz v1, :cond_1b0

    .line 3730
    move-object v1, v2

    check-cast v1, Landroid/net/connectivity/com/android/server/NsdService$LegacyClientRequest;

    invoke-static {v1}, Landroid/net/connectivity/com/android/server/NsdService$LegacyClientRequest;->-$$Nest$fgetmRequestCode(Landroid/net/connectivity/com/android/server/NsdService$LegacyClientRequest;)I

    move-result v1

    const/4 v3, 0x1

    if-eq v1, v3, :cond_17b

    const/16 v3, 0x9

    if-eq v1, v3, :cond_15a

    const/16 v3, 0xf

    if-eq v1, v3, :cond_13c

    goto :goto_1ac

    .line 3744
    :cond_13c
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->this$0:Landroid/net/connectivity/com/android/server/NsdService;

    invoke-static {v1, v5}, Landroid/net/connectivity/com/android/server/NsdService;->-$$Nest$mstopResolveService(Landroid/net/connectivity/com/android/server/NsdService;I)Z

    .line 3745
    iget-object v3, p0, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->mMetrics:Landroid/net/connectivity/com/android/metrics/NetworkNsdReportedMetrics;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->this$0:Landroid/net/connectivity/com/android/server/NsdService;

    invoke-static {v1}, Landroid/net/connectivity/com/android/server/NsdService;->-$$Nest$fgetmClock(Landroid/net/connectivity/com/android/server/NsdService;)Landroid/net/connectivity/com/android/server/connectivity/mdns/util/MdnsUtils$Clock;

    move-result-object v1

    .line 3746
    invoke-virtual {v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/util/MdnsUtils$Clock;->elapsedRealtime()J

    move-result-wide v6

    invoke-virtual {v2, v6, v7}, Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;->calculateRequestDurationMs(J)J

    move-result-wide v6

    const/4 v8, 0x0

    const/4 v4, 0x1

    .line 3745
    invoke-virtual/range {v3 .. v8}, Landroid/net/connectivity/com/android/metrics/NetworkNsdReportedMetrics;->reportServiceResolutionStop(ZIJI)V

    .line 3748
    invoke-virtual {p0, v2}, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->maybeFinishDataDelivery(Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;)V

    goto :goto_1ac

    .line 3751
    :cond_15a
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->this$0:Landroid/net/connectivity/com/android/server/NsdService;

    invoke-static {v1, v5}, Landroid/net/connectivity/com/android/server/NsdService;->-$$Nest$munregisterService(Landroid/net/connectivity/com/android/server/NsdService;I)Z

    .line 3752
    iget-object v3, p0, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->mMetrics:Landroid/net/connectivity/com/android/metrics/NetworkNsdReportedMetrics;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->this$0:Landroid/net/connectivity/com/android/server/NsdService;

    invoke-static {v1}, Landroid/net/connectivity/com/android/server/NsdService;->-$$Nest$fgetmClock(Landroid/net/connectivity/com/android/server/NsdService;)Landroid/net/connectivity/com/android/server/connectivity/mdns/util/MdnsUtils$Clock;

    move-result-object v1

    .line 3753
    invoke-virtual {v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/util/MdnsUtils$Clock;->elapsedRealtime()J

    move-result-wide v6

    invoke-virtual {v2, v6, v7}, Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;->calculateRequestDurationMs(J)J

    move-result-wide v6

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v4, 0x1

    const/4 v8, 0x0

    const/4 v9, 0x0

    .line 3752
    invoke-virtual/range {v3 .. v11}, Landroid/net/connectivity/com/android/metrics/NetworkNsdReportedMetrics;->reportServiceUnregistration(ZIJIIII)V

    .line 3758
    invoke-virtual {p0, v2}, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->maybeFinishDataDelivery(Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;)V

    goto :goto_1ac

    .line 3732
    :cond_17b
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->this$0:Landroid/net/connectivity/com/android/server/NsdService;

    invoke-static {v1, v5}, Landroid/net/connectivity/com/android/server/NsdService;->-$$Nest$mstopServiceDiscovery(Landroid/net/connectivity/com/android/server/NsdService;I)Z

    .line 3733
    iget-object v3, p0, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->mMetrics:Landroid/net/connectivity/com/android/metrics/NetworkNsdReportedMetrics;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->this$0:Landroid/net/connectivity/com/android/server/NsdService;

    invoke-static {v1}, Landroid/net/connectivity/com/android/server/NsdService;->-$$Nest$fgetmClock(Landroid/net/connectivity/com/android/server/NsdService;)Landroid/net/connectivity/com/android/server/connectivity/mdns/util/MdnsUtils$Clock;

    move-result-object v1

    .line 3734
    invoke-virtual {v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/util/MdnsUtils$Clock;->elapsedRealtime()J

    move-result-wide v6

    invoke-virtual {v2, v6, v7}, Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;->calculateRequestDurationMs(J)J

    move-result-wide v6

    .line 3735
    invoke-virtual {v2}, Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;->getFoundServiceCount()I

    move-result v8

    .line 3736
    invoke-virtual {v2}, Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;->getLostServiceCount()I

    move-result v9

    .line 3737
    invoke-virtual {v2}, Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;->getServicesCount()I

    move-result v10

    .line 3739
    invoke-virtual {v2}, Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;->isServiceFromCache()Z

    move-result v12

    .line 3740
    invoke-virtual {v2}, Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;->getCachedServiceExpiredCount()I

    move-result v13

    const/4 v4, 0x1

    const/4 v11, 0x0

    .line 3733
    invoke-virtual/range {v3 .. v13}, Landroid/net/connectivity/com/android/metrics/NetworkNsdReportedMetrics;->reportServiceDiscoveryStop(ZIJIIIIZI)V

    .line 3741
    invoke-virtual {p0, v2}, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->maybeFinishDataDelivery(Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;)V

    :goto_1ac
    add-int/lit8 v0, v0, 0x1

    goto/16 :goto_8

    .line 3727
    :cond_1b0
    const-string p0, "Unknown request type: "

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/android/server/thread/NsdPublisher$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;Ljava/lang/Object;)V

    return-void

    .line 3764
    :cond_1ba
    invoke-virtual {v2}, Landroid/util/SparseArray;->clear()V

    .line 3765
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->this$0:Landroid/net/connectivity/com/android/server/NsdService;

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/NsdService;->-$$Nest$mupdateMulticastLock(Landroid/net/connectivity/com/android/server/NsdService;)V

    return-void
.end method

.method private getClientRequestId(I)I
    .registers 4

    const/4 v0, 0x0

    .line 3790
    :goto_1
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->mClientRequests:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v1

    if-ge v0, v1, :cond_21

    .line 3791
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->mClientRequests:Landroid/util/SparseArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;

    invoke-static {v1}, Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;->-$$Nest$fgetmTransactionId(Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;)I

    move-result v1

    if-ne v1, p1, :cond_1e

    .line 3792
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->mClientRequests:Landroid/util/SparseArray;

    invoke-virtual {p0, v0}, Landroid/util/SparseArray;->keyAt(I)I

    move-result p0

    return p0

    :cond_1e
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_21
    const/4 p0, -0x1

    return p0
.end method

.method private static isLegacyClientRequest(Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;)Z
    .registers 2

    .line 3803
    instance-of v0, p0, Landroid/net/connectivity/com/android/server/NsdService$DiscoveryManagerRequest;

    if-nez v0, :cond_a

    instance-of p0, p0, Landroid/net/connectivity/com/android/server/NsdService$AdvertiserClientRequest;

    if-nez p0, :cond_a

    const/4 p0, 0x1

    return p0

    :cond_a
    const/4 p0, 0x0

    return p0
.end method

.method private isPreSClient()Z
    .registers 1

    .line 3647
    iget-boolean p0, p0, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->mIsPreSClient:Z

    return p0
.end method

.method private log(Ljava/lang/String;)V
    .registers 2

    .line 3799
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->mClientLogs:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->log(Ljava/lang/String;)V

    return-void
.end method

.method private markIsOffloadEngine()V
    .registers 2

    const/4 v0, 0x1

    .line 3655
    iput-boolean v0, p0, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->mIsOffloadEngine:Z

    return-void
.end method

.method private setPreSClient()V
    .registers 2

    const/4 v0, 0x1

    .line 3651
    iput-boolean v0, p0, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->mIsPreSClient:Z

    return-void
.end method

.method private unregisterMdnsListenerFromRequest(Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;)Landroid/net/connectivity/com/android/server/NsdService$MdnsListener;
    .registers 3

    .line 3659
    check-cast p1, Landroid/net/connectivity/com/android/server/NsdService$DiscoveryManagerRequest;

    invoke-static {p1}, Landroid/net/connectivity/com/android/server/NsdService$DiscoveryManagerRequest;->-$$Nest$fgetmListener(Landroid/net/connectivity/com/android/server/NsdService$DiscoveryManagerRequest;)Landroid/net/connectivity/com/android/server/NsdService$MdnsListener;

    move-result-object p1

    .line 3661
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->this$0:Landroid/net/connectivity/com/android/server/NsdService;

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/NsdService;->-$$Nest$fgetmMdnsDiscoveryManager(Landroid/net/connectivity/com/android/server/NsdService;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;

    move-result-object p0

    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/NsdService$MdnsListener;->getListenedServiceType()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;->unregisterListener(Ljava/lang/String;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceBrowserListener;)V

    .line 3662
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/NsdService$MdnsListener;->onUnregistered()V

    return-object p1
.end method


# virtual methods
.method public getUid()I
    .registers 1

    .line 3639
    iget p0, p0, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->mUid:I

    return p0
.end method

.method hasAnyJavaBackendRequestForNetworks(Landroid/util/ArraySet;)Z
    .registers 5

    const/4 v0, 0x0

    move v1, v0

    .line 3773
    :goto_2
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->mClientRequests:Landroid/util/SparseArray;

    invoke-virtual {v2}, Landroid/util/SparseArray;->size()I

    move-result v2

    if-ge v1, v2, :cond_2e

    .line 3774
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->mClientRequests:Landroid/util/SparseArray;

    invoke-virtual {v2, v1}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;

    .line 3775
    instance-of v2, v2, Landroid/net/connectivity/com/android/server/NsdService$JavaBackendClientRequest;

    if-nez v2, :cond_17

    goto :goto_2b

    .line 3778
    :cond_17
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->mClientRequests:Landroid/util/SparseArray;

    invoke-virtual {v2, v1}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/connectivity/com/android/server/NsdService$JavaBackendClientRequest;

    .line 3779
    invoke-virtual {v2}, Landroid/net/connectivity/com/android/server/NsdService$JavaBackendClientRequest;->getRequestedNetwork()Landroid/net/Network;

    move-result-object v2

    .line 3780
    invoke-static {v2, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/util/MdnsUtils;->isAnyNetworkMatched(Landroid/net/Network;Ljava/util/Set;)Z

    move-result v2

    if-eqz v2, :cond_2b

    const/4 p0, 0x1

    return p0

    :cond_2b
    :goto_2b
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_2e
    return v0
.end method

.method maybeFinishDataDelivery(Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;)V
    .registers 3

    .line 4085
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;->usingLocalNetworkPermission()Z

    move-result p1

    if-eqz p1, :cond_f

    .line 4086
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->this$0:Landroid/net/connectivity/com/android/server/NsdService;

    iget v0, p0, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->mUid:I

    iget p0, p0, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->mPid:I

    invoke-static {p1, v0, p0}, Landroid/net/connectivity/com/android/server/NsdService;->-$$Nest$mfinishDataDelivery(Landroid/net/connectivity/com/android/server/NsdService;II)V

    :cond_f
    return-void
.end method

.method onDiscoverServicesFailed(IIZIJZ)V
    .registers 9

    .line 3826
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->mMetrics:Landroid/net/connectivity/com/android/metrics/NetworkNsdReportedMetrics;

    invoke-virtual {v0, p3, p4, p5, p6}, Landroid/net/connectivity/com/android/metrics/NetworkNsdReportedMetrics;->reportServiceDiscoveryFailed(ZIJ)V

    if-eqz p7, :cond_10

    .line 3828
    iget-object p3, p0, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->this$0:Landroid/net/connectivity/com/android/server/NsdService;

    iget p4, p0, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->mUid:I

    iget p5, p0, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->mPid:I

    invoke-static {p3, p4, p5}, Landroid/net/connectivity/com/android/server/NsdService;->-$$Nest$mfinishDataDelivery(Landroid/net/connectivity/com/android/server/NsdService;II)V

    .line 3831
    :cond_10
    :try_start_10
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->mCb:Landroid/net/connectivity/android/net/nsd/INsdManagerCallback;

    invoke-interface {p0, p1, p2}, Landroid/net/connectivity/android/net/nsd/INsdManagerCallback;->onDiscoverServicesFailed(II)V
    :try_end_15
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_15} :catch_16

    return-void

    :catch_16
    move-exception p0

    .line 3833
    const-string p1, "NsdService"

    const-string p2, "Error calling onDiscoverServicesFailed"

    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method onDiscoverServicesFailedImmediately(IIZZ)V
    .registers 13

    const/4 v4, -0x1

    const-wide/16 v5, 0x0

    move-object v0, p0

    move v1, p1

    move v2, p2

    move v3, p3

    move v7, p4

    .line 3820
    invoke-virtual/range {v0 .. v7}, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->onDiscoverServicesFailed(IIZIJZ)V

    return-void
.end method

.method onDiscoverServicesFailedPermissions(I)V
    .registers 3

    .line 3841
    :try_start_0
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->mCb:Landroid/net/connectivity/android/net/nsd/INsdManagerCallback;

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->this$0:Landroid/net/connectivity/com/android/server/NsdService;

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/NsdService;->-$$Nest$mgetLocalNetworkPermissionError(Landroid/net/connectivity/com/android/server/NsdService;)I

    move-result p0

    invoke-interface {v0, p1, p0}, Landroid/net/connectivity/android/net/nsd/INsdManagerCallback;->onDiscoverServicesFailed(II)V
    :try_end_b
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_b} :catch_c

    return-void

    :catch_c
    move-exception p0

    .line 3843
    const-string p1, "NsdService"

    const-string v0, "Error calling onDiscoverServicesFailed"

    invoke-static {p1, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method onDiscoverServicesStarted(ILandroid/net/nsd/DiscoveryRequest;Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;)V
    .registers 6

    .line 3809
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->mMetrics:Landroid/net/connectivity/com/android/metrics/NetworkNsdReportedMetrics;

    .line 3810
    invoke-static {p3}, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->isLegacyClientRequest(Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;)Z

    move-result v1

    invoke-static {p3}, Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;->-$$Nest$fgetmTransactionId(Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;)I

    move-result p3

    .line 3809
    invoke-virtual {v0, v1, p3}, Landroid/net/connectivity/com/android/metrics/NetworkNsdReportedMetrics;->reportServiceDiscoveryStarted(ZI)V

    .line 3812
    :try_start_d
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->mCb:Landroid/net/connectivity/android/net/nsd/INsdManagerCallback;

    invoke-interface {p0, p1, p2}, Landroid/net/connectivity/android/net/nsd/INsdManagerCallback;->onDiscoverServicesStarted(ILandroid/net/nsd/DiscoveryRequest;)V
    :try_end_12
    .catch Landroid/os/RemoteException; {:try_start_d .. :try_end_12} :catch_13

    return-void

    :catch_13
    move-exception p0

    .line 3814
    const-string p1, "NsdService"

    const-string p2, "Error calling onDiscoverServicesStarted"

    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method onRegisterServiceFailed(IIZIJZ)V
    .registers 9

    .line 3905
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->mMetrics:Landroid/net/connectivity/com/android/metrics/NetworkNsdReportedMetrics;

    invoke-virtual {v0, p3, p4, p5, p6}, Landroid/net/connectivity/com/android/metrics/NetworkNsdReportedMetrics;->reportServiceRegistrationFailed(ZIJ)V

    if-eqz p7, :cond_10

    .line 3907
    iget-object p3, p0, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->this$0:Landroid/net/connectivity/com/android/server/NsdService;

    iget p4, p0, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->mUid:I

    iget p5, p0, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->mPid:I

    invoke-static {p3, p4, p5}, Landroid/net/connectivity/com/android/server/NsdService;->-$$Nest$mfinishDataDelivery(Landroid/net/connectivity/com/android/server/NsdService;II)V

    .line 3910
    :cond_10
    :try_start_10
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->mCb:Landroid/net/connectivity/android/net/nsd/INsdManagerCallback;

    invoke-interface {p0, p1, p2}, Landroid/net/connectivity/android/net/nsd/INsdManagerCallback;->onRegisterServiceFailed(II)V
    :try_end_15
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_15} :catch_16

    return-void

    :catch_16
    move-exception p0

    .line 3912
    const-string p1, "NsdService"

    const-string p2, "Error calling onRegisterServiceFailed"

    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method onRegisterServiceFailedImmediately(IIZZ)V
    .registers 13

    const/4 v4, -0x1

    const-wide/16 v5, 0x0

    move-object v0, p0

    move v1, p1

    move v2, p2

    move v3, p3

    move v7, p4

    .line 3899
    invoke-virtual/range {v0 .. v7}, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->onRegisterServiceFailed(IIZIJZ)V

    return-void
.end method

.method onRegisterServiceSucceeded(ILandroid/net/nsd/NsdServiceInfo;Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;)V
    .registers 9

    .line 3918
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->mMetrics:Landroid/net/connectivity/com/android/metrics/NetworkNsdReportedMetrics;

    invoke-static {p3}, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->isLegacyClientRequest(Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;)Z

    move-result v1

    invoke-static {p3}, Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;->-$$Nest$fgetmTransactionId(Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;)I

    move-result v2

    iget-object v3, p0, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->this$0:Landroid/net/connectivity/com/android/server/NsdService;

    invoke-static {v3}, Landroid/net/connectivity/com/android/server/NsdService;->-$$Nest$fgetmClock(Landroid/net/connectivity/com/android/server/NsdService;)Landroid/net/connectivity/com/android/server/connectivity/mdns/util/MdnsUtils$Clock;

    move-result-object v3

    .line 3920
    invoke-virtual {v3}, Landroid/net/connectivity/com/android/server/connectivity/mdns/util/MdnsUtils$Clock;->elapsedRealtime()J

    move-result-wide v3

    invoke-virtual {p3, v3, v4}, Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;->calculateRequestDurationMs(J)J

    move-result-wide v3

    .line 3918
    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/net/connectivity/com/android/metrics/NetworkNsdReportedMetrics;->reportServiceRegistrationSucceeded(ZIJ)V

    .line 3922
    :try_start_1b
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->mCb:Landroid/net/connectivity/android/net/nsd/INsdManagerCallback;

    invoke-interface {p0, p1, p2}, Landroid/net/connectivity/android/net/nsd/INsdManagerCallback;->onRegisterServiceSucceeded(ILandroid/net/nsd/NsdServiceInfo;)V
    :try_end_20
    .catch Landroid/os/RemoteException; {:try_start_1b .. :try_end_20} :catch_21

    return-void

    :catch_21
    move-exception p0

    .line 3924
    const-string p1, "NsdService"

    const-string p2, "Error calling onRegisterServiceSucceeded"

    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method onResolveServiceFailed(IIZIJZ)V
    .registers 9

    .line 3959
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->mMetrics:Landroid/net/connectivity/com/android/metrics/NetworkNsdReportedMetrics;

    invoke-virtual {v0, p3, p4, p5, p6}, Landroid/net/connectivity/com/android/metrics/NetworkNsdReportedMetrics;->reportServiceResolutionFailed(ZIJ)V

    if-eqz p7, :cond_10

    .line 3961
    iget-object p3, p0, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->this$0:Landroid/net/connectivity/com/android/server/NsdService;

    iget p4, p0, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->mUid:I

    iget p5, p0, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->mPid:I

    invoke-static {p3, p4, p5}, Landroid/net/connectivity/com/android/server/NsdService;->-$$Nest$mfinishDataDelivery(Landroid/net/connectivity/com/android/server/NsdService;II)V

    .line 3964
    :cond_10
    :try_start_10
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->mCb:Landroid/net/connectivity/android/net/nsd/INsdManagerCallback;

    invoke-interface {p0, p1, p2}, Landroid/net/connectivity/android/net/nsd/INsdManagerCallback;->onResolveServiceFailed(II)V
    :try_end_15
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_15} :catch_16

    return-void

    :catch_16
    move-exception p0

    .line 3966
    const-string p1, "NsdService"

    const-string p2, "Error calling onResolveServiceFailed"

    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method onResolveServiceFailedImmediately(IIZZ)V
    .registers 13

    const/4 v4, -0x1

    const-wide/16 v5, 0x0

    move-object v0, p0

    move v1, p1

    move v2, p2

    move v3, p3

    move v7, p4

    .line 3953
    invoke-virtual/range {v0 .. v7}, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->onResolveServiceFailed(IIZIJZ)V

    return-void
.end method

.method onResolveServiceFailedPermissions(I)V
    .registers 3

    .line 3974
    :try_start_0
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->mCb:Landroid/net/connectivity/android/net/nsd/INsdManagerCallback;

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->this$0:Landroid/net/connectivity/com/android/server/NsdService;

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/NsdService;->-$$Nest$mgetLocalNetworkPermissionError(Landroid/net/connectivity/com/android/server/NsdService;)I

    move-result p0

    invoke-interface {v0, p1, p0}, Landroid/net/connectivity/android/net/nsd/INsdManagerCallback;->onResolveServiceFailed(II)V
    :try_end_b
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_b} :catch_c

    return-void

    :catch_c
    move-exception p0

    .line 3976
    const-string p1, "NsdService"

    const-string v0, "Error calling onResolveServiceFailed"

    invoke-static {p1, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method onResolveServiceSucceeded(ILandroid/net/nsd/NsdServiceInfo;Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;)V
    .registers 11

    .line 3982
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->mMetrics:Landroid/net/connectivity/com/android/metrics/NetworkNsdReportedMetrics;

    .line 3983
    invoke-static {p3}, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->isLegacyClientRequest(Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;)Z

    move-result v1

    invoke-static {p3}, Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;->-$$Nest$fgetmTransactionId(Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;)I

    move-result v2

    iget-object v3, p0, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->this$0:Landroid/net/connectivity/com/android/server/NsdService;

    invoke-static {v3}, Landroid/net/connectivity/com/android/server/NsdService;->-$$Nest$fgetmClock(Landroid/net/connectivity/com/android/server/NsdService;)Landroid/net/connectivity/com/android/server/connectivity/mdns/util/MdnsUtils$Clock;

    move-result-object v3

    .line 3985
    invoke-virtual {v3}, Landroid/net/connectivity/com/android/server/connectivity/mdns/util/MdnsUtils$Clock;->elapsedRealtime()J

    move-result-wide v3

    invoke-virtual {p3, v3, v4}, Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;->calculateRequestDurationMs(J)J

    move-result-wide v3

    .line 3986
    invoke-virtual {p3}, Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;->isServiceFromCache()Z

    move-result v5

    .line 3987
    invoke-virtual {p3}, Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;->getSentQueryCount()I

    move-result v6

    .line 3982
    invoke-virtual/range {v0 .. v6}, Landroid/net/connectivity/com/android/metrics/NetworkNsdReportedMetrics;->reportServiceResolved(ZIJZI)V

    .line 3988
    invoke-virtual {p0, p3}, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->maybeFinishDataDelivery(Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;)V

    .line 3990
    :try_start_26
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->mCb:Landroid/net/connectivity/android/net/nsd/INsdManagerCallback;

    invoke-interface {p0, p1, p2}, Landroid/net/connectivity/android/net/nsd/INsdManagerCallback;->onResolveServiceSucceeded(ILandroid/net/nsd/NsdServiceInfo;)V
    :try_end_2b
    .catch Landroid/os/RemoteException; {:try_start_26 .. :try_end_2b} :catch_2c

    return-void

    :catch_2c
    move-exception v0

    move-object p0, v0

    .line 3992
    const-string p1, "NsdService"

    const-string p2, "Error calling onResolveServiceSucceeded"

    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method onServiceFound(ILandroid/net/nsd/NsdServiceInfo;Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;)V
    .registers 5

    .line 3848
    invoke-virtual {p2}, Landroid/net/nsd/NsdServiceInfo;->getServiceName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3, v0}, Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;->onServiceFound(Ljava/lang/String;)V

    .line 3849
    invoke-virtual {p0, p1, p2}, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->tryNotifyServiceFound(ILandroid/net/nsd/NsdServiceInfo;)V

    return-void
.end method

.method onServiceInfoCallbackRegistered(I)V
    .registers 2

    .line 4043
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->mMetrics:Landroid/net/connectivity/com/android/metrics/NetworkNsdReportedMetrics;

    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/metrics/NetworkNsdReportedMetrics;->reportServiceInfoCallbackRegistered(I)V

    return-void
.end method

.method onServiceInfoCallbackRegistrationFailed(IIZ)V
    .registers 6

    .line 4020
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->mMetrics:Landroid/net/connectivity/com/android/metrics/NetworkNsdReportedMetrics;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/net/connectivity/com/android/metrics/NetworkNsdReportedMetrics;->reportServiceInfoCallbackRegistrationFailed(I)V

    if-eqz p3, :cond_11

    .line 4022
    iget-object p3, p0, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->this$0:Landroid/net/connectivity/com/android/server/NsdService;

    iget v0, p0, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->mUid:I

    iget v1, p0, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->mPid:I

    invoke-static {p3, v0, v1}, Landroid/net/connectivity/com/android/server/NsdService;->-$$Nest$mfinishDataDelivery(Landroid/net/connectivity/com/android/server/NsdService;II)V

    .line 4025
    :cond_11
    :try_start_11
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->mCb:Landroid/net/connectivity/android/net/nsd/INsdManagerCallback;

    invoke-interface {p0, p1, p2}, Landroid/net/connectivity/android/net/nsd/INsdManagerCallback;->onServiceInfoCallbackRegistrationFailed(II)V
    :try_end_16
    .catch Landroid/os/RemoteException; {:try_start_11 .. :try_end_16} :catch_17

    return-void

    :catch_17
    move-exception p0

    .line 4027
    const-string p1, "NsdService"

    const-string p2, "Error calling onServiceInfoCallbackRegistrationFailed"

    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method onServiceInfoCallbackRegistrationFailedPermissions(I)V
    .registers 3

    .line 4035
    :try_start_0
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->mCb:Landroid/net/connectivity/android/net/nsd/INsdManagerCallback;

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->this$0:Landroid/net/connectivity/com/android/server/NsdService;

    .line 4036
    invoke-static {p0}, Landroid/net/connectivity/com/android/server/NsdService;->-$$Nest$mgetLocalNetworkPermissionError(Landroid/net/connectivity/com/android/server/NsdService;)I

    move-result p0

    .line 4035
    invoke-interface {v0, p1, p0}, Landroid/net/connectivity/android/net/nsd/INsdManagerCallback;->onServiceInfoCallbackRegistrationFailed(II)V
    :try_end_b
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_b} :catch_c

    return-void

    :catch_c
    move-exception p0

    .line 4038
    const-string p1, "NsdService"

    const-string v0, "Error calling onServiceInfoCallbackRegistrationFailed"

    invoke-static {p1, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method onServiceInfoCallbackUnregistered(ILandroid/net/connectivity/com/android/server/NsdService$ClientRequest;)V
    .registers 12

    .line 4066
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->mMetrics:Landroid/net/connectivity/com/android/metrics/NetworkNsdReportedMetrics;

    invoke-static {p2}, Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;->-$$Nest$fgetmTransactionId(Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;)I

    move-result v1

    iget-object v2, p0, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->this$0:Landroid/net/connectivity/com/android/server/NsdService;

    invoke-static {v2}, Landroid/net/connectivity/com/android/server/NsdService;->-$$Nest$fgetmClock(Landroid/net/connectivity/com/android/server/NsdService;)Landroid/net/connectivity/com/android/server/connectivity/mdns/util/MdnsUtils$Clock;

    move-result-object v2

    .line 4068
    invoke-virtual {v2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/util/MdnsUtils$Clock;->elapsedRealtime()J

    move-result-wide v2

    invoke-virtual {p2, v2, v3}, Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;->calculateRequestDurationMs(J)J

    move-result-wide v2

    .line 4069
    invoke-virtual {p2}, Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;->getFoundServiceCount()I

    move-result v4

    .line 4070
    invoke-virtual {p2}, Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;->getLostServiceCount()I

    move-result v5

    .line 4071
    invoke-virtual {p2}, Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;->isServiceFromCache()Z

    move-result v6

    .line 4072
    invoke-virtual {p2}, Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;->getSentQueryCount()I

    move-result v7

    .line 4073
    invoke-virtual {p2}, Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;->getCachedServiceExpiredCount()I

    move-result v8

    .line 4066
    invoke-virtual/range {v0 .. v8}, Landroid/net/connectivity/com/android/metrics/NetworkNsdReportedMetrics;->reportServiceInfoCallbackUnregistered(IJIIZII)V

    .line 4074
    invoke-virtual {p2}, Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;->usingLocalNetworkPermission()Z

    move-result p2

    if-eqz p2, :cond_3a

    .line 4075
    iget-object p2, p0, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->this$0:Landroid/net/connectivity/com/android/server/NsdService;

    iget v0, p0, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->mUid:I

    iget v1, p0, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->mPid:I

    invoke-static {p2, v0, v1}, Landroid/net/connectivity/com/android/server/NsdService;->-$$Nest$mfinishDataDelivery(Landroid/net/connectivity/com/android/server/NsdService;II)V

    .line 4078
    :cond_3a
    :try_start_3a
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->mCb:Landroid/net/connectivity/android/net/nsd/INsdManagerCallback;

    invoke-interface {p0, p1}, Landroid/net/connectivity/android/net/nsd/INsdManagerCallback;->onServiceInfoCallbackUnregistered(I)V
    :try_end_3f
    .catch Landroid/os/RemoteException; {:try_start_3a .. :try_end_3f} :catch_40

    return-void

    :catch_40
    move-exception v0

    move-object p0, v0

    .line 4080
    const-string p1, "NsdService"

    const-string p2, "Error calling onServiceInfoCallbackUnregistered"

    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method onServiceLost(ILandroid/net/nsd/NsdServiceInfo;Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;I)V
    .registers 5

    .line 3862
    invoke-virtual {p3, p4}, Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;->onServiceLost(I)V

    .line 3864
    :try_start_3
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->mCb:Landroid/net/connectivity/android/net/nsd/INsdManagerCallback;

    invoke-interface {p0, p1, p2}, Landroid/net/connectivity/android/net/nsd/INsdManagerCallback;->onServiceLost(ILandroid/net/nsd/NsdServiceInfo;)V
    :try_end_8
    .catch Landroid/os/RemoteException; {:try_start_3 .. :try_end_8} :catch_9

    return-void

    :catch_9
    move-exception p0

    .line 3866
    const-string p1, "NsdService"

    const-string p2, "Error calling onServiceLost("

    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method onServiceUpdated(ILandroid/net/nsd/NsdServiceInfo;Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;)V
    .registers 5

    .line 4047
    invoke-virtual {p2}, Landroid/net/nsd/NsdServiceInfo;->getServiceName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3, v0}, Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;->onServiceFound(Ljava/lang/String;)V

    .line 4049
    :try_start_7
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->mCb:Landroid/net/connectivity/android/net/nsd/INsdManagerCallback;

    invoke-interface {p0, p1, p2}, Landroid/net/connectivity/android/net/nsd/INsdManagerCallback;->onServiceUpdated(ILandroid/net/nsd/NsdServiceInfo;)V
    :try_end_c
    .catch Landroid/os/RemoteException; {:try_start_7 .. :try_end_c} :catch_d

    return-void

    :catch_d
    move-exception p0

    .line 4051
    const-string p1, "NsdService"

    const-string p2, "Error calling onServiceUpdated"

    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method onServiceUpdatedLost(ILandroid/net/connectivity/com/android/server/NsdService$ClientRequest;I)V
    .registers 4

    .line 4057
    invoke-virtual {p2, p3}, Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;->onServiceLost(I)V

    .line 4059
    :try_start_3
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->mCb:Landroid/net/connectivity/android/net/nsd/INsdManagerCallback;

    invoke-interface {p0, p1}, Landroid/net/connectivity/android/net/nsd/INsdManagerCallback;->onServiceUpdatedLost(I)V
    :try_end_8
    .catch Landroid/os/RemoteException; {:try_start_3 .. :try_end_8} :catch_9

    return-void

    :catch_9
    move-exception p0

    .line 4061
    const-string p1, "NsdService"

    const-string p2, "Error calling onServiceUpdatedLost"

    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method onStopDiscoveryFailed(II)V
    .registers 3

    .line 3872
    :try_start_0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->mCb:Landroid/net/connectivity/android/net/nsd/INsdManagerCallback;

    invoke-interface {p0, p1, p2}, Landroid/net/connectivity/android/net/nsd/INsdManagerCallback;->onStopDiscoveryFailed(II)V
    :try_end_5
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_5} :catch_6

    return-void

    :catch_6
    move-exception p0

    .line 3874
    const-string p1, "NsdService"

    const-string p2, "Error calling onStopDiscoveryFailed"

    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method onStopDiscoverySucceeded(ILandroid/net/connectivity/com/android/server/NsdService$ClientRequest;)V
    .registers 14

    .line 3879
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->mMetrics:Landroid/net/connectivity/com/android/metrics/NetworkNsdReportedMetrics;

    .line 3880
    invoke-static {p2}, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->isLegacyClientRequest(Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;)Z

    move-result v1

    invoke-static {p2}, Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;->-$$Nest$fgetmTransactionId(Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;)I

    move-result v2

    iget-object v3, p0, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->this$0:Landroid/net/connectivity/com/android/server/NsdService;

    invoke-static {v3}, Landroid/net/connectivity/com/android/server/NsdService;->-$$Nest$fgetmClock(Landroid/net/connectivity/com/android/server/NsdService;)Landroid/net/connectivity/com/android/server/connectivity/mdns/util/MdnsUtils$Clock;

    move-result-object v3

    .line 3882
    invoke-virtual {v3}, Landroid/net/connectivity/com/android/server/connectivity/mdns/util/MdnsUtils$Clock;->elapsedRealtime()J

    move-result-wide v3

    invoke-virtual {p2, v3, v4}, Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;->calculateRequestDurationMs(J)J

    move-result-wide v3

    .line 3883
    invoke-virtual {p2}, Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;->getFoundServiceCount()I

    move-result v5

    .line 3884
    invoke-virtual {p2}, Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;->getLostServiceCount()I

    move-result v6

    .line 3885
    invoke-virtual {p2}, Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;->getServicesCount()I

    move-result v7

    .line 3886
    invoke-virtual {p2}, Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;->getSentQueryCount()I

    move-result v8

    .line 3887
    invoke-virtual {p2}, Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;->isServiceFromCache()Z

    move-result v9

    .line 3888
    invoke-virtual {p2}, Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;->getCachedServiceExpiredCount()I

    move-result v10

    .line 3879
    invoke-virtual/range {v0 .. v10}, Landroid/net/connectivity/com/android/metrics/NetworkNsdReportedMetrics;->reportServiceDiscoveryStop(ZIJIIIIZI)V

    .line 3889
    invoke-virtual {p0, p2}, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->maybeFinishDataDelivery(Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;)V

    .line 3891
    :try_start_36
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->mCb:Landroid/net/connectivity/android/net/nsd/INsdManagerCallback;

    invoke-interface {p0, p1}, Landroid/net/connectivity/android/net/nsd/INsdManagerCallback;->onStopDiscoverySucceeded(I)V
    :try_end_3b
    .catch Landroid/os/RemoteException; {:try_start_36 .. :try_end_3b} :catch_3c

    return-void

    :catch_3c
    move-exception v0

    move-object p0, v0

    .line 3893
    const-string p1, "NsdService"

    const-string p2, "Error calling onStopDiscoverySucceeded"

    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method onStopResolutionFailed(II)V
    .registers 3

    .line 3998
    :try_start_0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->mCb:Landroid/net/connectivity/android/net/nsd/INsdManagerCallback;

    invoke-interface {p0, p1, p2}, Landroid/net/connectivity/android/net/nsd/INsdManagerCallback;->onStopResolutionFailed(II)V
    :try_end_5
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_5} :catch_6

    return-void

    :catch_6
    move-exception p0

    .line 4000
    const-string p1, "NsdService"

    const-string p2, "Error calling onStopResolutionFailed"

    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method onStopResolutionSucceeded(ILandroid/net/connectivity/com/android/server/NsdService$ClientRequest;)V
    .registers 9

    .line 4005
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->mMetrics:Landroid/net/connectivity/com/android/metrics/NetworkNsdReportedMetrics;

    .line 4006
    invoke-static {p2}, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->isLegacyClientRequest(Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;)Z

    move-result v1

    invoke-static {p2}, Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;->-$$Nest$fgetmTransactionId(Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;)I

    move-result v2

    iget-object v3, p0, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->this$0:Landroid/net/connectivity/com/android/server/NsdService;

    invoke-static {v3}, Landroid/net/connectivity/com/android/server/NsdService;->-$$Nest$fgetmClock(Landroid/net/connectivity/com/android/server/NsdService;)Landroid/net/connectivity/com/android/server/connectivity/mdns/util/MdnsUtils$Clock;

    move-result-object v3

    .line 4008
    invoke-virtual {v3}, Landroid/net/connectivity/com/android/server/connectivity/mdns/util/MdnsUtils$Clock;->elapsedRealtime()J

    move-result-wide v3

    invoke-virtual {p2, v3, v4}, Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;->calculateRequestDurationMs(J)J

    move-result-wide v3

    .line 4009
    invoke-virtual {p2}, Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;->getSentQueryCount()I

    move-result v5

    .line 4005
    invoke-virtual/range {v0 .. v5}, Landroid/net/connectivity/com/android/metrics/NetworkNsdReportedMetrics;->reportServiceResolutionStop(ZIJI)V

    .line 4010
    invoke-virtual {p0, p2}, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->maybeFinishDataDelivery(Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;)V

    .line 4012
    :try_start_22
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->mCb:Landroid/net/connectivity/android/net/nsd/INsdManagerCallback;

    invoke-interface {p0, p1}, Landroid/net/connectivity/android/net/nsd/INsdManagerCallback;->onStopResolutionSucceeded(I)V
    :try_end_27
    .catch Landroid/os/RemoteException; {:try_start_22 .. :try_end_27} :catch_28

    return-void

    :catch_28
    move-exception v0

    move-object p0, v0

    .line 4014
    const-string p1, "NsdService"

    const-string p2, "Error calling onStopResolutionSucceeded"

    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method onUnregisterServiceFailed(II)V
    .registers 3

    .line 3930
    :try_start_0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->mCb:Landroid/net/connectivity/android/net/nsd/INsdManagerCallback;

    invoke-interface {p0, p1, p2}, Landroid/net/connectivity/android/net/nsd/INsdManagerCallback;->onUnregisterServiceFailed(II)V
    :try_end_5
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_5} :catch_6

    return-void

    :catch_6
    move-exception p0

    .line 3932
    const-string p1, "NsdService"

    const-string p2, "Error calling onUnregisterServiceFailed"

    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method onUnregisterServiceSucceeded(ILandroid/net/connectivity/com/android/server/NsdService$ClientRequest;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$AdvertiserMetrics;)V
    .registers 13

    .line 3938
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->mMetrics:Landroid/net/connectivity/com/android/metrics/NetworkNsdReportedMetrics;

    invoke-static {p2}, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->isLegacyClientRequest(Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;)Z

    move-result v1

    invoke-static {p2}, Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;->-$$Nest$fgetmTransactionId(Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;)I

    move-result v2

    iget-object v3, p0, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->this$0:Landroid/net/connectivity/com/android/server/NsdService;

    invoke-static {v3}, Landroid/net/connectivity/com/android/server/NsdService;->-$$Nest$fgetmClock(Landroid/net/connectivity/com/android/server/NsdService;)Landroid/net/connectivity/com/android/server/connectivity/mdns/util/MdnsUtils$Clock;

    move-result-object v3

    .line 3940
    invoke-virtual {v3}, Landroid/net/connectivity/com/android/server/connectivity/mdns/util/MdnsUtils$Clock;->elapsedRealtime()J

    move-result-wide v3

    invoke-virtual {p2, v3, v4}, Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;->calculateRequestDurationMs(J)J

    move-result-wide v3

    iget v5, p3, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$AdvertiserMetrics;->mRepliedRequestsCount:I

    iget v6, p3, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$AdvertiserMetrics;->mSentPacketCount:I

    iget v7, p3, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$AdvertiserMetrics;->mConflictDuringProbingCount:I

    iget v8, p3, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$AdvertiserMetrics;->mConflictAfterProbingCount:I

    .line 3938
    invoke-virtual/range {v0 .. v8}, Landroid/net/connectivity/com/android/metrics/NetworkNsdReportedMetrics;->reportServiceUnregistration(ZIJIIII)V

    .line 3943
    invoke-virtual {p0, p2}, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->maybeFinishDataDelivery(Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;)V

    .line 3945
    :try_start_26
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->mCb:Landroid/net/connectivity/android/net/nsd/INsdManagerCallback;

    invoke-interface {p0, p1}, Landroid/net/connectivity/android/net/nsd/INsdManagerCallback;->onUnregisterServiceSucceeded(I)V
    :try_end_2b
    .catch Landroid/os/RemoteException; {:try_start_26 .. :try_end_2b} :catch_2c

    return-void

    :catch_2c
    move-exception v0

    move-object p0, v0

    .line 3947
    const-string p1, "NsdService"

    const-string p2, "Error calling onUnregisterServiceSucceeded"

    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 5

    .line 3618
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "mUid "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 3619
    iget v1, p0, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->mUid:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", mPid "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3620
    iget v1, p0, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->mPid:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", mPackageName "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3621
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->mPackageName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mResolvedService "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3622
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->mResolvedService:Landroid/net/nsd/NsdServiceInfo;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mIsLegacy "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3623
    iget-boolean v1, p0, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->mIsPreSClient:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", mUseJavaBackend "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3624
    iget-boolean v1, p0, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->mUseJavaBackend:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3625
    iget-boolean v1, p0, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->mIsOffloadEngine:Z

    if-eqz v1, :cond_4c

    .line 3626
    const-string v1, "isOffloadEngine, "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3628
    :cond_4c
    const-string v1, "mClientRequests:\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v1, 0x0

    .line 3629
    :goto_52
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->mClientRequests:Landroid/util/SparseArray;

    invoke-virtual {v2}, Landroid/util/SparseArray;->size()I

    move-result v2

    if-ge v1, v2, :cond_84

    .line 3630
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->mClientRequests:Landroid/util/SparseArray;

    invoke-virtual {v2, v1}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v2

    .line 3631
    const-string v3, "  "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ": "

    .line 3632
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->mClientRequests:Landroid/util/SparseArray;

    invoke-virtual {v2, v1}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;

    invoke-virtual {v2}, Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\n"

    .line 3633
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v1, v1, 0x1

    goto :goto_52

    .line 3635
    :cond_84
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method tryNotifyServiceFound(ILandroid/net/nsd/NsdServiceInfo;)V
    .registers 3

    .line 3854
    :try_start_0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->mCb:Landroid/net/connectivity/android/net/nsd/INsdManagerCallback;

    invoke-interface {p0, p1, p2}, Landroid/net/connectivity/android/net/nsd/INsdManagerCallback;->onServiceFound(ILandroid/net/nsd/NsdServiceInfo;)V
    :try_end_5
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_5} :catch_6

    return-void

    :catch_6
    move-exception p0

    .line 3856
    const-string p1, "NsdService"

    const-string p2, "Error calling onServiceFound("

    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method
