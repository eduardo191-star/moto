.class public Lcom/mediatek/internal/telephony/data/MtkDataNetwork;
.super Lcom/android/internal/telephony/data/DataNetwork;
.source "MtkDataNetwork.java"


# static fields
.field private static final blacklist BASE:I = 0x64

.field private static final blacklist DBG:Z = true

.field private static final blacklist EVENT_VOICE_CALL:I = 0x65

.field private static final blacklist LOG_TAG:Ljava/lang/String; = "MtkDN"

.field private static final blacklist TEARDOWN_REASON_BASE:I = 0x7d0

.field private static final blacklist TEARDOWN_REASON_DURING_DATA_CALL:I = 0x7d6


# direct methods
.method static bridge synthetic blacklist -$$Nest$mgetNetdagentAidlInstance(Lcom/mediatek/internal/telephony/data/MtkDataNetwork;)Lvendor/mediatek/hardware/netdagent/INetdagents;
    .registers 1

    invoke-direct {p0}, Lcom/mediatek/internal/telephony/data/MtkDataNetwork;->getNetdagentAidlInstance()Lvendor/mediatek/hardware/netdagent/INetdagents;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$mlogDbg(Lcom/mediatek/internal/telephony/data/MtkDataNetwork;Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/mediatek/internal/telephony/data/MtkDataNetwork;->logDbg(Ljava/lang/String;)V

    return-void
.end method

.method public constructor blacklist <init>(Lcom/android/internal/telephony/Phone;Lcom/android/internal/telephony/flags/FeatureFlags;Landroid/os/Looper;Landroid/util/SparseArray;Landroid/telephony/data/DataProfile;Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;ILcom/android/internal/telephony/data/DataEvaluation$DataAllowedReason;Lcom/android/internal/telephony/data/DataNetwork$DataNetworkCallback;)V
    .registers 10
    .param p1, "phone"    # Lcom/android/internal/telephony/Phone;
    .param p2, "featureFlags"    # Lcom/android/internal/telephony/flags/FeatureFlags;
    .param p3, "looper"    # Landroid/os/Looper;
    .param p5, "dataProfile"    # Landroid/telephony/data/DataProfile;
    .param p6, "networkRequestList"    # Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;
    .param p7, "transport"    # I
    .param p8, "dataAllowedReason"    # Lcom/android/internal/telephony/data/DataEvaluation$DataAllowedReason;
    .param p9, "callback"    # Lcom/android/internal/telephony/data/DataNetwork$DataNetworkCallback;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/internal/telephony/Phone;",
            "Lcom/android/internal/telephony/flags/FeatureFlags;",
            "Landroid/os/Looper;",
            "Landroid/util/SparseArray<",
            "Lcom/android/internal/telephony/data/DataServiceManager;",
            ">;",
            "Landroid/telephony/data/DataProfile;",
            "Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;",
            "I",
            "Lcom/android/internal/telephony/data/DataEvaluation$DataAllowedReason;",
            "Lcom/android/internal/telephony/data/DataNetwork$DataNetworkCallback;",
            ")V"
        }
    .end annotation

    .line 117
    .local p4, "dataServiceManagers":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/internal/telephony/data/DataServiceManager;>;"
    invoke-direct/range {p0 .. p9}, Lcom/android/internal/telephony/data/DataNetwork;-><init>(Lcom/android/internal/telephony/Phone;Lcom/android/internal/telephony/flags/FeatureFlags;Landroid/os/Looper;Landroid/util/SparseArray;Landroid/telephony/data/DataProfile;Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;ILcom/android/internal/telephony/data/DataEvaluation$DataAllowedReason;Lcom/android/internal/telephony/data/DataNetwork$DataNetworkCallback;)V

    .line 119
    return-void
.end method

.method private static blacklist eventToStringMtk(I)Ljava/lang/String;
    .registers 3
    .param p0, "event"    # I

    .line 460
    const/16 v0, 0x64

    if-ge p0, v0, :cond_9

    invoke-static {p0}, Lcom/mediatek/internal/telephony/data/MtkDataNetwork;->eventToString(I)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 461
    :cond_9
    const/16 v0, 0x65

    if-ne p0, v0, :cond_10

    const-string v0, "EVENT_VOICE_CALL"

    return-object v0

    .line 462
    :cond_10
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Unknown("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private blacklist getNetdagentAidlInstance()Lvendor/mediatek/hardware/netdagent/INetdagents;
    .registers 4

    .line 312
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lvendor/mediatek/hardware/netdagent/INetdagents;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/default"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 313
    invoke-static {v0}, Landroid/os/ServiceManager;->getService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v0

    .line 312
    invoke-static {v0}, Lvendor/mediatek/hardware/netdagent/INetdagents$Stub;->asInterface(Landroid/os/IBinder;)Lvendor/mediatek/hardware/netdagent/INetdagents;

    move-result-object v0

    .line 314
    .local v0, "netdagentInstance":Lvendor/mediatek/hardware/netdagent/INetdagents;
    if-nez v0, :cond_3d

    .line 315
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "aidl: getNetdagentInstance, get"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Lvendor/mediatek/hardware/netdagent/INetdagents;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "aidl service failed"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/mediatek/internal/telephony/data/MtkDataNetwork;->logDbg(Ljava/lang/String;)V

    .line 318
    :cond_3d
    return-object v0
.end method

.method private blacklist hasImsOrEmergencyCapability()Z
    .registers 4

    .line 254
    iget-object v0, p0, Lcom/mediatek/internal/telephony/data/MtkDataNetwork;->mNetworkCapabilities:Landroid/net/NetworkCapabilities;

    const/4 v1, 0x0

    if-eqz v0, :cond_1a

    .line 255
    iget-object v0, p0, Lcom/mediatek/internal/telephony/data/MtkDataNetwork;->mNetworkCapabilities:Landroid/net/NetworkCapabilities;

    const/16 v2, 0xa

    invoke-virtual {v0, v2}, Landroid/net/NetworkCapabilities;->hasCapability(I)Z

    move-result v0

    if-nez v0, :cond_18

    iget-object v0, p0, Lcom/mediatek/internal/telephony/data/MtkDataNetwork;->mNetworkCapabilities:Landroid/net/NetworkCapabilities;

    .line 256
    const/4 v2, 0x4

    invoke-virtual {v0, v2}, Landroid/net/NetworkCapabilities;->hasCapability(I)Z

    move-result v0

    if-eqz v0, :cond_19

    :cond_18
    const/4 v1, 0x1

    .line 255
    :cond_19
    return v1

    .line 258
    :cond_1a
    return v1
.end method

.method static synthetic blacklist lambda$onDetachNetworkRequest$0(ILcom/android/internal/telephony/data/TelephonyNetworkRequest;)Z
    .registers 3
    .param p0, "capability"    # I
    .param p1, "r"    # Lcom/android/internal/telephony/data/TelephonyNetworkRequest;

    .line 141
    invoke-virtual {p1, p0}, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;->hasCapability(I)Z

    move-result v0

    return v0
.end method

.method private blacklist logDbg(Ljava/lang/String;)V
    .registers 6
    .param p1, "s"    # Ljava/lang/String;

    .line 466
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/mediatek/internal/telephony/data/MtkDataNetwork;->mLogTag:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ": "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/data/MtkDataNetwork;->getCurrentState()Lcom/android/internal/telephony/IState;

    move-result-object v2

    if-eqz v2, :cond_31

    .line 467
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/data/MtkDataNetwork;->getCurrentState()Lcom/android/internal/telephony/IState;

    move-result-object v3

    invoke-interface {v3}, Lcom/android/internal/telephony/IState;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_33

    :cond_31
    const-string v1, ""

    :goto_33
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 466
    const-string v1, "MtkDN"

    invoke-static {v1, v0}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 468
    return-void
.end method

.method private blacklist logErr(Ljava/lang/String;)V
    .registers 6
    .param p1, "s"    # Ljava/lang/String;

    .line 471
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/mediatek/internal/telephony/data/MtkDataNetwork;->mLogTag:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ": "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/data/MtkDataNetwork;->getCurrentState()Lcom/android/internal/telephony/IState;

    move-result-object v2

    if-eqz v2, :cond_31

    .line 472
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/data/MtkDataNetwork;->getCurrentState()Lcom/android/internal/telephony/IState;

    move-result-object v3

    invoke-interface {v3}, Lcom/android/internal/telephony/IState;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_33

    :cond_31
    const-string v1, ""

    :goto_33
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 471
    const-string v1, "MtkDN"

    invoke-static {v1, v0}, Lcom/android/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 473
    return-void
.end method


# virtual methods
.method protected blacklist enableVolteIotFirewall(Z)V
    .registers 7
    .param p1, "enable"    # Z

    .line 323
    iget-object v0, p0, Lcom/mediatek/internal/telephony/data/MtkDataNetwork;->mDataConfigManager:Lcom/android/internal/telephony/data/DataConfigManager;

    check-cast v0, Lcom/mediatek/internal/telephony/data/MtkDataConfigManager;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/data/MtkDataConfigManager;->getVolteIotFirewallConfig()Z

    move-result v0

    if-nez v0, :cond_b

    .line 324
    return-void

    .line 326
    :cond_b
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/data/MtkDataNetwork;->getLinkProperties()Landroid/net/LinkProperties;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/LinkProperties;->getInterfaceName()Ljava/lang/String;

    move-result-object v0

    .line 327
    .local v0, "ifc":Ljava/lang/String;
    if-eqz v0, :cond_a3

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_1d

    goto/16 :goto_a3

    .line 331
    :cond_1d
    const/4 v1, 0x0

    .line 332
    .local v1, "isImsApn":Z
    iget-object v2, p0, Lcom/mediatek/internal/telephony/data/MtkDataNetwork;->mDataProfile:Landroid/telephony/data/DataProfile;

    invoke-virtual {v2}, Landroid/telephony/data/DataProfile;->getApnSetting()Landroid/telephony/data/ApnSetting;

    move-result-object v2

    if-eqz v2, :cond_4b

    .line 333
    iget-object v2, p0, Lcom/mediatek/internal/telephony/data/MtkDataNetwork;->mDataProfile:Landroid/telephony/data/DataProfile;

    invoke-virtual {v2}, Landroid/telephony/data/DataProfile;->getApnSetting()Landroid/telephony/data/ApnSetting;

    move-result-object v2

    invoke-virtual {v2}, Landroid/telephony/data/ApnSetting;->getApnTypes()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_34
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_4b

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    .line 334
    .local v3, "apnType":I
    const/16 v4, 0x40

    if-ne v3, v4, :cond_4a

    .line 335
    const/4 v1, 0x1

    .line 336
    goto :goto_4b

    .line 338
    .end local v3    # "apnType":I
    :cond_4a
    goto :goto_34

    .line 340
    :cond_4b
    :goto_4b
    if-nez v1, :cond_53

    .line 341
    const-string v2, "enableVolteIotFirewall, not ims apn"

    invoke-direct {p0, v2}, Lcom/mediatek/internal/telephony/data/MtkDataNetwork;->logDbg(Ljava/lang/String;)V

    .line 342
    return-void

    .line 344
    :cond_53
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "enableVolteIotFirewall, ifc:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ", "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/mediatek/internal/telephony/data/MtkDataNetwork;->logDbg(Ljava/lang/String;)V

    .line 345
    const-string v2, "vendor.gsm.sim.ril.testsim"

    invoke-static {v2}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 346
    .local v2, "simType":Ljava/lang/String;
    const-string v3, "1"

    if-eqz v2, :cond_83

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_92

    .line 347
    :cond_83
    const-string v4, "vendor.gsm.sim.ril.testsim.2"

    invoke-static {v4}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 348
    if-eqz v2, :cond_9d

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_92

    goto :goto_9d

    .line 353
    :cond_92
    new-instance v3, Lcom/mediatek/internal/telephony/data/MtkDataNetwork$1;

    const-string v4, "enableVolteIotFirewall"

    invoke-direct {v3, p0, v4, p1, v0}, Lcom/mediatek/internal/telephony/data/MtkDataNetwork$1;-><init>(Lcom/mediatek/internal/telephony/data/MtkDataNetwork;Ljava/lang/String;ZLjava/lang/String;)V

    .line 383
    .local v3, "thread":Ljava/lang/Thread;
    invoke-virtual {v3}, Ljava/lang/Thread;->start()V

    .line 384
    return-void

    .line 349
    .end local v3    # "thread":Ljava/lang/Thread;
    :cond_9d
    :goto_9d
    const-string v3, "enableVolteIotFirewall, not TEST SIM"

    invoke-direct {p0, v3}, Lcom/mediatek/internal/telephony/data/MtkDataNetwork;->logDbg(Ljava/lang/String;)V

    .line 350
    return-void

    .line 328
    .end local v1    # "isImsApn":Z
    .end local v2    # "simType":Ljava/lang/String;
    :cond_a3
    :goto_a3
    const-string v1, "enableVolteIotFirewall, interface name is null"

    invoke-direct {p0, v1}, Lcom/mediatek/internal/telephony/data/MtkDataNetwork;->logDbg(Ljava/lang/String;)V

    .line 329
    return-void
.end method

.method protected blacklist getDataNetworkType(I)I
    .registers 6
    .param p1, "transport"    # I

    .line 401
    iget-object v0, p0, Lcom/mediatek/internal/telephony/data/MtkDataNetwork;->mDataNetworkController:Lcom/android/internal/telephony/data/DataNetworkController;

    check-cast v0, Lcom/mediatek/internal/telephony/data/MtkDataNetworkController;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/data/MtkDataNetworkController;->getTurboSS()Landroid/telephony/ServiceState;

    move-result-object v0

    if-eqz v0, :cond_37

    const/4 v0, 0x1

    if-ne p1, v0, :cond_37

    .line 403
    iget-object v0, p0, Lcom/mediatek/internal/telephony/data/MtkDataNetwork;->mDataNetworkController:Lcom/android/internal/telephony/data/DataNetworkController;

    check-cast v0, Lcom/mediatek/internal/telephony/data/MtkDataNetworkController;

    .line 404
    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/data/MtkDataNetworkController;->getTurboSS()Landroid/telephony/ServiceState;

    move-result-object v0

    .line 405
    const/4 v1, 0x2

    invoke-virtual {v0, v1, p1}, Landroid/telephony/ServiceState;->getNetworkRegistrationInfo(II)Landroid/telephony/NetworkRegistrationInfo;

    move-result-object v0

    .line 406
    .local v0, "nrsTurbo":Landroid/telephony/NetworkRegistrationInfo;
    if-eqz v0, :cond_37

    .line 407
    invoke-virtual {v0}, Landroid/telephony/NetworkRegistrationInfo;->getAccessNetworkTechnology()I

    move-result v1

    .line 408
    .local v1, "networkType":I
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "getTurboSS network type: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/mediatek/internal/telephony/data/MtkDataNetwork;->logDbg(Ljava/lang/String;)V

    .line 409
    return v1

    .line 413
    .end local v0    # "nrsTurbo":Landroid/telephony/NetworkRegistrationInfo;
    .end local v1    # "networkType":I
    :cond_37
    invoke-super {p0, p1}, Lcom/android/internal/telephony/data/DataNetwork;->getDataNetworkType(I)I

    move-result v0

    return v0
.end method

.method protected blacklist getNetworkRegistrationInfo()Landroid/telephony/NetworkRegistrationInfo;
    .registers 4

    .line 244
    iget-object v0, p0, Lcom/mediatek/internal/telephony/data/MtkDataNetwork;->mDataNetworkController:Lcom/android/internal/telephony/data/DataNetworkController;

    check-cast v0, Lcom/mediatek/internal/telephony/data/MtkDataNetworkController;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/data/MtkDataNetworkController;->getTurboSS()Landroid/telephony/ServiceState;

    move-result-object v0

    if-eqz v0, :cond_1f

    iget v0, p0, Lcom/mediatek/internal/telephony/data/MtkDataNetwork;->mTransport:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_1f

    .line 246
    iget-object v0, p0, Lcom/mediatek/internal/telephony/data/MtkDataNetwork;->mDataNetworkController:Lcom/android/internal/telephony/data/DataNetworkController;

    check-cast v0, Lcom/mediatek/internal/telephony/data/MtkDataNetworkController;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/data/MtkDataNetworkController;->getTurboSS()Landroid/telephony/ServiceState;

    move-result-object v0

    iget v1, p0, Lcom/mediatek/internal/telephony/data/MtkDataNetwork;->mTransport:I

    .line 247
    const/4 v2, 0x2

    invoke-virtual {v0, v2, v1}, Landroid/telephony/ServiceState;->getNetworkRegistrationInfo(II)Landroid/telephony/NetworkRegistrationInfo;

    move-result-object v0

    .line 246
    return-object v0

    .line 250
    :cond_1f
    invoke-super {p0}, Lcom/android/internal/telephony/data/DataNetwork;->getNetworkRegistrationInfo()Landroid/telephony/NetworkRegistrationInfo;

    move-result-object v0

    return-object v0
.end method

.method protected blacklist handleEventsOfConnectedState(I)Z
    .registers 4
    .param p1, "messageId"    # I

    .line 123
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "event="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p1}, Lcom/mediatek/internal/telephony/data/MtkDataNetwork;->eventToStringMtk(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/data/MtkDataNetwork;->logDbg(Ljava/lang/String;)V

    .line 124
    const/16 v0, 0x65

    if-ne p1, v0, :cond_23

    .line 125
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/data/MtkDataNetwork;->updateSuspendState()V

    .line 126
    const/4 v0, 0x1

    return v0

    .line 128
    :cond_23
    const/4 v0, 0x0

    return v0
.end method

.method protected blacklist mtkGetCustomizedMtu(Landroid/telephony/data/ApnSetting;I)I
    .registers 11
    .param p1, "apn"    # Landroid/telephony/data/ApnSetting;
    .param p2, "type"    # I

    .line 154
    const-string v0, "persist.vendor.radio.mobile.mtu"

    const-string v1, ""

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 155
    .local v0, "strEmMtu":Ljava/lang/String;
    if-eqz v0, :cond_4c

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_4c

    .line 156
    const/4 v1, 0x0

    .line 158
    .local v1, "emMtu":I
    nop

    .line 159
    :try_start_12
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    const/4 v3, 0x4

    if-ge v2, v3, :cond_1d

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v3

    .line 158
    :cond_1d
    const/4 v2, 0x0

    invoke-virtual {v0, v2, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2
    :try_end_26
    .catch Ljava/lang/NumberFormatException; {:try_start_12 .. :try_end_26} :catch_28

    move v1, v2

    .line 163
    goto :goto_31

    .line 160
    :catch_28
    move-exception v2

    .line 161
    .local v2, "e":Ljava/lang/NumberFormatException;
    invoke-virtual {v2}, Ljava/lang/NumberFormatException;->printStackTrace()V

    .line 162
    const-string v3, "emMtu is invalid"

    invoke-direct {p0, v3}, Lcom/mediatek/internal/telephony/data/MtkDataNetwork;->logErr(Ljava/lang/String;)V

    .line 164
    .end local v2    # "e":Ljava/lang/NumberFormatException;
    :goto_31
    if-lez v1, :cond_4c

    .line 165
    if-nez p2, :cond_4b

    .line 166
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "MTU set by EM, emMtu: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/mediatek/internal/telephony/data/MtkDataNetwork;->logDbg(Ljava/lang/String;)V

    .line 168
    :cond_4b
    return v1

    .line 173
    .end local v1    # "emMtu":I
    :cond_4c
    iget-object v1, p0, Lcom/mediatek/internal/telephony/data/MtkDataNetwork;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v1}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result v1

    .line 174
    .local v1, "phoneId":I
    invoke-static {v1}, Landroid/telephony/SubscriptionManager;->isValidPhoneId(I)Z

    move-result v2

    if-eqz v2, :cond_85

    .line 175
    invoke-static {}, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->getInstance()Lcom/mediatek/internal/telephony/data/MtkDataHelper;

    move-result-object v2

    invoke-virtual {v2, v1}, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->isTestIccCard(I)Z

    move-result v2

    if-eqz v2, :cond_85

    .line 176
    iget-object v2, p0, Lcom/mediatek/internal/telephony/data/MtkDataNetwork;->mDataConfigManager:Lcom/android/internal/telephony/data/DataConfigManager;

    check-cast v2, Lcom/mediatek/internal/telephony/data/MtkDataConfigManager;

    invoke-virtual {v2}, Lcom/mediatek/internal/telephony/data/MtkDataConfigManager;->getMtuForTestSim()I

    move-result v2

    .line 177
    .local v2, "testSimMtu":I
    if-lez v2, :cond_85

    .line 178
    if-nez p2, :cond_84

    .line 179
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "MTU set by test SIM MTU configuration: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3}, Lcom/mediatek/internal/telephony/data/MtkDataNetwork;->logDbg(Ljava/lang/String;)V

    .line 181
    :cond_84
    return v2

    .line 186
    .end local v2    # "testSimMtu":I
    :cond_85
    if-eqz p1, :cond_a6

    if-nez p2, :cond_a6

    .line 187
    invoke-virtual {p1}, Landroid/telephony/data/ApnSetting;->getMtuV4()I

    move-result v2

    .line 188
    .local v2, "apnMtuV4":I
    if-lez v2, :cond_a6

    .line 189
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "MTU-V4 set by apn configuration: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3}, Lcom/mediatek/internal/telephony/data/MtkDataNetwork;->logDbg(Ljava/lang/String;)V

    .line 190
    return v2

    .line 194
    .end local v2    # "apnMtuV4":I
    :cond_a6
    if-eqz p1, :cond_c8

    const/4 v2, 0x1

    if-ne p2, v2, :cond_c8

    .line 195
    invoke-virtual {p1}, Landroid/telephony/data/ApnSetting;->getMtuV6()I

    move-result v2

    .line 196
    .local v2, "apnMtuV6":I
    if-lez v2, :cond_c8

    .line 197
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "MTU-V6 set by apn configuration: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3}, Lcom/mediatek/internal/telephony/data/MtkDataNetwork;->logDbg(Ljava/lang/String;)V

    .line 198
    return v2

    .line 203
    .end local v2    # "apnMtuV6":I
    :cond_c8
    iget-object v2, p0, Lcom/mediatek/internal/telephony/data/MtkDataNetwork;->mPhone:Lcom/android/internal/telephony/Phone;

    .line 204
    invoke-virtual {v2}, Lcom/android/internal/telephony/Phone;->getDataNetworkController()Lcom/android/internal/telephony/data/DataNetworkController;

    move-result-object v2

    check-cast v2, Lcom/mediatek/internal/telephony/data/MtkDataNetworkController;

    .line 205
    .local v2, "mtkDnc":Lcom/mediatek/internal/telephony/data/MtkDataNetworkController;
    invoke-virtual {v2}, Lcom/mediatek/internal/telephony/data/MtkDataNetworkController;->getDataProfileManager()Lcom/android/internal/telephony/data/DataProfileManager;

    move-result-object v3

    check-cast v3, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;

    .line 206
    .local v3, "mtkDpm":Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;
    invoke-virtual {v3}, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->getMtu()I

    move-result v4

    .line 207
    .local v4, "mtuTurbo":I
    if-lez v4, :cond_f5

    .line 208
    if-nez p2, :cond_f4

    .line 209
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "MTU set by \'self-created\' config resource to: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {p0, v5}, Lcom/mediatek/internal/telephony/data/MtkDataNetwork;->logDbg(Ljava/lang/String;)V

    .line 211
    :cond_f4
    return v4

    .line 215
    :cond_f5
    iget-object v5, p0, Lcom/mediatek/internal/telephony/data/MtkDataNetwork;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v5}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-virtual {v5}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    const v6, 0x10e00c9

    invoke-virtual {v5, v6}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v5

    .line 217
    .local v5, "mtuResource":I
    if-lez v5, :cond_121

    .line 218
    if-nez p2, :cond_120

    .line 219
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "MTU set by config resource to: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {p0, v6}, Lcom/mediatek/internal/telephony/data/MtkDataNetwork;->logDbg(Ljava/lang/String;)V

    .line 221
    :cond_120
    return v5

    .line 224
    :cond_121
    iget-object v6, p0, Lcom/mediatek/internal/telephony/data/MtkDataNetwork;->mDataConfigManager:Lcom/android/internal/telephony/data/DataConfigManager;

    invoke-virtual {v6}, Lcom/android/internal/telephony/data/DataConfigManager;->getDefaultMtu()I

    move-result v6

    return v6
.end method

.method protected blacklist mtkSkipDataStallAlarm(Ljava/lang/String;)Z
    .registers 5
    .param p1, "apn"    # Ljava/lang/String;

    .line 391
    iget-object v0, p0, Lcom/mediatek/internal/telephony/data/MtkDataNetwork;->mPhone:Lcom/android/internal/telephony/Phone;

    .line 392
    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getDataNetworkController()Lcom/android/internal/telephony/data/DataNetworkController;

    move-result-object v0

    check-cast v0, Lcom/mediatek/internal/telephony/data/MtkDataNetworkController;

    .line 393
    .local v0, "mtkDnc":Lcom/mediatek/internal/telephony/data/MtkDataNetworkController;
    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/data/MtkDataNetworkController;->getDataConfigManager()Lcom/android/internal/telephony/data/DataConfigManager;

    move-result-object v1

    check-cast v1, Lcom/mediatek/internal/telephony/data/MtkDataConfigManager;

    .line 394
    .local v1, "mtkDcm":Lcom/mediatek/internal/telephony/data/MtkDataConfigManager;
    invoke-virtual {v1, p1}, Lcom/mediatek/internal/telephony/data/MtkDataConfigManager;->shouldSkipDataStall(Ljava/lang/String;)Z

    move-result v2

    return v2
.end method

.method protected blacklist mtkUpdateNetworkCapabilities(Landroid/net/NetworkCapabilities$Builder;)V
    .registers 8
    .param p1, "builder"    # Landroid/net/NetworkCapabilities$Builder;

    .line 421
    invoke-virtual {p1}, Landroid/net/NetworkCapabilities$Builder;->build()Landroid/net/NetworkCapabilities;

    move-result-object v0

    .line 422
    .local v0, "nc":Landroid/net/NetworkCapabilities;
    if-eqz v0, :cond_48

    const/16 v1, 0xc

    invoke-virtual {v0, v1}, Landroid/net/NetworkCapabilities;->hasCapability(I)Z

    move-result v2

    if-nez v2, :cond_f

    goto :goto_48

    .line 426
    :cond_f
    const/4 v2, 0x0

    .line 427
    .local v2, "hasVsimReq":Z
    iget-object v3, p0, Lcom/mediatek/internal/telephony/data/MtkDataNetwork;->mAttachedNetworkRequestList:Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;

    invoke-virtual {v3}, Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_16
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_2d

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;

    .line 428
    .local v4, "networkRequest":Lcom/android/internal/telephony/data/TelephonyNetworkRequest;
    const/16 v5, 0x1e

    invoke-virtual {v4, v5}, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;->hasCapability(I)Z

    move-result v5

    if-eqz v5, :cond_2c

    .line 429
    const/4 v2, 0x1

    .line 430
    goto :goto_2d

    .line 432
    .end local v4    # "networkRequest":Lcom/android/internal/telephony/data/TelephonyNetworkRequest;
    :cond_2c
    goto :goto_16

    .line 433
    :cond_2d
    :goto_2d
    if-eqz v2, :cond_47

    iget-object v3, p0, Lcom/mediatek/internal/telephony/data/MtkDataNetwork;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-static {v3}, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->isPreferredDataPhone(Lcom/android/internal/telephony/Phone;)Z

    move-result v3

    if-nez v3, :cond_47

    iget-object v3, p0, Lcom/mediatek/internal/telephony/data/MtkDataNetwork;->mPhone:Lcom/android/internal/telephony/Phone;

    .line 434
    invoke-static {v3}, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->isDefaultDataPhone(Lcom/android/internal/telephony/Phone;)Z

    move-result v3

    if-nez v3, :cond_47

    .line 435
    const-string v3, "remove INTERNET capability for VSIM"

    invoke-direct {p0, v3}, Lcom/mediatek/internal/telephony/data/MtkDataNetwork;->logDbg(Ljava/lang/String;)V

    .line 436
    invoke-virtual {p1, v1}, Landroid/net/NetworkCapabilities$Builder;->removeCapability(I)Landroid/net/NetworkCapabilities$Builder;

    .line 438
    :cond_47
    return-void

    .line 423
    .end local v2    # "hasVsimReq":Z
    :cond_48
    :goto_48
    return-void
.end method

.method public blacklist notifyDsdaStateChanged()V
    .registers 3

    .line 235
    invoke-static {}, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->getInstance()Lcom/mediatek/internal/telephony/data/MtkDataHelper;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->getCallState()I

    move-result v0

    .line 236
    .local v0, "callState":I
    const/4 v1, 0x1

    if-ne v0, v1, :cond_10

    .line 237
    const/16 v1, 0x65

    invoke-virtual {p0, v1}, Lcom/mediatek/internal/telephony/data/MtkDataNetwork;->sendMessage(I)V

    .line 239
    :cond_10
    return-void
.end method

.method public blacklist notifyVoiceCallEvent()V
    .registers 2

    .line 231
    const/16 v0, 0x65

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/data/MtkDataNetwork;->sendMessage(I)V

    .line 232
    return-void
.end method

.method protected blacklist onDetachNetworkRequest(Lcom/android/internal/telephony/data/TelephonyNetworkRequest;Z)V
    .registers 6
    .param p1, "networkRequest"    # Lcom/android/internal/telephony/data/TelephonyNetworkRequest;
    .param p2, "shouldRetry"    # Z

    .line 134
    invoke-super {p0, p1, p2}, Lcom/android/internal/telephony/data/DataNetwork;->onDetachNetworkRequest(Lcom/android/internal/telephony/data/TelephonyNetworkRequest;Z)V

    .line 138
    iget-object v0, p0, Lcom/mediatek/internal/telephony/data/MtkDataNetwork;->mAttachedNetworkRequestList:Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;

    invoke-virtual {v0}, Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_32

    .line 139
    invoke-virtual {p1}, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;->getApnTypeNetworkCapability()I

    move-result v0

    .line 140
    .local v0, "capability":I
    iget-object v1, p0, Lcom/mediatek/internal/telephony/data/MtkDataNetwork;->mAttachedNetworkRequestList:Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;

    invoke-virtual {v1}, Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;->stream()Ljava/util/stream/Stream;

    move-result-object v1

    new-instance v2, Lcom/mediatek/internal/telephony/data/MtkDataNetwork$$ExternalSyntheticLambda0;

    invoke-direct {v2, v0}, Lcom/mediatek/internal/telephony/data/MtkDataNetwork$$ExternalSyntheticLambda0;-><init>(I)V

    .line 141
    invoke-interface {v1, v2}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object v1

    .line 142
    invoke-interface {v1}, Ljava/util/stream/Stream;->findFirst()Ljava/util/Optional;

    move-result-object v1

    .line 143
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;

    .line 144
    .local v1, "sameCapabilityRequest":Lcom/android/internal/telephony/data/TelephonyNetworkRequest;
    if-nez v1, :cond_32

    .line 145
    iget-object v2, p0, Lcom/mediatek/internal/telephony/data/MtkDataNetwork;->mDataNetworkController:Lcom/android/internal/telephony/data/DataNetworkController;

    check-cast v2, Lcom/mediatek/internal/telephony/data/MtkDataNetworkController;

    invoke-virtual {v2, v0}, Lcom/mediatek/internal/telephony/data/MtkDataNetworkController;->syncCapabilityReleaseRequest(I)V

    .line 149
    .end local v0    # "capability":I
    .end local v1    # "sameCapabilityRequest":Lcom/android/internal/telephony/data/TelephonyNetworkRequest;
    :cond_32
    return-void
.end method

.method protected blacklist replaceTearDownReason(I)I
    .registers 5
    .param p1, "reason"    # I

    .line 448
    invoke-static {}, Lcom/mediatek/internal/telephony/data/MtkPhoneSwitcher;->getInstance()Lcom/mediatek/internal/telephony/data/MtkPhoneSwitcher;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/data/MtkPhoneSwitcher;->getTempDataSwitchState()Z

    move-result v0

    .line 449
    .local v0, "isDataDuringCall":Z
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "replaceTearDownReason reason="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " data during call="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/mediatek/internal/telephony/data/MtkDataNetwork;->logDbg(Ljava/lang/String;)V

    .line 450
    const/16 v1, 0x1e

    if-ne p1, v1, :cond_4f

    if-eqz v0, :cond_4f

    iget-object v1, p0, Lcom/mediatek/internal/telephony/data/MtkDataNetwork;->mDataNetworkController:Lcom/android/internal/telephony/data/DataNetworkController;

    .line 451
    invoke-virtual {v1}, Lcom/android/internal/telephony/data/DataNetworkController;->getDataSettingsManager()Lcom/android/internal/telephony/data/DataSettingsManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/internal/telephony/data/DataSettingsManager;->isDataEnabled()Z

    move-result v1

    if-eqz v1, :cond_4f

    iget-object v1, p0, Lcom/mediatek/internal/telephony/data/MtkDataNetwork;->mNetworkCapabilities:Landroid/net/NetworkCapabilities;

    .line 452
    const/16 v2, 0xc

    invoke-virtual {v1, v2}, Landroid/net/NetworkCapabilities;->hasCapability(I)Z

    move-result v1

    if-eqz v1, :cond_4f

    iget-object v1, p0, Lcom/mediatek/internal/telephony/data/MtkDataNetwork;->mPhone:Lcom/android/internal/telephony/Phone;

    .line 453
    invoke-static {v1}, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->isDefaultDataPhone(Lcom/android/internal/telephony/Phone;)Z

    move-result v1

    if-eqz v1, :cond_4f

    .line 454
    const/16 v1, 0x7d6

    return v1

    .line 456
    :cond_4f
    invoke-super {p0, p1}, Lcom/android/internal/telephony/data/DataNetwork;->replaceTearDownReason(I)I

    move-result v1

    return v1
.end method

.method protected blacklist reviseSuspendedState(ZLandroid/telephony/NetworkRegistrationInfo;)Z
    .registers 11
    .param p1, "suspendedState"    # Z
    .param p2, "nri"    # Landroid/telephony/NetworkRegistrationInfo;

    .line 264
    invoke-static {}, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->getInstance()Lcom/mediatek/internal/telephony/data/MtkDataHelper;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->getCallState()I

    move-result v0

    .line 265
    .local v0, "callState":I
    invoke-direct {p0}, Lcom/mediatek/internal/telephony/data/MtkDataNetwork;->hasImsOrEmergencyCapability()Z

    move-result v1

    .line 267
    .local v1, "isImsOrEmergency":Z
    invoke-virtual {p2}, Landroid/telephony/NetworkRegistrationInfo;->getRegistrationState()I

    move-result v2

    const/4 v3, 0x2

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-eq v2, v5, :cond_37

    .line 268
    invoke-virtual {p2}, Landroid/telephony/NetworkRegistrationInfo;->getRegistrationState()I

    move-result v2

    const/4 v6, 0x5

    if-eq v2, v6, :cond_37

    .line 270
    if-eq v0, v5, :cond_37

    if-nez v1, :cond_37

    iget-object v2, p0, Lcom/mediatek/internal/telephony/data/MtkDataNetwork;->mNetworkCapabilities:Landroid/net/NetworkCapabilities;

    .line 271
    const/16 v6, 0x1e

    invoke-virtual {v2, v6}, Landroid/net/NetworkCapabilities;->hasCapability(I)Z

    move-result v2

    if-nez v2, :cond_37

    iget-object v2, p0, Lcom/mediatek/internal/telephony/data/MtkDataNetwork;->mNetworkCapabilities:Landroid/net/NetworkCapabilities;

    .line 272
    invoke-virtual {v2, v4}, Landroid/net/NetworkCapabilities;->hasCapability(I)Z

    move-result v2

    if-eqz v2, :cond_36

    iget v2, p0, Lcom/mediatek/internal/telephony/data/MtkDataNetwork;->mTransport:I

    if-eq v2, v3, :cond_37

    .line 274
    :cond_36
    return v5

    .line 278
    :cond_37
    iget v2, p0, Lcom/mediatek/internal/telephony/data/MtkDataNetwork;->mTransport:I

    if-ne v2, v3, :cond_3c

    .line 279
    return p1

    .line 281
    :cond_3c
    const/4 v2, 0x1

    .line 282
    .local v2, "isConcurrent":Z
    if-ne v0, v5, :cond_4d

    .line 283
    invoke-static {}, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->getInstance()Lcom/mediatek/internal/telephony/data/MtkDataHelper;

    move-result-object v3

    iget-object v6, p0, Lcom/mediatek/internal/telephony/data/MtkDataNetwork;->mPhone:Lcom/android/internal/telephony/Phone;

    .line 284
    invoke-virtual {v6}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result v6

    .line 283
    invoke-virtual {v3, v6}, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->isDataAllowedForConcurrent(I)Z

    move-result v2

    .line 286
    :cond_4d
    if-ne v0, v5, :cond_58

    .line 287
    invoke-static {}, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->getInstance()Lcom/mediatek/internal/telephony/data/MtkDataHelper;

    move-result-object v3

    invoke-virtual {v3}, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->isWifiCallingEnabled()Z

    move-result v3

    goto :goto_59

    :cond_58
    move v3, v4

    .line 289
    .local v3, "isWifiCalling":Z
    :goto_59
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "isSuspended: callState = "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, ", isConcurrent = "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, ", isImsOrEmergency = "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, ", isWifiCalling = "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {p0, v6}, Lcom/mediatek/internal/telephony/data/MtkDataNetwork;->logDbg(Ljava/lang/String;)V

    .line 294
    if-ne v0, v5, :cond_96

    if-nez v2, :cond_96

    if-nez v1, :cond_96

    if-nez v3, :cond_96

    move v4, v5

    :cond_96
    return v4
.end method
