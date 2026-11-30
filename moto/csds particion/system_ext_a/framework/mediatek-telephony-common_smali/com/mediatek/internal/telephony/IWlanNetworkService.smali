.class public Lcom/mediatek/internal/telephony/IWlanNetworkService;
.super Landroid/telephony/NetworkService;
.source "IWlanNetworkService.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mediatek/internal/telephony/IWlanNetworkService$MwiServiceDeathRecipient;,
        Lcom/mediatek/internal/telephony/IWlanNetworkService$IWifiOffloadListenerProxy;,
        Lcom/mediatek/internal/telephony/IWlanNetworkService$IWlanNetworkServiceProvider;
    }
.end annotation


# static fields
.field private static final blacklist TAG:Ljava/lang/String; = "IWlanNetworkService"


# instance fields
.field private blacklist mBinder:Landroid/os/IBinder;

.field private blacklist mDeathRecipient:Lcom/mediatek/internal/telephony/IWlanNetworkService$MwiServiceDeathRecipient;

.field private final blacklist mIWlanNetSrvProviderMap:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/Integer;",
            "Lcom/mediatek/internal/telephony/IWlanNetworkService$IWlanNetworkServiceProvider;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist mMwiService:Lcom/mediatek/wfo/IMwiService;

.field private blacklist mProxy:Lcom/mediatek/internal/telephony/IWlanNetworkService$IWifiOffloadListenerProxy;

.field private blacklist sWifiOffloadService:Lcom/mediatek/wfo/IWifiOffloadService;


# direct methods
.method static bridge synthetic blacklist -$$Nest$fgetmBinder(Lcom/mediatek/internal/telephony/IWlanNetworkService;)Landroid/os/IBinder;
    .registers 1

    iget-object p0, p0, Lcom/mediatek/internal/telephony/IWlanNetworkService;->mBinder:Landroid/os/IBinder;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetsWifiOffloadService(Lcom/mediatek/internal/telephony/IWlanNetworkService;)Lcom/mediatek/wfo/IWifiOffloadService;
    .registers 1

    iget-object p0, p0, Lcom/mediatek/internal/telephony/IWlanNetworkService;->sWifiOffloadService:Lcom/mediatek/wfo/IWifiOffloadService;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fputmBinder(Lcom/mediatek/internal/telephony/IWlanNetworkService;Landroid/os/IBinder;)V
    .registers 2

    iput-object p1, p0, Lcom/mediatek/internal/telephony/IWlanNetworkService;->mBinder:Landroid/os/IBinder;

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputsWifiOffloadService(Lcom/mediatek/internal/telephony/IWlanNetworkService;Lcom/mediatek/wfo/IWifiOffloadService;)V
    .registers 2

    iput-object p1, p0, Lcom/mediatek/internal/telephony/IWlanNetworkService;->sWifiOffloadService:Lcom/mediatek/wfo/IWifiOffloadService;

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mbindAndRegisterWifiOffloadService(Lcom/mediatek/internal/telephony/IWlanNetworkService;)V
    .registers 1

    invoke-direct {p0}, Lcom/mediatek/internal/telephony/IWlanNetworkService;->bindAndRegisterWifiOffloadService()V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mcheckAndBindWifiOffloadService(Lcom/mediatek/internal/telephony/IWlanNetworkService;)V
    .registers 1

    invoke-direct {p0}, Lcom/mediatek/internal/telephony/IWlanNetworkService;->checkAndBindWifiOffloadService()V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mcreateWifiOffloadListenerProxy(Lcom/mediatek/internal/telephony/IWlanNetworkService;)Lcom/mediatek/internal/telephony/IWlanNetworkService$IWifiOffloadListenerProxy;
    .registers 1

    invoke-direct {p0}, Lcom/mediatek/internal/telephony/IWlanNetworkService;->createWifiOffloadListenerProxy()Lcom/mediatek/internal/telephony/IWlanNetworkService$IWifiOffloadListenerProxy;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$mgetAvailableServices(Lcom/mediatek/internal/telephony/IWlanNetworkService;IIZ)Ljava/util/ArrayList;
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Lcom/mediatek/internal/telephony/IWlanNetworkService;->getAvailableServices(IIZ)Ljava/util/ArrayList;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$minitWfcState(Lcom/mediatek/internal/telephony/IWlanNetworkService;)V
    .registers 1

    invoke-direct {p0}, Lcom/mediatek/internal/telephony/IWlanNetworkService;->initWfcState()V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mlog(Lcom/mediatek/internal/telephony/IWlanNetworkService;Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/mediatek/internal/telephony/IWlanNetworkService;->log(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mloge(Lcom/mediatek/internal/telephony/IWlanNetworkService;Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/mediatek/internal/telephony/IWlanNetworkService;->loge(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mlogi(Lcom/mediatek/internal/telephony/IWlanNetworkService;Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/mediatek/internal/telephony/IWlanNetworkService;->logi(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mnotifyWfcStateChanged(Lcom/mediatek/internal/telephony/IWlanNetworkService;II)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/mediatek/internal/telephony/IWlanNetworkService;->notifyWfcStateChanged(II)V

    return-void
.end method

.method public constructor blacklist <init>()V
    .registers 3

    .line 91
    invoke-direct {p0}, Landroid/telephony/NetworkService;-><init>()V

    .line 81
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lcom/mediatek/internal/telephony/IWlanNetworkService;->mIWlanNetSrvProviderMap:Ljava/util/concurrent/ConcurrentHashMap;

    .line 84
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/mediatek/internal/telephony/IWlanNetworkService;->sWifiOffloadService:Lcom/mediatek/wfo/IWifiOffloadService;

    .line 87
    new-instance v1, Lcom/mediatek/internal/telephony/IWlanNetworkService$MwiServiceDeathRecipient;

    invoke-direct {v1, p0, v0}, Lcom/mediatek/internal/telephony/IWlanNetworkService$MwiServiceDeathRecipient;-><init>(Lcom/mediatek/internal/telephony/IWlanNetworkService;Lcom/mediatek/internal/telephony/IWlanNetworkService$MwiServiceDeathRecipient-IA;)V

    iput-object v1, p0, Lcom/mediatek/internal/telephony/IWlanNetworkService;->mDeathRecipient:Lcom/mediatek/internal/telephony/IWlanNetworkService$MwiServiceDeathRecipient;

    .line 88
    iput-object v0, p0, Lcom/mediatek/internal/telephony/IWlanNetworkService;->mProxy:Lcom/mediatek/internal/telephony/IWlanNetworkService$IWifiOffloadListenerProxy;

    .line 93
    invoke-direct {p0}, Lcom/mediatek/internal/telephony/IWlanNetworkService;->bindAndRegisterWifiOffloadService()V

    .line 94
    const-string v0, "IWlanNetworkService init."

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/IWlanNetworkService;->log(Ljava/lang/String;)V

    .line 95
    return-void
.end method

.method private blacklist bindAndRegisterWifiOffloadService()V
    .registers 3

    .line 404
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/mediatek/internal/telephony/IWlanNetworkService$1;

    invoke-direct {v1, p0}, Lcom/mediatek/internal/telephony/IWlanNetworkService$1;-><init>(Lcom/mediatek/internal/telephony/IWlanNetworkService;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 436
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 437
    return-void
.end method

.method private blacklist checkAndBindWifiOffloadService()V
    .registers 4

    .line 362
    :try_start_0
    iget-object v0, p0, Lcom/mediatek/internal/telephony/IWlanNetworkService;->mBinder:Landroid/os/IBinder;

    if-nez v0, :cond_c

    .line 363
    const-string v0, "mwis"

    invoke-static {v0}, Landroid/os/ServiceManager;->getService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/internal/telephony/IWlanNetworkService;->mBinder:Landroid/os/IBinder;

    .line 365
    :cond_c
    iget-object v0, p0, Lcom/mediatek/internal/telephony/IWlanNetworkService;->mBinder:Landroid/os/IBinder;

    if-eqz v0, :cond_2e

    .line 366
    const-string v0, "linkToDeath"

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/IWlanNetworkService;->log(Ljava/lang/String;)V

    .line 367
    iget-object v0, p0, Lcom/mediatek/internal/telephony/IWlanNetworkService;->mBinder:Landroid/os/IBinder;

    iget-object v1, p0, Lcom/mediatek/internal/telephony/IWlanNetworkService;->mDeathRecipient:Lcom/mediatek/internal/telephony/IWlanNetworkService$MwiServiceDeathRecipient;

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/os/IBinder;->linkToDeath(Landroid/os/IBinder$DeathRecipient;I)V

    .line 368
    iget-object v0, p0, Lcom/mediatek/internal/telephony/IWlanNetworkService;->mBinder:Landroid/os/IBinder;

    invoke-static {v0}, Lcom/mediatek/wfo/IMwiService$Stub;->asInterface(Landroid/os/IBinder;)Lcom/mediatek/wfo/IMwiService;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/internal/telephony/IWlanNetworkService;->mMwiService:Lcom/mediatek/wfo/IMwiService;

    .line 369
    iget-object v0, p0, Lcom/mediatek/internal/telephony/IWlanNetworkService;->mMwiService:Lcom/mediatek/wfo/IMwiService;

    invoke-interface {v0}, Lcom/mediatek/wfo/IMwiService;->getWfcHandlerInterface()Lcom/mediatek/wfo/IWifiOffloadService;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/internal/telephony/IWlanNetworkService;->sWifiOffloadService:Lcom/mediatek/wfo/IWifiOffloadService;

    goto :goto_33

    .line 371
    :cond_2e
    const-string v0, "No MwiService exist"

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/IWlanNetworkService;->log(Ljava/lang/String;)V
    :try_end_33
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_33} :catch_34

    .line 375
    :goto_33
    goto :goto_4b

    .line 373
    :catch_34
    move-exception v0

    .line 374
    .local v0, "e":Landroid/os/RemoteException;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "can\'t get MwiService:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/mediatek/internal/telephony/IWlanNetworkService;->loge(Ljava/lang/String;)V

    .line 377
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_4b
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "checkAndBindWifiOffloadService: sWifiOffloadService = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/mediatek/internal/telephony/IWlanNetworkService;->sWifiOffloadService:Lcom/mediatek/wfo/IWifiOffloadService;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/IWlanNetworkService;->log(Ljava/lang/String;)V

    .line 378
    return-void
.end method

.method private blacklist createWifiOffloadListenerProxy()Lcom/mediatek/internal/telephony/IWlanNetworkService$IWifiOffloadListenerProxy;
    .registers 3

    .line 299
    iget-object v0, p0, Lcom/mediatek/internal/telephony/IWlanNetworkService;->mProxy:Lcom/mediatek/internal/telephony/IWlanNetworkService$IWifiOffloadListenerProxy;

    if-nez v0, :cond_11

    .line 300
    const-string v0, "create WifiOffloadListenerProxy"

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/IWlanNetworkService;->log(Ljava/lang/String;)V

    .line 301
    new-instance v0, Lcom/mediatek/internal/telephony/IWlanNetworkService$IWifiOffloadListenerProxy;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/mediatek/internal/telephony/IWlanNetworkService$IWifiOffloadListenerProxy;-><init>(Lcom/mediatek/internal/telephony/IWlanNetworkService;Lcom/mediatek/internal/telephony/IWlanNetworkService$IWifiOffloadListenerProxy-IA;)V

    iput-object v0, p0, Lcom/mediatek/internal/telephony/IWlanNetworkService;->mProxy:Lcom/mediatek/internal/telephony/IWlanNetworkService$IWifiOffloadListenerProxy;

    .line 303
    :cond_11
    iget-object v0, p0, Lcom/mediatek/internal/telephony/IWlanNetworkService;->mProxy:Lcom/mediatek/internal/telephony/IWlanNetworkService$IWifiOffloadListenerProxy;

    return-object v0
.end method

.method private blacklist getAvailableServices(IIZ)Ljava/util/ArrayList;
    .registers 7
    .param p1, "regState"    # I
    .param p2, "domain"    # I
    .param p3, "emergencyOnly"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(IIZ)",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 236
    const-string v0, "getAvailableServices."

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/IWlanNetworkService;->log(Ljava/lang/String;)V

    .line 237
    const/4 v0, 0x0

    .line 242
    .local v0, "availableServices":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    const/4 v1, 0x5

    if-eqz p3, :cond_1c

    .line 243
    new-instance v2, Ljava/util/ArrayList;

    .line 244
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v2, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    move-object v0, v2

    goto :goto_36

    .line 245
    :cond_1c
    if-eq p1, v1, :cond_21

    const/4 v1, 0x1

    if-ne p1, v1, :cond_36

    .line 247
    :cond_21
    const/4 v1, 0x2

    if-ne p2, v1, :cond_36

    .line 248
    new-instance v2, Ljava/util/ArrayList;

    .line 249
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v2, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    move-object v0, v2

    .line 253
    :cond_36
    :goto_36
    return-object v0
.end method

.method private blacklist initWfcState()V
    .registers 6

    .line 332
    iget-object v0, p0, Lcom/mediatek/internal/telephony/IWlanNetworkService;->mIWlanNetSrvProviderMap:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentHashMap;->size()I

    move-result v0

    .line 333
    .local v0, "count":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_7
    if-ge v1, v0, :cond_97

    .line 335
    :try_start_9
    iget-object v2, p0, Lcom/mediatek/internal/telephony/IWlanNetworkService;->mIWlanNetSrvProviderMap:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/concurrent/ConcurrentHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_32

    .line 336
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "initWfcState id "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " did not exist."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/mediatek/internal/telephony/IWlanNetworkService;->log(Ljava/lang/String;)V

    .line 337
    goto :goto_93

    .line 340
    :cond_32
    iget-object v2, p0, Lcom/mediatek/internal/telephony/IWlanNetworkService;->mMwiService:Lcom/mediatek/wfo/IMwiService;

    if-eqz v2, :cond_76

    .line 341
    iget-object v2, p0, Lcom/mediatek/internal/telephony/IWlanNetworkService;->mMwiService:Lcom/mediatek/wfo/IMwiService;

    invoke-interface {v2, v1}, Lcom/mediatek/wfo/IMwiService;->getWfcState(I)I

    move-result v2

    .line 342
    .local v2, "wfcState":I
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "initWfcState simIdx="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ", state="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3}, Lcom/mediatek/internal/telephony/IWlanNetworkService;->logi(Ljava/lang/String;)V

    .line 343
    const/16 v3, 0xff

    if-eq v2, v3, :cond_75

    iget-object v3, p0, Lcom/mediatek/internal/telephony/IWlanNetworkService;->mIWlanNetSrvProviderMap:Ljava/util/concurrent/ConcurrentHashMap;

    .line 344
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/mediatek/internal/telephony/IWlanNetworkService$IWlanNetworkServiceProvider;

    invoke-virtual {v3}, Lcom/mediatek/internal/telephony/IWlanNetworkService$IWlanNetworkServiceProvider;->getWfcState()I

    move-result v3

    if-eq v2, v3, :cond_75

    .line 345
    invoke-direct {p0, v1, v2}, Lcom/mediatek/internal/telephony/IWlanNetworkService;->notifyWfcStateChanged(II)V

    .line 347
    .end local v2    # "wfcState":I
    :cond_75
    goto :goto_7b

    .line 348
    :cond_76
    const-string v2, "initWfcState: No MwiService exist"

    invoke-direct {p0, v2}, Lcom/mediatek/internal/telephony/IWlanNetworkService;->log(Ljava/lang/String;)V
    :try_end_7b
    .catch Landroid/os/RemoteException; {:try_start_9 .. :try_end_7b} :catch_7c

    .line 352
    :goto_7b
    goto :goto_93

    .line 350
    :catch_7c
    move-exception v2

    .line 351
    .local v2, "e":Landroid/os/RemoteException;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "initWfcState can\'t get MwiService:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3}, Lcom/mediatek/internal/telephony/IWlanNetworkService;->loge(Ljava/lang/String;)V

    .line 333
    .end local v2    # "e":Landroid/os/RemoteException;
    :goto_93
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_7

    .line 355
    .end local v1    # "i":I
    :cond_97
    return-void
.end method

.method private blacklist log(Ljava/lang/String;)V
    .registers 3
    .param p1, "s"    # Ljava/lang/String;

    .line 282
    const-string v0, "IWlanNetworkService"

    invoke-static {v0, p1}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 283
    return-void
.end method

.method private blacklist loge(Ljava/lang/String;)V
    .registers 3
    .param p1, "s"    # Ljava/lang/String;

    .line 290
    const-string v0, "IWlanNetworkService"

    invoke-static {v0, p1}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 291
    return-void
.end method

.method private blacklist logi(Ljava/lang/String;)V
    .registers 3
    .param p1, "s"    # Ljava/lang/String;

    .line 286
    const-string v0, "IWlanNetworkService"

    invoke-static {v0, p1}, Landroid/telephony/Rlog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 287
    return-void
.end method

.method private blacklist notifyWfcStateChanged(II)V
    .registers 6
    .param p1, "simId"    # I
    .param p2, "state"    # I

    .line 318
    iget-object v0, p0, Lcom/mediatek/internal/telephony/IWlanNetworkService;->mIWlanNetSrvProviderMap:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/ConcurrentHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_29

    .line 319
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "IWlanNetworkServiceProvider id "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " did not exist."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/IWlanNetworkService;->log(Ljava/lang/String;)V

    .line 320
    return-void

    .line 323
    :cond_29
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "notifyWfcStateChanged: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/IWlanNetworkService;->log(Ljava/lang/String;)V

    .line 324
    iget-object v0, p0, Lcom/mediatek/internal/telephony/IWlanNetworkService;->mIWlanNetSrvProviderMap:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mediatek/internal/telephony/IWlanNetworkService$IWlanNetworkServiceProvider;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/IWlanNetworkService$IWlanNetworkServiceProvider;->getHandler()Landroid/os/Handler;

    move-result-object v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, p2, v2}, Landroid/os/Handler;->obtainMessage(III)Landroid/os/Message;

    move-result-object v0

    .line 328
    .local v0, "msg":Landroid/os/Message;
    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    .line 329
    return-void
.end method


# virtual methods
.method public blacklist getWfcState(I)I
    .registers 5
    .param p1, "slotIndex"    # I

    .line 272
    iget-object v0, p0, Lcom/mediatek/internal/telephony/IWlanNetworkService;->mIWlanNetSrvProviderMap:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/ConcurrentHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2b

    .line 273
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "getWfcState id "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " did not exist."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/IWlanNetworkService;->log(Ljava/lang/String;)V

    .line 274
    const/16 v0, 0xff

    return v0

    .line 276
    :cond_2b
    iget-object v0, p0, Lcom/mediatek/internal/telephony/IWlanNetworkService;->mIWlanNetSrvProviderMap:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mediatek/internal/telephony/IWlanNetworkService$IWlanNetworkServiceProvider;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/IWlanNetworkService$IWlanNetworkServiceProvider;->getWfcState()I

    move-result v0

    .line 277
    .local v0, "wfcState":I
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getWfcState, slotid: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", state: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/mediatek/internal/telephony/IWlanNetworkService;->log(Ljava/lang/String;)V

    .line 278
    return v0
.end method

.method public whitelist onCreateNetworkServiceProvider(I)Landroid/telephony/NetworkService$NetworkServiceProvider;
    .registers 5
    .param p1, "slotIndex"    # I

    .line 258
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "IWlan network service created for slot "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/IWlanNetworkService;->log(Ljava/lang/String;)V

    .line 259
    invoke-static {p1}, Landroid/telephony/SubscriptionManager;->isValidSlotIndex(I)Z

    move-result v0

    if-nez v0, :cond_34

    .line 260
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Tried to Iwlan network service with invalid slotId "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/IWlanNetworkService;->loge(Ljava/lang/String;)V

    .line 261
    const/4 v0, 0x0

    return-object v0

    .line 264
    :cond_34
    iget-object v0, p0, Lcom/mediatek/internal/telephony/IWlanNetworkService;->mIWlanNetSrvProviderMap:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 265
    iget-object v0, p0, Lcom/mediatek/internal/telephony/IWlanNetworkService;->mIWlanNetSrvProviderMap:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    new-instance v2, Lcom/mediatek/internal/telephony/IWlanNetworkService$IWlanNetworkServiceProvider;

    invoke-direct {v2, p0, p1}, Lcom/mediatek/internal/telephony/IWlanNetworkService$IWlanNetworkServiceProvider;-><init>(Lcom/mediatek/internal/telephony/IWlanNetworkService;I)V

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 267
    iget-object v0, p0, Lcom/mediatek/internal/telephony/IWlanNetworkService;->mIWlanNetSrvProviderMap:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/NetworkService$NetworkServiceProvider;

    return-object v0
.end method
