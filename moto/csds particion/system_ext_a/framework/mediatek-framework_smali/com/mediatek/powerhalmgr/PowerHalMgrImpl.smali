.class public Lcom/mediatek/powerhalmgr/PowerHalMgrImpl;
.super Lcom/mediatek/powerhalmgr/PowerHalMgr;
.source "PowerHalMgrImpl.java"


# static fields
.field private static final blacklist TAG:Ljava/lang/String; = "PowerHalMgrImpl"

.field private static blacklist lock:Ljava/lang/Object;

.field private static blacklist sInstance:Lcom/mediatek/powerhalmgr/PowerHalMgrImpl;


# instance fields
.field private blacklist inited:I

.field private blacklist mContext:Landroid/content/Context;

.field private blacklist mPreviousTime:J

.field private blacklist sService:Lcom/mediatek/powerhalmgr/IPowerHalMgr;

.field private blacklist setTid:I


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 56
    const/4 v0, 0x0

    sput-object v0, Lcom/mediatek/powerhalmgr/PowerHalMgrImpl;->sInstance:Lcom/mediatek/powerhalmgr/PowerHalMgrImpl;

    .line 58
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/mediatek/powerhalmgr/PowerHalMgrImpl;->lock:Ljava/lang/Object;

    return-void
.end method

.method public constructor blacklist <init>()V
    .registers 3

    .line 91
    invoke-direct {p0}, Lcom/mediatek/powerhalmgr/PowerHalMgr;-><init>()V

    .line 57
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/mediatek/powerhalmgr/PowerHalMgrImpl;->sService:Lcom/mediatek/powerhalmgr/IPowerHalMgr;

    .line 61
    const/4 v0, 0x0

    iput v0, p0, Lcom/mediatek/powerhalmgr/PowerHalMgrImpl;->inited:I

    .line 63
    iput v0, p0, Lcom/mediatek/powerhalmgr/PowerHalMgrImpl;->setTid:I

    .line 64
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/mediatek/powerhalmgr/PowerHalMgrImpl;->mPreviousTime:J

    .line 93
    return-void
.end method

.method public static blacklist getInstance()Lcom/mediatek/powerhalmgr/PowerHalMgrImpl;
    .registers 2

    .line 83
    sget-object v0, Lcom/mediatek/powerhalmgr/PowerHalMgrImpl;->lock:Ljava/lang/Object;

    monitor-enter v0

    .line 84
    :try_start_3
    sget-object v1, Lcom/mediatek/powerhalmgr/PowerHalMgrImpl;->sInstance:Lcom/mediatek/powerhalmgr/PowerHalMgrImpl;

    if-nez v1, :cond_e

    .line 85
    new-instance v1, Lcom/mediatek/powerhalmgr/PowerHalMgrImpl;

    invoke-direct {v1}, Lcom/mediatek/powerhalmgr/PowerHalMgrImpl;-><init>()V

    sput-object v1, Lcom/mediatek/powerhalmgr/PowerHalMgrImpl;->sInstance:Lcom/mediatek/powerhalmgr/PowerHalMgrImpl;

    .line 87
    :cond_e
    sget-object v1, Lcom/mediatek/powerhalmgr/PowerHalMgrImpl;->sInstance:Lcom/mediatek/powerhalmgr/PowerHalMgrImpl;

    monitor-exit v0

    return-object v1

    .line 88
    :catchall_12
    move-exception v1

    monitor-exit v0
    :try_end_14
    .catchall {:try_start_3 .. :try_end_14} :catchall_12

    throw v1
.end method

.method private blacklist init()V
    .registers 3

    .line 70
    iget v0, p0, Lcom/mediatek/powerhalmgr/PowerHalMgrImpl;->inited:I

    if-nez v0, :cond_1f

    .line 71
    const-string v0, "power_hal_mgr_service"

    invoke-static {v0}, Landroid/os/ServiceManager;->checkService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v0

    .line 72
    .local v0, "b":Landroid/os/IBinder;
    if-eqz v0, :cond_1f

    .line 73
    invoke-static {v0}, Lcom/mediatek/powerhalmgr/IPowerHalMgr$Stub;->asInterface(Landroid/os/IBinder;)Lcom/mediatek/powerhalmgr/IPowerHalMgr;

    move-result-object v1

    iput-object v1, p0, Lcom/mediatek/powerhalmgr/PowerHalMgrImpl;->sService:Lcom/mediatek/powerhalmgr/IPowerHalMgr;

    .line 74
    iget-object v1, p0, Lcom/mediatek/powerhalmgr/PowerHalMgrImpl;->sService:Lcom/mediatek/powerhalmgr/IPowerHalMgr;

    if-eqz v1, :cond_1a

    .line 75
    const/4 v1, 0x1

    iput v1, p0, Lcom/mediatek/powerhalmgr/PowerHalMgrImpl;->inited:I

    goto :goto_1f

    .line 77
    :cond_1a
    const-string v1, "ERR: getService() sService is still null.."

    invoke-direct {p0, v1}, Lcom/mediatek/powerhalmgr/PowerHalMgrImpl;->loge(Ljava/lang/String;)V

    .line 80
    .end local v0    # "b":Landroid/os/IBinder;
    :cond_1f
    :goto_1f
    return-void
.end method

.method private blacklist log(Ljava/lang/String;)V
    .registers 4
    .param p1, "info"    # Ljava/lang/String;

    .line 465
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "PowerHalMgrImpl"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 466
    return-void
.end method

.method private blacklist logd(Ljava/lang/String;)V
    .registers 4
    .param p1, "info"    # Ljava/lang/String;

    .line 469
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "PowerHalMgrImpl"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 470
    return-void
.end method

.method private blacklist loge(Ljava/lang/String;)V
    .registers 4
    .param p1, "info"    # Ljava/lang/String;

    .line 473
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "ERR: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "PowerHalMgrImpl"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 474
    return-void
.end method

.method public static native blacklist nativeGetPid()I
.end method

.method public static native blacklist nativeGetTid()I
.end method


# virtual methods
.method public blacklist UpdateManagementPkt(ILjava/lang/String;)V
    .registers 6
    .param p1, "type"    # I
    .param p2, "packet"    # Ljava/lang/String;

    .line 195
    :try_start_0
    invoke-direct {p0}, Lcom/mediatek/powerhalmgr/PowerHalMgrImpl;->init()V

    .line 196
    iget-object v0, p0, Lcom/mediatek/powerhalmgr/PowerHalMgrImpl;->sService:Lcom/mediatek/powerhalmgr/IPowerHalMgr;

    if-eqz v0, :cond_c

    .line 197
    iget-object v0, p0, Lcom/mediatek/powerhalmgr/PowerHalMgrImpl;->sService:Lcom/mediatek/powerhalmgr/IPowerHalMgr;

    invoke-interface {v0, p1, p2}, Lcom/mediatek/powerhalmgr/IPowerHalMgr;->UpdateManagementPkt(ILjava/lang/String;)V
    :try_end_c
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_c} :catch_d

    .line 200
    :cond_c
    goto :goto_24

    .line 198
    :catch_d
    move-exception v0

    .line 199
    .local v0, "e":Landroid/os/RemoteException;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "ERR: RemoteException in UpdateManagementPkt:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/mediatek/powerhalmgr/PowerHalMgrImpl;->loge(Ljava/lang/String;)V

    .line 201
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_24
    return-void
.end method

.method public blacklist configBoosterInfo(Lcom/mediatek/powerhalmgr/BoosterInfo;)Z
    .registers 6
    .param p1, "info"    # Lcom/mediatek/powerhalmgr/BoosterInfo;

    .line 353
    const/4 v0, 0x0

    .line 355
    .local v0, "status":Z
    const/4 v1, 0x0

    if-nez p1, :cond_a

    .line 356
    const-string v2, "[Booster]: info == null"

    invoke-direct {p0, v2}, Lcom/mediatek/powerhalmgr/PowerHalMgrImpl;->loge(Ljava/lang/String;)V

    .line 357
    return v1

    .line 360
    :cond_a
    invoke-virtual {p1}, Lcom/mediatek/powerhalmgr/BoosterInfo;->getGroup()I

    move-result v2

    sget v3, Lcom/mediatek/powerhalmgr/BoosterInfo;->BOOSTER_GROUP_MAX:I

    if-gt v2, v3, :cond_42

    .line 361
    invoke-virtual {p1}, Lcom/mediatek/powerhalmgr/BoosterInfo;->getGroup()I

    move-result v2

    sget v3, Lcom/mediatek/powerhalmgr/BoosterInfo;->BOOSTER_GROUP_BASE:I

    if-gt v2, v3, :cond_1b

    goto :goto_42

    .line 367
    :cond_1b
    :try_start_1b
    invoke-direct {p0}, Lcom/mediatek/powerhalmgr/PowerHalMgrImpl;->init()V

    .line 368
    iget-object v1, p0, Lcom/mediatek/powerhalmgr/PowerHalMgrImpl;->sService:Lcom/mediatek/powerhalmgr/IPowerHalMgr;

    if-eqz v1, :cond_29

    .line 369
    iget-object v1, p0, Lcom/mediatek/powerhalmgr/PowerHalMgrImpl;->sService:Lcom/mediatek/powerhalmgr/IPowerHalMgr;

    invoke-interface {v1, p1}, Lcom/mediatek/powerhalmgr/IPowerHalMgr;->configBoosterInfo(Lcom/mediatek/powerhalmgr/BoosterInfo;)Z

    move-result v1
    :try_end_28
    .catch Landroid/os/RemoteException; {:try_start_1b .. :try_end_28} :catch_2a

    move v0, v1

    .line 373
    :cond_29
    goto :goto_41

    .line 371
    :catch_2a
    move-exception v1

    .line 372
    .local v1, "e":Landroid/os/RemoteException;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "[Booster]: RemoteException in configBoosterInfo: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/mediatek/powerhalmgr/PowerHalMgrImpl;->loge(Ljava/lang/String;)V

    .line 375
    .end local v1    # "e":Landroid/os/RemoteException;
    :goto_41
    return v0

    .line 362
    :cond_42
    :goto_42
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "[Booster]: Unsupported group "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {p1}, Lcom/mediatek/powerhalmgr/BoosterInfo;->getGroup()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/mediatek/powerhalmgr/PowerHalMgrImpl;->loge(Ljava/lang/String;)V

    .line 363
    return v1
.end method

.method public blacklist flushPriorityRules(I)Z
    .registers 6
    .param p1, "type"    # I

    .line 330
    const/4 v0, 0x0

    .line 333
    .local v0, "status":Z
    :try_start_1
    invoke-direct {p0}, Lcom/mediatek/powerhalmgr/PowerHalMgrImpl;->init()V

    .line 334
    iget-object v1, p0, Lcom/mediatek/powerhalmgr/PowerHalMgrImpl;->sService:Lcom/mediatek/powerhalmgr/IPowerHalMgr;

    if-eqz v1, :cond_f

    .line 335
    iget-object v1, p0, Lcom/mediatek/powerhalmgr/PowerHalMgrImpl;->sService:Lcom/mediatek/powerhalmgr/IPowerHalMgr;

    invoke-interface {v1, p1}, Lcom/mediatek/powerhalmgr/IPowerHalMgr;->flushPriorityRules(I)Z

    move-result v1
    :try_end_e
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_e} :catch_10

    move v0, v1

    .line 338
    :cond_f
    goto :goto_27

    .line 336
    :catch_10
    move-exception v1

    .line 337
    .local v1, "e":Landroid/os/RemoteException;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "ERR: RemoteException in flushPriorityRules:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/mediatek/powerhalmgr/PowerHalMgrImpl;->loge(Ljava/lang/String;)V

    .line 339
    .end local v1    # "e":Landroid/os/RemoteException;
    :goto_27
    return v0
.end method

.method public blacklist getCpuCap()V
    .registers 2

    .line 178
    const-string v0, "getCpuCap"

    invoke-direct {p0, v0}, Lcom/mediatek/powerhalmgr/PowerHalMgrImpl;->log(Ljava/lang/String;)V

    .line 179
    return-void
.end method

.method public blacklist getCpuRTInfo()V
    .registers 2

    .line 190
    const-string v0, "getCpuRTInfo"

    invoke-direct {p0, v0}, Lcom/mediatek/powerhalmgr/PowerHalMgrImpl;->log(Ljava/lang/String;)V

    .line 191
    return-void
.end method

.method public blacklist getGpuCap()V
    .registers 2

    .line 182
    const-string v0, "getGpuCap"

    invoke-direct {p0, v0}, Lcom/mediatek/powerhalmgr/PowerHalMgrImpl;->log(Ljava/lang/String;)V

    .line 183
    return-void
.end method

.method public blacklist getGpuRTInfo()V
    .registers 2

    .line 186
    const-string v0, "getGpuRTInfo"

    invoke-direct {p0, v0}, Lcom/mediatek/powerhalmgr/PowerHalMgrImpl;->log(Ljava/lang/String;)V

    .line 187
    return-void
.end method

.method public blacklist isDupPacketPredictionStarted()Z
    .registers 4

    .line 252
    :try_start_0
    invoke-direct {p0}, Lcom/mediatek/powerhalmgr/PowerHalMgrImpl;->init()V

    .line 253
    iget-object v0, p0, Lcom/mediatek/powerhalmgr/PowerHalMgrImpl;->sService:Lcom/mediatek/powerhalmgr/IPowerHalMgr;

    if-eqz v0, :cond_24

    .line 254
    iget-object v0, p0, Lcom/mediatek/powerhalmgr/PowerHalMgrImpl;->sService:Lcom/mediatek/powerhalmgr/IPowerHalMgr;

    invoke-interface {v0}, Lcom/mediatek/powerhalmgr/IPowerHalMgr;->isDupPacketPredictionStarted()Z

    move-result v0

    .line 255
    .local v0, "enable":Z
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "isDupPacketPredictionStarted() enable:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/mediatek/powerhalmgr/PowerHalMgrImpl;->logd(Ljava/lang/String;)V
    :try_end_23
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_23} :catch_25

    .line 256
    return v0

    .line 260
    .end local v0    # "enable":Z
    :cond_24
    goto :goto_3c

    .line 258
    :catch_25
    move-exception v0

    .line 259
    .local v0, "e":Landroid/os/RemoteException;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "ERR: RemoteException in isDupPacketPredictionStarted:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/mediatek/powerhalmgr/PowerHalMgrImpl;->loge(Ljava/lang/String;)V

    .line 261
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_3c
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist mtkCusPowerHint(II)V
    .registers 6
    .param p1, "hint"    # I
    .param p2, "data"    # I

    .line 169
    :try_start_0
    invoke-direct {p0}, Lcom/mediatek/powerhalmgr/PowerHalMgrImpl;->init()V

    .line 170
    iget-object v0, p0, Lcom/mediatek/powerhalmgr/PowerHalMgrImpl;->sService:Lcom/mediatek/powerhalmgr/IPowerHalMgr;

    if-eqz v0, :cond_c

    .line 171
    iget-object v0, p0, Lcom/mediatek/powerhalmgr/PowerHalMgrImpl;->sService:Lcom/mediatek/powerhalmgr/IPowerHalMgr;

    invoke-interface {v0, p1, p2}, Lcom/mediatek/powerhalmgr/IPowerHalMgr;->mtkCusPowerHint(II)V
    :try_end_c
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_c} :catch_d

    .line 174
    :cond_c
    goto :goto_24

    .line 172
    :catch_d
    move-exception v0

    .line 173
    .local v0, "e":Landroid/os/RemoteException;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "ERR: RemoteException in mtkCusPowerHint:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/mediatek/powerhalmgr/PowerHalMgrImpl;->loge(Ljava/lang/String;)V

    .line 175
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_24
    return-void
.end method

.method public blacklist mtkPowerHint(II)V
    .registers 6
    .param p1, "hint"    # I
    .param p2, "data"    # I

    .line 444
    :try_start_0
    invoke-direct {p0}, Lcom/mediatek/powerhalmgr/PowerHalMgrImpl;->init()V

    .line 445
    iget-object v0, p0, Lcom/mediatek/powerhalmgr/PowerHalMgrImpl;->sService:Lcom/mediatek/powerhalmgr/IPowerHalMgr;

    if-eqz v0, :cond_c

    .line 446
    iget-object v0, p0, Lcom/mediatek/powerhalmgr/PowerHalMgrImpl;->sService:Lcom/mediatek/powerhalmgr/IPowerHalMgr;

    invoke-interface {v0, p1, p2}, Lcom/mediatek/powerhalmgr/IPowerHalMgr;->mtkPowerHint(II)V
    :try_end_c
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_c} :catch_d

    .line 449
    :cond_c
    goto :goto_24

    .line 447
    :catch_d
    move-exception v0

    .line 448
    .local v0, "e":Landroid/os/RemoteException;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "ERR: RemoteException in mtkPowerHint:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/mediatek/powerhalmgr/PowerHalMgrImpl;->loge(Ljava/lang/String;)V

    .line 450
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_24
    return-void
.end method

.method public blacklist perfCusLockHint(II)I
    .registers 7
    .param p1, "hint"    # I
    .param p2, "duration"    # I

    .line 414
    const/4 v0, -0x1

    .line 416
    .local v0, "handle":I
    :try_start_1
    invoke-direct {p0}, Lcom/mediatek/powerhalmgr/PowerHalMgrImpl;->init()V

    .line 417
    iget-object v1, p0, Lcom/mediatek/powerhalmgr/PowerHalMgrImpl;->sService:Lcom/mediatek/powerhalmgr/IPowerHalMgr;

    if-eqz v1, :cond_33

    .line 418
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v1

    .line 419
    .local v1, "pid":I
    iget-object v2, p0, Lcom/mediatek/powerhalmgr/PowerHalMgrImpl;->sService:Lcom/mediatek/powerhalmgr/IPowerHalMgr;

    invoke-interface {v2, p1, p2}, Lcom/mediatek/powerhalmgr/IPowerHalMgr;->perfCusLockHint(II)I

    move-result v2

    move v0, v2

    .line 420
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "hdl:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ", pid:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/mediatek/powerhalmgr/PowerHalMgrImpl;->log(Ljava/lang/String;)V
    :try_end_33
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_33} :catch_34

    .line 424
    .end local v1    # "pid":I
    :cond_33
    goto :goto_4b

    .line 422
    :catch_34
    move-exception v1

    .line 423
    .local v1, "e":Landroid/os/RemoteException;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "ERR: RemoteException in perfCusLockHint:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/mediatek/powerhalmgr/PowerHalMgrImpl;->loge(Ljava/lang/String;)V

    .line 425
    .end local v1    # "e":Landroid/os/RemoteException;
    :goto_4b
    return v0
.end method

.method public blacklist perfLockAcquire(II[I)I
    .registers 7
    .param p1, "handle"    # I
    .param p2, "duration"    # I
    .param p3, "list"    # [I

    .line 391
    :try_start_0
    invoke-direct {p0}, Lcom/mediatek/powerhalmgr/PowerHalMgrImpl;->init()V

    .line 392
    iget-object v0, p0, Lcom/mediatek/powerhalmgr/PowerHalMgrImpl;->sService:Lcom/mediatek/powerhalmgr/IPowerHalMgr;

    if-eqz v0, :cond_32

    .line 393
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v0

    .line 394
    .local v0, "pid":I
    iget-object v1, p0, Lcom/mediatek/powerhalmgr/PowerHalMgrImpl;->sService:Lcom/mediatek/powerhalmgr/IPowerHalMgr;

    invoke-interface {v1, p1, p2, p3}, Lcom/mediatek/powerhalmgr/IPowerHalMgr;->perfLockAcquire(II[I)I

    move-result v1

    move p1, v1

    .line 395
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "hdl:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", pid:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/mediatek/powerhalmgr/PowerHalMgrImpl;->log(Ljava/lang/String;)V
    :try_end_32
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_32} :catch_33

    .line 399
    .end local v0    # "pid":I
    :cond_32
    goto :goto_4a

    .line 397
    :catch_33
    move-exception v0

    .line 398
    .local v0, "e":Landroid/os/RemoteException;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "ERR: RemoteException in perfLockAcquire:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/mediatek/powerhalmgr/PowerHalMgrImpl;->loge(Ljava/lang/String;)V

    .line 400
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_4a
    return p1
.end method

.method public blacklist perfLockRelease(I)V
    .registers 5
    .param p1, "handle"    # I

    .line 405
    :try_start_0
    invoke-direct {p0}, Lcom/mediatek/powerhalmgr/PowerHalMgrImpl;->init()V

    .line 406
    iget-object v0, p0, Lcom/mediatek/powerhalmgr/PowerHalMgrImpl;->sService:Lcom/mediatek/powerhalmgr/IPowerHalMgr;

    if-eqz v0, :cond_c

    .line 407
    iget-object v0, p0, Lcom/mediatek/powerhalmgr/PowerHalMgrImpl;->sService:Lcom/mediatek/powerhalmgr/IPowerHalMgr;

    invoke-interface {v0, p1}, Lcom/mediatek/powerhalmgr/IPowerHalMgr;->perfLockRelease(I)V
    :try_end_c
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_c} :catch_d

    .line 410
    :cond_c
    goto :goto_24

    .line 408
    :catch_d
    move-exception v0

    .line 409
    .local v0, "e":Landroid/os/RemoteException;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "ERR: RemoteException in perfLockRelease:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/mediatek/powerhalmgr/PowerHalMgrImpl;->loge(Ljava/lang/String;)V

    .line 411
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_24
    return-void
.end method

.method public blacklist querySysInfo(II)I
    .registers 7
    .param p1, "cmd"    # I
    .param p2, "param"    # I

    .line 429
    const/4 v0, -0x1

    .line 432
    .local v0, "value":I
    :try_start_1
    invoke-direct {p0}, Lcom/mediatek/powerhalmgr/PowerHalMgrImpl;->init()V

    .line 433
    iget-object v1, p0, Lcom/mediatek/powerhalmgr/PowerHalMgrImpl;->sService:Lcom/mediatek/powerhalmgr/IPowerHalMgr;

    if-eqz v1, :cond_f

    .line 434
    iget-object v1, p0, Lcom/mediatek/powerhalmgr/PowerHalMgrImpl;->sService:Lcom/mediatek/powerhalmgr/IPowerHalMgr;

    invoke-interface {v1, p1, p2}, Lcom/mediatek/powerhalmgr/IPowerHalMgr;->querySysInfo(II)I

    move-result v1
    :try_end_e
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_e} :catch_10

    move v0, v1

    .line 437
    :cond_f
    goto :goto_27

    .line 435
    :catch_10
    move-exception v1

    .line 436
    .local v1, "e":Landroid/os/RemoteException;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "ERR: RemoteException in perfLockAcquire:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/mediatek/powerhalmgr/PowerHalMgrImpl;->loge(Ljava/lang/String;)V

    .line 438
    .end local v1    # "e":Landroid/os/RemoteException;
    :goto_27
    return v0
.end method

.method public blacklist registerDuplicatePacketPredictionEvent(Landroid/os/IRemoteCallback;)Z
    .registers 6
    .param p1, "listener"    # Landroid/os/IRemoteCallback;

    .line 265
    const/4 v0, 0x0

    .line 266
    .local v0, "status":Z
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "registerDuplicatePacketPredictionEvent() "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-interface {p1}, Landroid/os/IRemoteCallback;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/mediatek/powerhalmgr/PowerHalMgrImpl;->logd(Ljava/lang/String;)V

    .line 268
    :try_start_1f
    invoke-direct {p0}, Lcom/mediatek/powerhalmgr/PowerHalMgrImpl;->init()V

    .line 269
    iget-object v1, p0, Lcom/mediatek/powerhalmgr/PowerHalMgrImpl;->sService:Lcom/mediatek/powerhalmgr/IPowerHalMgr;

    if-eqz v1, :cond_2d

    .line 270
    iget-object v1, p0, Lcom/mediatek/powerhalmgr/PowerHalMgrImpl;->sService:Lcom/mediatek/powerhalmgr/IPowerHalMgr;

    invoke-interface {v1, p1}, Lcom/mediatek/powerhalmgr/IPowerHalMgr;->registerDuplicatePacketPredictionEvent(Landroid/os/IRemoteCallback;)Z

    move-result v1
    :try_end_2c
    .catch Landroid/os/RemoteException; {:try_start_1f .. :try_end_2c} :catch_2e

    move v0, v1

    .line 273
    :cond_2d
    goto :goto_45

    .line 271
    :catch_2e
    move-exception v1

    .line 272
    .local v1, "e":Landroid/os/RemoteException;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "ERR: RemoteException in registerDuplicatePacketPredictionEvent:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/mediatek/powerhalmgr/PowerHalMgrImpl;->loge(Ljava/lang/String;)V

    .line 274
    .end local v1    # "e":Landroid/os/RemoteException;
    :goto_45
    return v0
.end method

.method public blacklist scnConfig(IIIIII)V
    .registers 15
    .param p1, "handle"    # I
    .param p2, "cmd"    # I
    .param p3, "param_1"    # I
    .param p4, "param_2"    # I
    .param p5, "param_3"    # I
    .param p6, "param_4"    # I

    .line 113
    :try_start_0
    invoke-direct {p0}, Lcom/mediatek/powerhalmgr/PowerHalMgrImpl;->init()V

    .line 114
    iget-object v0, p0, Lcom/mediatek/powerhalmgr/PowerHalMgrImpl;->sService:Lcom/mediatek/powerhalmgr/IPowerHalMgr;

    if-eqz v0, :cond_12

    .line 115
    iget-object v1, p0, Lcom/mediatek/powerhalmgr/PowerHalMgrImpl;->sService:Lcom/mediatek/powerhalmgr/IPowerHalMgr;

    move v2, p1

    move v3, p2

    move v4, p3

    move v5, p4

    move v6, p5

    move v7, p6

    invoke-interface/range {v1 .. v7}, Lcom/mediatek/powerhalmgr/IPowerHalMgr;->scnConfig(IIIIII)V
    :try_end_12
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_12} :catch_13

    .line 118
    :cond_12
    goto :goto_2a

    .line 116
    :catch_13
    move-exception v0

    .line 117
    .local v0, "e":Landroid/os/RemoteException;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "ERR: RemoteException in scnConfig:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/mediatek/powerhalmgr/PowerHalMgrImpl;->loge(Ljava/lang/String;)V

    .line 119
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_2a
    return-void
.end method

.method public blacklist scnDisable(I)V
    .registers 5
    .param p1, "handle"    # I

    .line 146
    :try_start_0
    invoke-direct {p0}, Lcom/mediatek/powerhalmgr/PowerHalMgrImpl;->init()V

    .line 147
    iget-object v0, p0, Lcom/mediatek/powerhalmgr/PowerHalMgrImpl;->sService:Lcom/mediatek/powerhalmgr/IPowerHalMgr;

    if-eqz v0, :cond_c

    .line 148
    iget-object v0, p0, Lcom/mediatek/powerhalmgr/PowerHalMgrImpl;->sService:Lcom/mediatek/powerhalmgr/IPowerHalMgr;

    invoke-interface {v0, p1}, Lcom/mediatek/powerhalmgr/IPowerHalMgr;->scnDisable(I)V
    :try_end_c
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_c} :catch_d

    .line 151
    :cond_c
    goto :goto_24

    .line 149
    :catch_d
    move-exception v0

    .line 150
    .local v0, "e":Landroid/os/RemoteException;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "ERR: RemoteException in scnDisable:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/mediatek/powerhalmgr/PowerHalMgrImpl;->loge(Ljava/lang/String;)V

    .line 152
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_24
    return-void
.end method

.method public blacklist scnEnable(II)V
    .registers 6
    .param p1, "handle"    # I
    .param p2, "timeout"    # I

    .line 135
    :try_start_0
    invoke-direct {p0}, Lcom/mediatek/powerhalmgr/PowerHalMgrImpl;->init()V

    .line 136
    iget-object v0, p0, Lcom/mediatek/powerhalmgr/PowerHalMgrImpl;->sService:Lcom/mediatek/powerhalmgr/IPowerHalMgr;

    if-eqz v0, :cond_c

    .line 137
    iget-object v0, p0, Lcom/mediatek/powerhalmgr/PowerHalMgrImpl;->sService:Lcom/mediatek/powerhalmgr/IPowerHalMgr;

    invoke-interface {v0, p1, p2}, Lcom/mediatek/powerhalmgr/IPowerHalMgr;->scnEnable(II)V
    :try_end_c
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_c} :catch_d

    .line 140
    :cond_c
    goto :goto_24

    .line 138
    :catch_d
    move-exception v0

    .line 139
    .local v0, "e":Landroid/os/RemoteException;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "ERR: RemoteException in scnEnable:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/mediatek/powerhalmgr/PowerHalMgrImpl;->loge(Ljava/lang/String;)V

    .line 141
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_24
    return-void
.end method

.method public blacklist scnReg()I
    .registers 5

    .line 96
    const/4 v0, -0x1

    .line 98
    .local v0, "handle":I
    :try_start_1
    invoke-direct {p0}, Lcom/mediatek/powerhalmgr/PowerHalMgrImpl;->init()V

    .line 101
    iget-object v1, p0, Lcom/mediatek/powerhalmgr/PowerHalMgrImpl;->sService:Lcom/mediatek/powerhalmgr/IPowerHalMgr;

    if-eqz v1, :cond_f

    .line 102
    iget-object v1, p0, Lcom/mediatek/powerhalmgr/PowerHalMgrImpl;->sService:Lcom/mediatek/powerhalmgr/IPowerHalMgr;

    invoke-interface {v1}, Lcom/mediatek/powerhalmgr/IPowerHalMgr;->scnReg()I

    move-result v1
    :try_end_e
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_e} :catch_10

    move v0, v1

    .line 105
    :cond_f
    goto :goto_27

    .line 103
    :catch_10
    move-exception v1

    .line 104
    .local v1, "e":Landroid/os/RemoteException;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "ERR: RemoteException in scnReg:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/mediatek/powerhalmgr/PowerHalMgrImpl;->loge(Ljava/lang/String;)V

    .line 107
    .end local v1    # "e":Landroid/os/RemoteException;
    :goto_27
    return v0
.end method

.method public blacklist scnUltraCfg(IIIIII)V
    .registers 15
    .param p1, "handle"    # I
    .param p2, "ultracmd"    # I
    .param p3, "param_1"    # I
    .param p4, "param_2"    # I
    .param p5, "param_3"    # I
    .param p6, "param_4"    # I

    .line 158
    :try_start_0
    invoke-direct {p0}, Lcom/mediatek/powerhalmgr/PowerHalMgrImpl;->init()V

    .line 159
    iget-object v0, p0, Lcom/mediatek/powerhalmgr/PowerHalMgrImpl;->sService:Lcom/mediatek/powerhalmgr/IPowerHalMgr;

    if-eqz v0, :cond_12

    .line 160
    iget-object v1, p0, Lcom/mediatek/powerhalmgr/PowerHalMgrImpl;->sService:Lcom/mediatek/powerhalmgr/IPowerHalMgr;

    move v2, p1

    move v3, p2

    move v4, p3

    move v5, p4

    move v6, p5

    move v7, p6

    invoke-interface/range {v1 .. v7}, Lcom/mediatek/powerhalmgr/IPowerHalMgr;->scnUltraCfg(IIIIII)V
    :try_end_12
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_12} :catch_13

    .line 163
    :cond_12
    goto :goto_2a

    .line 161
    :catch_13
    move-exception v0

    .line 162
    .local v0, "e":Landroid/os/RemoteException;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "ERR: RemoteException in scnConfig:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/mediatek/powerhalmgr/PowerHalMgrImpl;->loge(Ljava/lang/String;)V

    .line 164
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_2a
    return-void
.end method

.method public blacklist scnUnreg(I)V
    .registers 5
    .param p1, "handle"    # I

    .line 124
    :try_start_0
    invoke-direct {p0}, Lcom/mediatek/powerhalmgr/PowerHalMgrImpl;->init()V

    .line 125
    iget-object v0, p0, Lcom/mediatek/powerhalmgr/PowerHalMgrImpl;->sService:Lcom/mediatek/powerhalmgr/IPowerHalMgr;

    if-eqz v0, :cond_c

    .line 126
    iget-object v0, p0, Lcom/mediatek/powerhalmgr/PowerHalMgrImpl;->sService:Lcom/mediatek/powerhalmgr/IPowerHalMgr;

    invoke-interface {v0, p1}, Lcom/mediatek/powerhalmgr/IPowerHalMgr;->scnUnreg(I)V
    :try_end_c
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_c} :catch_d

    .line 129
    :cond_c
    goto :goto_24

    .line 127
    :catch_d
    move-exception v0

    .line 128
    .local v0, "e":Landroid/os/RemoteException;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "ERR: RemoteException in scnUnreg:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/mediatek/powerhalmgr/PowerHalMgrImpl;->loge(Ljava/lang/String;)V

    .line 130
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_24
    return-void
.end method

.method public blacklist setForegroundSports()V
    .registers 4

    .line 205
    :try_start_0
    invoke-direct {p0}, Lcom/mediatek/powerhalmgr/PowerHalMgrImpl;->init()V

    .line 206
    iget-object v0, p0, Lcom/mediatek/powerhalmgr/PowerHalMgrImpl;->sService:Lcom/mediatek/powerhalmgr/IPowerHalMgr;

    if-eqz v0, :cond_c

    .line 207
    iget-object v0, p0, Lcom/mediatek/powerhalmgr/PowerHalMgrImpl;->sService:Lcom/mediatek/powerhalmgr/IPowerHalMgr;

    invoke-interface {v0}, Lcom/mediatek/powerhalmgr/IPowerHalMgr;->setForegroundSports()V
    :try_end_c
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_c} :catch_d

    .line 210
    :cond_c
    goto :goto_24

    .line 208
    :catch_d
    move-exception v0

    .line 209
    .local v0, "e":Landroid/os/RemoteException;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "ERR: RemoteException in setForegroundSports:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/mediatek/powerhalmgr/PowerHalMgrImpl;->loge(Ljava/lang/String;)V

    .line 211
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_24
    return-void
.end method

.method public blacklist setPredictInfo(Ljava/lang/String;I)V
    .registers 6
    .param p1, "pack_name"    # Ljava/lang/String;
    .param p2, "uid"    # I

    .line 381
    :try_start_0
    invoke-direct {p0}, Lcom/mediatek/powerhalmgr/PowerHalMgrImpl;->init()V

    .line 382
    iget-object v0, p0, Lcom/mediatek/powerhalmgr/PowerHalMgrImpl;->sService:Lcom/mediatek/powerhalmgr/IPowerHalMgr;

    if-eqz v0, :cond_c

    .line 383
    iget-object v0, p0, Lcom/mediatek/powerhalmgr/PowerHalMgrImpl;->sService:Lcom/mediatek/powerhalmgr/IPowerHalMgr;

    invoke-interface {v0, p1, p2}, Lcom/mediatek/powerhalmgr/IPowerHalMgr;->setPredictInfo(Ljava/lang/String;I)V
    :try_end_c
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_c} :catch_d

    .line 386
    :cond_c
    goto :goto_24

    .line 384
    :catch_d
    move-exception v0

    .line 385
    .local v0, "e":Landroid/os/RemoteException;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "ERR: RemoteException in setPredictInfo:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/mediatek/powerhalmgr/PowerHalMgrImpl;->loge(Ljava/lang/String;)V

    .line 387
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_24
    return-void
.end method

.method public blacklist setPriorityByLinkinfo(ILcom/mediatek/powerhalmgr/DupLinkInfo;)Z
    .registers 7
    .param p1, "action"    # I
    .param p2, "linkinfo"    # Lcom/mediatek/powerhalmgr/DupLinkInfo;

    .line 317
    const/4 v0, 0x0

    .line 320
    .local v0, "status":Z
    :try_start_1
    invoke-direct {p0}, Lcom/mediatek/powerhalmgr/PowerHalMgrImpl;->init()V

    .line 321
    iget-object v1, p0, Lcom/mediatek/powerhalmgr/PowerHalMgrImpl;->sService:Lcom/mediatek/powerhalmgr/IPowerHalMgr;

    if-eqz v1, :cond_f

    .line 322
    iget-object v1, p0, Lcom/mediatek/powerhalmgr/PowerHalMgrImpl;->sService:Lcom/mediatek/powerhalmgr/IPowerHalMgr;

    invoke-interface {v1, p1, p2}, Lcom/mediatek/powerhalmgr/IPowerHalMgr;->setPriorityByLinkinfo(ILcom/mediatek/powerhalmgr/DupLinkInfo;)Z

    move-result v1
    :try_end_e
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_e} :catch_10

    move v0, v1

    .line 325
    :cond_f
    goto :goto_27

    .line 323
    :catch_10
    move-exception v1

    .line 324
    .local v1, "e":Landroid/os/RemoteException;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "ERR: RemoteException in setPriorityByLinkinfo:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/mediatek/powerhalmgr/PowerHalMgrImpl;->loge(Ljava/lang/String;)V

    .line 326
    .end local v1    # "e":Landroid/os/RemoteException;
    :goto_27
    return v0
.end method

.method public blacklist setPriorityByUid(II)Z
    .registers 7
    .param p1, "action"    # I
    .param p2, "uid"    # I

    .line 304
    const/4 v0, 0x0

    .line 307
    .local v0, "status":Z
    :try_start_1
    invoke-direct {p0}, Lcom/mediatek/powerhalmgr/PowerHalMgrImpl;->init()V

    .line 308
    iget-object v1, p0, Lcom/mediatek/powerhalmgr/PowerHalMgrImpl;->sService:Lcom/mediatek/powerhalmgr/IPowerHalMgr;

    if-eqz v1, :cond_f

    .line 309
    iget-object v1, p0, Lcom/mediatek/powerhalmgr/PowerHalMgrImpl;->sService:Lcom/mediatek/powerhalmgr/IPowerHalMgr;

    invoke-interface {v1, p1, p2}, Lcom/mediatek/powerhalmgr/IPowerHalMgr;->setPriorityByUid(II)Z

    move-result v1
    :try_end_e
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_e} :catch_10

    move v0, v1

    .line 312
    :cond_f
    goto :goto_27

    .line 310
    :catch_10
    move-exception v1

    .line 311
    .local v1, "e":Landroid/os/RemoteException;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "ERR: RemoteException in setPriorityByUid:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/mediatek/powerhalmgr/PowerHalMgrImpl;->loge(Ljava/lang/String;)V

    .line 313
    .end local v1    # "e":Landroid/os/RemoteException;
    :goto_27
    return v0
.end method

.method public blacklist setSysInfo(ILjava/lang/String;)V
    .registers 6
    .param p1, "type"    # I
    .param p2, "data"    # Ljava/lang/String;

    .line 215
    :try_start_0
    invoke-direct {p0}, Lcom/mediatek/powerhalmgr/PowerHalMgrImpl;->init()V

    .line 216
    iget-object v0, p0, Lcom/mediatek/powerhalmgr/PowerHalMgrImpl;->sService:Lcom/mediatek/powerhalmgr/IPowerHalMgr;

    if-eqz v0, :cond_c

    .line 217
    iget-object v0, p0, Lcom/mediatek/powerhalmgr/PowerHalMgrImpl;->sService:Lcom/mediatek/powerhalmgr/IPowerHalMgr;

    invoke-interface {v0, p1, p2}, Lcom/mediatek/powerhalmgr/IPowerHalMgr;->setSysInfo(ILjava/lang/String;)V
    :try_end_c
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_c} :catch_d

    .line 220
    :cond_c
    goto :goto_24

    .line 218
    :catch_d
    move-exception v0

    .line 219
    .local v0, "e":Landroid/os/RemoteException;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "ERR: RemoteException in setSysInfo:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/mediatek/powerhalmgr/PowerHalMgrImpl;->loge(Ljava/lang/String;)V

    .line 221
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_24
    return-void
.end method

.method public blacklist setSysInfoSync(ILjava/lang/String;)I
    .registers 7
    .param p1, "type"    # I
    .param p2, "data"    # Ljava/lang/String;

    .line 453
    const/4 v0, -0x1

    .line 455
    .local v0, "ret":I
    :try_start_1
    invoke-direct {p0}, Lcom/mediatek/powerhalmgr/PowerHalMgrImpl;->init()V

    .line 456
    iget-object v1, p0, Lcom/mediatek/powerhalmgr/PowerHalMgrImpl;->sService:Lcom/mediatek/powerhalmgr/IPowerHalMgr;

    if-eqz v1, :cond_f

    .line 457
    iget-object v1, p0, Lcom/mediatek/powerhalmgr/PowerHalMgrImpl;->sService:Lcom/mediatek/powerhalmgr/IPowerHalMgr;

    invoke-interface {v1, p1, p2}, Lcom/mediatek/powerhalmgr/IPowerHalMgr;->setSysInfoSync(ILjava/lang/String;)I

    move-result v1
    :try_end_e
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_e} :catch_10

    move v0, v1

    .line 460
    :cond_f
    goto :goto_27

    .line 458
    :catch_10
    move-exception v1

    .line 459
    .local v1, "e":Landroid/os/RemoteException;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "ERR: RemoteException in setPredictInfo:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/mediatek/powerhalmgr/PowerHalMgrImpl;->loge(Ljava/lang/String;)V

    .line 461
    .end local v1    # "e":Landroid/os/RemoteException;
    :goto_27
    return v0
.end method

.method public blacklist startDuplicatePacketPrediction()Z
    .registers 5

    .line 225
    const/4 v0, 0x0

    .line 226
    .local v0, "status":Z
    const-string v1, "startDuplicatePacketPrediction()"

    invoke-direct {p0, v1}, Lcom/mediatek/powerhalmgr/PowerHalMgrImpl;->logd(Ljava/lang/String;)V

    .line 228
    :try_start_6
    invoke-direct {p0}, Lcom/mediatek/powerhalmgr/PowerHalMgrImpl;->init()V

    .line 229
    iget-object v1, p0, Lcom/mediatek/powerhalmgr/PowerHalMgrImpl;->sService:Lcom/mediatek/powerhalmgr/IPowerHalMgr;

    if-eqz v1, :cond_14

    .line 230
    iget-object v1, p0, Lcom/mediatek/powerhalmgr/PowerHalMgrImpl;->sService:Lcom/mediatek/powerhalmgr/IPowerHalMgr;

    invoke-interface {v1}, Lcom/mediatek/powerhalmgr/IPowerHalMgr;->startDuplicatePacketPrediction()Z

    move-result v1
    :try_end_13
    .catch Landroid/os/RemoteException; {:try_start_6 .. :try_end_13} :catch_15

    move v0, v1

    .line 233
    :cond_14
    goto :goto_2c

    .line 231
    :catch_15
    move-exception v1

    .line 232
    .local v1, "e":Landroid/os/RemoteException;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "ERR: RemoteException in startDuplicatePacketPrediction:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/mediatek/powerhalmgr/PowerHalMgrImpl;->loge(Ljava/lang/String;)V

    .line 234
    .end local v1    # "e":Landroid/os/RemoteException;
    :goto_2c
    return v0
.end method

.method public blacklist stopDuplicatePacketPrediction()Z
    .registers 5

    .line 238
    const/4 v0, 0x0

    .line 239
    .local v0, "status":Z
    const-string v1, "stopDuplicatePacketPrediction()"

    invoke-direct {p0, v1}, Lcom/mediatek/powerhalmgr/PowerHalMgrImpl;->logd(Ljava/lang/String;)V

    .line 241
    :try_start_6
    invoke-direct {p0}, Lcom/mediatek/powerhalmgr/PowerHalMgrImpl;->init()V

    .line 242
    iget-object v1, p0, Lcom/mediatek/powerhalmgr/PowerHalMgrImpl;->sService:Lcom/mediatek/powerhalmgr/IPowerHalMgr;

    if-eqz v1, :cond_14

    .line 243
    iget-object v1, p0, Lcom/mediatek/powerhalmgr/PowerHalMgrImpl;->sService:Lcom/mediatek/powerhalmgr/IPowerHalMgr;

    invoke-interface {v1}, Lcom/mediatek/powerhalmgr/IPowerHalMgr;->stopDuplicatePacketPrediction()Z

    move-result v1
    :try_end_13
    .catch Landroid/os/RemoteException; {:try_start_6 .. :try_end_13} :catch_15

    move v0, v1

    .line 246
    :cond_14
    goto :goto_2c

    .line 244
    :catch_15
    move-exception v1

    .line 245
    .local v1, "e":Landroid/os/RemoteException;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "ERR: RemoteException in stopDuplicatePacketPrediction:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/mediatek/powerhalmgr/PowerHalMgrImpl;->loge(Ljava/lang/String;)V

    .line 247
    .end local v1    # "e":Landroid/os/RemoteException;
    :goto_2c
    return v0
.end method

.method public blacklist unregisterDuplicatePacketPredictionEvent(Landroid/os/IRemoteCallback;)Z
    .registers 6
    .param p1, "listener"    # Landroid/os/IRemoteCallback;

    .line 278
    const/4 v0, 0x0

    .line 279
    .local v0, "status":Z
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "unregisterDuplicatePacketPredictionEvent() "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-interface {p1}, Landroid/os/IRemoteCallback;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/mediatek/powerhalmgr/PowerHalMgrImpl;->logd(Ljava/lang/String;)V

    .line 281
    :try_start_1f
    invoke-direct {p0}, Lcom/mediatek/powerhalmgr/PowerHalMgrImpl;->init()V

    .line 282
    iget-object v1, p0, Lcom/mediatek/powerhalmgr/PowerHalMgrImpl;->sService:Lcom/mediatek/powerhalmgr/IPowerHalMgr;

    if-eqz v1, :cond_2d

    .line 283
    iget-object v1, p0, Lcom/mediatek/powerhalmgr/PowerHalMgrImpl;->sService:Lcom/mediatek/powerhalmgr/IPowerHalMgr;

    invoke-interface {v1, p1}, Lcom/mediatek/powerhalmgr/IPowerHalMgr;->unregisterDuplicatePacketPredictionEvent(Landroid/os/IRemoteCallback;)Z

    move-result v1
    :try_end_2c
    .catch Landroid/os/RemoteException; {:try_start_1f .. :try_end_2c} :catch_2e

    move v0, v1

    .line 286
    :cond_2d
    goto :goto_45

    .line 284
    :catch_2e
    move-exception v1

    .line 285
    .local v1, "e":Landroid/os/RemoteException;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "ERR: RemoteException in unregisterDuplicatePacketPredictionEvent:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/mediatek/powerhalmgr/PowerHalMgrImpl;->loge(Ljava/lang/String;)V

    .line 287
    .end local v1    # "e":Landroid/os/RemoteException;
    :goto_45
    return v0
.end method

.method public blacklist updateMultiDuplicatePacketLink([Lcom/mediatek/powerhalmgr/DupLinkInfo;)Z
    .registers 6
    .param p1, "linkList"    # [Lcom/mediatek/powerhalmgr/DupLinkInfo;

    .line 291
    const/4 v0, 0x0

    .line 294
    .local v0, "status":Z
    :try_start_1
    invoke-direct {p0}, Lcom/mediatek/powerhalmgr/PowerHalMgrImpl;->init()V

    .line 295
    iget-object v1, p0, Lcom/mediatek/powerhalmgr/PowerHalMgrImpl;->sService:Lcom/mediatek/powerhalmgr/IPowerHalMgr;

    if-eqz v1, :cond_f

    .line 296
    iget-object v1, p0, Lcom/mediatek/powerhalmgr/PowerHalMgrImpl;->sService:Lcom/mediatek/powerhalmgr/IPowerHalMgr;

    invoke-interface {v1, p1}, Lcom/mediatek/powerhalmgr/IPowerHalMgr;->updateMultiDuplicatePacketLink([Lcom/mediatek/powerhalmgr/DupLinkInfo;)Z

    move-result v1
    :try_end_e
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_e} :catch_10

    move v0, v1

    .line 299
    :cond_f
    goto :goto_27

    .line 297
    :catch_10
    move-exception v1

    .line 298
    .local v1, "e":Landroid/os/RemoteException;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "ERR: RemoteException in updateMultiDuplicatePacketLink:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/mediatek/powerhalmgr/PowerHalMgrImpl;->loge(Ljava/lang/String;)V

    .line 300
    .end local v1    # "e":Landroid/os/RemoteException;
    :goto_27
    return v0
.end method
