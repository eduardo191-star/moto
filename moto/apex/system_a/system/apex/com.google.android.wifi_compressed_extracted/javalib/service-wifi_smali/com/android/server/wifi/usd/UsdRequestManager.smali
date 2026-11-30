.class public Lcom/android/server/wifi/usd/UsdRequestManager;
.super Ljava/lang/Object;
.source "UsdRequestManager.java"


# static fields
.field private static sNextPeerHash:I = 0x64


# instance fields
.field private final mActiveModeWarden:Lcom/android/server/wifi/ActiveModeWarden;

.field private final mAlarmManager:Landroid/app/AlarmManager;

.field private final mClock:Lcom/android/server/wifi/Clock;

.field private final mGlobalPeerMap:Landroid/util/SparseArray;

.field private final mPublisherListenerList:Landroid/os/RemoteCallbackList;

.field private mRequesterRole:Lcom/android/server/wifi/usd/UsdRequestManager$Role;

.field private final mSubscriberListenerList:Landroid/os/RemoteCallbackList;

.field private final mTimeoutListener:Landroid/app/AlarmManager$OnAlarmListener;

.field private mUsdCapabilities:Lcom/android/server/wifi/SupplicantStaIfaceHal$UsdCapabilitiesInternal;

.field private final mUsdNativeManager:Lcom/android/server/wifi/usd/UsdNativeManager;

.field private final mUsdSessions:Landroid/util/SparseArray;

.field private final mWifiThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;


# direct methods
.method public static synthetic $r8$lambda$CzKgblBb-B-jpxsKjwcjKX4bx-o(Lcom/android/server/wifi/usd/UsdRequestManager;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/usd/UsdRequestManager;->lambda$new$0()V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetmClock(Lcom/android/server/wifi/usd/UsdRequestManager;)Lcom/android/server/wifi/Clock;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/usd/UsdRequestManager;->mClock:Lcom/android/server/wifi/Clock;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmRequesterRole(Lcom/android/server/wifi/usd/UsdRequestManager;)Lcom/android/server/wifi/usd/UsdRequestManager$Role;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/usd/UsdRequestManager;->mRequesterRole:Lcom/android/server/wifi/usd/UsdRequestManager$Role;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmUsdSessions(Lcom/android/server/wifi/usd/UsdRequestManager;)Landroid/util/SparseArray;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/usd/UsdRequestManager;->mUsdSessions:Landroid/util/SparseArray;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmWifiThreadRunner(Lcom/android/server/wifi/usd/UsdRequestManager;)Lcom/android/server/wifi/WifiThreadRunner;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/usd/UsdRequestManager;->mWifiThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputmRequesterRole(Lcom/android/server/wifi/usd/UsdRequestManager;Lcom/android/server/wifi/usd/UsdRequestManager$Role;)V
    .registers 2

    .line 0
    iput-object p1, p0, Lcom/android/server/wifi/usd/UsdRequestManager;->mRequesterRole:Lcom/android/server/wifi/usd/UsdRequestManager$Role;

    return-void
.end method

.method static bridge synthetic -$$Nest$maddPeerToGlobalMap(Lcom/android/server/wifi/usd/UsdRequestManager;ILcom/android/server/wifi/usd/UsdRequestManager$UsdPeer;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/usd/UsdRequestManager;->addPeerToGlobalMap(ILcom/android/server/wifi/usd/UsdRequestManager$UsdPeer;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mbroadcastPublisherStatus(Lcom/android/server/wifi/usd/UsdRequestManager;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/usd/UsdRequestManager;->broadcastPublisherStatus()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mbroadcastSubscriberStatus(Lcom/android/server/wifi/usd/UsdRequestManager;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/usd/UsdRequestManager;->broadcastSubscriberStatus()V

    return-void
.end method

.method static bridge synthetic -$$Nest$misSingleSession(Lcom/android/server/wifi/usd/UsdRequestManager;)Z
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/usd/UsdRequestManager;->isSingleSession()Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mremovePeerFromGlobalMap(Lcom/android/server/wifi/usd/UsdRequestManager;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/usd/UsdRequestManager;->removePeerFromGlobalMap(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mstopCleaningUpExpiredSessions(Lcom/android/server/wifi/usd/UsdRequestManager;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/usd/UsdRequestManager;->stopCleaningUpExpiredSessions()V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetsNextPeerHash()I
    .registers 1

    .line 0
    sget v0, Lcom/android/server/wifi/usd/UsdRequestManager;->sNextPeerHash:I

    return v0
.end method

.method static bridge synthetic -$$Nest$sfputsNextPeerHash(I)V
    .registers 1

    .line 0
    sput p0, Lcom/android/server/wifi/usd/UsdRequestManager;->sNextPeerHash:I

    return-void
.end method

.method static bridge synthetic -$$Nest$smisValidSession(Lcom/android/server/wifi/usd/UsdRequestManager$UsdSession;ILcom/android/server/wifi/usd/UsdRequestManager$Role;)Z
    .registers 3

    .line 0
    invoke-static {p0, p1, p2}, Lcom/android/server/wifi/usd/UsdRequestManager;->isValidSession(Lcom/android/server/wifi/usd/UsdRequestManager$UsdSession;ILcom/android/server/wifi/usd/UsdRequestManager$Role;)Z

    move-result p0

    return p0
.end method

.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public constructor <init>(Lcom/android/server/wifi/usd/UsdNativeManager;Lcom/android/server/wifi/WifiThreadRunner;Lcom/android/server/wifi/ActiveModeWarden;Lcom/android/server/wifi/Clock;Landroid/app/AlarmManager;)V
    .registers 7

    .line 459
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 106
    new-instance v0, Lcom/android/server/wifi/usd/UsdRequestManager$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/android/server/wifi/usd/UsdRequestManager$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/wifi/usd/UsdRequestManager;)V

    iput-object v0, p0, Lcom/android/server/wifi/usd/UsdRequestManager;->mTimeoutListener:Landroid/app/AlarmManager$OnAlarmListener;

    .line 113
    new-instance v0, Landroid/os/RemoteCallbackList;

    invoke-direct {v0}, Landroid/os/RemoteCallbackList;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/usd/UsdRequestManager;->mPublisherListenerList:Landroid/os/RemoteCallbackList;

    .line 115
    new-instance v0, Landroid/os/RemoteCallbackList;

    invoke-direct {v0}, Landroid/os/RemoteCallbackList;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/usd/UsdRequestManager;->mSubscriberListenerList:Landroid/os/RemoteCallbackList;

    .line 420
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/usd/UsdRequestManager;->mUsdSessions:Landroid/util/SparseArray;

    .line 421
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/usd/UsdRequestManager;->mGlobalPeerMap:Landroid/util/SparseArray;

    .line 460
    iput-object p1, p0, Lcom/android/server/wifi/usd/UsdRequestManager;->mUsdNativeManager:Lcom/android/server/wifi/usd/UsdNativeManager;

    .line 461
    iput-object p3, p0, Lcom/android/server/wifi/usd/UsdRequestManager;->mActiveModeWarden:Lcom/android/server/wifi/ActiveModeWarden;

    .line 462
    iput-object p2, p0, Lcom/android/server/wifi/usd/UsdRequestManager;->mWifiThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;

    .line 463
    new-instance p1, Lcom/android/server/wifi/usd/UsdRequestManager$UsdNativeEventsCallback;

    invoke-direct {p1, p0}, Lcom/android/server/wifi/usd/UsdRequestManager$UsdNativeEventsCallback;-><init>(Lcom/android/server/wifi/usd/UsdRequestManager;)V

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/usd/UsdRequestManager;->registerUsdEventsCallback(Lcom/android/server/wifi/usd/UsdRequestManager$UsdNativeEventsCallback;)V

    .line 464
    iput-object p4, p0, Lcom/android/server/wifi/usd/UsdRequestManager;->mClock:Lcom/android/server/wifi/Clock;

    .line 465
    iput-object p5, p0, Lcom/android/server/wifi/usd/UsdRequestManager;->mAlarmManager:Landroid/app/AlarmManager;

    .line 466
    sget-object p1, Lcom/android/server/wifi/usd/UsdRequestManager$Role;->NONE:Lcom/android/server/wifi/usd/UsdRequestManager$Role;

    iput-object p1, p0, Lcom/android/server/wifi/usd/UsdRequestManager;->mRequesterRole:Lcom/android/server/wifi/usd/UsdRequestManager$Role;

    return-void
.end method

.method private addPeerToGlobalMap(ILcom/android/server/wifi/usd/UsdRequestManager$UsdPeer;)V
    .registers 3

    .line 431
    iget-object p0, p0, Lcom/android/server/wifi/usd/UsdRequestManager;->mGlobalPeerMap:Landroid/util/SparseArray;

    invoke-virtual {p0, p1, p2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    return-void
.end method

.method private broadcastPublisherStatus()V
    .registers 6

    .line 989
    iget-object v0, p0, Lcom/android/server/wifi/usd/UsdRequestManager;->mPublisherListenerList:Landroid/os/RemoteCallbackList;

    invoke-virtual {v0}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result v0

    const/4 v1, 0x0

    .line 998
    :goto_7
    iget-object v2, p0, Lcom/android/server/wifi/usd/UsdRequestManager;->mPublisherListenerList:Landroid/os/RemoteCallbackList;

    if-ge v1, v0, :cond_30

    .line 991
    invoke-virtual {v2, v1}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v2

    check-cast v2, Landroid/net/wifi/IBooleanListener;

    .line 993
    :try_start_11
    invoke-virtual {p0}, Lcom/android/server/wifi/usd/UsdRequestManager;->isPublisherAvailable()Z

    move-result v3

    invoke-interface {v2, v3}, Landroid/net/wifi/IBooleanListener;->onResult(Z)V
    :try_end_18
    .catch Landroid/os/RemoteException; {:try_start_11 .. :try_end_18} :catch_19

    goto :goto_2d

    :catch_19
    move-exception v2

    .line 995
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "broadcastPublisherStatus: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "UsdRequestManager"

    invoke-static {v3, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_2d
    add-int/lit8 v1, v1, 0x1

    goto :goto_7

    .line 998
    :cond_30
    invoke-virtual {v2}, Landroid/os/RemoteCallbackList;->finishBroadcast()V

    return-void
.end method

.method private broadcastSubscriberStatus()V
    .registers 6

    .line 1002
    iget-object v0, p0, Lcom/android/server/wifi/usd/UsdRequestManager;->mSubscriberListenerList:Landroid/os/RemoteCallbackList;

    invoke-virtual {v0}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result v0

    const/4 v1, 0x0

    .line 1011
    :goto_7
    iget-object v2, p0, Lcom/android/server/wifi/usd/UsdRequestManager;->mSubscriberListenerList:Landroid/os/RemoteCallbackList;

    if-ge v1, v0, :cond_30

    .line 1004
    invoke-virtual {v2, v1}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v2

    check-cast v2, Landroid/net/wifi/IBooleanListener;

    .line 1006
    :try_start_11
    invoke-virtual {p0}, Lcom/android/server/wifi/usd/UsdRequestManager;->isSubscriberAvailable()Z

    move-result v3

    invoke-interface {v2, v3}, Landroid/net/wifi/IBooleanListener;->onResult(Z)V
    :try_end_18
    .catch Landroid/os/RemoteException; {:try_start_11 .. :try_end_18} :catch_19

    goto :goto_2d

    :catch_19
    move-exception v2

    .line 1008
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "broadcastSubscriberStatus: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "UsdRequestManager"

    invoke-static {v3, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_2d
    add-int/lit8 v1, v1, 0x1

    goto :goto_7

    .line 1011
    :cond_30
    invoke-virtual {v2}, Landroid/os/RemoteCallbackList;->finishBroadcast()V

    return-void
.end method

.method private createPublishSession(Landroid/net/wifi/usd/PublishConfig;Landroid/net/wifi/usd/IPublishSessionCallback;)V
    .registers 4

    .line 683
    new-instance v0, Lcom/android/server/wifi/usd/UsdRequestManager$UsdSession;

    invoke-direct {v0, p0, p1, p2}, Lcom/android/server/wifi/usd/UsdRequestManager$UsdSession;-><init>(Lcom/android/server/wifi/usd/UsdRequestManager;Landroid/net/wifi/usd/PublishConfig;Landroid/net/wifi/usd/IPublishSessionCallback;)V

    const/16 p1, 0xff

    .line 685
    invoke-virtual {v0, p1}, Lcom/android/server/wifi/usd/UsdRequestManager$UsdSession;->setSessionId(I)V

    .line 686
    iget-object p2, p0, Lcom/android/server/wifi/usd/UsdRequestManager;->mUsdSessions:Landroid/util/SparseArray;

    invoke-virtual {p2, p1, v0}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 687
    invoke-direct {p0}, Lcom/android/server/wifi/usd/UsdRequestManager;->isSingleSession()Z

    move-result p1

    if-eqz p1, :cond_1f

    .line 688
    sget-object p1, Lcom/android/server/wifi/usd/UsdRequestManager$Role;->PUBLISHER:Lcom/android/server/wifi/usd/UsdRequestManager$Role;

    iput-object p1, p0, Lcom/android/server/wifi/usd/UsdRequestManager;->mRequesterRole:Lcom/android/server/wifi/usd/UsdRequestManager$Role;

    .line 689
    invoke-direct {p0}, Lcom/android/server/wifi/usd/UsdRequestManager;->startCleaningUpExpiredSessions()V

    .line 691
    invoke-direct {p0}, Lcom/android/server/wifi/usd/UsdRequestManager;->broadcastSubscriberStatus()V

    :cond_1f
    return-void
.end method

.method private createSubscribeSession(Landroid/net/wifi/usd/SubscribeConfig;Landroid/net/wifi/usd/ISubscribeSessionCallback;)V
    .registers 4

    .line 697
    new-instance v0, Lcom/android/server/wifi/usd/UsdRequestManager$UsdSession;

    invoke-direct {v0, p0, p1, p2}, Lcom/android/server/wifi/usd/UsdRequestManager$UsdSession;-><init>(Lcom/android/server/wifi/usd/UsdRequestManager;Landroid/net/wifi/usd/SubscribeConfig;Landroid/net/wifi/usd/ISubscribeSessionCallback;)V

    const/16 p1, 0xff

    .line 699
    invoke-virtual {v0, p1}, Lcom/android/server/wifi/usd/UsdRequestManager$UsdSession;->setSessionId(I)V

    .line 700
    iget-object p2, p0, Lcom/android/server/wifi/usd/UsdRequestManager;->mUsdSessions:Landroid/util/SparseArray;

    invoke-virtual {p2, p1, v0}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 701
    invoke-direct {p0}, Lcom/android/server/wifi/usd/UsdRequestManager;->isSingleSession()Z

    move-result p1

    if-eqz p1, :cond_1f

    .line 702
    sget-object p1, Lcom/android/server/wifi/usd/UsdRequestManager$Role;->SUBSCRIBER:Lcom/android/server/wifi/usd/UsdRequestManager$Role;

    iput-object p1, p0, Lcom/android/server/wifi/usd/UsdRequestManager;->mRequesterRole:Lcom/android/server/wifi/usd/UsdRequestManager$Role;

    .line 703
    invoke-direct {p0}, Lcom/android/server/wifi/usd/UsdRequestManager;->startCleaningUpExpiredSessions()V

    .line 705
    invoke-direct {p0}, Lcom/android/server/wifi/usd/UsdRequestManager;->broadcastPublisherStatus()V

    :cond_1f
    return-void
.end method

.method private doesPeerExistInGlobalMap(I)Z
    .registers 2

    .line 438
    iget-object p0, p0, Lcom/android/server/wifi/usd/UsdRequestManager;->mGlobalPeerMap:Landroid/util/SparseArray;

    invoke-virtual {p0, p1}, Landroid/util/SparseArray;->contains(I)Z

    move-result p0

    return p0
.end method

.method private getPeerFromGlobalMap(I)Lcom/android/server/wifi/usd/UsdRequestManager$UsdPeer;
    .registers 2

    .line 445
    iget-object p0, p0, Lcom/android/server/wifi/usd/UsdRequestManager;->mGlobalPeerMap:Landroid/util/SparseArray;

    invoke-virtual {p0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/wifi/usd/UsdRequestManager$UsdPeer;

    return-object p0
.end method

.method private getUsdInterfaceName()Ljava/lang/String;
    .registers 1

    .line 529
    iget-object p0, p0, Lcom/android/server/wifi/usd/UsdRequestManager;->mActiveModeWarden:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-virtual {p0}, Lcom/android/server/wifi/ActiveModeWarden;->getPrimaryClientModeManager()Lcom/android/server/wifi/ClientModeManager;

    move-result-object p0

    invoke-interface {p0}, Lcom/android/server/wifi/ActiveModeManager;->getInterfaceName()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private isSingleSession()Z
    .registers 2

    .line 424
    iget-object p0, p0, Lcom/android/server/wifi/usd/UsdRequestManager;->mUsdSessions:Landroid/util/SparseArray;

    invoke-virtual {p0}, Landroid/util/SparseArray;->size()I

    move-result p0

    const/4 v0, 0x1

    if-ne p0, v0, :cond_a

    return v0

    :cond_a
    const/4 p0, 0x0

    return p0
.end method

.method private isUsdAvailable()Z
    .registers 3

    .line 569
    iget-object v0, p0, Lcom/android/server/wifi/usd/UsdRequestManager;->mRequesterRole:Lcom/android/server/wifi/usd/UsdRequestManager$Role;

    sget-object v1, Lcom/android/server/wifi/usd/UsdRequestManager$Role;->PUBLISHER:Lcom/android/server/wifi/usd/UsdRequestManager$Role;

    if-ne v0, v1, :cond_b

    .line 570
    invoke-virtual {p0}, Lcom/android/server/wifi/usd/UsdRequestManager;->isPublisherAvailable()Z

    move-result p0

    return p0

    .line 571
    :cond_b
    sget-object v1, Lcom/android/server/wifi/usd/UsdRequestManager$Role;->SUBSCRIBER:Lcom/android/server/wifi/usd/UsdRequestManager$Role;

    if-ne v0, v1, :cond_14

    .line 572
    invoke-virtual {p0}, Lcom/android/server/wifi/usd/UsdRequestManager;->isSubscriberAvailable()Z

    move-result p0

    return p0

    :cond_14
    const/4 p0, 0x0

    return p0
.end method

.method private isUsdPublisherSupported()Z
    .registers 1

    .line 470
    iget-object p0, p0, Lcom/android/server/wifi/usd/UsdRequestManager;->mUsdCapabilities:Lcom/android/server/wifi/SupplicantStaIfaceHal$UsdCapabilitiesInternal;

    if-eqz p0, :cond_a

    iget-boolean p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal$UsdCapabilitiesInternal;->isUsdPublisherSupported:Z

    if-eqz p0, :cond_a

    const/4 p0, 0x1

    return p0

    :cond_a
    const/4 p0, 0x0

    return p0
.end method

.method private isUsdSubscriberSupported()Z
    .registers 1

    .line 474
    iget-object p0, p0, Lcom/android/server/wifi/usd/UsdRequestManager;->mUsdCapabilities:Lcom/android/server/wifi/SupplicantStaIfaceHal$UsdCapabilitiesInternal;

    if-eqz p0, :cond_a

    iget-boolean p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal$UsdCapabilitiesInternal;->isUsdSubscriberSupported:Z

    if-eqz p0, :cond_a

    const/4 p0, 0x1

    return p0

    :cond_a
    const/4 p0, 0x0

    return p0
.end method

.method private static isValidSession(Lcom/android/server/wifi/usd/UsdRequestManager$UsdSession;ILcom/android/server/wifi/usd/UsdRequestManager$Role;)Z
    .registers 7

    const/4 v0, 0x0

    .line 762
    const-string v1, ")"

    const-string v2, "UsdRequestManager"

    if-nez p0, :cond_1c

    .line 763
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p2, "isValidSession: session does not exist (id = "

    invoke-direct {p0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v0

    .line 766
    :cond_1c
    invoke-static {p0}, Lcom/android/server/wifi/usd/UsdRequestManager$UsdSession;->-$$Nest$fgetmSessionRole(Lcom/android/server/wifi/usd/UsdRequestManager$UsdSession;)Lcom/android/server/wifi/usd/UsdRequestManager$Role;

    move-result-object v3

    if-eq v3, p2, :cond_37

    .line 767
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p2, "isValidSession: Invalid session role (id = "

    invoke-direct {p0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v0

    .line 770
    :cond_37
    invoke-static {p0}, Lcom/android/server/wifi/usd/UsdRequestManager$UsdSession;->-$$Nest$fgetmId(Lcom/android/server/wifi/usd/UsdRequestManager$UsdSession;)I

    move-result p0

    if-eq p0, p1, :cond_52

    .line 771
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p2, "isValidSession: Invalid session id (id = "

    invoke-direct {p0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v0

    :cond_52
    const/4 p0, 0x1

    return p0
.end method

.method private synthetic lambda$new$0()V
    .registers 1

    .line 107
    invoke-direct {p0}, Lcom/android/server/wifi/usd/UsdRequestManager;->startCleaningUpExpiredSessions()V

    return-void
.end method

.method private notifyPublishFailure(Landroid/net/wifi/usd/IPublishSessionCallback;ILjava/lang/String;)V
    .registers 4

    .line 620
    const-string p0, "UsdRequestManager"

    :try_start_2
    invoke-static {p0, p3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 621
    invoke-interface {p1, p2}, Landroid/net/wifi/usd/IPublishSessionCallback;->onPublishFailed(I)V
    :try_end_8
    .catch Landroid/os/RemoteException; {:try_start_2 .. :try_end_8} :catch_9

    return-void

    :catch_9
    move-exception p1

    .line 623
    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "publish: "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private notifyStatus(Landroid/net/wifi/IBooleanListener;Ljava/lang/String;Z)V
    .registers 6

    .line 518
    const-string p0, "UsdRequestManager"

    if-nez p3, :cond_15

    .line 519
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "notifyStatus: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p0, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 522
    :cond_15
    :try_start_15
    invoke-interface {p1, p3}, Landroid/net/wifi/IBooleanListener;->onResult(Z)V
    :try_end_18
    .catch Landroid/os/RemoteException; {:try_start_15 .. :try_end_18} :catch_19

    return-void

    :catch_19
    move-exception p1

    .line 524
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private notifySubscribeFailure(Landroid/net/wifi/usd/ISubscribeSessionCallback;ILjava/lang/String;)V
    .registers 4

    .line 675
    const-string p0, "UsdRequestManager"

    :try_start_2
    invoke-static {p0, p3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 676
    invoke-interface {p1, p2}, Landroid/net/wifi/usd/ISubscribeSessionCallback;->onSubscribeFailed(I)V
    :try_end_8
    .catch Landroid/os/RemoteException; {:try_start_2 .. :try_end_8} :catch_9

    return-void

    :catch_9
    move-exception p1

    .line 678
    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "subscribe: "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private removePeerFromGlobalMap(I)V
    .registers 2

    .line 452
    iget-object p0, p0, Lcom/android/server/wifi/usd/UsdRequestManager;->mGlobalPeerMap:Landroid/util/SparseArray;

    invoke-virtual {p0, p1}, Landroid/util/SparseArray;->remove(I)V

    return-void
.end method

.method private sessionCreationInProgress()Z
    .registers 2

    .line 669
    iget-object p0, p0, Lcom/android/server/wifi/usd/UsdRequestManager;->mUsdSessions:Landroid/util/SparseArray;

    const/16 v0, 0xff

    invoke-virtual {p0, v0}, Landroid/util/SparseArray;->contains(I)Z

    move-result p0

    return p0
.end method

.method private startCleaningUpExpiredSessions()V
    .registers 18

    move-object/from16 v0, p0

    .line 119
    iget-object v1, v0, Lcom/android/server/wifi/usd/UsdRequestManager;->mClock:Lcom/android/server/wifi/Clock;

    invoke-virtual {v1}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v1

    .line 122
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    const-wide v4, 0x7fffffffffffffffL

    const/4 v6, 0x0

    move-wide v8, v4

    move v7, v6

    .line 125
    :goto_15
    iget-object v10, v0, Lcom/android/server/wifi/usd/UsdRequestManager;->mUsdSessions:Landroid/util/SparseArray;

    invoke-virtual {v10}, Landroid/util/SparseArray;->size()I

    move-result v10

    if-ge v7, v10, :cond_67

    .line 126
    iget-object v10, v0, Lcom/android/server/wifi/usd/UsdRequestManager;->mUsdSessions:Landroid/util/SparseArray;

    invoke-virtual {v10, v7}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/android/server/wifi/usd/UsdRequestManager$UsdSession;

    .line 127
    iget-object v11, v0, Lcom/android/server/wifi/usd/UsdRequestManager;->mUsdSessions:Landroid/util/SparseArray;

    invoke-virtual {v11, v7}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v11

    const/16 v12, 0xff

    const/16 v13, 0x3e8

    if-eq v11, v12, :cond_4c

    .line 130
    invoke-virtual {v10}, Lcom/android/server/wifi/usd/UsdRequestManager$UsdSession;->getRole()Lcom/android/server/wifi/usd/UsdRequestManager$Role;

    move-result-object v12

    sget-object v14, Lcom/android/server/wifi/usd/UsdRequestManager$Role;->PUBLISHER:Lcom/android/server/wifi/usd/UsdRequestManager$Role;

    if-ne v12, v14, :cond_42

    .line 131
    invoke-static {v10}, Lcom/android/server/wifi/usd/UsdRequestManager$UsdSession;->-$$Nest$fgetmPublishConfig(Lcom/android/server/wifi/usd/UsdRequestManager$UsdSession;)Landroid/net/wifi/usd/PublishConfig;

    move-result-object v12

    invoke-virtual {v12}, Landroid/net/wifi/usd/PublishConfig;->getTtlSeconds()I

    move-result v12

    goto :goto_4a

    .line 132
    :cond_42
    invoke-static {v10}, Lcom/android/server/wifi/usd/UsdRequestManager$UsdSession;->-$$Nest$fgetmSubscribeConfig(Lcom/android/server/wifi/usd/UsdRequestManager$UsdSession;)Landroid/net/wifi/usd/SubscribeConfig;

    move-result-object v12

    invoke-virtual {v12}, Landroid/net/wifi/usd/SubscribeConfig;->getTtlSeconds()I

    move-result v12

    :goto_4a
    mul-int/2addr v12, v13

    add-int/2addr v13, v12

    .line 134
    :cond_4c
    invoke-static {v10}, Lcom/android/server/wifi/usd/UsdRequestManager$UsdSession;->-$$Nest$fgetmCreationTimeMillis(Lcom/android/server/wifi/usd/UsdRequestManager$UsdSession;)J

    move-result-wide v14

    sub-long v14, v1, v14

    int-to-long v12, v13

    cmp-long v10, v14, v12

    if-ltz v10, :cond_5f

    .line 136
    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-interface {v3, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_64

    :cond_5f
    sub-long/2addr v12, v14

    .line 138
    invoke-static {v12, v13, v8, v9}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v8

    :goto_64
    add-int/lit8 v7, v7, 0x1

    goto :goto_15

    .line 142
    :cond_67
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v1

    :goto_6b
    if-ge v6, v1, :cond_8a

    invoke-virtual {v3, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    add-int/lit8 v6, v6, 0x1

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    .line 143
    iget-object v7, v0, Lcom/android/server/wifi/usd/UsdRequestManager;->mUsdSessions:Landroid/util/SparseArray;

    invoke-virtual {v7, v2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/android/server/wifi/usd/UsdRequestManager$UsdSession;

    invoke-virtual {v7}, Lcom/android/server/wifi/usd/UsdRequestManager$UsdSession;->sessionCleanup()V

    .line 144
    iget-object v7, v0, Lcom/android/server/wifi/usd/UsdRequestManager;->mUsdSessions:Landroid/util/SparseArray;

    invoke-virtual {v7, v2}, Landroid/util/SparseArray;->remove(I)V

    goto :goto_6b

    .line 148
    :cond_8a
    iget-object v1, v0, Lcom/android/server/wifi/usd/UsdRequestManager;->mUsdSessions:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v1

    if-lez v1, :cond_ae

    cmp-long v1, v8, v4

    if-gez v1, :cond_ae

    .line 149
    iget-object v10, v0, Lcom/android/server/wifi/usd/UsdRequestManager;->mAlarmManager:Landroid/app/AlarmManager;

    iget-object v1, v0, Lcom/android/server/wifi/usd/UsdRequestManager;->mClock:Lcom/android/server/wifi/Clock;

    .line 150
    invoke-virtual {v1}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v1

    add-long v12, v1, v8

    iget-object v15, v0, Lcom/android/server/wifi/usd/UsdRequestManager;->mTimeoutListener:Landroid/app/AlarmManager$OnAlarmListener;

    iget-object v0, v0, Lcom/android/server/wifi/usd/UsdRequestManager;->mWifiThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;

    .line 152
    invoke-virtual {v0}, Lcom/android/server/wifi/WifiThreadRunner;->getHandler()Landroid/os/Handler;

    move-result-object v16

    const/4 v11, 0x3

    .line 149
    const-string v14, "UsdRequestManagerAlarmTag"

    invoke-virtual/range {v10 .. v16}, Landroid/app/AlarmManager;->set(IJLjava/lang/String;Landroid/app/AlarmManager$OnAlarmListener;Landroid/os/Handler;)V

    :cond_ae
    return-void
.end method

.method private stopCleaningUpExpiredSessions()V
    .registers 2

    .line 157
    iget-object v0, p0, Lcom/android/server/wifi/usd/UsdRequestManager;->mAlarmManager:Landroid/app/AlarmManager;

    iget-object p0, p0, Lcom/android/server/wifi/usd/UsdRequestManager;->mTimeoutListener:Landroid/app/AlarmManager$OnAlarmListener;

    invoke-virtual {v0, p0}, Landroid/app/AlarmManager;->cancel(Landroid/app/AlarmManager$OnAlarmListener;)V

    return-void
.end method


# virtual methods
.method public cancelPublish(I)V
    .registers 4

    .line 594
    invoke-direct {p0}, Lcom/android/server/wifi/usd/UsdRequestManager;->getUsdInterfaceName()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_e

    .line 595
    const-string p0, "UsdRequestManager"

    const-string p1, "cancelPublish: USD interface name is null"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 598
    :cond_e
    iget-object v0, p0, Lcom/android/server/wifi/usd/UsdRequestManager;->mRequesterRole:Lcom/android/server/wifi/usd/UsdRequestManager$Role;

    sget-object v1, Lcom/android/server/wifi/usd/UsdRequestManager$Role;->PUBLISHER:Lcom/android/server/wifi/usd/UsdRequestManager$Role;

    if-ne v0, v1, :cond_25

    iget-object v0, p0, Lcom/android/server/wifi/usd/UsdRequestManager;->mUsdSessions:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->contains(I)Z

    move-result v0

    if-eqz v0, :cond_25

    .line 599
    iget-object v0, p0, Lcom/android/server/wifi/usd/UsdRequestManager;->mUsdNativeManager:Lcom/android/server/wifi/usd/UsdNativeManager;

    invoke-direct {p0}, Lcom/android/server/wifi/usd/UsdRequestManager;->getUsdInterfaceName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0, p1}, Lcom/android/server/wifi/usd/UsdNativeManager;->cancelPublish(Ljava/lang/String;I)V

    :cond_25
    return-void
.end method

.method public cancelSubscribe(I)V
    .registers 4

    .line 581
    invoke-direct {p0}, Lcom/android/server/wifi/usd/UsdRequestManager;->getUsdInterfaceName()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_e

    .line 582
    const-string p0, "UsdRequestManager"

    const-string p1, "cancelSubscribe: USD interface name is null"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 585
    :cond_e
    iget-object v0, p0, Lcom/android/server/wifi/usd/UsdRequestManager;->mRequesterRole:Lcom/android/server/wifi/usd/UsdRequestManager$Role;

    sget-object v1, Lcom/android/server/wifi/usd/UsdRequestManager$Role;->SUBSCRIBER:Lcom/android/server/wifi/usd/UsdRequestManager$Role;

    if-ne v0, v1, :cond_25

    iget-object v0, p0, Lcom/android/server/wifi/usd/UsdRequestManager;->mUsdSessions:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->contains(I)Z

    move-result v0

    if-eqz v0, :cond_25

    .line 586
    iget-object v0, p0, Lcom/android/server/wifi/usd/UsdRequestManager;->mUsdNativeManager:Lcom/android/server/wifi/usd/UsdNativeManager;

    invoke-direct {p0}, Lcom/android/server/wifi/usd/UsdRequestManager;->getUsdInterfaceName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0, p1}, Lcom/android/server/wifi/usd/UsdNativeManager;->cancelSubscribe(Ljava/lang/String;I)V

    :cond_25
    return-void
.end method

.method public getCharacteristics()Landroid/net/wifi/usd/Characteristics;
    .registers 4

    .line 481
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 482
    iget-object v1, p0, Lcom/android/server/wifi/usd/UsdRequestManager;->mUsdCapabilities:Lcom/android/server/wifi/SupplicantStaIfaceHal$UsdCapabilitiesInternal;

    if-nez v1, :cond_11

    .line 483
    iget-object v1, p0, Lcom/android/server/wifi/usd/UsdRequestManager;->mUsdNativeManager:Lcom/android/server/wifi/usd/UsdNativeManager;

    invoke-virtual {v1}, Lcom/android/server/wifi/usd/UsdNativeManager;->getUsdCapabilities()Lcom/android/server/wifi/SupplicantStaIfaceHal$UsdCapabilitiesInternal;

    move-result-object v1

    iput-object v1, p0, Lcom/android/server/wifi/usd/UsdRequestManager;->mUsdCapabilities:Lcom/android/server/wifi/SupplicantStaIfaceHal$UsdCapabilitiesInternal;

    .line 485
    :cond_11
    iget-object v1, p0, Lcom/android/server/wifi/usd/UsdRequestManager;->mUsdCapabilities:Lcom/android/server/wifi/SupplicantStaIfaceHal$UsdCapabilitiesInternal;

    if-eqz v1, :cond_49

    .line 486
    const-string v2, "key_max_num_subscribe_session"

    iget v1, v1, Lcom/android/server/wifi/SupplicantStaIfaceHal$UsdCapabilitiesInternal;->maxNumSubscribeSessions:I

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 488
    iget-object v1, p0, Lcom/android/server/wifi/usd/UsdRequestManager;->mUsdCapabilities:Lcom/android/server/wifi/SupplicantStaIfaceHal$UsdCapabilitiesInternal;

    iget v1, v1, Lcom/android/server/wifi/SupplicantStaIfaceHal$UsdCapabilitiesInternal;->maxNumPublishSessions:I

    const-string v2, "key_max_num_publish_session"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 490
    iget-object v1, p0, Lcom/android/server/wifi/usd/UsdRequestManager;->mUsdCapabilities:Lcom/android/server/wifi/SupplicantStaIfaceHal$UsdCapabilitiesInternal;

    iget v1, v1, Lcom/android/server/wifi/SupplicantStaIfaceHal$UsdCapabilitiesInternal;->maxLocalSsiLengthBytes:I

    const-string v2, "key_max_service_specific_info_length"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 492
    iget-object v1, p0, Lcom/android/server/wifi/usd/UsdRequestManager;->mUsdCapabilities:Lcom/android/server/wifi/SupplicantStaIfaceHal$UsdCapabilitiesInternal;

    iget v1, v1, Lcom/android/server/wifi/SupplicantStaIfaceHal$UsdCapabilitiesInternal;->maxMatchFilterLengthBytes:I

    const-string v2, "key_max_match_filter_length"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 494
    iget-object v1, p0, Lcom/android/server/wifi/usd/UsdRequestManager;->mUsdCapabilities:Lcom/android/server/wifi/SupplicantStaIfaceHal$UsdCapabilitiesInternal;

    iget v1, v1, Lcom/android/server/wifi/SupplicantStaIfaceHal$UsdCapabilitiesInternal;->maxServiceNameLengthBytes:I

    const-string v2, "key_max_service_name_length"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 496
    iget-object p0, p0, Lcom/android/server/wifi/usd/UsdRequestManager;->mUsdCapabilities:Lcom/android/server/wifi/SupplicantStaIfaceHal$UsdCapabilitiesInternal;

    iget-boolean p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal$UsdCapabilitiesInternal;->isProximityRangingSupported:Z

    const-string v1, "key_finding_proximity_detection_devices_supported"

    invoke-virtual {v0, v1, p0}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 500
    :cond_49
    new-instance p0, Landroid/net/wifi/usd/Characteristics;

    invoke-direct {p0, v0}, Landroid/net/wifi/usd/Characteristics;-><init>(Landroid/os/Bundle;)V

    return-object p0
.end method

.method public isPublisherAvailable()Z
    .registers 3

    .line 514
    iget-object v0, p0, Lcom/android/server/wifi/usd/UsdRequestManager;->mUsdSessions:Landroid/util/SparseArray;

    invoke-virtual {v0}, Landroid/util/SparseArray;->size()I

    move-result v0

    if-eqz v0, :cond_1b

    iget-object p0, p0, Lcom/android/server/wifi/usd/UsdRequestManager;->mUsdSessions:Landroid/util/SparseArray;

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/wifi/usd/UsdRequestManager$UsdSession;

    invoke-static {p0}, Lcom/android/server/wifi/usd/UsdRequestManager$UsdSession;->-$$Nest$fgetmSessionRole(Lcom/android/server/wifi/usd/UsdRequestManager$UsdSession;)Lcom/android/server/wifi/usd/UsdRequestManager$Role;

    move-result-object p0

    sget-object v1, Lcom/android/server/wifi/usd/UsdRequestManager$Role;->PUBLISHER:Lcom/android/server/wifi/usd/UsdRequestManager$Role;

    if-ne p0, v1, :cond_1a

    goto :goto_1b

    :cond_1a
    return v0

    :cond_1b
    :goto_1b
    const/4 p0, 0x1

    return p0
.end method

.method public isSubscriberAvailable()Z
    .registers 3

    .line 507
    iget-object v0, p0, Lcom/android/server/wifi/usd/UsdRequestManager;->mUsdSessions:Landroid/util/SparseArray;

    invoke-virtual {v0}, Landroid/util/SparseArray;->size()I

    move-result v0

    if-eqz v0, :cond_1b

    iget-object p0, p0, Lcom/android/server/wifi/usd/UsdRequestManager;->mUsdSessions:Landroid/util/SparseArray;

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/wifi/usd/UsdRequestManager$UsdSession;

    invoke-static {p0}, Lcom/android/server/wifi/usd/UsdRequestManager$UsdSession;->-$$Nest$fgetmSessionRole(Lcom/android/server/wifi/usd/UsdRequestManager$UsdSession;)Lcom/android/server/wifi/usd/UsdRequestManager$Role;

    move-result-object p0

    sget-object v1, Lcom/android/server/wifi/usd/UsdRequestManager$Role;->SUBSCRIBER:Lcom/android/server/wifi/usd/UsdRequestManager$Role;

    if-ne p0, v1, :cond_1a

    goto :goto_1b

    :cond_1a
    return v0

    :cond_1b
    :goto_1b
    const/4 p0, 0x1

    return p0
.end method

.method public publish(Landroid/net/wifi/usd/PublishConfig;Landroid/net/wifi/usd/IPublishSessionCallback;)V
    .registers 7

    .line 632
    invoke-direct {p0}, Lcom/android/server/wifi/usd/UsdRequestManager;->isUsdPublisherSupported()Z

    move-result v0

    const/4 v1, 0x2

    if-eqz v0, :cond_6f

    invoke-virtual {p0}, Lcom/android/server/wifi/usd/UsdRequestManager;->isPublisherAvailable()Z

    move-result v0

    if-nez v0, :cond_e

    goto :goto_6f

    .line 636
    :cond_e
    invoke-direct {p0}, Lcom/android/server/wifi/usd/UsdRequestManager;->getUsdInterfaceName()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_1a

    .line 637
    const-string p1, "USD interface name is null"

    invoke-direct {p0, p2, v1, p1}, Lcom/android/server/wifi/usd/UsdRequestManager;->notifyPublishFailure(Landroid/net/wifi/usd/IPublishSessionCallback;ILjava/lang/String;)V

    return-void

    .line 642
    :cond_1a
    iget-object v0, p0, Lcom/android/server/wifi/usd/UsdRequestManager;->mRequesterRole:Lcom/android/server/wifi/usd/UsdRequestManager$Role;

    sget-object v2, Lcom/android/server/wifi/usd/UsdRequestManager$Role;->SUBSCRIBER:Lcom/android/server/wifi/usd/UsdRequestManager$Role;

    if-ne v0, v2, :cond_26

    .line 643
    const-string p1, "Subscriber is running"

    invoke-direct {p0, p2, v1, p1}, Lcom/android/server/wifi/usd/UsdRequestManager;->notifyPublishFailure(Landroid/net/wifi/usd/IPublishSessionCallback;ILjava/lang/String;)V

    return-void

    .line 647
    :cond_26
    invoke-direct {p0}, Lcom/android/server/wifi/usd/UsdRequestManager;->sessionCreationInProgress()Z

    move-result v0

    if-eqz v0, :cond_32

    .line 648
    const-string p1, "Publish session creation in progress"

    invoke-direct {p0, p2, v1, p1}, Lcom/android/server/wifi/usd/UsdRequestManager;->notifyPublishFailure(Landroid/net/wifi/usd/IPublishSessionCallback;ILjava/lang/String;)V

    return-void

    .line 653
    :cond_32
    iget-object v0, p0, Lcom/android/server/wifi/usd/UsdRequestManager;->mUsdSessions:Landroid/util/SparseArray;

    invoke-virtual {v0}, Landroid/util/SparseArray;->size()I

    move-result v0

    iget-object v2, p0, Lcom/android/server/wifi/usd/UsdRequestManager;->mUsdCapabilities:Lcom/android/server/wifi/SupplicantStaIfaceHal$UsdCapabilitiesInternal;

    iget v2, v2, Lcom/android/server/wifi/SupplicantStaIfaceHal$UsdCapabilitiesInternal;->maxNumPublishSessions:I

    if-lt v0, v2, :cond_57

    .line 654
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Maximum number of publish sessions reached, num of sessions = "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/android/server/wifi/usd/UsdRequestManager;->mUsdSessions:Landroid/util/SparseArray;

    .line 656
    invoke-virtual {v0}, Landroid/util/SparseArray;->size()I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x3

    .line 654
    invoke-direct {p0, p2, v0, p1}, Lcom/android/server/wifi/usd/UsdRequestManager;->notifyPublishFailure(Landroid/net/wifi/usd/IPublishSessionCallback;ILjava/lang/String;)V

    return-void

    .line 660
    :cond_57
    iget-object v0, p0, Lcom/android/server/wifi/usd/UsdRequestManager;->mUsdNativeManager:Lcom/android/server/wifi/usd/UsdNativeManager;

    invoke-direct {p0}, Lcom/android/server/wifi/usd/UsdRequestManager;->getUsdInterfaceName()Ljava/lang/String;

    move-result-object v2

    const/16 v3, 0x64

    invoke-virtual {v0, v2, v3, p1}, Lcom/android/server/wifi/usd/UsdNativeManager;->publish(Ljava/lang/String;ILandroid/net/wifi/usd/PublishConfig;)Z

    move-result v0

    if-eqz v0, :cond_69

    .line 661
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/usd/UsdRequestManager;->createPublishSession(Landroid/net/wifi/usd/PublishConfig;Landroid/net/wifi/usd/IPublishSessionCallback;)V

    return-void

    .line 664
    :cond_69
    const-string p1, "Failed"

    invoke-direct {p0, p2, v1, p1}, Lcom/android/server/wifi/usd/UsdRequestManager;->notifyPublishFailure(Landroid/net/wifi/usd/IPublishSessionCallback;ILjava/lang/String;)V

    return-void

    .line 633
    :cond_6f
    :goto_6f
    const-string p1, "Not available"

    invoke-direct {p0, p2, v1, p1}, Lcom/android/server/wifi/usd/UsdRequestManager;->notifyPublishFailure(Landroid/net/wifi/usd/IPublishSessionCallback;ILjava/lang/String;)V

    return-void
.end method

.method public registerPublisherStatusListener(Landroid/net/wifi/IBooleanListener;)V
    .registers 3

    .line 1018
    iget-object v0, p0, Lcom/android/server/wifi/usd/UsdRequestManager;->mPublisherListenerList:Landroid/os/RemoteCallbackList;

    invoke-virtual {v0, p1}, Landroid/os/RemoteCallbackList;->register(Landroid/os/IInterface;)Z

    .line 1020
    :try_start_5
    invoke-virtual {p0}, Lcom/android/server/wifi/usd/UsdRequestManager;->isPublisherAvailable()Z

    move-result p0

    invoke-interface {p1, p0}, Landroid/net/wifi/IBooleanListener;->onResult(Z)V
    :try_end_c
    .catch Landroid/os/RemoteException; {:try_start_5 .. :try_end_c} :catch_d

    return-void

    :catch_d
    move-exception p0

    .line 1022
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "registerPublisherStatusListener: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "UsdRequestManager"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public registerSubscriberStatusListener(Landroid/net/wifi/IBooleanListener;)V
    .registers 3

    .line 1037
    iget-object v0, p0, Lcom/android/server/wifi/usd/UsdRequestManager;->mSubscriberListenerList:Landroid/os/RemoteCallbackList;

    invoke-virtual {v0, p1}, Landroid/os/RemoteCallbackList;->register(Landroid/os/IInterface;)Z

    .line 1039
    :try_start_5
    invoke-virtual {p0}, Lcom/android/server/wifi/usd/UsdRequestManager;->isSubscriberAvailable()Z

    move-result p0

    invoke-interface {p1, p0}, Landroid/net/wifi/IBooleanListener;->onResult(Z)V
    :try_end_c
    .catch Landroid/os/RemoteException; {:try_start_5 .. :try_end_c} :catch_d

    return-void

    :catch_d
    move-exception p0

    .line 1041
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "registerSubscriberStatusListener: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "UsdRequestManager"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public registerUsdEventsCallback(Lcom/android/server/wifi/usd/UsdRequestManager$UsdNativeEventsCallback;)V
    .registers 2

    .line 755
    iget-object p0, p0, Lcom/android/server/wifi/usd/UsdRequestManager;->mUsdNativeManager:Lcom/android/server/wifi/usd/UsdNativeManager;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/usd/UsdNativeManager;->registerUsdEventsCallback(Lcom/android/server/wifi/usd/UsdRequestManager$UsdNativeEventsCallback;)V

    return-void
.end method

.method public sendMessage(II[BLandroid/net/wifi/IBooleanListener;)V
    .registers 13

    .line 538
    invoke-direct {p0}, Lcom/android/server/wifi/usd/UsdRequestManager;->isUsdAvailable()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_d

    .line 539
    const-string p1, "USD is not available"

    invoke-direct {p0, p4, p1, v1}, Lcom/android/server/wifi/usd/UsdRequestManager;->notifyStatus(Landroid/net/wifi/IBooleanListener;Ljava/lang/String;Z)V

    return-void

    .line 542
    :cond_d
    invoke-direct {p0}, Lcom/android/server/wifi/usd/UsdRequestManager;->getUsdInterfaceName()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_19

    .line 543
    const-string p1, "USD interface name is null"

    invoke-direct {p0, p4, p1, v1}, Lcom/android/server/wifi/usd/UsdRequestManager;->notifyStatus(Landroid/net/wifi/IBooleanListener;Ljava/lang/String;Z)V

    return-void

    .line 546
    :cond_19
    iget-object v0, p0, Lcom/android/server/wifi/usd/UsdRequestManager;->mUsdSessions:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->contains(I)Z

    move-result v0

    if-nez v0, :cond_33

    .line 547
    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "Session does not exist. Session id = "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p4, p1, v1}, Lcom/android/server/wifi/usd/UsdRequestManager;->notifyStatus(Landroid/net/wifi/IBooleanListener;Ljava/lang/String;Z)V

    return-void

    .line 550
    :cond_33
    array-length v0, p3

    iget-object v2, p0, Lcom/android/server/wifi/usd/UsdRequestManager;->mUsdCapabilities:Lcom/android/server/wifi/SupplicantStaIfaceHal$UsdCapabilitiesInternal;

    iget v2, v2, Lcom/android/server/wifi/SupplicantStaIfaceHal$UsdCapabilitiesInternal;->maxLocalSsiLengthBytes:I

    if-le v0, v2, :cond_59

    .line 551
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "longer message than supported. Max len supported = "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p2, p0, Lcom/android/server/wifi/usd/UsdRequestManager;->mUsdCapabilities:Lcom/android/server/wifi/SupplicantStaIfaceHal$UsdCapabilitiesInternal;

    iget p2, p2, Lcom/android/server/wifi/SupplicantStaIfaceHal$UsdCapabilitiesInternal;->maxLocalSsiLengthBytes:I

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " len = "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    array-length p2, p3

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p4, p1, v1}, Lcom/android/server/wifi/usd/UsdRequestManager;->notifyStatus(Landroid/net/wifi/IBooleanListener;Ljava/lang/String;Z)V

    return-void

    .line 555
    :cond_59
    invoke-direct {p0, p2}, Lcom/android/server/wifi/usd/UsdRequestManager;->doesPeerExistInGlobalMap(I)Z

    move-result v0

    if-nez v0, :cond_71

    .line 556
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "Invalid peer hash = "

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p4, p1, v1}, Lcom/android/server/wifi/usd/UsdRequestManager;->notifyStatus(Landroid/net/wifi/IBooleanListener;Ljava/lang/String;Z)V

    return-void

    .line 559
    :cond_71
    invoke-direct {p0, p2}, Lcom/android/server/wifi/usd/UsdRequestManager;->getPeerFromGlobalMap(I)Lcom/android/server/wifi/usd/UsdRequestManager$UsdPeer;

    move-result-object p2

    .line 560
    iget-object v2, p0, Lcom/android/server/wifi/usd/UsdRequestManager;->mUsdNativeManager:Lcom/android/server/wifi/usd/UsdNativeManager;

    invoke-direct {p0}, Lcom/android/server/wifi/usd/UsdRequestManager;->getUsdInterfaceName()Ljava/lang/String;

    move-result-object v3

    iget v5, p2, Lcom/android/server/wifi/usd/UsdRequestManager$UsdPeer;->peerId:I

    iget-object v6, p2, Lcom/android/server/wifi/usd/UsdRequestManager$UsdPeer;->peerMacAddress:Landroid/net/MacAddress;

    move v4, p1

    move-object v7, p3

    invoke-virtual/range {v2 .. v7}, Lcom/android/server/wifi/usd/UsdNativeManager;->sendMessage(Ljava/lang/String;IILandroid/net/MacAddress;[B)Z

    move-result p1

    if-eqz p1, :cond_8e

    .line 562
    const-string p1, ""

    const/4 p2, 0x1

    invoke-direct {p0, p4, p1, p2}, Lcom/android/server/wifi/usd/UsdRequestManager;->notifyStatus(Landroid/net/wifi/IBooleanListener;Ljava/lang/String;Z)V

    return-void

    .line 564
    :cond_8e
    const-string p1, "sendMessage failed"

    invoke-direct {p0, p4, p1, v1}, Lcom/android/server/wifi/usd/UsdRequestManager;->notifyStatus(Landroid/net/wifi/IBooleanListener;Ljava/lang/String;Z)V

    return-void
.end method

.method public subscribe(Landroid/net/wifi/usd/SubscribeConfig;Landroid/net/wifi/usd/ISubscribeSessionCallback;)V
    .registers 7

    .line 714
    invoke-direct {p0}, Lcom/android/server/wifi/usd/UsdRequestManager;->isUsdSubscriberSupported()Z

    move-result v0

    const/4 v1, 0x2

    if-eqz v0, :cond_5d

    invoke-virtual {p0}, Lcom/android/server/wifi/usd/UsdRequestManager;->isSubscriberAvailable()Z

    move-result v0

    if-nez v0, :cond_e

    goto :goto_5d

    .line 719
    :cond_e
    invoke-direct {p0}, Lcom/android/server/wifi/usd/UsdRequestManager;->getUsdInterfaceName()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_1a

    .line 720
    const-string p1, "USD interface name is null"

    invoke-direct {p0, p2, v1, p1}, Lcom/android/server/wifi/usd/UsdRequestManager;->notifySubscribeFailure(Landroid/net/wifi/usd/ISubscribeSessionCallback;ILjava/lang/String;)V

    return-void

    .line 725
    :cond_1a
    iget-object v0, p0, Lcom/android/server/wifi/usd/UsdRequestManager;->mRequesterRole:Lcom/android/server/wifi/usd/UsdRequestManager$Role;

    sget-object v2, Lcom/android/server/wifi/usd/UsdRequestManager$Role;->PUBLISHER:Lcom/android/server/wifi/usd/UsdRequestManager$Role;

    if-ne v0, v2, :cond_26

    .line 726
    const-string p1, "Publisher is running"

    invoke-direct {p0, p2, v1, p1}, Lcom/android/server/wifi/usd/UsdRequestManager;->notifySubscribeFailure(Landroid/net/wifi/usd/ISubscribeSessionCallback;ILjava/lang/String;)V

    return-void

    .line 730
    :cond_26
    invoke-direct {p0}, Lcom/android/server/wifi/usd/UsdRequestManager;->sessionCreationInProgress()Z

    move-result v0

    if-eqz v0, :cond_32

    .line 731
    const-string p1, "Subscribe session creation in progress"

    invoke-direct {p0, p2, v1, p1}, Lcom/android/server/wifi/usd/UsdRequestManager;->notifySubscribeFailure(Landroid/net/wifi/usd/ISubscribeSessionCallback;ILjava/lang/String;)V

    return-void

    .line 736
    :cond_32
    iget-object v0, p0, Lcom/android/server/wifi/usd/UsdRequestManager;->mUsdSessions:Landroid/util/SparseArray;

    invoke-virtual {v0}, Landroid/util/SparseArray;->size()I

    move-result v0

    iget-object v2, p0, Lcom/android/server/wifi/usd/UsdRequestManager;->mUsdCapabilities:Lcom/android/server/wifi/SupplicantStaIfaceHal$UsdCapabilitiesInternal;

    iget v2, v2, Lcom/android/server/wifi/SupplicantStaIfaceHal$UsdCapabilitiesInternal;->maxNumSubscribeSessions:I

    if-lt v0, v2, :cond_45

    const/4 p1, 0x3

    .line 737
    const-string v0, "Maximum number of subscribe sessions reached"

    invoke-direct {p0, p2, p1, v0}, Lcom/android/server/wifi/usd/UsdRequestManager;->notifySubscribeFailure(Landroid/net/wifi/usd/ISubscribeSessionCallback;ILjava/lang/String;)V

    return-void

    .line 742
    :cond_45
    iget-object v0, p0, Lcom/android/server/wifi/usd/UsdRequestManager;->mUsdNativeManager:Lcom/android/server/wifi/usd/UsdNativeManager;

    invoke-direct {p0}, Lcom/android/server/wifi/usd/UsdRequestManager;->getUsdInterfaceName()Ljava/lang/String;

    move-result-object v2

    const/16 v3, 0x64

    invoke-virtual {v0, v2, v3, p1}, Lcom/android/server/wifi/usd/UsdNativeManager;->subscribe(Ljava/lang/String;ILandroid/net/wifi/usd/SubscribeConfig;)Z

    move-result v0

    if-eqz v0, :cond_57

    .line 744
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/usd/UsdRequestManager;->createSubscribeSession(Landroid/net/wifi/usd/SubscribeConfig;Landroid/net/wifi/usd/ISubscribeSessionCallback;)V

    return-void

    .line 747
    :cond_57
    const-string p1, "Failed"

    invoke-direct {p0, p2, v1, p1}, Lcom/android/server/wifi/usd/UsdRequestManager;->notifySubscribeFailure(Landroid/net/wifi/usd/ISubscribeSessionCallback;ILjava/lang/String;)V

    return-void

    .line 715
    :cond_5d
    :goto_5d
    const-string p1, "Not available"

    invoke-direct {p0, p2, v1, p1}, Lcom/android/server/wifi/usd/UsdRequestManager;->notifySubscribeFailure(Landroid/net/wifi/usd/ISubscribeSessionCallback;ILjava/lang/String;)V

    return-void
.end method

.method public unregisterPublisherStatusListener(Landroid/net/wifi/IBooleanListener;)V
    .registers 2

    .line 1030
    iget-object p0, p0, Lcom/android/server/wifi/usd/UsdRequestManager;->mPublisherListenerList:Landroid/os/RemoteCallbackList;

    invoke-virtual {p0, p1}, Landroid/os/RemoteCallbackList;->unregister(Landroid/os/IInterface;)Z

    return-void
.end method

.method public unregisterSubscriberStatusListener(Landroid/net/wifi/IBooleanListener;)V
    .registers 2

    .line 1049
    iget-object p0, p0, Lcom/android/server/wifi/usd/UsdRequestManager;->mSubscriberListenerList:Landroid/os/RemoteCallbackList;

    invoke-virtual {p0, p1}, Landroid/os/RemoteCallbackList;->unregister(Landroid/os/IInterface;)Z

    return-void
.end method

.method public updatePublish(I[B)V
    .registers 5

    .line 607
    invoke-direct {p0}, Lcom/android/server/wifi/usd/UsdRequestManager;->getUsdInterfaceName()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_e

    .line 608
    const-string p0, "UsdRequestManager"

    const-string p1, "updatePublish: USD interface name is null"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 611
    :cond_e
    iget-object v0, p0, Lcom/android/server/wifi/usd/UsdRequestManager;->mRequesterRole:Lcom/android/server/wifi/usd/UsdRequestManager$Role;

    sget-object v1, Lcom/android/server/wifi/usd/UsdRequestManager$Role;->PUBLISHER:Lcom/android/server/wifi/usd/UsdRequestManager$Role;

    if-ne v0, v1, :cond_2b

    iget-object v0, p0, Lcom/android/server/wifi/usd/UsdRequestManager;->mUsdSessions:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->contains(I)Z

    move-result v0

    if-eqz v0, :cond_2b

    .line 612
    invoke-virtual {p0}, Lcom/android/server/wifi/usd/UsdRequestManager;->isPublisherAvailable()Z

    move-result v0

    if-eqz v0, :cond_2b

    .line 613
    iget-object v0, p0, Lcom/android/server/wifi/usd/UsdRequestManager;->mUsdNativeManager:Lcom/android/server/wifi/usd/UsdNativeManager;

    invoke-direct {p0}, Lcom/android/server/wifi/usd/UsdRequestManager;->getUsdInterfaceName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0, p1, p2}, Lcom/android/server/wifi/usd/UsdNativeManager;->updatePublish(Ljava/lang/String;I[B)V

    :cond_2b
    return-void
.end method
