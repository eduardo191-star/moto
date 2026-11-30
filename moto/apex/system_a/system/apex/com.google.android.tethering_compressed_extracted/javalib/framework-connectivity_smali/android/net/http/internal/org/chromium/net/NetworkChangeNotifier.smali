.class public Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifier;
.super Ljava/lang/Object;
.source "NetworkChangeNotifier.java"


# annotations
.annotation runtime Landroid/net/http/internal/org/jni_zero/JNINamespace;
    value = "net"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifier$Natives;,
        Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifier$ConnectionTypeObserver;
    }
.end annotation


# static fields
.field static final synthetic blacklist $assertionsDisabled:Z

.field private static blacklist sInstance:Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifier;


# instance fields
.field private blacklist mAutoDetector:Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;

.field private final blacklist mConnectionTypeObservers:Landroid/net/http/internal/org/chromium/base/ObserverList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/net/http/internal/org/chromium/base/ObserverList<",
            "Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifier$ConnectionTypeObserver;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist mCurrentConnectionCost:I

.field private blacklist mCurrentConnectionType:I

.field private final blacklist mNativeChangeNotifiers:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static bridge synthetic blacklist -$$Nest$mupdateCurrentConnectionType(Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifier;I)V
    .registers 2

    invoke-direct {p0, p1}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifier;->updateCurrentConnectionType(I)V

    return-void
.end method

.method static constructor blacklist <clinit>()V
    .registers 0

    .line 33
    return-void
.end method

.method protected constructor blacklist <init>()V
    .registers 2

    .line 56
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 48
    const/4 v0, 0x0

    iput v0, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifier;->mCurrentConnectionType:I

    .line 50
    iput v0, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifier;->mCurrentConnectionCost:I

    .line 57
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifier;->mNativeChangeNotifiers:Ljava/util/ArrayList;

    .line 58
    new-instance v0, Landroid/net/http/internal/org/chromium/base/ObserverList;

    invoke-direct {v0}, Landroid/net/http/internal/org/chromium/base/ObserverList;-><init>()V

    iput-object v0, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifier;->mConnectionTypeObservers:Landroid/net/http/internal/org/chromium/base/ObserverList;

    .line 59
    return-void
.end method

.method public static blacklist addConnectionTypeObserver(Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifier$ConnectionTypeObserver;)V
    .registers 2
    .param p0, "observer"    # Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifier$ConnectionTypeObserver;

    .line 441
    invoke-static {}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifier;->getInstance()Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifier;

    move-result-object v0

    invoke-direct {v0, p0}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifier;->addConnectionTypeObserverInternal(Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifier$ConnectionTypeObserver;)V

    .line 442
    return-void
.end method

.method private blacklist addConnectionTypeObserverInternal(Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifier$ConnectionTypeObserver;)V
    .registers 3
    .param p1, "observer"    # Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifier$ConnectionTypeObserver;

    .line 445
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifier;->mConnectionTypeObservers:Landroid/net/http/internal/org/chromium/base/ObserverList;

    invoke-virtual {v0, p1}, Landroid/net/http/internal/org/chromium/base/ObserverList;->addObserver(Ljava/lang/Object;)Z

    .line 446
    return-void
.end method

.method private blacklist destroyAutoDetector()V
    .registers 2

    .line 202
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifier;->mAutoDetector:Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;

    if-eqz v0, :cond_c

    .line 203
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifier;->mAutoDetector:Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;->destroy()V

    .line 204
    const/4 v0, 0x0

    iput-object v0, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifier;->mAutoDetector:Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;

    .line 206
    :cond_c
    return-void
.end method

.method public static blacklist fakeConnectionCostChanged(I)V
    .registers 2
    .param p0, "connectionCost"    # I

    .line 350
    const/4 v0, 0x0

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifier;->setAutoDetectConnectivityState(Z)V

    .line 351
    invoke-static {}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifier;->getInstance()Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifier;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifier;->notifyObserversOfConnectionCostChange(I)V

    .line 352
    return-void
.end method

.method public static blacklist fakeConnectionSubtypeChanged(I)V
    .registers 2
    .param p0, "connectionSubtype"    # I

    .line 357
    const/4 v0, 0x0

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifier;->setAutoDetectConnectivityState(Z)V

    .line 358
    invoke-static {}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifier;->getInstance()Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifier;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifier;->notifyObserversOfConnectionSubtypeChange(I)V

    .line 359
    return-void
.end method

.method public static blacklist fakeDefaultNetwork(JI)V
    .registers 4
    .param p0, "netId"    # J
    .param p2, "connectionType"    # I

    .line 342
    const/4 v0, 0x0

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifier;->setAutoDetectConnectivityState(Z)V

    .line 343
    invoke-static {}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifier;->getInstance()Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifier;

    move-result-object v0

    invoke-direct {v0, p2, p0, p1}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifier;->notifyObserversOfConnectionTypeChange(IJ)V

    .line 344
    return-void
.end method

.method public static blacklist fakeNetworkConnected(JI)V
    .registers 4
    .param p0, "netId"    # J
    .param p2, "connectionType"    # I

    .line 314
    const/4 v0, 0x0

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifier;->setAutoDetectConnectivityState(Z)V

    .line 315
    invoke-static {}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifier;->getInstance()Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifier;

    move-result-object v0

    invoke-virtual {v0, p0, p1, p2}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifier;->notifyObserversOfNetworkConnect(JI)V

    .line 316
    return-void
.end method

.method public static blacklist fakeNetworkDisconnected(J)V
    .registers 3
    .param p0, "netId"    # J

    .line 328
    const/4 v0, 0x0

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifier;->setAutoDetectConnectivityState(Z)V

    .line 329
    invoke-static {}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifier;->getInstance()Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifier;

    move-result-object v0

    invoke-virtual {v0, p0, p1}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifier;->notifyObserversOfNetworkDisconnect(J)V

    .line 330
    return-void
.end method

.method public static blacklist fakeNetworkSoonToBeDisconnected(J)V
    .registers 3
    .param p0, "netId"    # J

    .line 321
    const/4 v0, 0x0

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifier;->setAutoDetectConnectivityState(Z)V

    .line 322
    invoke-static {}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifier;->getInstance()Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifier;

    move-result-object v0

    invoke-virtual {v0, p0, p1}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifier;->notifyObserversOfNetworkSoonToDisconnect(J)V

    .line 323
    return-void
.end method

.method public static blacklist fakePurgeActiveNetworkList([J)V
    .registers 2
    .param p0, "activeNetIds"    # [J

    .line 335
    const/4 v0, 0x0

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifier;->setAutoDetectConnectivityState(Z)V

    .line 336
    invoke-static {}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifier;->getInstance()Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifier;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifier;->notifyObserversToPurgeActiveNetworkList([J)V

    .line 337
    return-void
.end method

.method public static blacklist forceConnectivityState(Z)V
    .registers 2
    .param p0, "networkAvailable"    # Z

    .line 292
    const/4 v0, 0x0

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifier;->setAutoDetectConnectivityState(Z)V

    .line 293
    invoke-static {}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifier;->getInstance()Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifier;

    move-result-object v0

    invoke-direct {v0, p0}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifier;->forceConnectivityStateInternal(Z)V

    .line 294
    return-void
.end method

.method private blacklist forceConnectivityStateInternal(Z)V
    .registers 6
    .param p1, "forceOnline"    # Z

    .line 297
    iget v0, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifier;->mCurrentConnectionType:I

    const/4 v1, 0x1

    const/4 v2, 0x0

    const/4 v3, 0x6

    if-eq v0, v3, :cond_9

    move v0, v1

    goto :goto_a

    :cond_9
    move v0, v2

    .line 299
    .local v0, "connectionCurrentlyExists":Z
    :goto_a
    if-eq v0, p1, :cond_1e

    .line 300
    nop

    .line 301
    if-eqz p1, :cond_11

    .line 302
    move v3, v2

    goto :goto_12

    .line 303
    :cond_11
    nop

    .line 300
    :goto_12
    invoke-direct {p0, v3}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifier;->updateCurrentConnectionType(I)V

    .line 304
    nop

    .line 305
    if-eqz p1, :cond_1a

    .line 306
    move v1, v2

    goto :goto_1b

    .line 307
    :cond_1a
    nop

    .line 304
    :goto_1b
    invoke-virtual {p0, v1}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifier;->notifyObserversOfConnectionSubtypeChange(I)V

    .line 309
    :cond_1e
    return-void
.end method

.method public static blacklist getAutoDetectorForTest()Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;
    .registers 1

    .line 459
    invoke-static {}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifier;->getInstance()Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifier;

    move-result-object v0

    iget-object v0, v0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifier;->mAutoDetector:Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;

    return-object v0
.end method

.method public static blacklist getInstance()Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifier;
    .registers 1

    .line 154
    nop

    .line 155
    sget-object v0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifier;->sInstance:Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifier;

    return-object v0
.end method

.method public static blacklist init()Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifier;
    .registers 1

    .line 64
    sget-object v0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifier;->sInstance:Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifier;

    if-nez v0, :cond_b

    .line 65
    new-instance v0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifier;

    invoke-direct {v0}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifier;-><init>()V

    sput-object v0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifier;->sInstance:Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifier;

    .line 67
    :cond_b
    sget-object v0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifier;->sInstance:Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifier;

    return-object v0
.end method

.method public static blacklist isInitialized()Z
    .registers 1

    .line 71
    sget-object v0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifier;->sInstance:Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifier;

    if-eqz v0, :cond_6

    const/4 v0, 0x1

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    :goto_7
    return v0
.end method

.method public static blacklist isOnline()Z
    .registers 2

    .line 464
    invoke-static {}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifier;->getInstance()Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifier;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifier;->getCurrentConnectionType()I

    move-result v0

    .line 465
    .local v0, "connectionType":I
    const/4 v1, 0x6

    if-eq v0, v1, :cond_d

    const/4 v1, 0x1

    goto :goto_e

    :cond_d
    const/4 v1, 0x0

    :goto_e
    return v1
.end method

.method private blacklist notifyObserversOfConnectionTypeChange(IJ)V
    .registers 12
    .param p1, "newConnectionType"    # I
    .param p2, "defaultNetId"    # J

    .line 372
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifier;->mNativeChangeNotifiers:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_20

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Long;

    .line 373
    .local v1, "nativeChangeNotifier":Ljava/lang/Long;
    invoke-static {}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierJni;->get()Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifier$Natives;

    move-result-object v2

    .line 375
    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    .line 374
    move v5, p1

    move-wide v6, p2

    .end local p1    # "newConnectionType":I
    .end local p2    # "defaultNetId":J
    .local v5, "newConnectionType":I
    .local v6, "defaultNetId":J
    invoke-interface/range {v2 .. v7}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifier$Natives;->notifyConnectionTypeChanged(JIJ)V

    .line 376
    .end local v1    # "nativeChangeNotifier":Ljava/lang/Long;
    goto :goto_6

    .line 377
    .end local v5    # "newConnectionType":I
    .end local v6    # "defaultNetId":J
    .restart local p1    # "newConnectionType":I
    .restart local p2    # "defaultNetId":J
    :cond_20
    move v5, p1

    move-wide v6, p2

    .end local p1    # "newConnectionType":I
    .end local p2    # "defaultNetId":J
    .restart local v5    # "newConnectionType":I
    .restart local v6    # "defaultNetId":J
    iget-object p1, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifier;->mConnectionTypeObservers:Landroid/net/http/internal/org/chromium/base/ObserverList;

    invoke-virtual {p1}, Landroid/net/http/internal/org/chromium/base/ObserverList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_28
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_38

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifier$ConnectionTypeObserver;

    .line 378
    .local p2, "observer":Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifier$ConnectionTypeObserver;
    invoke-interface {p2, v5}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifier$ConnectionTypeObserver;->onConnectionTypeChanged(I)V

    .line 379
    .end local p2    # "observer":Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifier$ConnectionTypeObserver;
    goto :goto_28

    .line 380
    :cond_38
    return-void
.end method

.method public static blacklist registerToReceiveNotificationsAlways()V
    .registers 3

    .line 184
    invoke-static {}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifier;->getInstance()Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifier;

    move-result-object v0

    new-instance v1, Landroid/net/http/internal/org/chromium/net/RegistrationPolicyAlwaysRegister;

    invoke-direct {v1}, Landroid/net/http/internal/org/chromium/net/RegistrationPolicyAlwaysRegister;-><init>()V

    .line 185
    const/4 v2, 0x1

    invoke-direct {v0, v2, v1}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifier;->setAutoDetectConnectivityStateInternal(ZLandroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$RegistrationPolicy;)V

    .line 187
    return-void
.end method

.method public static blacklist removeConnectionTypeObserver(Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifier$ConnectionTypeObserver;)V
    .registers 2
    .param p0, "observer"    # Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifier$ConnectionTypeObserver;

    .line 450
    invoke-static {}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifier;->getInstance()Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifier;

    move-result-object v0

    invoke-direct {v0, p0}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifier;->removeConnectionTypeObserverInternal(Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifier$ConnectionTypeObserver;)V

    .line 451
    return-void
.end method

.method private blacklist removeConnectionTypeObserverInternal(Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifier$ConnectionTypeObserver;)V
    .registers 3
    .param p1, "observer"    # Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifier$ConnectionTypeObserver;

    .line 454
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifier;->mConnectionTypeObservers:Landroid/net/http/internal/org/chromium/base/ObserverList;

    invoke-virtual {v0, p1}, Landroid/net/http/internal/org/chromium/base/ObserverList;->removeObserver(Ljava/lang/Object;)Z

    .line 455
    return-void
.end method

.method public static blacklist resetInstanceForTests()V
    .registers 1

    .line 75
    new-instance v0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifier;

    invoke-direct {v0}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifier;-><init>()V

    sput-object v0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifier;->sInstance:Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifier;

    .line 76
    return-void
.end method

.method public static blacklist resetInstanceForTests(Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifier;)V
    .registers 1
    .param p0, "notifier"    # Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifier;

    .line 79
    sput-object p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifier;->sInstance:Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifier;

    .line 80
    return-void
.end method

.method public static blacklist setAutoDetectConnectivityState(Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$RegistrationPolicy;Z)V
    .registers 4
    .param p0, "policy"    # Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$RegistrationPolicy;
    .param p1, "forceUpdateNetworkState"    # Z

    .line 198
    invoke-static {}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifier;->getInstance()Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifier;

    move-result-object v0

    const/4 v1, 0x1

    invoke-direct {v0, v1, p0, p1}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifier;->setAutoDetectConnectivityStateInternal(ZLandroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$RegistrationPolicy;Z)V

    .line 199
    return-void
.end method

.method public static blacklist setAutoDetectConnectivityState(Z)V
    .registers 3
    .param p0, "shouldAutoDetect"    # Z

    .line 170
    invoke-static {}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifier;->getInstance()Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifier;

    move-result-object v0

    new-instance v1, Landroid/net/http/internal/org/chromium/net/RegistrationPolicyApplicationStatus;

    invoke-direct {v1}, Landroid/net/http/internal/org/chromium/net/RegistrationPolicyApplicationStatus;-><init>()V

    .line 171
    invoke-direct {v0, p0, v1}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifier;->setAutoDetectConnectivityStateInternal(ZLandroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$RegistrationPolicy;)V

    .line 173
    return-void
.end method

.method private blacklist setAutoDetectConnectivityStateInternal(ZLandroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$RegistrationPolicy;)V
    .registers 4
    .param p1, "shouldAutoDetect"    # Z
    .param p2, "policy"    # Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$RegistrationPolicy;

    .line 210
    const/4 v0, 0x1

    invoke-direct {p0, p1, p2, v0}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifier;->setAutoDetectConnectivityStateInternal(ZLandroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$RegistrationPolicy;Z)V

    .line 212
    return-void
.end method

.method private blacklist setAutoDetectConnectivityStateInternal(ZLandroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$RegistrationPolicy;Z)V
    .registers 7
    .param p1, "shouldAutoDetect"    # Z
    .param p2, "policy"    # Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$RegistrationPolicy;
    .param p3, "forceUpdateNetworkState"    # Z

    .line 218
    nop

    .line 219
    const-string v0, "NetworkChangeNotifier.setAutoDetectConnectivityStateInternal"

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->scoped(Ljava/lang/String;)Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;

    move-result-object v0

    .line 221
    .local v0, "event":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    if-eqz p1, :cond_3c

    .line 222
    :try_start_9
    iget-object v1, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifier;->mAutoDetector:Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;

    if-nez v1, :cond_3f

    .line 223
    new-instance v1, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;

    new-instance v2, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifier$1;

    invoke-direct {v2, p0}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifier$1;-><init>(Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifier;)V

    invoke-direct {v1, v2, p2}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;-><init>(Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$Observer;Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$RegistrationPolicy;)V

    iput-object v1, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifier;->mAutoDetector:Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;

    .line 268
    if-eqz p3, :cond_20

    iget-object v1, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifier;->mAutoDetector:Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;

    invoke-virtual {v1}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;->updateCurrentNetworkState()V

    .line 270
    :cond_20
    iget-object v1, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifier;->mAutoDetector:Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;

    .line 271
    invoke-virtual {v1}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;->getCurrentNetworkState()Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$NetworkState;

    move-result-object v1

    .line 273
    .local v1, "networkState":Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$NetworkState;
    invoke-virtual {v1}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$NetworkState;->getConnectionType()I

    move-result v2

    invoke-direct {p0, v2}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifier;->updateCurrentConnectionType(I)V

    .line 274
    invoke-virtual {v1}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$NetworkState;->getConnectionCost()I

    move-result v2

    invoke-direct {p0, v2}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifier;->updateCurrentConnectionCost(I)V

    .line 275
    invoke-virtual {v1}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$NetworkState;->getConnectionSubtype()I

    move-result v2

    invoke-virtual {p0, v2}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifier;->notifyObserversOfConnectionSubtypeChange(I)V

    .line 276
    .end local v1    # "networkState":Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$NetworkState;
    goto :goto_3f

    .line 278
    :cond_3c
    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifier;->destroyAutoDetector()V
    :try_end_3f
    .catchall {:try_start_9 .. :try_end_3f} :catchall_45

    .line 280
    :cond_3f
    :goto_3f
    if-eqz v0, :cond_44

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->close()V

    .line 281
    .end local v0    # "event":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    :cond_44
    return-void

    .line 218
    .restart local v0    # "event":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    :catchall_45
    move-exception v1

    if-eqz v0, :cond_50

    :try_start_48
    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->close()V
    :try_end_4b
    .catchall {:try_start_48 .. :try_end_4b} :catchall_4c

    goto :goto_50

    :catchall_4c
    move-exception v2

    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_50
    :goto_50
    throw v1
.end method

.method private blacklist updateCurrentConnectionCost(I)V
    .registers 2
    .param p1, "newConnectionCost"    # I

    .line 383
    iput p1, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifier;->mCurrentConnectionCost:I

    .line 384
    invoke-virtual {p0, p1}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifier;->notifyObserversOfConnectionCostChange(I)V

    .line 385
    return-void
.end method

.method private blacklist updateCurrentConnectionType(I)V
    .registers 2
    .param p1, "newConnectionType"    # I

    .line 362
    iput p1, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifier;->mCurrentConnectionType:I

    .line 363
    invoke-virtual {p0, p1}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifier;->notifyObserversOfConnectionTypeChange(I)V

    .line 364
    return-void
.end method


# virtual methods
.method public blacklist addNativeObserver(J)V
    .registers 5
    .param p1, "nativeChangeNotifier"    # J

    .line 134
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifier;->mNativeChangeNotifiers:Ljava/util/ArrayList;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 135
    return-void
.end method

.method public blacklist getCurrentConnectionCost()I
    .registers 2

    .line 102
    iget v0, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifier;->mCurrentConnectionCost:I

    return v0
.end method

.method public blacklist getCurrentConnectionSubtype(Z)I
    .registers 5
    .param p1, "forceUpdateNetworkState"    # Z

    .line 89
    nop

    .line 90
    const-string v0, "NetworkChangeNotifier.getCurrentConnectionSubtype"

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->scoped(Ljava/lang/String;)Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;

    move-result-object v0

    .line 91
    .local v0, "event":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    :try_start_7
    iget-object v1, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifier;->mAutoDetector:Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;
    :try_end_9
    .catchall {:try_start_7 .. :try_end_9} :catchall_29

    if-nez v1, :cond_12

    .line 97
    if-eqz v0, :cond_10

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->close()V

    .line 91
    :cond_10
    const/4 v1, 0x0

    return v1

    .line 93
    :cond_12
    if-eqz p1, :cond_19

    .line 94
    :try_start_14
    iget-object v1, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifier;->mAutoDetector:Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;

    invoke-virtual {v1}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;->updateCurrentNetworkState()V

    .line 96
    :cond_19
    iget-object v1, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifier;->mAutoDetector:Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;

    invoke-virtual {v1}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;->getCurrentNetworkState()Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$NetworkState;

    move-result-object v1

    invoke-virtual {v1}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$NetworkState;->getConnectionSubtype()I

    move-result v1
    :try_end_23
    .catchall {:try_start_14 .. :try_end_23} :catchall_29

    .line 97
    if-eqz v0, :cond_28

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->close()V

    .line 96
    :cond_28
    return v1

    .line 89
    :catchall_29
    move-exception v1

    if-eqz v0, :cond_34

    :try_start_2c
    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->close()V
    :try_end_2f
    .catchall {:try_start_2c .. :try_end_2f} :catchall_30

    goto :goto_34

    :catchall_30
    move-exception v2

    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_34
    :goto_34
    throw v1
.end method

.method public blacklist getCurrentConnectionType()I
    .registers 2

    .line 84
    iget v0, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifier;->mCurrentConnectionType:I

    return v0
.end method

.method public blacklist getCurrentDefaultNetId()J
    .registers 3

    .line 112
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifier;->mAutoDetector:Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;

    if-nez v0, :cond_7

    const-wide/16 v0, -0x1

    goto :goto_d

    :cond_7
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifier;->mAutoDetector:Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;->getDefaultNetId()J

    move-result-wide v0

    :goto_d
    return-wide v0
.end method

.method public blacklist getCurrentNetworksAndTypes()[J
    .registers 4

    .line 124
    nop

    .line 125
    const-string v0, "NetworkChangeNotifierAutoDetect.getCurrentNetworksAndTypes"

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->scoped(Ljava/lang/String;)Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;

    move-result-object v0

    .line 127
    .local v0, "event":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    :try_start_7
    iget-object v1, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifier;->mAutoDetector:Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;

    if-nez v1, :cond_f

    const/4 v1, 0x0

    new-array v1, v1, [J

    goto :goto_15

    :cond_f
    iget-object v1, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifier;->mAutoDetector:Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;

    invoke-virtual {v1}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;->getNetworksAndTypes()[J

    move-result-object v1
    :try_end_15
    .catchall {:try_start_7 .. :try_end_15} :catchall_1b

    .line 128
    :goto_15
    if-eqz v0, :cond_1a

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->close()V

    .line 127
    :cond_1a
    return-object v1

    .line 124
    :catchall_1b
    move-exception v1

    if-eqz v0, :cond_26

    :try_start_1e
    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->close()V
    :try_end_21
    .catchall {:try_start_1e .. :try_end_21} :catchall_22

    goto :goto_26

    :catchall_22
    move-exception v2

    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_26
    :goto_26
    throw v1
.end method

.method blacklist notifyObserversOfConnectionCostChange(I)V
    .registers 7
    .param p1, "newConnectionCost"    # I

    .line 389
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifier;->mNativeChangeNotifiers:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1e

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Long;

    .line 390
    .local v1, "nativeChangeNotifier":Ljava/lang/Long;
    invoke-static {}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierJni;->get()Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifier$Natives;

    move-result-object v2

    .line 391
    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    invoke-interface {v2, v3, v4, p1}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifier$Natives;->notifyConnectionCostChanged(JI)V

    .line 392
    .end local v1    # "nativeChangeNotifier":Ljava/lang/Long;
    goto :goto_6

    .line 393
    :cond_1e
    return-void
.end method

.method blacklist notifyObserversOfConnectionSubtypeChange(I)V
    .registers 7
    .param p1, "connectionSubtype"    # I

    .line 397
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifier;->mNativeChangeNotifiers:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1e

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Long;

    .line 398
    .local v1, "nativeChangeNotifier":Ljava/lang/Long;
    invoke-static {}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierJni;->get()Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifier$Natives;

    move-result-object v2

    .line 399
    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    invoke-interface {v2, v3, v4, p1}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifier$Natives;->notifyConnectionSubtypeChanged(JI)V

    .line 400
    .end local v1    # "nativeChangeNotifier":Ljava/lang/Long;
    goto :goto_6

    .line 401
    :cond_1e
    return-void
.end method

.method blacklist notifyObserversOfConnectionTypeChange(I)V
    .registers 4
    .param p1, "newConnectionType"    # I

    .line 368
    invoke-virtual {p0}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifier;->getCurrentDefaultNetId()J

    move-result-wide v0

    invoke-direct {p0, p1, v0, v1}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifier;->notifyObserversOfConnectionTypeChange(IJ)V

    .line 369
    return-void
.end method

.method blacklist notifyObserversOfNetworkConnect(JI)V
    .registers 12
    .param p1, "netId"    # J
    .param p3, "connectionType"    # I

    .line 405
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifier;->mNativeChangeNotifiers:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_20

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Long;

    .line 406
    .local v1, "nativeChangeNotifier":Ljava/lang/Long;
    invoke-static {}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierJni;->get()Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifier$Natives;

    move-result-object v2

    .line 407
    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    move-wide v5, p1

    move v7, p3

    .end local p1    # "netId":J
    .end local p3    # "connectionType":I
    .local v5, "netId":J
    .local v7, "connectionType":I
    invoke-interface/range {v2 .. v7}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifier$Natives;->notifyOfNetworkConnect(JJI)V

    .line 408
    .end local v1    # "nativeChangeNotifier":Ljava/lang/Long;
    goto :goto_6

    .line 409
    .end local v5    # "netId":J
    .end local v7    # "connectionType":I
    .restart local p1    # "netId":J
    .restart local p3    # "connectionType":I
    :cond_20
    return-void
.end method

.method blacklist notifyObserversOfNetworkDisconnect(J)V
    .registers 8
    .param p1, "netId"    # J

    .line 421
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifier;->mNativeChangeNotifiers:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1e

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Long;

    .line 422
    .local v1, "nativeChangeNotifier":Ljava/lang/Long;
    invoke-static {}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierJni;->get()Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifier$Natives;

    move-result-object v2

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    invoke-interface {v2, v3, v4, p1, p2}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifier$Natives;->notifyOfNetworkDisconnect(JJ)V

    .line 423
    .end local v1    # "nativeChangeNotifier":Ljava/lang/Long;
    goto :goto_6

    .line 424
    :cond_1e
    return-void
.end method

.method blacklist notifyObserversOfNetworkSoonToDisconnect(J)V
    .registers 8
    .param p1, "netId"    # J

    .line 413
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifier;->mNativeChangeNotifiers:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1e

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Long;

    .line 414
    .local v1, "nativeChangeNotifier":Ljava/lang/Long;
    invoke-static {}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierJni;->get()Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifier$Natives;

    move-result-object v2

    .line 415
    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    invoke-interface {v2, v3, v4, p1, p2}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifier$Natives;->notifyOfNetworkSoonToDisconnect(JJ)V

    .line 416
    .end local v1    # "nativeChangeNotifier":Ljava/lang/Long;
    goto :goto_6

    .line 417
    :cond_1e
    return-void
.end method

.method blacklist notifyObserversToPurgeActiveNetworkList([J)V
    .registers 7
    .param p1, "activeNetIds"    # [J

    .line 433
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifier;->mNativeChangeNotifiers:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1e

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Long;

    .line 434
    .local v1, "nativeChangeNotifier":Ljava/lang/Long;
    invoke-static {}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierJni;->get()Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifier$Natives;

    move-result-object v2

    .line 435
    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    invoke-interface {v2, v3, v4, p1}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifier$Natives;->notifyPurgeActiveNetworkList(J[J)V

    .line 436
    .end local v1    # "nativeChangeNotifier":Ljava/lang/Long;
    goto :goto_6

    .line 437
    :cond_1e
    return-void
.end method

.method public blacklist registerNetworkCallbackFailed()Z
    .registers 2

    .line 149
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifier;->mAutoDetector:Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;

    if-nez v0, :cond_6

    const/4 v0, 0x0

    goto :goto_c

    :cond_6
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifier;->mAutoDetector:Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;->registerNetworkCallbackFailed()Z

    move-result v0

    :goto_c
    return v0
.end method

.method public blacklist removeNativeObserver(J)V
    .registers 5
    .param p1, "nativeChangeNotifier"    # J

    .line 140
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifier;->mNativeChangeNotifiers:Ljava/util/ArrayList;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 141
    return-void
.end method
