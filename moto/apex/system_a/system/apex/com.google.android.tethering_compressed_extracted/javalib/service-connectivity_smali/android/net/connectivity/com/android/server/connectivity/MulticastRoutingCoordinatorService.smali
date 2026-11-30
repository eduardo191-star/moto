.class public Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService;
.super Ljava/lang/Object;
.source "MulticastRoutingCoordinatorService.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService$Dependencies;,
        Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService$MulticastNocacheUpcallListener;,
        Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService$PerInterfaceMulticastRoutingConfig;,
        Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService$MfcValue;,
        Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService$MfcKey;
    }
.end annotation


# static fields
.field public static final MFC_INACTIVE_CHECK_INTERVAL_MS:I = 0xea60

.field public static final MFC_INACTIVE_TIMEOUT_MS:I = 0x493e0

.field public static final MFC_MAX_NUMBER_OF_ENTRIES:I = 0x3e8

.field private static final TAG:Ljava/lang/String; = "MulticastRoutingCoordinatorService"


# instance fields
.field private final mDependencies:Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService$Dependencies;

.field private final mHandler:Landroid/os/Handler;

.field private mInterfaces:Landroid/util/SparseArray;

.field private mMfcPollingScheduled:Z

.field private mMfcs:Ljava/util/LinkedHashMap;

.field private final mMulticastNoCacheUpcallListener:Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService$MulticastNocacheUpcallListener;

.field private mMulticastRoutingConfigs:Ljava/util/Map;

.field private final mMulticastRoutingFd:Ljava/io/FileDescriptor;

.field private final mMulticastSocket:Ljava/net/MulticastSocket;

.field private mVirtualInterfaces:Landroid/util/SparseArray;


# direct methods
.method public static synthetic $r8$lambda$NGEOdbN-v8NuxFlQl5f9WOngSsQ(Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService;->lambda$handleMulticastNocacheUpcall$2()V

    return-void
.end method

.method public static synthetic $r8$lambda$bZtiI8ceikanIpNIPUPFE32PLQ4(Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService;->lambda$new$0()V

    return-void
.end method

.method public static synthetic $r8$lambda$wQguxAfrg9RdPPt-S9B8R5jexyw(Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService;->lambda$checkMfcsExpiration$1()V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetTAG()Ljava/lang/String;
    .registers 1

    .line 0
    sget-object v0, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public constructor <init>(Landroid/os/Handler;)V
    .registers 3

    .line 132
    new-instance v0, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService$Dependencies;

    invoke-direct {v0}, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService$Dependencies;-><init>()V

    invoke-direct {p0, p1, v0}, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService;-><init>(Landroid/os/Handler;Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService$Dependencies;)V

    return-void
.end method

.method public constructor <init>(Landroid/os/Handler;Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService$Dependencies;)V
    .registers 5

    .line 137
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 108
    iput-boolean v0, p0, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService;->mMfcPollingScheduled:Z

    .line 111
    new-instance v0, Landroid/util/SparseArray;

    const/16 v1, 0x20

    invoke-direct {v0, v1}, Landroid/util/SparseArray;-><init>(I)V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService;->mVirtualInterfaces:Landroid/util/SparseArray;

    .line 114
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0, v1}, Landroid/util/SparseArray;-><init>(I)V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService;->mInterfaces:Landroid/util/SparseArray;

    .line 118
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService;->mMulticastRoutingConfigs:Ljava/util/Map;

    .line 129
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService;->mMfcs:Ljava/util/LinkedHashMap;

    .line 138
    iput-object p2, p0, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService;->mDependencies:Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService$Dependencies;

    .line 139
    invoke-virtual {p2}, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService$Dependencies;->createMulticastRoutingSocket()Ljava/io/FileDescriptor;

    move-result-object v0

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService;->mMulticastRoutingFd:Ljava/io/FileDescriptor;

    .line 140
    invoke-virtual {p2}, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService$Dependencies;->createMulticastSocket()Ljava/net/MulticastSocket;

    move-result-object p2

    iput-object p2, p0, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService;->mMulticastSocket:Ljava/net/MulticastSocket;

    .line 141
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService;->mHandler:Landroid/os/Handler;

    .line 142
    new-instance p2, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService$MulticastNocacheUpcallListener;

    invoke-direct {p2, p0, p1, v0}, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService$MulticastNocacheUpcallListener;-><init>(Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService;Landroid/os/Handler;Ljava/io/FileDescriptor;)V

    iput-object p2, p0, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService;->mMulticastNoCacheUpcallListener:Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService$MulticastNocacheUpcallListener;

    .line 144
    new-instance p2, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService$$ExternalSyntheticLambda0;

    invoke-direct {p2, p0}, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService$$ExternalSyntheticLambda0;-><init>(Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService;)V

    invoke-virtual {p1, p2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private addOrUpdateMfc(ILjava/net/Inet6Address;Ljava/net/Inet6Address;)Z
    .registers 11

    .line 534
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService;->checkOnHandlerThread()V

    .line 535
    new-instance v0, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService$MfcKey;

    invoke-direct {v0, p1, p2, p3}, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService$MfcKey;-><init>(ILjava/net/Inet6Address;Ljava/net/Inet6Address;)V

    .line 536
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService;->mMfcs:Ljava/util/LinkedHashMap;

    invoke-virtual {v1, v0}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService$MfcValue;

    .line 537
    invoke-direct {p0, p1, p3}, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService;->computeMfcValue(ILjava/net/Inet6Address;)Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService$MfcValue;

    move-result-object v2

    const/4 v3, 0x0

    if-nez v2, :cond_18

    return v3

    :cond_18
    const/4 v4, 0x1

    if-eqz v1, :cond_22

    .line 543
    invoke-virtual {v1, v2}, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService$MfcValue;->hasSameOifsAs(Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService$MfcValue;)Z

    move-result v5

    if-eqz v5, :cond_22

    return v4

    .line 548
    :cond_22
    new-instance v5, Landroid/net/connectivity/com/android/net/module/util/structs/StructMf6cctl;

    .line 549
    invoke-virtual {v2}, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService$MfcValue;->getOifIndices()Ljava/util/Set;

    move-result-object v6

    invoke-direct {v5, p2, p3, p1, v6}, Landroid/net/connectivity/com/android/net/module/util/structs/StructMf6cctl;-><init>(Ljava/net/Inet6Address;Ljava/net/Inet6Address;ILjava/util/Set;)V

    .line 551
    :try_start_2b
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService;->mDependencies:Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService$Dependencies;

    iget-object p2, p0, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService;->mMulticastRoutingFd:Ljava/io/FileDescriptor;

    invoke-virtual {p1, p2, v5}, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService$Dependencies;->setsockoptMrt6AddMfc(Ljava/io/FileDescriptor;Landroid/net/connectivity/com/android/net/module/util/structs/StructMf6cctl;)V
    :try_end_32
    .catch Landroid/system/ErrnoException; {:try_start_2b .. :try_end_32} :catch_60

    .line 556
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService;->mMfcs:Ljava/util/LinkedHashMap;

    invoke-virtual {p0, v0, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    if-nez v1, :cond_3c

    .line 557
    const-string p0, "Added"

    goto :goto_3e

    :cond_3c
    const-string p0, "Updated"

    .line 558
    :goto_3e
    sget-object p1, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService;->TAG:Ljava/lang/String;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " MFC key: "

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, " value: "

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return v4

    :catch_60
    move-exception p0

    .line 553
    sget-object p1, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService;->TAG:Ljava/lang/String;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "failed to add MFC: "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v3
.end method

.method private checkMfcEntriesLimit()V
    .registers 3

    .line 576
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService;->checkOnHandlerThread()V

    .line 580
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService;->mMfcs:Ljava/util/LinkedHashMap;

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->size()I

    move-result v0

    const/16 v1, 0x3e8

    if-ne v0, v1, :cond_30

    .line 581
    sget-object v0, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService;->TAG:Ljava/lang/String;

    const-string v1, "Reached max number of MFC entries 1000"

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 582
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService;->mMfcs:Ljava/util/LinkedHashMap;

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 583
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService$MfcKey;

    .line 584
    invoke-direct {p0, v1}, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService;->removeMfcFromKernel(Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService$MfcKey;)V

    .line 585
    invoke-interface {v0}, Ljava/util/Iterator;->remove()V

    :cond_30
    return-void
.end method

.method private checkMfcsExpiration()V
    .registers 5

    .line 563
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService;->checkOnHandlerThread()V

    .line 565
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService;->refreshMfcInactiveDuration()V

    .line 566
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService;->maybeExpireMfcs()V

    .line 567
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService;->mMfcs:Ljava/util/LinkedHashMap;

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->size()I

    move-result v0

    if-lez v0, :cond_22

    .line 568
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService;->mHandler:Landroid/os/Handler;

    new-instance v1, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0}, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService$$ExternalSyntheticLambda2;-><init>(Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService;)V

    const-wide/32 v2, 0xea60

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    const/4 v0, 0x1

    .line 569
    iput-boolean v0, p0, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService;->mMfcPollingScheduled:Z

    return-void

    :cond_22
    const/4 v0, 0x0

    .line 571
    iput-boolean v0, p0, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService;->mMfcPollingScheduled:Z

    return-void
.end method

.method private checkOnHandlerThread()V
    .registers 4

    .line 148
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService;->mHandler:Landroid/os/Handler;

    invoke-virtual {v1}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object v1

    if-ne v0, v1, :cond_d

    return-void

    .line 149
    :cond_d
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Not running on ConnectivityService thread ("

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService;->mHandler:Landroid/os/Handler;

    .line 150
    invoke-virtual {p0}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 151
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object p0

    .line 150
    const-string v2, ") : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 151
    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private computeMfcValue(ILjava/net/Inet6Address;)Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService$MfcValue;
    .registers 8

    .line 492
    invoke-direct {p0, p2}, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService;->getGroupAddressScope(Ljava/net/Inet6Address;)I

    move-result v0

    .line 493
    new-instance v1, Landroid/util/ArraySet;

    invoke-direct {v1}, Landroid/util/ArraySet;-><init>()V

    .line 495
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService;->mMulticastRoutingConfigs:Ljava/util/Map;

    .line 496
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService;->getInterfaceName(I)Ljava/lang/String;

    move-result-object p1

    invoke-interface {v2, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService$PerInterfaceMulticastRoutingConfig;

    if-nez p1, :cond_19

    const/4 p0, 0x0

    return-object p0

    .line 504
    :cond_19
    iget-object p1, p1, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService$PerInterfaceMulticastRoutingConfig;->oifConfigs:Ljava/util/Map;

    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_23
    :goto_23
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_73

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 505
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/net/connectivity/android/net/MulticastRoutingConfig;

    invoke-virtual {v3}, Landroid/net/connectivity/android/net/MulticastRoutingConfig;->getForwardingMode()I

    move-result v3

    const/4 v4, 0x2

    if-ne v3, v4, :cond_48

    .line 506
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/net/connectivity/android/net/MulticastRoutingConfig;

    invoke-virtual {v3}, Landroid/net/connectivity/android/net/MulticastRoutingConfig;->getMinimumScope()I

    move-result v3

    if-le v3, v0, :cond_65

    .line 507
    :cond_48
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/net/connectivity/android/net/MulticastRoutingConfig;

    invoke-virtual {v3}, Landroid/net/connectivity/android/net/MulticastRoutingConfig;->getForwardingMode()I

    move-result v3

    const/4 v4, 0x1

    if-ne v3, v4, :cond_23

    .line 508
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/net/connectivity/android/net/MulticastRoutingConfig;

    invoke-virtual {v3}, Landroid/net/connectivity/android/net/MulticastRoutingConfig;->getListeningAddresses()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3, p2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_23

    .line 509
    :cond_65
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {p0, v2}, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService;->getVirtualInterfaceIndex(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_23

    .line 513
    :cond_73
    new-instance p1, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService$MfcValue;

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService;->mDependencies:Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService$Dependencies;

    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService$Dependencies;->getClock()Ljava/time/Clock;

    move-result-object p0

    invoke-static {p0}, Ljava/time/Instant;->now(Ljava/time/Clock;)Ljava/time/Instant;

    move-result-object p0

    invoke-direct {p1, v1, p0}, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService$MfcValue;-><init>(Ljava/util/Set;Ljava/time/Instant;)V

    return-object p1
.end method

.method private getGroupAddressScope(Ljava/net/Inet6Address;)I
    .registers 2

    .line 707
    invoke-virtual {p1}, Ljava/net/Inet6Address;->getAddress()[B

    move-result-object p0

    const/4 p1, 0x1

    aget-byte p0, p0, p1

    and-int/lit8 p0, p0, 0xf

    return p0
.end method

.method private getInterfaceIndex(Ljava/lang/String;)Ljava/lang/Integer;
    .registers 3

    .line 156
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService;->mInterfaces:Landroid/util/SparseArray;

    invoke-static {v0, p1}, Landroid/net/connectivity/com/android/net/module/util/CollectionUtils;->getIndexForValue(Landroid/util/SparseArray;Ljava/lang/Object;)I

    move-result p1

    if-gez p1, :cond_a

    const/4 p0, 0x0

    return-object p0

    .line 158
    :cond_a
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService;->mInterfaces:Landroid/util/SparseArray;

    invoke-virtual {p0, p1}, Landroid/util/SparseArray;->keyAt(I)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method private getInterfaceName(I)Ljava/lang/String;
    .registers 2

    .line 305
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService;->mVirtualInterfaces:Landroid/util/SparseArray;

    invoke-virtual {p0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method private getNextAvailableVirtualIndex()I
    .registers 4

    .line 275
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService;->mVirtualInterfaces:Landroid/util/SparseArray;

    invoke-virtual {v0}, Landroid/util/SparseArray;->size()I

    move-result v0

    const/16 v1, 0x20

    if-lt v0, v1, :cond_13

    .line 276
    sget-object p0, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService;->TAG:Ljava/lang/String;

    const-string v0, "Can\'t allocate new multicast virtual interface"

    invoke-static {p0, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, -0x1

    return p0

    :cond_13
    const/4 v0, 0x0

    .line 279
    :goto_14
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService;->mVirtualInterfaces:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v1

    .line 284
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService;->mVirtualInterfaces:Landroid/util/SparseArray;

    if-ge v0, v1, :cond_28

    .line 280
    invoke-virtual {v2, v0}, Landroid/util/SparseArray;->contains(I)Z

    move-result v1

    if-nez v1, :cond_25

    return v0

    :cond_25
    add-int/lit8 v0, v0, 0x1

    goto :goto_14

    .line 284
    :cond_28
    invoke-virtual {v2}, Landroid/util/SparseArray;->size()I

    move-result p0

    return p0
.end method

.method private getVirtualInterfaceIndex(I)Ljava/lang/Integer;
    .registers 3

    .line 295
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService;->mInterfaces:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    if-nez p1, :cond_c

    const/4 p0, 0x0

    return-object p0

    .line 301
    :cond_c
    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService;->getVirtualInterfaceIndex(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method private hasActiveMulticastConfig(Ljava/lang/String;)Z
    .registers 4

    .line 381
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService;->mMulticastRoutingConfigs:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_a

    return v1

    .line 382
    :cond_a
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService;->mMulticastRoutingConfigs:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_14
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_29

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService$PerInterfaceMulticastRoutingConfig;

    .line 383
    iget-object v0, v0, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService$PerInterfaceMulticastRoutingConfig;->oifConfigs:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_14

    return v1

    :cond_29
    const/4 p0, 0x0

    return p0
.end method

.method private joinGroups(ILjava/util/List;)V
    .registers 7

    .line 674
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_4
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_5f

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/net/Inet6Address;

    .line 675
    new-instance v1, Ljava/net/InetSocketAddress;

    const/4 v2, 0x0

    invoke-direct {v1, v0, v2}, Ljava/net/InetSocketAddress;-><init>(Ljava/net/InetAddress;I)V

    .line 677
    :try_start_16
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService;->mMulticastSocket:Ljava/net/MulticastSocket;

    iget-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService;->mDependencies:Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService$Dependencies;

    .line 678
    invoke-virtual {v2, p1}, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService$Dependencies;->getNetworkInterface(I)Ljava/net/NetworkInterface;

    move-result-object v2

    .line 677
    invoke-virtual {v0, v1, v2}, Ljava/net/MulticastSocket;->joinGroup(Ljava/net/SocketAddress;Ljava/net/NetworkInterface;)V
    :try_end_21
    .catch Ljava/io/IOException; {:try_start_16 .. :try_end_21} :catch_22

    goto :goto_4

    :catch_22
    move-exception v0

    .line 680
    invoke-virtual {v0}, Ljava/io/IOException;->getCause()Ljava/lang/Throwable;

    move-result-object v1

    instance-of v1, v1, Landroid/system/ErrnoException;

    if-eqz v1, :cond_4b

    .line 681
    invoke-virtual {v0}, Ljava/io/IOException;->getCause()Ljava/lang/Throwable;

    move-result-object v1

    check-cast v1, Landroid/system/ErrnoException;

    .line 682
    iget v1, v1, Landroid/system/ErrnoException;->errno:I

    sget v2, Landroid/system/OsConstants;->EADDRINUSE:I

    if-ne v1, v2, :cond_4b

    .line 685
    sget-object v1, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Already joined group"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_4

    .line 689
    :cond_4b
    sget-object v1, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "failed to join group: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_4

    :cond_5f
    return-void
.end method

.method private synthetic lambda$checkMfcsExpiration$1()V
    .registers 1

    .line 568
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService;->checkMfcsExpiration()V

    return-void
.end method

.method private synthetic lambda$handleMulticastNocacheUpcall$2()V
    .registers 1

    .line 730
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService;->checkMfcsExpiration()V

    return-void
.end method

.method private synthetic lambda$new$0()V
    .registers 1

    .line 144
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService;->mMulticastNoCacheUpcallListener:Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService$MulticastNocacheUpcallListener;

    invoke-virtual {p0}, Landroid/net/connectivity/com/android/net/module/util/FdEventsReader;->start()Z

    return-void
.end method

.method private leaveGroups(ILjava/util/List;)V
    .registers 7

    .line 695
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_4
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_37

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/net/Inet6Address;

    .line 696
    new-instance v1, Ljava/net/InetSocketAddress;

    const/4 v2, 0x0

    invoke-direct {v1, v0, v2}, Ljava/net/InetSocketAddress;-><init>(Ljava/net/InetAddress;I)V

    .line 698
    :try_start_16
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService;->mMulticastSocket:Ljava/net/MulticastSocket;

    iget-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService;->mDependencies:Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService$Dependencies;

    .line 699
    invoke-virtual {v2, p1}, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService$Dependencies;->getNetworkInterface(I)Ljava/net/NetworkInterface;

    move-result-object v2

    .line 698
    invoke-virtual {v0, v1, v2}, Ljava/net/MulticastSocket;->leaveGroup(Ljava/net/SocketAddress;Ljava/net/NetworkInterface;)V
    :try_end_21
    .catch Ljava/io/IOException; {:try_start_16 .. :try_end_21} :catch_22

    goto :goto_4

    :catch_22
    move-exception v0

    .line 701
    sget-object v1, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "failed to leave group: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_4

    :cond_37
    return-void
.end method

.method private maybeAddAndTrackInterface(Ljava/lang/String;)Z
    .registers 12

    .line 313
    const-string v0, "Added mifi "

    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService;->checkOnHandlerThread()V

    .line 314
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService;->mVirtualInterfaces:Landroid/util/SparseArray;

    invoke-static {v1, p1}, Landroid/net/connectivity/com/android/net/module/util/CollectionUtils;->getIndexForValue(Landroid/util/SparseArray;Ljava/lang/Object;)I

    move-result v1

    const/4 v2, 0x1

    if-ltz v1, :cond_f

    return v2

    .line 316
    :cond_f
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService;->getNextAvailableVirtualIndex()I

    move-result v4

    const/4 v1, 0x0

    if-gez v4, :cond_17

    return v1

    .line 320
    :cond_17
    iget-object v3, p0, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService;->mDependencies:Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService$Dependencies;

    invoke-virtual {v3, p1}, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService$Dependencies;->getInterfaceIndex(Ljava/lang/String;)I

    move-result v7

    if-nez v7, :cond_33

    .line 322
    sget-object p0, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService;->TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Can\'t get interface index for "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 325
    :cond_33
    new-instance v3, Landroid/net/connectivity/com/android/net/module/util/structs/StructMif6ctl;

    const/4 v6, 0x1

    const-wide/16 v8, 0x0

    const/4 v5, 0x0

    invoke-direct/range {v3 .. v9}, Landroid/net/connectivity/com/android/net/module/util/structs/StructMif6ctl;-><init>(ISSIJ)V

    .line 333
    :try_start_3c
    iget-object v5, p0, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService;->mDependencies:Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService$Dependencies;

    iget-object v6, p0, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService;->mMulticastRoutingFd:Ljava/io/FileDescriptor;

    invoke-virtual {v5, v6, v3}, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService$Dependencies;->setsockoptMrt6AddMif(Ljava/io/FileDescriptor;Landroid/net/connectivity/com/android/net/module/util/structs/StructMif6ctl;)V

    .line 334
    sget-object v3, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService;->TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " to MIF"

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_59
    .catch Landroid/system/ErrnoException; {:try_start_3c .. :try_end_59} :catch_64

    .line 339
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService;->mVirtualInterfaces:Landroid/util/SparseArray;

    invoke-virtual {v0, v4, p1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 340
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService;->mInterfaces:Landroid/util/SparseArray;

    invoke-virtual {p0, v7, p1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    return v2

    :catch_64
    move-exception v0

    move-object p0, v0

    .line 336
    sget-object p1, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService;->TAG:Ljava/lang/String;

    const-string v0, "failed to add multicast virtual interface"

    invoke-static {p1, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return v1
.end method

.method private maybeExpireMfcs()V
    .registers 6

    .line 644
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService;->checkOnHandlerThread()V

    .line 646
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService;->mMfcs:Ljava/util/LinkedHashMap;

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_d
    :goto_d
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_47

    .line 647
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 648
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService$MfcValue;

    .line 649
    invoke-virtual {v2}, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService$MfcValue;->getLastUsedAt()Ljava/time/Instant;

    move-result-object v2

    const-wide/32 v3, 0x493e0

    .line 650
    invoke-virtual {v2, v3, v4}, Ljava/time/Instant;->plusMillis(J)Ljava/time/Instant;

    move-result-object v2

    iget-object v3, p0, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService;->mDependencies:Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService$Dependencies;

    .line 651
    invoke-virtual {v3}, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService$Dependencies;->getClock()Ljava/time/Clock;

    move-result-object v3

    invoke-static {v3}, Ljava/time/Instant;->now(Ljava/time/Clock;)Ljava/time/Instant;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/time/Instant;->isBefore(Ljava/time/Instant;)Z

    move-result v2

    if-eqz v2, :cond_d

    .line 652
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService$MfcKey;

    invoke-direct {p0, v1}, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService;->removeMfcFromKernel(Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService$MfcKey;)V

    .line 653
    invoke-interface {v0}, Ljava/util/Iterator;->remove()V

    goto :goto_d

    :cond_47
    return-void
.end method

.method private refreshMfcInactiveDuration()V
    .registers 7

    .line 594
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService;->checkOnHandlerThread()V

    .line 595
    invoke-static {}, Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkUtils;->getIpv6MulticastRoutes()Ljava/util/List;

    move-result-object v0

    .line 597
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_b
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_92

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkRouteMessage;

    .line 598
    invoke-virtual {v1}, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkRouteMessage;->isResolved()Z

    move-result v2

    if-nez v2, :cond_1e

    goto :goto_b

    .line 601
    :cond_1e
    invoke-virtual {v1}, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkRouteMessage;->getIifIndex()I

    move-result v2

    invoke-direct {p0, v2}, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService;->getVirtualInterfaceIndex(I)Ljava/lang/Integer;

    move-result-object v2

    if-nez v2, :cond_40

    .line 603
    sget-object p0, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService;->TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Can\'t find kernel returned IIF "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkRouteMessage;->getIifIndex()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 606
    :cond_40
    new-instance v3, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService$MfcKey;

    .line 608
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    .line 609
    invoke-virtual {v1}, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkRouteMessage;->getSource()Landroid/net/IpPrefix;

    move-result-object v4

    invoke-virtual {v4}, Landroid/net/IpPrefix;->getAddress()Ljava/net/InetAddress;

    move-result-object v4

    check-cast v4, Ljava/net/Inet6Address;

    .line 610
    invoke-virtual {v1}, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkRouteMessage;->getDestination()Landroid/net/IpPrefix;

    move-result-object v5

    invoke-virtual {v5}, Landroid/net/IpPrefix;->getAddress()Ljava/net/InetAddress;

    move-result-object v5

    check-cast v5, Ljava/net/Inet6Address;

    invoke-direct {v3, v2, v4, v5}, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService$MfcKey;-><init>(ILjava/net/Inet6Address;Ljava/net/Inet6Address;)V

    .line 611
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService;->mMfcs:Ljava/util/LinkedHashMap;

    invoke-virtual {v2, v3}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService$MfcValue;

    if-nez v2, :cond_7b

    .line 613
    sget-object v1, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "Can\'t find kernel returned MFC "

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_b

    .line 616
    :cond_7b
    iget-object v3, p0, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService;->mDependencies:Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService$Dependencies;

    .line 617
    invoke-virtual {v3}, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService$Dependencies;->getClock()Ljava/time/Clock;

    move-result-object v3

    invoke-static {v3}, Ljava/time/Instant;->now(Ljava/time/Clock;)Ljava/time/Instant;

    move-result-object v3

    .line 618
    invoke-virtual {v1}, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkRouteMessage;->getSinceLastUseMillis()J

    move-result-wide v4

    invoke-virtual {v3, v4, v5}, Ljava/time/Instant;->minusMillis(J)Ljava/time/Instant;

    move-result-object v1

    .line 616
    invoke-virtual {v2, v1}, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService$MfcValue;->setLastUsedAt(Ljava/time/Instant;)V

    goto/16 :goto_b

    :cond_92
    return-void
.end method

.method private removeMfcFromKernel(Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService$MfcKey;)V
    .registers 8

    .line 624
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService;->checkOnHandlerThread()V

    .line 626
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService;->mMfcs:Ljava/util/LinkedHashMap;

    invoke-virtual {v0, p1}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService$MfcValue;

    .line 627
    new-instance v1, Landroid/util/ArraySet;

    invoke-direct {v1}, Landroid/util/ArraySet;-><init>()V

    .line 628
    new-instance v2, Landroid/net/connectivity/com/android/net/module/util/structs/StructMf6cctl;

    iget-object v3, p1, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService$MfcKey;->mSrcAddr:Ljava/net/Inet6Address;

    iget-object v4, p1, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService$MfcKey;->mDstAddr:Ljava/net/Inet6Address;

    iget v5, p1, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService$MfcKey;->mIifVirtualIdx:I

    invoke-direct {v2, v3, v4, v5, v1}, Landroid/net/connectivity/com/android/net/module/util/structs/StructMf6cctl;-><init>(Ljava/net/Inet6Address;Ljava/net/Inet6Address;ILjava/util/Set;)V

    .line 631
    :try_start_1b
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService;->mDependencies:Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService$Dependencies;

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService;->mMulticastRoutingFd:Ljava/io/FileDescriptor;

    invoke-virtual {v1, p0, v2}, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService$Dependencies;->setsockoptMrt6DelMfc(Ljava/io/FileDescriptor;Landroid/net/connectivity/com/android/net/module/util/structs/StructMf6cctl;)V
    :try_end_22
    .catch Landroid/system/ErrnoException; {:try_start_1b .. :try_end_22} :catch_3e

    .line 636
    sget-object p0, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Removed MFC key: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, " value: "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :catch_3e
    move-exception p0

    .line 633
    sget-object p1, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService;->TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "failed to remove MFC: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private setMulticastRoutingConfig(Ljava/lang/String;Ljava/lang/String;Landroid/net/connectivity/android/net/MulticastRoutingConfig;)V
    .registers 6

    .line 357
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService;->checkOnHandlerThread()V

    .line 358
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService;->mMulticastRoutingConfigs:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService$PerInterfaceMulticastRoutingConfig;

    .line 360
    invoke-virtual {p3}, Landroid/net/connectivity/android/net/MulticastRoutingConfig;->getForwardingMode()I

    move-result v1

    if-nez v1, :cond_26

    if-eqz v0, :cond_18

    .line 362
    iget-object p3, v0, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService$PerInterfaceMulticastRoutingConfig;->oifConfigs:Ljava/util/Map;

    invoke-interface {p3, p2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 364
    :cond_18
    iget-object p2, v0, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService$PerInterfaceMulticastRoutingConfig;->oifConfigs:Ljava/util/Map;

    invoke-interface {p2}, Ljava/util/Map;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_25

    .line 365
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService;->mMulticastRoutingConfigs:Ljava/util/Map;

    invoke-interface {p0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_25
    return-void

    :cond_26
    if-nez v0, :cond_33

    .line 371
    new-instance v0, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService$PerInterfaceMulticastRoutingConfig;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService$PerInterfaceMulticastRoutingConfig;-><init>(Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService-IA;)V

    .line 372
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService;->mMulticastRoutingConfigs:Ljava/util/Map;

    invoke-interface {p0, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 374
    :cond_33
    iget-object p0, v0, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService$PerInterfaceMulticastRoutingConfig;->oifConfigs:Ljava/util/Map;

    invoke-interface {p0, p2, p3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private updateMfcs()V
    .registers 6

    .line 659
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService;->checkOnHandlerThread()V

    .line 661
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService;->mMfcs:Ljava/util/LinkedHashMap;

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 662
    :cond_d
    :goto_d
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_32

    .line 663
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService$MfcKey;

    .line 664
    iget v2, v1, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService$MfcKey;->mIifVirtualIdx:I

    iget-object v3, v1, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService$MfcKey;->mSrcAddr:Ljava/net/Inet6Address;

    iget-object v4, v1, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService$MfcKey;->mDstAddr:Ljava/net/Inet6Address;

    invoke-direct {p0, v2, v3, v4}, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService;->addOrUpdateMfc(ILjava/net/Inet6Address;Ljava/net/Inet6Address;)Z

    move-result v2

    if-nez v2, :cond_d

    .line 665
    invoke-direct {p0, v1}, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService;->removeMfcFromKernel(Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService$MfcKey;)V

    .line 666
    invoke-interface {v0}, Ljava/util/Iterator;->remove()V

    goto :goto_d

    .line 670
    :cond_32
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService;->refreshMfcInactiveDuration()V

    return-void
.end method


# virtual methods
.method public applyMulticastRoutingConfig(Ljava/lang/String;Ljava/lang/String;Landroid/net/connectivity/android/net/MulticastRoutingConfig;)V
    .registers 9

    .line 171
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService;->checkOnHandlerThread()V

    .line 172
    const-string v0, "IifName can\'t be null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 173
    const-string v0, "OifName can\'t be null"

    invoke-static {p2, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 175
    invoke-virtual {p3}, Landroid/net/connectivity/android/net/MulticastRoutingConfig;->getForwardingMode()I

    move-result v0

    if-eqz v0, :cond_3b

    .line 177
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService;->maybeAddAndTrackInterface(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1f

    invoke-direct {p0, p2}, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService;->maybeAddAndTrackInterface(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_3b

    .line 178
    :cond_1f
    sget-object p0, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService;->TAG:Ljava/lang/String;

    new-instance p3, Ljava/lang/StringBuilder;

    const-string v0, "Failed to apply multicast routing config from "

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " to "

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 188
    :cond_3b
    invoke-virtual {p0, p1, p2}, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService;->getMulticastRoutingConfig(Ljava/lang/String;Ljava/lang/String;)Landroid/net/connectivity/android/net/MulticastRoutingConfig;

    move-result-object v0

    .line 190
    invoke-virtual {v0, p3}, Landroid/net/connectivity/android/net/MulticastRoutingConfig;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_47

    goto/16 :goto_ce

    .line 192
    :cond_47
    invoke-virtual {v0}, Landroid/net/connectivity/android/net/MulticastRoutingConfig;->getForwardingMode()I

    move-result v1

    .line 193
    invoke-virtual {p3}, Landroid/net/connectivity/android/net/MulticastRoutingConfig;->getForwardingMode()I

    move-result v2

    .line 194
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService;->getInterfaceIndex(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v3

    if-nez v3, :cond_5d

    .line 198
    sget-object p0, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService;->TAG:Ljava/lang/String;

    const-string p1, "Adding multicast configuration on null interface?"

    invoke-static {p0, p1}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_5d
    const/4 v4, 0x1

    if-ne v1, v4, :cond_65

    .line 207
    invoke-virtual {v0}, Landroid/net/connectivity/android/net/MulticastRoutingConfig;->getListeningAddresses()Ljava/util/Set;

    move-result-object v0

    goto :goto_6a

    .line 208
    :cond_65
    new-instance v0, Landroid/util/ArraySet;

    invoke-direct {v0}, Landroid/util/ArraySet;-><init>()V

    :goto_6a
    if-ne v2, v4, :cond_71

    .line 211
    invoke-virtual {p3}, Landroid/net/connectivity/android/net/MulticastRoutingConfig;->getListeningAddresses()Ljava/util/Set;

    move-result-object v1

    goto :goto_76

    .line 212
    :cond_71
    new-instance v1, Landroid/util/ArraySet;

    invoke-direct {v1}, Landroid/util/ArraySet;-><init>()V

    .line 213
    :goto_76
    new-instance v2, Landroid/net/connectivity/com/android/net/module/util/LinkPropertiesUtils$CompareResult;

    invoke-direct {v2, v0, v1}, Landroid/net/connectivity/com/android/net/module/util/LinkPropertiesUtils$CompareResult;-><init>(Ljava/util/Collection;Ljava/util/Collection;)V

    .line 215
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iget-object v1, v2, Landroid/net/connectivity/com/android/net/module/util/LinkPropertiesUtils$CompareResult;->added:Ljava/util/List;

    invoke-direct {p0, v0, v1}, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService;->joinGroups(ILjava/util/List;)V

    .line 216
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iget-object v1, v2, Landroid/net/connectivity/com/android/net/module/util/LinkPropertiesUtils$CompareResult;->removed:Ljava/util/List;

    invoke-direct {p0, v0, v1}, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService;->leaveGroups(ILjava/util/List;)V

    .line 218
    invoke-direct {p0, p1, p2, p3}, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService;->setMulticastRoutingConfig(Ljava/lang/String;Ljava/lang/String;Landroid/net/connectivity/android/net/MulticastRoutingConfig;)V

    .line 219
    sget-object v0, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Applied multicast routing config for iif "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " to oif "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " with Config "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 229
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService;->updateMfcs()V

    .line 231
    invoke-virtual {p3}, Landroid/net/connectivity/android/net/MulticastRoutingConfig;->getForwardingMode()I

    move-result p3

    if-nez p3, :cond_ce

    .line 232
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService;->hasActiveMulticastConfig(Ljava/lang/String;)Z

    move-result p3

    if-nez p3, :cond_c5

    .line 233
    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService;->removeInterfaceFromMulticastRouting(Ljava/lang/String;)V

    .line 235
    :cond_c5
    invoke-direct {p0, p2}, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService;->hasActiveMulticastConfig(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_ce

    .line 236
    invoke-virtual {p0, p2}, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService;->removeInterfaceFromMulticastRouting(Ljava/lang/String;)V

    :cond_ce
    :goto_ce
    return-void
.end method

.method public getMulticastRoutingConfig(Ljava/lang/String;Ljava/lang/String;)Landroid/net/connectivity/android/net/MulticastRoutingConfig;
    .registers 3

    .line 346
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService;->mMulticastRoutingConfigs:Ljava/util/Map;

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService$PerInterfaceMulticastRoutingConfig;

    .line 347
    sget-object p1, Landroid/net/connectivity/android/net/MulticastRoutingConfig;->CONFIG_FORWARD_NONE:Landroid/net/connectivity/android/net/MulticastRoutingConfig;

    if-nez p0, :cond_d

    return-object p1

    .line 351
    :cond_d
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService$PerInterfaceMulticastRoutingConfig;->oifConfigs:Ljava/util/Map;

    invoke-interface {p0, p2, p1}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/connectivity/android/net/MulticastRoutingConfig;

    return-object p0
.end method

.method public getVirtualInterfaceIndex(Ljava/lang/String;)Ljava/lang/Integer;
    .registers 3

    .line 289
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService;->mVirtualInterfaces:Landroid/util/SparseArray;

    invoke-static {v0, p1}, Landroid/net/connectivity/com/android/net/module/util/CollectionUtils;->getIndexForValue(Landroid/util/SparseArray;Ljava/lang/Object;)I

    move-result p1

    if-gez p1, :cond_a

    const/4 p0, 0x0

    return-object p0

    .line 291
    :cond_a
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService;->mVirtualInterfaces:Landroid/util/SparseArray;

    invoke-virtual {p0, p1}, Landroid/util/SparseArray;->keyAt(I)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method public handleMulticastNocacheUpcall(Landroid/net/connectivity/com/android/net/module/util/structs/StructMrt6Msg;)V
    .registers 5

    .line 721
    iget v0, p1, Landroid/net/connectivity/com/android/net/module/util/structs/StructMrt6Msg;->mif:I

    .line 726
    iget-object v1, p1, Landroid/net/connectivity/com/android/net/module/util/structs/StructMrt6Msg;->src:Ljava/net/Inet6Address;

    iget-object p1, p1, Landroid/net/connectivity/com/android/net/module/util/structs/StructMrt6Msg;->dst:Ljava/net/Inet6Address;

    invoke-direct {p0, v0, v1, p1}, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService;->addOrUpdateMfc(ILjava/net/Inet6Address;Ljava/net/Inet6Address;)Z

    move-result p1

    if-nez p1, :cond_d

    return-void

    .line 729
    :cond_d
    iget-boolean p1, p0, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService;->mMfcPollingScheduled:Z

    if-nez p1, :cond_21

    .line 730
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService;->mHandler:Landroid/os/Handler;

    new-instance v0, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService$$ExternalSyntheticLambda1;-><init>(Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService;)V

    const-wide/32 v1, 0xea60

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    const/4 p1, 0x1

    .line 731
    iput-boolean p1, p0, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService;->mMfcPollingScheduled:Z

    .line 734
    :cond_21
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService;->checkMfcEntriesLimit()V

    return-void
.end method

.method public removeInterfaceFromMulticastRouting(Ljava/lang/String;)V
    .registers 5

    .line 251
    const-string v0, "Removed mifi "

    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService;->checkOnHandlerThread()V

    .line 252
    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService;->getVirtualInterfaceIndex(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    if-nez v1, :cond_c

    return-void

    .line 255
    :cond_c
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService;->updateMfcs()V

    .line 256
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService;->mInterfaces:Landroid/util/SparseArray;

    invoke-static {v2, p1}, Landroid/net/connectivity/com/android/net/module/util/CollectionUtils;->getIndexForValue(Landroid/util/SparseArray;Ljava/lang/Object;)I

    move-result p1

    invoke-virtual {v2, p1}, Landroid/util/SparseArray;->removeAt(I)V

    .line 257
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService;->mVirtualInterfaces:Landroid/util/SparseArray;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-virtual {p1, v2}, Landroid/util/SparseArray;->remove(I)V

    .line 259
    :try_start_21
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService;->mDependencies:Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService$Dependencies;

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService;->mMulticastRoutingFd:Ljava/io/FileDescriptor;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-virtual {p1, p0, v2}, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService$Dependencies;->setsockoptMrt6DelMif(Ljava/io/FileDescriptor;I)V

    .line 260
    sget-object p0, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService;->TAG:Ljava/lang/String;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " from MIF"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_42
    .catch Landroid/system/ErrnoException; {:try_start_21 .. :try_end_42} :catch_43

    return-void

    :catch_43
    move-exception p0

    .line 262
    iget p1, p0, Landroid/system/ErrnoException;->errno:I

    sget v0, Landroid/system/OsConstants;->EADDRNOTAVAIL:I

    if-ne p1, v0, :cond_63

    .line 263
    sget-object p1, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService;->TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "multicast virtual interface "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " already removed"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void

    .line 266
    :cond_63
    sget-object p1, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService;->TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "failed to remove multicast virtual interface"

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method
