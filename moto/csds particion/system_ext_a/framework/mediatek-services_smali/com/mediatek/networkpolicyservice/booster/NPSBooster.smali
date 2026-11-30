.class public Lcom/mediatek/networkpolicyservice/booster/NPSBooster;
.super Ljava/lang/Object;
.source "NPSBooster.java"


# static fields
.field private static final FEATURE_STATE_PROPERTY:Ljava/lang/String; = "persist.vendor.jxnps.booster.enabled"

.field private static final TAG:Ljava/lang/String; = "NPSBooster"

.field private static volatile sInstance:Lcom/mediatek/networkpolicyservice/booster/NPSBooster;

.field private static final sNPSBoosterLock:Ljava/lang/Object;


# instance fields
.field private mContext:Landroid/content/Context;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 54
    const/4 v0, 0x0

    sput-object v0, Lcom/mediatek/networkpolicyservice/booster/NPSBooster;->sInstance:Lcom/mediatek/networkpolicyservice/booster/NPSBooster;

    .line 55
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/mediatek/networkpolicyservice/booster/NPSBooster;->sNPSBoosterLock:Ljava/lang/Object;

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;)V
    .registers 3
    .param p1, "context"    # Landroid/content/Context;

    .line 62
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 57
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/mediatek/networkpolicyservice/booster/NPSBooster;->mContext:Landroid/content/Context;

    .line 63
    iput-object p1, p0, Lcom/mediatek/networkpolicyservice/booster/NPSBooster;->mContext:Landroid/content/Context;

    .line 64
    return-void
.end method

.method public static getInstance(Landroid/content/Context;)Lcom/mediatek/networkpolicyservice/booster/NPSBooster;
    .registers 3
    .param p0, "context"    # Landroid/content/Context;

    .line 74
    sget-object v0, Lcom/mediatek/networkpolicyservice/booster/NPSBooster;->sInstance:Lcom/mediatek/networkpolicyservice/booster/NPSBooster;

    if-nez v0, :cond_17

    .line 75
    sget-object v0, Lcom/mediatek/networkpolicyservice/booster/NPSBooster;->sNPSBoosterLock:Ljava/lang/Object;

    monitor-enter v0

    .line 76
    :try_start_7
    sget-object v1, Lcom/mediatek/networkpolicyservice/booster/NPSBooster;->sInstance:Lcom/mediatek/networkpolicyservice/booster/NPSBooster;

    if-nez v1, :cond_12

    .line 77
    new-instance v1, Lcom/mediatek/networkpolicyservice/booster/NPSBooster;

    invoke-direct {v1, p0}, Lcom/mediatek/networkpolicyservice/booster/NPSBooster;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/mediatek/networkpolicyservice/booster/NPSBooster;->sInstance:Lcom/mediatek/networkpolicyservice/booster/NPSBooster;

    .line 79
    :cond_12
    monitor-exit v0

    goto :goto_17

    :catchall_14
    move-exception v1

    monitor-exit v0
    :try_end_16
    .catchall {:try_start_7 .. :try_end_16} :catchall_14

    throw v1

    .line 81
    :cond_17
    :goto_17
    sget-object v0, Lcom/mediatek/networkpolicyservice/booster/NPSBooster;->sInstance:Lcom/mediatek/networkpolicyservice/booster/NPSBooster;

    return-object v0
.end method

.method private static getMethodName(Z)Ljava/lang/String;
    .registers 3
    .param p0, "moreDepth"    # Z

    .line 394
    const/4 v0, 0x3

    .line 401
    .local v0, "layer":I
    const/4 v1, 0x0

    return-object v1
.end method

.method private isBoosterEnabled()Z
    .registers 4

    .line 343
    :try_start_0
    const-string v0, "persist.vendor.jxnps.booster.enabled"

    const-string v1, "1"

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 344
    .local v0, "ret":Ljava/lang/String;
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_19

    .line 345
    const-string v1, "[Booster]: Booster is available"

    invoke-static {v1}, Lcom/mediatek/networkpolicyservice/booster/NPSBooster;->logd(Ljava/lang/String;)V

    .line 346
    return v2

    .line 348
    :cond_19
    const-string v1, "[Booster]: Booster is unavailable"

    invoke-static {v1}, Lcom/mediatek/networkpolicyservice/booster/NPSBooster;->logd(Ljava/lang/String;)V
    :try_end_1e
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_1e} :catch_37
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_1e} :catch_1f

    .end local v0    # "ret":Ljava/lang/String;
    goto :goto_4e

    .line 352
    :catch_1f
    move-exception v0

    .line 354
    .local v0, "e":Ljava/lang/Exception;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "[Booster]: Booster is unavailable, e: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/mediatek/networkpolicyservice/booster/NPSBooster;->loge(Ljava/lang/String;)V

    goto :goto_4f

    .line 350
    .end local v0    # "e":Ljava/lang/Exception;
    :catch_37
    move-exception v0

    .line 351
    .local v0, "e":Ljava/lang/NumberFormatException;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "[Booster]: Booster is unavailable, wrong flags e: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/mediatek/networkpolicyservice/booster/NPSBooster;->loge(Ljava/lang/String;)V

    .line 355
    .end local v0    # "e":Ljava/lang/NumberFormatException;
    :goto_4e
    nop

    .line 356
    :goto_4f
    const/4 v0, 0x0

    return v0
.end method

.method private static logd(Ljava/lang/String;)V
    .registers 3
    .param p0, "message"    # Ljava/lang/String;

    .line 408
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "JXNPS: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v1}, Lcom/mediatek/networkpolicyservice/booster/NPSBooster;->getMethodName(Z)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "NPSBooster"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 409
    return-void
.end method

.method private static loge(Ljava/lang/String;)V
    .registers 3
    .param p0, "message"    # Ljava/lang/String;

    .line 422
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "JXNPS: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v1}, Lcom/mediatek/networkpolicyservice/booster/NPSBooster;->getMethodName(Z)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "NPSBooster"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 423
    return-void
.end method

.method private static loge(ZLjava/lang/String;)V
    .registers 4
    .param p0, "moreDepth"    # Z
    .param p1, "message"    # Ljava/lang/String;

    .line 430
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "JXNPS: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p0}, Lcom/mediatek/networkpolicyservice/booster/NPSBooster;->getMethodName(Z)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "NPSBooster"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 431
    return-void
.end method

.method private static logi(Ljava/lang/String;)V
    .registers 3
    .param p0, "message"    # Ljava/lang/String;

    .line 415
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "JXNPS: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v1}, Lcom/mediatek/networkpolicyservice/booster/NPSBooster;->getMethodName(Z)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "NPSBooster"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 416
    return-void
.end method


# virtual methods
.method public configBoosterByFiveTuple(Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;)Z
    .registers 13
    .param p1, "info"    # Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;

    .line 135
    const-string v0, "netdagent firewall "

    .line 136
    .local v0, "cmd":Ljava/lang/String;
    const/4 v1, 0x0

    .line 137
    .local v1, "srcPort":Ljava/lang/String;
    const/4 v2, 0x0

    .line 138
    .local v2, "dstPort":Ljava/lang/String;
    invoke-virtual {p1}, Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;->getGroup()I

    move-result v3

    .line 139
    .local v3, "group":I
    invoke-virtual {p1}, Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;->getAction()I

    move-result v4

    .line 140
    .local v4, "action":I
    const/4 v5, 0x0

    .line 142
    .local v5, "isClearAll":Z
    invoke-virtual {p1}, Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;->getSrcIp()Ljava/lang/String;

    move-result-object v6

    const/4 v7, 0x0

    if-eqz v6, :cond_30

    invoke-virtual {p1}, Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;->getDstIp()Ljava/lang/String;

    move-result-object v6

    if-eqz v6, :cond_30

    .line 143
    invoke-virtual {p1}, Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;->getSrcIp()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p1}, Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;->getDstIp()Ljava/lang/String;

    move-result-object v8

    .line 144
    invoke-virtual {p1}, Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;->getSrcPort()I

    move-result v9

    invoke-virtual {p1}, Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;->getDstPort()I

    move-result v10

    .line 143
    invoke-static {v6, v8, v9, v10}, Lcom/mediatek/networkpolicyservice/utils/NPSAddress;->isIpPairValid(Ljava/lang/String;Ljava/lang/String;II)Z

    move-result v6

    if-nez v6, :cond_39

    :cond_30
    const/4 v6, 0x6

    if-eq v4, v6, :cond_39

    .line 146
    const-string v6, "[Booster]: invalid parameter, sip/dip/sp/dp"

    invoke-static {v6}, Lcom/mediatek/networkpolicyservice/booster/NPSBooster;->loge(Ljava/lang/String;)V

    .line 147
    return v7

    .line 150
    :cond_39
    const-string v6, " "

    packed-switch v4, :pswitch_data_18c

    .line 166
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

    invoke-static {v6}, Lcom/mediatek/networkpolicyservice/booster/NPSBooster;->loge(Ljava/lang/String;)V

    .line 167
    return v7

    .line 162
    :pswitch_5b
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, "priority_clear_toup_all."

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 163
    const/4 v5, 0x1

    .line 164
    goto :goto_b8

    .line 159
    :pswitch_74
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, "priority_clear_toup."

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 160
    goto :goto_b8

    .line 152
    :pswitch_90
    invoke-direct {p0}, Lcom/mediatek/networkpolicyservice/booster/NPSBooster;->isBoosterEnabled()Z

    move-result v8

    if-nez v8, :cond_9c

    .line 153
    const-string v6, "[Booster]: Add linkinfo, feature disabled"

    invoke-static {v6}, Lcom/mediatek/networkpolicyservice/booster/NPSBooster;->loge(Ljava/lang/String;)V

    .line 154
    return v7

    .line 156
    :cond_9c
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, "priority_set_toup."

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 157
    nop

    .line 170
    :goto_b8
    if-nez v5, :cond_170

    .line 172
    invoke-virtual {p1}, Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;->getSrcPort()I

    move-result v8

    const/4 v9, -0x1

    const-string v10, "none"

    if-ne v8, v9, :cond_c5

    move-object v8, v10

    goto :goto_cd

    :cond_c5
    invoke-virtual {p1}, Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;->getSrcPort()I

    move-result v8

    invoke-static {v8}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v8

    :goto_cd
    move-object v1, v8

    .line 173
    invoke-virtual {p1}, Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;->getDstPort()I

    move-result v8

    if-ne v8, v9, :cond_d6

    move-object v8, v10

    goto :goto_de

    :cond_d6
    invoke-virtual {p1}, Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;->getDstPort()I

    move-result v8

    invoke-static {v8}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v8

    :goto_de
    move-object v2, v8

    .line 174
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {p1}, Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;->getSrcIp()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {p1}, Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;->getDstIp()Ljava/lang/String;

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

    .line 177
    invoke-virtual {p1}, Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;->getProto()I

    move-result v6

    packed-switch v6, :pswitch_data_196

    .line 188
    :pswitch_11b
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "[Booster] unknown protocol: "

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {p1}, Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;->getProto()I

    move-result v8

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lcom/mediatek/networkpolicyservice/booster/NPSBooster;->loge(Ljava/lang/String;)V

    .line 189
    return v7

    .line 182
    :pswitch_136
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "UDP"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 183
    goto :goto_170

    .line 179
    :pswitch_14a
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "TCP"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 180
    goto :goto_170

    .line 185
    :pswitch_15e
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 186
    nop

    .line 193
    :cond_170
    :goto_170
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "[Booster]: 5 tuple cmd: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lcom/mediatek/networkpolicyservice/booster/NPSBooster;->logd(Ljava/lang/String;)V

    .line 194
    invoke-static {v0}, Lcom/mediatek/networkpolicyservice/utils/NPSNetdagentService;->sendNetdagentCommand(Ljava/lang/String;)Z

    move-result v6

    return v6

    nop

    :pswitch_data_18c
    .packed-switch 0x4
        :pswitch_90
        :pswitch_74
        :pswitch_5b
    .end packed-switch

    :pswitch_data_196
    .packed-switch -0x1
        :pswitch_15e
        :pswitch_11b
        :pswitch_14a
        :pswitch_136
    .end packed-switch
.end method

.method public configBoosterByUid(III)Z
    .registers 11
    .param p1, "group"    # I
    .param p2, "action"    # I
    .param p3, "uid"    # I

    .line 93
    const/4 v0, 0x0

    .line 94
    .local v0, "packageName":Ljava/lang/String;
    const-string v1, "netdagent firewall "

    .line 96
    .local v1, "cmd":Ljava/lang/String;
    const-string v2, ", action: "

    const-string v3, ", group: "

    const/4 v4, 0x0

    if-gez p3, :cond_34

    const/4 v5, 0x3

    if-eq p2, v5, :cond_34

    .line 97
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "[Booster]: wrong uid: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/mediatek/networkpolicyservice/booster/NPSBooster;->loge(Ljava/lang/String;)V

    .line 99
    return v4

    .line 101
    :cond_34
    iget-object v5, p0, Lcom/mediatek/networkpolicyservice/booster/NPSBooster;->mContext:Landroid/content/Context;

    invoke-virtual {v5}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v5

    invoke-virtual {v5, p3}, Landroid/content/pm/PackageManager;->getNameForUid(I)Ljava/lang/String;

    move-result-object v0

    .line 103
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "[Booster]: uid: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ", packageName: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/mediatek/networkpolicyservice/booster/NPSBooster;->logd(Ljava/lang/String;)V

    .line 106
    const-string v2, " "

    packed-switch p2, :pswitch_data_fa

    .line 121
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

    invoke-static {v2}, Lcom/mediatek/networkpolicyservice/booster/NPSBooster;->loge(Ljava/lang/String;)V

    .line 122
    return v4

    .line 118
    :pswitch_90
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "priority_clear_uid_all."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 119
    goto :goto_f4

    .line 115
    :pswitch_a8
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "priority_clear_uid."

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 116
    goto :goto_f4

    .line 108
    :pswitch_c8
    invoke-direct {p0}, Lcom/mediatek/networkpolicyservice/booster/NPSBooster;->isBoosterEnabled()Z

    move-result v3

    if-nez v3, :cond_d4

    .line 109
    const-string v2, "[Booster]: Add uid, feature disabled"

    invoke-static {v2}, Lcom/mediatek/networkpolicyservice/booster/NPSBooster;->loge(Ljava/lang/String;)V

    .line 110
    return v4

    .line 112
    :cond_d4
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "priority_set_uid."

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 113
    nop

    .line 125
    :goto_f4
    invoke-static {v1}, Lcom/mediatek/networkpolicyservice/utils/NPSNetdagentService;->sendNetdagentCommand(Ljava/lang/String;)Z

    move-result v2

    return v2

    nop

    :pswitch_data_fa
    .packed-switch 0x1
        :pswitch_c8
        :pswitch_a8
        :pswitch_90
    .end packed-switch
.end method

.method public configBoosterDoExtOperation(Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;)Z
    .registers 17
    .param p1, "info"    # Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;

    .line 239
    const-string v0, "netdagent network"

    const-string v1, "netdagent"

    const-string v2, "netdagent firewall"

    const-string v3, "netdagent throttle"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    .line 241
    .local v0, "cmds":[Ljava/lang/String;
    const/4 v1, 0x0

    .line 242
    .local v1, "baseCmd":Ljava/lang/String;
    const/4 v2, 0x0

    .line 243
    .local v2, "cmd":Ljava/lang/String;
    invoke-virtual/range {p1 .. p1}, Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;->getMoreInfo()[Ljava/lang/String;

    move-result-object v3

    .line 244
    .local v3, "strs":[Ljava/lang/String;
    invoke-virtual/range {p1 .. p1}, Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;->getMoreValue()[I

    move-result-object v4

    .line 246
    .local v4, "cmdClasses":[I
    const/4 v5, 0x0

    if-eqz v4, :cond_1f

    array-length v6, v4

    if-lez v6, :cond_1f

    aget v6, v4, v5

    goto :goto_20

    :cond_1f
    move v6, v5

    .line 247
    .local v6, "cmdClass":I
    :goto_20
    const/4 v7, 0x0

    if-eqz v3, :cond_29

    array-length v8, v3

    if-lez v8, :cond_29

    aget-object v8, v3, v5

    goto :goto_2a

    :cond_29
    move-object v8, v7

    .line 248
    .local v8, "optr":Ljava/lang/String;
    :goto_2a
    if-eqz v3, :cond_32

    array-length v9, v3

    const/4 v10, 0x1

    if-le v9, v10, :cond_32

    aget-object v7, v3, v10

    .line 249
    .local v7, "parm":Ljava/lang/String;
    :cond_32
    invoke-virtual/range {p1 .. p1}, Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;->getGroup()I

    move-result v9

    .line 250
    .local v9, "group":I
    invoke-virtual/range {p1 .. p1}, Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;->getAction()I

    move-result v10

    .line 251
    .local v10, "action":I
    const/4 v11, 0x0

    .line 253
    .local v11, "ret":Z
    invoke-direct {p0}, Lcom/mediatek/networkpolicyservice/booster/NPSBooster;->isBoosterEnabled()Z

    move-result v12

    if-nez v12, :cond_47

    .line 254
    const-string v12, "[Booster]: Extension operation, feature disabled"

    invoke-static {v12}, Lcom/mediatek/networkpolicyservice/booster/NPSBooster;->loge(Ljava/lang/String;)V

    .line 255
    return v5

    .line 258
    :cond_47
    array-length v12, v0

    const-string v13, ", act: "

    if-lt v6, v12, :cond_6b

    .line 259
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "[Booster]: Extension operation, error class: "

    invoke-virtual {v12, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {v12}, Lcom/mediatek/networkpolicyservice/booster/NPSBooster;->loge(Ljava/lang/String;)V

    .line 260
    return v5

    .line 263
    :cond_6b
    aget-object v1, v0, v6

    .line 265
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    const-string v14, "Official String to avoid risk"

    invoke-virtual {v12, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 266
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "[Booster]: Extension operation, group: "

    invoke-virtual {v12, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v12

    const-string v13, ", baseCmd: "

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {v12}, Lcom/mediatek/networkpolicyservice/booster/NPSBooster;->logd(Ljava/lang/String;)V

    .line 269
    const/16 v12, 0x8

    if-ne v10, v12, :cond_10e

    if-eqz v8, :cond_10e

    .line 270
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v12, " "

    invoke-virtual {v5, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v13, "."

    invoke-virtual {v5, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    if-nez v7, :cond_d0

    const-string v12, ""

    goto :goto_e1

    :cond_d0
    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v13, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    :goto_e1
    invoke-virtual {v5, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 271
    invoke-static {v2}, Lcom/mediatek/networkpolicyservice/utils/NPSNetdagentService;->sendNetdagentCommand(Ljava/lang/String;)Z

    move-result v5

    .line 272
    .end local v11    # "ret":Z
    .local v5, "ret":Z
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "[Booster]: Extension operation cmd: "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v12, ", ret: "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v11}, Lcom/mediatek/networkpolicyservice/booster/NPSBooster;->logd(Ljava/lang/String;)V

    .line 277
    return v5

    .line 274
    .end local v5    # "ret":Z
    .restart local v11    # "ret":Z
    :cond_10e
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "[Booster]: not support action("

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v12

    const-string v13, ") for  optr "

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {v12}, Lcom/mediatek/networkpolicyservice/booster/NPSBooster;->loge(Ljava/lang/String;)V

    .line 275
    return v5
.end method

.method public configBoosterRemoveAll(II)Z
    .registers 10
    .param p1, "group"    # I
    .param p2, "action"    # I

    .line 205
    const-string v0, "netdagent firewall "

    .line 206
    .local v0, "baseCmd":Ljava/lang/String;
    const/4 v1, 0x0

    .line 207
    .local v1, "cmd":Ljava/lang/String;
    const/4 v2, 0x0

    .line 208
    .local v2, "retUid":Z
    const/4 v3, 0x0

    .line 210
    .local v3, "retToup":Z
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "[Booster]: remove all, group: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ", action: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/mediatek/networkpolicyservice/booster/NPSBooster;->logd(Ljava/lang/String;)V

    .line 212
    const/4 v4, 0x7

    const/4 v5, 0x0

    if-ne p2, v4, :cond_85

    .line 213
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, "priority_clear_uid_all."

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 214
    invoke-static {v1}, Lcom/mediatek/networkpolicyservice/utils/NPSNetdagentService;->sendNetdagentCommand(Ljava/lang/String;)Z

    move-result v2

    .line 215
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, "priority_clear_toup_all."

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 216
    invoke-static {v1}, Lcom/mediatek/networkpolicyservice/utils/NPSNetdagentService;->sendNetdagentCommand(Ljava/lang/String;)Z

    move-result v3

    .line 217
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "[Booster]: remove all retUid: "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, ", retToup: "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/mediatek/networkpolicyservice/booster/NPSBooster;->logd(Ljava/lang/String;)V

    .line 222
    if-eqz v3, :cond_84

    if-eqz v2, :cond_84

    const/4 v5, 0x1

    :cond_84
    return v5

    .line 219
    :cond_85
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "[Booster]: not support action("

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, ") for remove all"

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/mediatek/networkpolicyservice/booster/NPSBooster;->loge(Ljava/lang/String;)V

    .line 220
    return v5
.end method

.method public getInterfaceHash()Ljava/lang/String;
    .registers 2

    .line 380
    invoke-static {}, Lcom/mediatek/networkpolicyservice/utils/NPSNetdagentService;->getInterfaceHash()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getInterfaceVersion()I
    .registers 2

    .line 366
    invoke-direct {p0}, Lcom/mediatek/networkpolicyservice/booster/NPSBooster;->isBoosterEnabled()Z

    move-result v0

    if-nez v0, :cond_d

    .line 367
    const-string v0, "[Booster]: feature disabled"

    invoke-static {v0}, Lcom/mediatek/networkpolicyservice/booster/NPSBooster;->loge(Ljava/lang/String;)V

    .line 368
    const/4 v0, 0x0

    return v0

    .line 370
    :cond_d
    invoke-static {}, Lcom/mediatek/networkpolicyservice/utils/NPSNetdagentService;->getInterfaceVersion()I

    move-result v0

    return v0
.end method

.method public isFeatureEnabled(Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;)Z
    .registers 5
    .param p1, "info"    # Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;

    .line 322
    invoke-virtual {p1}, Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;->getAction()I

    move-result v0

    .line 324
    .local v0, "action":I
    const/16 v1, 0x9

    if-eq v0, v1, :cond_26

    .line 325
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "[Booster]: Wrong act "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " for query feature status"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/mediatek/networkpolicyservice/booster/NPSBooster;->loge(Ljava/lang/String;)V

    .line 326
    const/4 v1, 0x0

    return v1

    .line 329
    :cond_26
    invoke-direct {p0}, Lcom/mediatek/networkpolicyservice/booster/NPSBooster;->isBoosterEnabled()Z

    move-result v1

    return v1
.end method

.method public setFeatureEnabled(Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;)Z
    .registers 13
    .param p1, "info"    # Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;

    .line 290
    const-string v0, "enable"

    const-string v1, "disable"

    const-string v2, "[Booster]: "

    invoke-virtual {p1}, Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;->getMoreValue()[I

    move-result-object v3

    .line 291
    .local v3, "ops":[I
    invoke-virtual {p1}, Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;->getAction()I

    move-result v4

    .line 293
    .local v4, "action":I
    const-string v5, " for feature switch"

    const-string v6, "[Booster]: Wrong ops "

    const/4 v7, 0x0

    if-eqz v3, :cond_96

    array-length v8, v3

    if-eqz v8, :cond_96

    const/16 v8, 0x9

    if-eq v4, v8, :cond_1e

    goto/16 :goto_96

    .line 298
    :cond_1e
    aget v8, v3, v7

    const/4 v9, 0x1

    if-eq v8, v9, :cond_43

    aget v8, v3, v7

    const/4 v10, -0x1

    if-eq v8, v10, :cond_43

    .line 299
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    aget v1, v3, v7

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/mediatek/networkpolicyservice/booster/NPSBooster;->loge(Ljava/lang/String;)V

    .line 300
    return v7

    .line 303
    :cond_43
    :try_start_43
    const-string v5, "persist.vendor.jxnps.booster.enabled"

    aget v6, v3, v7

    invoke-static {v6}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/os/SystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 304
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    aget v6, v3, v7

    if-ne v6, v9, :cond_5d

    move-object v6, v0

    goto :goto_5e

    :cond_5d
    move-object v6, v1

    :goto_5e
    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " Booster"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcom/mediatek/networkpolicyservice/booster/NPSBooster;->logd(Ljava/lang/String;)V
    :try_end_6f
    .catch Ljava/lang/Exception; {:try_start_43 .. :try_end_6f} :catch_70

    .line 305
    return v9

    .line 306
    :catch_70
    move-exception v5

    .line 308
    .local v5, "e":Ljava/lang/Exception;
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    aget v6, v3, v7

    if-ne v6, v9, :cond_7f

    goto :goto_80

    :cond_7f
    move-object v0, v1

    :goto_80
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " Booster, e: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/mediatek/networkpolicyservice/booster/NPSBooster;->loge(Ljava/lang/String;)V

    .line 310
    .end local v5    # "e":Ljava/lang/Exception;
    return v7

    .line 294
    :cond_96
    :goto_96
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " or act "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/mediatek/networkpolicyservice/booster/NPSBooster;->loge(Ljava/lang/String;)V

    .line 295
    return v7
.end method
