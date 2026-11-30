.class public Lcom/mediatek/powerhalservice/PowerHalMgrServiceImpl;
.super Lcom/mediatek/powerhalmgr/IPowerHalMgr$Stub;
.source "PowerHalMgrServiceImpl.java"


# static fields
.field private static mPerformance:Lcom/mediatek/boostframework/Performance;

.field private static mPowerHalWrap:Lcom/mediatek/powerhalwrapper/PowerHalWrapper;

.field private static mhandle:I


# instance fields
.field private final TAG:Ljava/lang/String;

.field private mContext:Landroid/content/Context;

.field private mPowerHalWifiMonitor:Lcom/mediatek/powerhalservice/PowerHalWifiMonitor;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 73
    const/4 v0, 0x0

    sput-object v0, Lcom/mediatek/powerhalservice/PowerHalMgrServiceImpl;->mPowerHalWrap:Lcom/mediatek/powerhalwrapper/PowerHalWrapper;

    .line 74
    const/4 v0, 0x0

    sput v0, Lcom/mediatek/powerhalservice/PowerHalMgrServiceImpl;->mhandle:I

    .line 75
    new-instance v0, Lcom/mediatek/boostframework/Performance;

    invoke-direct {v0}, Lcom/mediatek/boostframework/Performance;-><init>()V

    sput-object v0, Lcom/mediatek/powerhalservice/PowerHalMgrServiceImpl;->mPerformance:Lcom/mediatek/boostframework/Performance;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 3
    .param p1, "context"    # Landroid/content/Context;

    .line 88
    invoke-direct {p0}, Lcom/mediatek/powerhalmgr/IPowerHalMgr$Stub;-><init>()V

    .line 72
    const-string v0, "PowerHalMgrServiceImpl"

    iput-object v0, p0, Lcom/mediatek/powerhalservice/PowerHalMgrServiceImpl;->TAG:Ljava/lang/String;

    .line 78
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/mediatek/powerhalservice/PowerHalMgrServiceImpl;->mPowerHalWifiMonitor:Lcom/mediatek/powerhalservice/PowerHalWifiMonitor;

    .line 81
    iput-object v0, p0, Lcom/mediatek/powerhalservice/PowerHalMgrServiceImpl;->mContext:Landroid/content/Context;

    .line 89
    invoke-static {}, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->getInstance()Lcom/mediatek/powerhalwrapper/PowerHalWrapper;

    move-result-object v0

    sput-object v0, Lcom/mediatek/powerhalservice/PowerHalMgrServiceImpl;->mPowerHalWrap:Lcom/mediatek/powerhalwrapper/PowerHalWrapper;

    .line 91
    new-instance v0, Lcom/mediatek/powerhalservice/PowerHalWifiMonitor;

    invoke-direct {v0, p1}, Lcom/mediatek/powerhalservice/PowerHalWifiMonitor;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/mediatek/powerhalservice/PowerHalMgrServiceImpl;->mPowerHalWifiMonitor:Lcom/mediatek/powerhalservice/PowerHalWifiMonitor;

    .line 93
    iput-object p1, p0, Lcom/mediatek/powerhalservice/PowerHalMgrServiceImpl;->mContext:Landroid/content/Context;

    .line 94
    return-void
.end method

.method private checkDppPermission()Z
    .registers 3

    .line 161
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    .line 162
    .local v0, "uid":I
    sget-object v1, Lcom/mediatek/powerhalservice/PowerHalMgrServiceImpl;->mPowerHalWrap:Lcom/mediatek/powerhalwrapper/PowerHalWrapper;

    invoke-virtual {v1, v0}, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->getRildCap(I)Z

    move-result v1

    if-nez v1, :cond_13

    .line 163
    const-string v1, "checkDppPermission(), no permission"

    invoke-direct {p0, v1}, Lcom/mediatek/powerhalservice/PowerHalMgrServiceImpl;->logd(Ljava/lang/String;)V

    .line 164
    const/4 v1, 0x0

    return v1

    .line 166
    :cond_13
    const/4 v1, 0x1

    return v1
.end method

.method private configBoosterByFiveTuple(Lcom/mediatek/powerhalmgr/BoosterInfo;)Z
    .registers 13
    .param p1, "info"    # Lcom/mediatek/powerhalmgr/BoosterInfo;

    .line 343
    const/4 v0, 0x0

    .line 344
    .local v0, "data":Ljava/lang/String;
    const/4 v1, 0x0

    .line 345
    .local v1, "srcPort":Ljava/lang/String;
    const/4 v2, 0x0

    .line 346
    .local v2, "dstPort":Ljava/lang/String;
    invoke-virtual {p1}, Lcom/mediatek/powerhalmgr/BoosterInfo;->getGroup()I

    move-result v3

    .line 347
    .local v3, "group":I
    invoke-virtual {p1}, Lcom/mediatek/powerhalmgr/BoosterInfo;->getAction()I

    move-result v4

    .line 348
    .local v4, "action":I
    const/4 v5, 0x0

    .line 350
    .local v5, "isClearAll":Z
    invoke-virtual {p1}, Lcom/mediatek/powerhalmgr/BoosterInfo;->getSrcIp()Ljava/lang/String;

    move-result-object v6

    const/4 v7, 0x0

    if-eqz v6, :cond_2f

    invoke-virtual {p1}, Lcom/mediatek/powerhalmgr/BoosterInfo;->getDstIp()Ljava/lang/String;

    move-result-object v6

    if-eqz v6, :cond_2f

    .line 351
    invoke-virtual {p1}, Lcom/mediatek/powerhalmgr/BoosterInfo;->getSrcIp()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p1}, Lcom/mediatek/powerhalmgr/BoosterInfo;->getDstIp()Ljava/lang/String;

    move-result-object v8

    .line 352
    invoke-virtual {p1}, Lcom/mediatek/powerhalmgr/BoosterInfo;->getSrcPort()I

    move-result v9

    invoke-virtual {p1}, Lcom/mediatek/powerhalmgr/BoosterInfo;->getDstPort()I

    move-result v10

    .line 351
    invoke-static {v6, v8, v9, v10}, Lcom/mediatek/powerhalservice/PowerHalAddressUtils;->isIpPairValid(Ljava/lang/String;Ljava/lang/String;II)Z

    move-result v6

    if-nez v6, :cond_38

    :cond_2f
    const/4 v6, 0x6

    if-eq v4, v6, :cond_38

    .line 354
    const-string v6, "[Booster]: invalid parameter, sip/dip/sp/dp"

    invoke-direct {p0, v6}, Lcom/mediatek/powerhalservice/PowerHalMgrServiceImpl;->loge(Ljava/lang/String;)V

    .line 355
    return v7

    .line 358
    :cond_38
    const-string v6, " "

    packed-switch v4, :pswitch_data_176

    .line 370
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "[Booster]: not support action("

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v8, ") for linkinfo"

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {p0, v6}, Lcom/mediatek/powerhalservice/PowerHalMgrServiceImpl;->loge(Ljava/lang/String;)V

    .line 371
    return v7

    .line 366
    :pswitch_5a
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "LINFOCLEARALL_"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 367
    const/4 v5, 0x1

    .line 368
    goto :goto_9f

    .line 363
    :pswitch_6f
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "LINFOCLEAR_"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 364
    goto :goto_9f

    .line 360
    :pswitch_87
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "LINFOSET_"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 361
    nop

    .line 374
    :goto_9f
    if-nez v5, :cond_157

    .line 376
    invoke-virtual {p1}, Lcom/mediatek/powerhalmgr/BoosterInfo;->getSrcPort()I

    move-result v8

    const/4 v9, -0x1

    const-string v10, "none"

    if-ne v8, v9, :cond_ac

    move-object v8, v10

    goto :goto_b4

    :cond_ac
    invoke-virtual {p1}, Lcom/mediatek/powerhalmgr/BoosterInfo;->getSrcPort()I

    move-result v8

    invoke-static {v8}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v8

    :goto_b4
    move-object v1, v8

    .line 377
    invoke-virtual {p1}, Lcom/mediatek/powerhalmgr/BoosterInfo;->getDstPort()I

    move-result v8

    if-ne v8, v9, :cond_bd

    move-object v8, v10

    goto :goto_c5

    :cond_bd
    invoke-virtual {p1}, Lcom/mediatek/powerhalmgr/BoosterInfo;->getDstPort()I

    move-result v8

    invoke-static {v8}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v8

    :goto_c5
    move-object v2, v8

    .line 378
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {p1}, Lcom/mediatek/powerhalmgr/BoosterInfo;->getSrcIp()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {p1}, Lcom/mediatek/powerhalmgr/BoosterInfo;->getDstIp()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 381
    invoke-virtual {p1}, Lcom/mediatek/powerhalmgr/BoosterInfo;->getProto()I

    move-result v6

    packed-switch v6, :pswitch_data_180

    .line 392
    :pswitch_102
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "[Booster] unknown protocol: "

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {p1}, Lcom/mediatek/powerhalmgr/BoosterInfo;->getProto()I

    move-result v8

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {p0, v6}, Lcom/mediatek/powerhalservice/PowerHalMgrServiceImpl;->loge(Ljava/lang/String;)V

    .line 393
    return v7

    .line 386
    :pswitch_11d
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "UDP"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 387
    goto :goto_157

    .line 383
    :pswitch_131
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "TCP"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 384
    goto :goto_157

    .line 389
    :pswitch_145
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 390
    nop

    .line 397
    :cond_157
    :goto_157
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "[Booster]: 5 tuple cmd: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {p0, v6}, Lcom/mediatek/powerhalservice/PowerHalMgrServiceImpl;->logd(Ljava/lang/String;)V

    .line 398
    sget-object v6, Lcom/mediatek/powerhalservice/PowerHalMgrServiceImpl;->mPowerHalWrap:Lcom/mediatek/powerhalwrapper/PowerHalWrapper;

    const/16 v7, 0x12

    invoke-virtual {v6, v7, v0}, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->setSysInfoAsync(ILjava/lang/String;)V

    .line 399
    const/4 v6, 0x1

    return v6

    :pswitch_data_176
    .packed-switch 0x4
        :pswitch_87
        :pswitch_6f
        :pswitch_5a
    .end packed-switch

    :pswitch_data_180
    .packed-switch -0x1
        :pswitch_145
        :pswitch_102
        :pswitch_131
        :pswitch_11d
    .end packed-switch
.end method

.method private configBoosterByUid(III)Z
    .registers 10
    .param p1, "group"    # I
    .param p2, "action"    # I
    .param p3, "uid"    # I

    .line 307
    const/4 v0, 0x0

    .line 309
    .local v0, "packageName":Ljava/lang/String;
    const/4 v1, 0x0

    const-string v2, ", action: "

    const-string v3, ", group: "

    if-gez p3, :cond_32

    const/4 v4, 0x3

    if-eq p2, v4, :cond_32

    .line 310
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "[Booster]: wrong uid: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/mediatek/powerhalservice/PowerHalMgrServiceImpl;->loge(Ljava/lang/String;)V

    .line 311
    return v1

    .line 313
    :cond_32
    iget-object v4, p0, Lcom/mediatek/powerhalservice/PowerHalMgrServiceImpl;->mContext:Landroid/content/Context;

    invoke-virtual {v4}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v4

    invoke-virtual {v4, p3}, Landroid/content/pm/PackageManager;->getNameForUid(I)Ljava/lang/String;

    move-result-object v0

    .line 315
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "[Booster]: uid: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ", packageName: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/mediatek/powerhalservice/PowerHalMgrServiceImpl;->logd(Ljava/lang/String;)V

    .line 318
    const-string v2, " "

    packed-switch p2, :pswitch_data_e4

    .line 329
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "[Booster]: not support action("

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ") for UID"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/mediatek/powerhalservice/PowerHalMgrServiceImpl;->loge(Ljava/lang/String;)V

    .line 330
    return v1

    .line 326
    :pswitch_8e
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "UIDCLEARALL_"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 327
    .local v1, "data":Ljava/lang/String;
    goto :goto_da

    .line 323
    .end local v1    # "data":Ljava/lang/String;
    :pswitch_a2
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "UIDCLEAR_"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 324
    .restart local v1    # "data":Ljava/lang/String;
    goto :goto_da

    .line 320
    .end local v1    # "data":Ljava/lang/String;
    :pswitch_be
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "UIDSET_"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 321
    .restart local v1    # "data":Ljava/lang/String;
    nop

    .line 333
    :goto_da
    sget-object v2, Lcom/mediatek/powerhalservice/PowerHalMgrServiceImpl;->mPowerHalWrap:Lcom/mediatek/powerhalwrapper/PowerHalWrapper;

    const/16 v3, 0x12

    invoke-virtual {v2, v3, v1}, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->setSysInfoAsync(ILjava/lang/String;)V

    .line 334
    const/4 v2, 0x1

    return v2

    nop

    :pswitch_data_e4
    .packed-switch 0x1
        :pswitch_be
        :pswitch_a2
        :pswitch_8e
    .end packed-switch
.end method

.method private configBoosterRemoveAll(II)Z
    .registers 6
    .param p1, "group"    # I
    .param p2, "action"    # I

    .line 409
    const/4 v0, 0x0

    .line 411
    .local v0, "data":Ljava/lang/String;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "[Booster]: remove all, group: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", action: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/mediatek/powerhalservice/PowerHalMgrServiceImpl;->logd(Ljava/lang/String;)V

    .line 413
    const/4 v1, 0x7

    if-ne p2, v1, :cond_40

    .line 414
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "REMOVEALL_"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 415
    sget-object v1, Lcom/mediatek/powerhalservice/PowerHalMgrServiceImpl;->mPowerHalWrap:Lcom/mediatek/powerhalwrapper/PowerHalWrapper;

    const/16 v2, 0x12

    invoke-virtual {v1, v2, v0}, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->setSysInfoAsync(ILjava/lang/String;)V

    .line 420
    const/4 v1, 0x1

    return v1

    .line 417
    :cond_40
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "[Booster]: not support action("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ") for remove all"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/mediatek/powerhalservice/PowerHalMgrServiceImpl;->loge(Ljava/lang/String;)V

    .line 418
    const/4 v1, 0x0

    return v1
.end method

.method private log(Ljava/lang/String;)V
    .registers 4
    .param p1, "info"    # Ljava/lang/String;

    .line 511
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "PowerHalMgrServiceImpl"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 512
    return-void
.end method

.method private logd(Ljava/lang/String;)V
    .registers 4
    .param p1, "info"    # Ljava/lang/String;

    .line 515
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "PowerHalMgrServiceImpl"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 516
    return-void
.end method

.method private loge(Ljava/lang/String;)V
    .registers 4
    .param p1, "info"    # Ljava/lang/String;

    .line 519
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

    const-string v1, "PowerHalMgrServiceImpl"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 520
    return-void
.end method


# virtual methods
.method public UpdateManagementPkt(ILjava/lang/String;)V
    .registers 4
    .param p1, "type"    # I
    .param p2, "packet"    # Ljava/lang/String;

    .line 148
    sget-object v0, Lcom/mediatek/powerhalservice/PowerHalMgrServiceImpl;->mPowerHalWrap:Lcom/mediatek/powerhalwrapper/PowerHalWrapper;

    invoke-virtual {v0, p1, p2}, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->UpdateManagementPkt(ILjava/lang/String;)V

    .line 149
    return-void
.end method

.method public configBoosterInfo(Lcom/mediatek/powerhalmgr/BoosterInfo;)Z
    .registers 9
    .param p1, "info"    # Lcom/mediatek/powerhalmgr/BoosterInfo;

    .line 430
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    .line 431
    .local v0, "callingUid":I
    iget-object v1, p0, Lcom/mediatek/powerhalservice/PowerHalMgrServiceImpl;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/content/pm/PackageManager;->getNameForUid(I)Ljava/lang/String;

    move-result-object v1

    .line 432
    .local v1, "packageName":Ljava/lang/String;
    const/4 v2, -0x1

    .line 433
    .local v2, "group":I
    const/4 v3, -0x1

    .line 434
    .local v3, "action":I
    const/4 v4, 0x0

    .line 436
    .local v4, "ret":Z
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "[Booster]: callingUid: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ", callingPktName: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {p0, v5}, Lcom/mediatek/powerhalservice/PowerHalMgrServiceImpl;->logd(Ljava/lang/String;)V

    .line 438
    if-nez p1, :cond_39

    .line 439
    const-string v5, "[Booster]: info: null"

    invoke-direct {p0, v5}, Lcom/mediatek/powerhalservice/PowerHalMgrServiceImpl;->loge(Ljava/lang/String;)V

    .line 440
    return v4

    .line 443
    :cond_39
    invoke-virtual {p1}, Lcom/mediatek/powerhalmgr/BoosterInfo;->getGroup()I

    move-result v2

    .line 444
    invoke-virtual {p1}, Lcom/mediatek/powerhalmgr/BoosterInfo;->getAction()I

    move-result v3

    .line 446
    sget v5, Lcom/mediatek/powerhalmgr/BoosterInfo;->BOOSTER_GROUP_BASE:I

    if-le v2, v5, :cond_77

    if-gtz v3, :cond_48

    goto :goto_77

    .line 451
    :cond_48
    packed-switch v3, :pswitch_data_98

    .line 466
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "[Booster]: not support action: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {p0, v5}, Lcom/mediatek/powerhalservice/PowerHalMgrServiceImpl;->loge(Ljava/lang/String;)V

    .line 467
    const/4 v4, 0x0

    goto :goto_76

    .line 463
    :pswitch_63
    invoke-direct {p0, v2, v3}, Lcom/mediatek/powerhalservice/PowerHalMgrServiceImpl;->configBoosterRemoveAll(II)Z

    move-result v4

    .line 464
    goto :goto_76

    .line 460
    :pswitch_68
    invoke-direct {p0, p1}, Lcom/mediatek/powerhalservice/PowerHalMgrServiceImpl;->configBoosterByFiveTuple(Lcom/mediatek/powerhalmgr/BoosterInfo;)Z

    move-result v4

    .line 461
    goto :goto_76

    .line 455
    :pswitch_6d
    invoke-virtual {p1}, Lcom/mediatek/powerhalmgr/BoosterInfo;->getUid()I

    move-result v5

    invoke-direct {p0, v2, v3, v5}, Lcom/mediatek/powerhalservice/PowerHalMgrServiceImpl;->configBoosterByUid(III)Z

    move-result v4

    .line 456
    nop

    .line 469
    :goto_76
    return v4

    .line 447
    :cond_77
    :goto_77
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "[Booster]: group: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ", action: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {p0, v5}, Lcom/mediatek/powerhalservice/PowerHalMgrServiceImpl;->loge(Ljava/lang/String;)V

    .line 448
    return v4

    :pswitch_data_98
    .packed-switch 0x1
        :pswitch_6d
        :pswitch_6d
        :pswitch_6d
        :pswitch_68
        :pswitch_68
        :pswitch_68
        :pswitch_63
    .end packed-switch
.end method

.method public flushPriorityRules(I)Z
    .registers 6
    .param p1, "type"    # I

    .line 276
    const/4 v0, 0x1

    .line 278
    .local v0, "ret":Z
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "flushPriorityRules:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/mediatek/powerhalservice/PowerHalMgrServiceImpl;->log(Ljava/lang/String;)V

    .line 280
    const/4 v1, 0x1

    const/16 v2, 0x11

    if-ne p1, v1, :cond_24

    .line 281
    const-string v1, "UID"

    .line 282
    .local v1, "data":Ljava/lang/String;
    sget-object v3, Lcom/mediatek/powerhalservice/PowerHalMgrServiceImpl;->mPowerHalWrap:Lcom/mediatek/powerhalwrapper/PowerHalWrapper;

    invoke-virtual {v3, v2, v1}, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->setSysInfoAsync(ILjava/lang/String;)V

    goto :goto_51

    .line 284
    .end local v1    # "data":Ljava/lang/String;
    :cond_24
    const/4 v1, 0x2

    if-ne p1, v1, :cond_2f

    .line 285
    const-string v1, "LINKINFO"

    .line 286
    .restart local v1    # "data":Ljava/lang/String;
    sget-object v3, Lcom/mediatek/powerhalservice/PowerHalMgrServiceImpl;->mPowerHalWrap:Lcom/mediatek/powerhalwrapper/PowerHalWrapper;

    invoke-virtual {v3, v2, v1}, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->setSysInfoAsync(ILjava/lang/String;)V

    goto :goto_51

    .line 287
    .end local v1    # "data":Ljava/lang/String;
    :cond_2f
    const/4 v1, 0x3

    if-ne p1, v1, :cond_3a

    .line 288
    const-string v1, "ALL"

    .line 289
    .restart local v1    # "data":Ljava/lang/String;
    sget-object v3, Lcom/mediatek/powerhalservice/PowerHalMgrServiceImpl;->mPowerHalWrap:Lcom/mediatek/powerhalwrapper/PowerHalWrapper;

    invoke-virtual {v3, v2, v1}, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->setSysInfoAsync(ILjava/lang/String;)V

    goto :goto_51

    .line 291
    .end local v1    # "data":Ljava/lang/String;
    :cond_3a
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "[flushPriorityRules] unknown type:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/mediatek/powerhalservice/PowerHalMgrServiceImpl;->loge(Ljava/lang/String;)V

    .line 292
    const/4 v0, 0x0

    .line 294
    :goto_51
    return v0
.end method

.method public getCpuCap()V
    .registers 2

    .line 132
    const-string v0, "getCpuCap not supported"

    invoke-direct {p0, v0}, Lcom/mediatek/powerhalservice/PowerHalMgrServiceImpl;->loge(Ljava/lang/String;)V

    .line 133
    return-void
.end method

.method public getCpuRTInfo()V
    .registers 2

    .line 144
    const-string v0, "getCpuRTInfo not supported"

    invoke-direct {p0, v0}, Lcom/mediatek/powerhalservice/PowerHalMgrServiceImpl;->loge(Ljava/lang/String;)V

    .line 145
    return-void
.end method

.method public getGpuCap()V
    .registers 2

    .line 136
    const-string v0, "getGpuCap not supported"

    invoke-direct {p0, v0}, Lcom/mediatek/powerhalservice/PowerHalMgrServiceImpl;->loge(Ljava/lang/String;)V

    .line 137
    return-void
.end method

.method public getGpuRTInfo()V
    .registers 2

    .line 140
    const-string v0, "getGpuRTInfo not supported"

    invoke-direct {p0, v0}, Lcom/mediatek/powerhalservice/PowerHalMgrServiceImpl;->loge(Ljava/lang/String;)V

    .line 141
    return-void
.end method

.method public isDupPacketPredictionStarted()Z
    .registers 2

    .line 181
    const-string v0, "isDupPacketPredictionStarted not supported"

    invoke-direct {p0, v0}, Lcom/mediatek/powerhalservice/PowerHalMgrServiceImpl;->loge(Ljava/lang/String;)V

    .line 182
    const/4 v0, 0x0

    return v0
.end method

.method public mtkCusPowerHint(II)V
    .registers 4
    .param p1, "hint"    # I
    .param p2, "data"    # I

    .line 128
    sget-object v0, Lcom/mediatek/powerhalservice/PowerHalMgrServiceImpl;->mPowerHalWrap:Lcom/mediatek/powerhalwrapper/PowerHalWrapper;

    invoke-virtual {v0, p1, p2}, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->mtkCusPowerHint(II)V

    .line 129
    return-void
.end method

.method public mtkPowerHint(II)V
    .registers 4
    .param p1, "hint"    # I
    .param p2, "data"    # I

    .line 124
    sget-object v0, Lcom/mediatek/powerhalservice/PowerHalMgrServiceImpl;->mPowerHalWrap:Lcom/mediatek/powerhalwrapper/PowerHalWrapper;

    invoke-virtual {v0, p1, p2}, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->mtkPowerHint(II)V

    .line 125
    return-void
.end method

.method public perfCusLockHint(II)I
    .registers 4
    .param p1, "hint"    # I
    .param p2, "duration"    # I

    .line 502
    sget-object v0, Lcom/mediatek/powerhalservice/PowerHalMgrServiceImpl;->mPowerHalWrap:Lcom/mediatek/powerhalwrapper/PowerHalWrapper;

    invoke-virtual {v0, p1, p2}, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->perfCusLockHint(II)I

    move-result v0

    return v0
.end method

.method public perfLockAcquire(II[I)I
    .registers 7
    .param p1, "handle"    # I
    .param p2, "duration"    # I
    .param p3, "list"    # [I

    .line 476
    array-length v0, p3

    rem-int/lit8 v0, v0, 0x2

    if-eqz v0, :cond_7

    .line 477
    const/4 v0, -0x1

    return v0

    .line 485
    :cond_7
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "perfLockAcquire hdl:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " dur:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " len:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    array-length v1, p3

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/mediatek/powerhalservice/PowerHalMgrServiceImpl;->logd(Ljava/lang/String;)V

    .line 486
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_33
    array-length v1, p3

    if-ge v0, v1, :cond_6d

    .line 487
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "perfLockAcquire "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " id:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    aget v2, p3, v0

    .line 488
    invoke-static {v2}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " value:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    add-int/lit8 v2, v0, 0x1

    aget v2, p3, v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 487
    invoke-direct {p0, v1}, Lcom/mediatek/powerhalservice/PowerHalMgrServiceImpl;->logd(Ljava/lang/String;)V

    .line 486
    add-int/lit8 v0, v0, 0x2

    goto :goto_33

    .line 490
    :cond_6d
    sget-object v1, Lcom/mediatek/powerhalservice/PowerHalMgrServiceImpl;->mPowerHalWrap:Lcom/mediatek/powerhalwrapper/PowerHalWrapper;

    invoke-virtual {v1, p1, p2, p3}, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->perfLockAcquire(II[I)I

    move-result v1

    return v1
.end method

.method public perfLockRelease(I)V
    .registers 3
    .param p1, "handle"    # I

    .line 494
    sget-object v0, Lcom/mediatek/powerhalservice/PowerHalMgrServiceImpl;->mPowerHalWrap:Lcom/mediatek/powerhalwrapper/PowerHalWrapper;

    invoke-virtual {v0, p1}, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->perfLockRelease(I)V

    .line 495
    return-void
.end method

.method public querySysInfo(II)I
    .registers 4
    .param p1, "cmd"    # I
    .param p2, "param"    # I

    .line 498
    sget-object v0, Lcom/mediatek/powerhalservice/PowerHalMgrServiceImpl;->mPowerHalWrap:Lcom/mediatek/powerhalwrapper/PowerHalWrapper;

    invoke-virtual {v0, p1, p2}, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->querySysInfo(II)I

    move-result v0

    return v0
.end method

.method public registerDuplicatePacketPredictionEvent(Landroid/os/IRemoteCallback;)Z
    .registers 3
    .param p1, "listener"    # Landroid/os/IRemoteCallback;

    .line 186
    const-string v0, "registerDuplicatePacketPredictionEvent not supported"

    invoke-direct {p0, v0}, Lcom/mediatek/powerhalservice/PowerHalMgrServiceImpl;->loge(Ljava/lang/String;)V

    .line 187
    const/4 v0, 0x0

    return v0
.end method

.method public scnConfig(IIIIII)V
    .registers 8
    .param p1, "handle"    # I
    .param p2, "cmd"    # I
    .param p3, "param_1"    # I
    .param p4, "param_2"    # I
    .param p5, "param_3"    # I
    .param p6, "param_4"    # I

    .line 103
    const-string v0, "scnConfig not supported"

    invoke-direct {p0, v0}, Lcom/mediatek/powerhalservice/PowerHalMgrServiceImpl;->loge(Ljava/lang/String;)V

    .line 104
    return-void
.end method

.method public scnDisable(I)V
    .registers 3
    .param p1, "handle"    # I

    .line 115
    const-string v0, "scnDisable not supported"

    invoke-direct {p0, v0}, Lcom/mediatek/powerhalservice/PowerHalMgrServiceImpl;->loge(Ljava/lang/String;)V

    .line 116
    return-void
.end method

.method public scnEnable(II)V
    .registers 4
    .param p1, "handle"    # I
    .param p2, "timeout"    # I

    .line 111
    const-string v0, "scnEnable not supported"

    invoke-direct {p0, v0}, Lcom/mediatek/powerhalservice/PowerHalMgrServiceImpl;->loge(Ljava/lang/String;)V

    .line 112
    return-void
.end method

.method public scnReg()I
    .registers 2

    .line 97
    const-string v0, "scnReg not supported"

    invoke-direct {p0, v0}, Lcom/mediatek/powerhalservice/PowerHalMgrServiceImpl;->loge(Ljava/lang/String;)V

    .line 98
    const/4 v0, 0x0

    return v0
.end method

.method public scnUltraCfg(IIIIII)V
    .registers 8
    .param p1, "handle"    # I
    .param p2, "ultracmd"    # I
    .param p3, "param_1"    # I
    .param p4, "param_2"    # I
    .param p5, "param_3"    # I
    .param p6, "param_4"    # I

    .line 120
    const-string v0, "scnUltraCfg not supported"

    invoke-direct {p0, v0}, Lcom/mediatek/powerhalservice/PowerHalMgrServiceImpl;->loge(Ljava/lang/String;)V

    .line 121
    return-void
.end method

.method public scnUnreg(I)V
    .registers 3
    .param p1, "handle"    # I

    .line 107
    const-string v0, "scnUnreg not supported"

    invoke-direct {p0, v0}, Lcom/mediatek/powerhalservice/PowerHalMgrServiceImpl;->loge(Ljava/lang/String;)V

    .line 108
    return-void
.end method

.method public setForegroundSports()V
    .registers 2

    .line 152
    const-string v0, "setForegroundSports not supported"

    invoke-direct {p0, v0}, Lcom/mediatek/powerhalservice/PowerHalMgrServiceImpl;->loge(Ljava/lang/String;)V

    .line 153
    return-void
.end method

.method public setPredictInfo(Ljava/lang/String;I)V
    .registers 6
    .param p1, "pack_name"    # Ljava/lang/String;
    .param p2, "uid"    # I

    .line 201
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 202
    .local v0, "data":Ljava/lang/String;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setPredictInfo:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/mediatek/powerhalservice/PowerHalMgrServiceImpl;->logd(Ljava/lang/String;)V

    .line 203
    sget-object v1, Lcom/mediatek/powerhalservice/PowerHalMgrServiceImpl;->mPowerHalWrap:Lcom/mediatek/powerhalwrapper/PowerHalWrapper;

    const/4 v2, 0x7

    invoke-virtual {v1, v2, v0}, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->setSysInfoAsync(ILjava/lang/String;)V

    .line 204
    return-void
.end method

.method public setPriorityByLinkinfo(ILcom/mediatek/powerhalmgr/DupLinkInfo;)Z
    .registers 14
    .param p1, "action"    # I
    .param p2, "linkinfo"    # Lcom/mediatek/powerhalmgr/DupLinkInfo;

    .line 228
    const/4 v0, 0x0

    if-nez p2, :cond_4

    .line 229
    return v0

    .line 232
    :cond_4
    invoke-virtual {p2}, Lcom/mediatek/powerhalmgr/DupLinkInfo;->getSrcIp()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2}, Lcom/mediatek/powerhalmgr/DupLinkInfo;->getDstIp()Ljava/lang/String;

    move-result-object v2

    .line 233
    invoke-virtual {p2}, Lcom/mediatek/powerhalmgr/DupLinkInfo;->getSrcPort()I

    move-result v3

    invoke-virtual {p2}, Lcom/mediatek/powerhalmgr/DupLinkInfo;->getDstPort()I

    move-result v4

    .line 232
    invoke-static {v1, v2, v3, v4}, Lcom/mediatek/powerhalservice/PowerHalAddressUtils;->isIpPairValid(Ljava/lang/String;Ljava/lang/String;II)Z

    move-result v1

    if-nez v1, :cond_20

    .line 234
    const-string v1, "[setPriorityByLinkinfo] invalide input paremeters"

    invoke-direct {p0, v1}, Lcom/mediatek/powerhalservice/PowerHalMgrServiceImpl;->loge(Ljava/lang/String;)V

    .line 235
    return v0

    .line 239
    :cond_20
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 240
    .local v1, "sb":Ljava/lang/StringBuilder;
    const/4 v2, 0x2

    const/4 v3, 0x1

    if-ne p1, v3, :cond_2f

    .line 241
    const-string v4, "SET "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_36

    .line 242
    :cond_2f
    if-ne p1, v2, :cond_119

    .line 243
    const-string v4, "CLEAR "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 249
    :goto_36
    invoke-virtual {p2}, Lcom/mediatek/powerhalmgr/DupLinkInfo;->getSrcPort()I

    move-result v4

    const-string v5, "none"

    const/4 v6, -0x1

    if-ne v4, v6, :cond_41

    move-object v4, v5

    goto :goto_49

    .line 250
    :cond_41
    invoke-virtual {p2}, Lcom/mediatek/powerhalmgr/DupLinkInfo;->getSrcPort()I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v4

    :goto_49
    nop

    .line 251
    .local v4, "strSrcPort":Ljava/lang/String;
    invoke-virtual {p2}, Lcom/mediatek/powerhalmgr/DupLinkInfo;->getDstPort()I

    move-result v7

    if-ne v7, v6, :cond_52

    move-object v7, v5

    goto :goto_5a

    .line 252
    :cond_52
    invoke-virtual {p2}, Lcom/mediatek/powerhalmgr/DupLinkInfo;->getDstPort()I

    move-result v7

    invoke-static {v7}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v7

    :goto_5a
    nop

    .line 253
    .local v7, "dstSrcPort":Ljava/lang/String;
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2}, Lcom/mediatek/powerhalmgr/DupLinkInfo;->getSrcIp()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, " "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    .line 254
    invoke-virtual {p2}, Lcom/mediatek/powerhalmgr/DupLinkInfo;->getDstIp()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 255
    .local v8, "data":Ljava/lang/String;
    invoke-virtual {p2}, Lcom/mediatek/powerhalmgr/DupLinkInfo;->getProto()I

    move-result v9

    if-ne v9, v3, :cond_a8

    .line 256
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "TCP"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .end local v8    # "data":Ljava/lang/String;
    .local v0, "data":Ljava/lang/String;
    goto :goto_d9

    .line 257
    .end local v0    # "data":Ljava/lang/String;
    .restart local v8    # "data":Ljava/lang/String;
    :cond_a8
    invoke-virtual {p2}, Lcom/mediatek/powerhalmgr/DupLinkInfo;->getProto()I

    move-result v9

    if-ne v9, v2, :cond_c2

    .line 258
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "UDP"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .end local v8    # "data":Ljava/lang/String;
    .restart local v0    # "data":Ljava/lang/String;
    goto :goto_d9

    .line 259
    .end local v0    # "data":Ljava/lang/String;
    .restart local v8    # "data":Ljava/lang/String;
    :cond_c2
    invoke-virtual {p2}, Lcom/mediatek/powerhalmgr/DupLinkInfo;->getProto()I

    move-result v2

    if-ne v2, v6, :cond_fe

    .line 260
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 265
    .end local v8    # "data":Ljava/lang/String;
    .restart local v0    # "data":Ljava/lang/String;
    :goto_d9
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 266
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 267
    .local v2, "Linkcmd":Ljava/lang/String;
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "setPriorityByLinkinfo:"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {p0, v5}, Lcom/mediatek/powerhalservice/PowerHalMgrServiceImpl;->log(Ljava/lang/String;)V

    .line 268
    sget-object v5, Lcom/mediatek/powerhalservice/PowerHalMgrServiceImpl;->mPowerHalWrap:Lcom/mediatek/powerhalwrapper/PowerHalWrapper;

    const/16 v6, 0x10

    invoke-virtual {v5, v6, v2}, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->setSysInfoAsync(ILjava/lang/String;)V

    .line 269
    return v3

    .line 262
    .end local v0    # "data":Ljava/lang/String;
    .end local v2    # "Linkcmd":Ljava/lang/String;
    .restart local v8    # "data":Ljava/lang/String;
    :cond_fe
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "[setPriorityByLinkinfo] unknown protocol:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {p2}, Lcom/mediatek/powerhalmgr/DupLinkInfo;->getProto()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/mediatek/powerhalservice/PowerHalMgrServiceImpl;->loge(Ljava/lang/String;)V

    .line 263
    return v0

    .line 245
    .end local v4    # "strSrcPort":Ljava/lang/String;
    .end local v7    # "dstSrcPort":Ljava/lang/String;
    .end local v8    # "data":Ljava/lang/String;
    :cond_119
    const-string v2, "[setPriorityByLinkinfo] invalide action"

    invoke-direct {p0, v2}, Lcom/mediatek/powerhalservice/PowerHalMgrServiceImpl;->loge(Ljava/lang/String;)V

    .line 246
    return v0
.end method

.method public setPriorityByUid(II)Z
    .registers 7
    .param p1, "action"    # I
    .param p2, "uid"    # I

    .line 209
    const/4 v0, 0x1

    .line 211
    .local v0, "ret":Z
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setPriorityByUid:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/mediatek/powerhalservice/PowerHalMgrServiceImpl;->log(Ljava/lang/String;)V

    .line 212
    const/4 v1, 0x1

    const/16 v2, 0xf

    if-ne p1, v1, :cond_39

    .line 213
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "SET "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 214
    .local v1, "data":Ljava/lang/String;
    sget-object v3, Lcom/mediatek/powerhalservice/PowerHalMgrServiceImpl;->mPowerHalWrap:Lcom/mediatek/powerhalwrapper/PowerHalWrapper;

    invoke-virtual {v3, v2, v1}, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->setSysInfoAsync(ILjava/lang/String;)V

    goto :goto_6c

    .line 216
    .end local v1    # "data":Ljava/lang/String;
    :cond_39
    const/4 v1, 0x2

    if-ne p1, v1, :cond_55

    .line 217
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "CLEAR "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 218
    .restart local v1    # "data":Ljava/lang/String;
    sget-object v3, Lcom/mediatek/powerhalservice/PowerHalMgrServiceImpl;->mPowerHalWrap:Lcom/mediatek/powerhalwrapper/PowerHalWrapper;

    invoke-virtual {v3, v2, v1}, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->setSysInfoAsync(ILjava/lang/String;)V

    goto :goto_6c

    .line 220
    .end local v1    # "data":Ljava/lang/String;
    :cond_55
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "[setPriorityByLinkinfo] invalide action"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/mediatek/powerhalservice/PowerHalMgrServiceImpl;->loge(Ljava/lang/String;)V

    .line 221
    const/4 v0, 0x0

    .line 223
    :goto_6c
    return v0
.end method

.method public setSysInfo(ILjava/lang/String;)V
    .registers 4
    .param p1, "type"    # I
    .param p2, "data"    # Ljava/lang/String;

    .line 156
    const-string v0, "setSysInfo not supported"

    invoke-direct {p0, v0}, Lcom/mediatek/powerhalservice/PowerHalMgrServiceImpl;->loge(Ljava/lang/String;)V

    .line 157
    return-void
.end method

.method public setSysInfoSync(ILjava/lang/String;)I
    .registers 4
    .param p1, "type"    # I
    .param p2, "data"    # Ljava/lang/String;

    .line 506
    const-string v0, "setSysInfoSync not supported"

    invoke-direct {p0, v0}, Lcom/mediatek/powerhalservice/PowerHalMgrServiceImpl;->loge(Ljava/lang/String;)V

    .line 507
    const/4 v0, 0x0

    return v0
.end method

.method public startDuplicatePacketPrediction()Z
    .registers 2

    .line 171
    const-string v0, "startDuplicatePacketPrediction not supported"

    invoke-direct {p0, v0}, Lcom/mediatek/powerhalservice/PowerHalMgrServiceImpl;->loge(Ljava/lang/String;)V

    .line 172
    const/4 v0, 0x0

    return v0
.end method

.method public stopDuplicatePacketPrediction()Z
    .registers 2

    .line 176
    const-string v0, "stopDuplicatePacketPrediction not supported"

    invoke-direct {p0, v0}, Lcom/mediatek/powerhalservice/PowerHalMgrServiceImpl;->loge(Ljava/lang/String;)V

    .line 177
    const/4 v0, 0x0

    return v0
.end method

.method public unregisterDuplicatePacketPredictionEvent(Landroid/os/IRemoteCallback;)Z
    .registers 3
    .param p1, "listener"    # Landroid/os/IRemoteCallback;

    .line 191
    const-string v0, "unregisterDuplicatePacketPredictionEvent not supported"

    invoke-direct {p0, v0}, Lcom/mediatek/powerhalservice/PowerHalMgrServiceImpl;->loge(Ljava/lang/String;)V

    .line 192
    const/4 v0, 0x0

    return v0
.end method

.method public updateMultiDuplicatePacketLink([Lcom/mediatek/powerhalmgr/DupLinkInfo;)Z
    .registers 3
    .param p1, "linkList"    # [Lcom/mediatek/powerhalmgr/DupLinkInfo;

    .line 196
    const-string v0, "updateMultiDuplicatePacketLink not supported"

    invoke-direct {p0, v0}, Lcom/mediatek/powerhalservice/PowerHalMgrServiceImpl;->loge(Ljava/lang/String;)V

    .line 197
    const/4 v0, 0x0

    return v0
.end method
