.class public Lcom/mediatek/networkpolicyservice/NetworkPolicyServiceImpl;
.super Lcom/mediatek/networkpolicymanager/INetworkPolicyService$Stub;
.source "NetworkPolicyServiceImpl.java"


# static fields
.field public static final JXNPS_APK_BOOSTER:Ljava/lang/String; = "JXNPS_APK_BOOSTER"

.field public static final JXNPS_FAST_SWITCH:Ljava/lang/String; = "JXNPS_FAST_SWITCH"

.field private static final TAG:Ljava/lang/String; = "NetworkPolicyServiceImpl"


# instance fields
.field private mContext:Landroid/content/Context;


# direct methods
.method static bridge synthetic -$$Nest$fgetmContext(Lcom/mediatek/networkpolicyservice/NetworkPolicyServiceImpl;)Landroid/content/Context;
    .registers 1

    iget-object p0, p0, Lcom/mediatek/networkpolicyservice/NetworkPolicyServiceImpl;->mContext:Landroid/content/Context;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$smlogd(Ljava/lang/String;)V
    .registers 1

    invoke-static {p0}, Lcom/mediatek/networkpolicyservice/NetworkPolicyServiceImpl;->logd(Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 3
    .param p1, "context"    # Landroid/content/Context;

    .line 64
    invoke-direct {p0}, Lcom/mediatek/networkpolicymanager/INetworkPolicyService$Stub;-><init>()V

    .line 58
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/mediatek/networkpolicyservice/NetworkPolicyServiceImpl;->mContext:Landroid/content/Context;

    .line 65
    iput-object p1, p0, Lcom/mediatek/networkpolicyservice/NetworkPolicyServiceImpl;->mContext:Landroid/content/Context;

    .line 66
    invoke-static {}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->init()V

    .line 68
    return-void
.end method

.method private static getMethodName(Z)Ljava/lang/String;
    .registers 3
    .param p0, "moreDepth"    # Z

    .line 399
    const/4 v0, 0x3

    .line 406
    .local v0, "layer":I
    const/4 v1, 0x0

    return-object v1
.end method

.method private isValid(Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;)Z
    .registers 6
    .param p1, "info"    # Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;

    .line 375
    const/4 v0, 0x0

    const/4 v1, 0x1

    if-nez p1, :cond_20

    .line 376
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "[FastSwitch]: info is null: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    if-nez p1, :cond_13

    move v3, v1

    goto :goto_14

    :cond_13
    move v3, v0

    :goto_14
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/mediatek/networkpolicyservice/NetworkPolicyServiceImpl;->loge(ZLjava/lang/String;)V

    .line 377
    return v0

    .line 380
    :cond_20
    invoke-virtual {p1}, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->getNetworkType()I

    move-result v2

    const/16 v3, 0x20

    if-ge v2, v3, :cond_30

    .line 381
    invoke-virtual {p1}, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->getNetworkType()I

    move-result v2

    if-ge v2, v1, :cond_2f

    goto :goto_30

    .line 385
    :cond_2f
    return v1

    .line 382
    :cond_30
    :goto_30
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "[FastSwitch]: Unsupported network type "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {p1}, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->getNetworkType()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/mediatek/networkpolicyservice/NetworkPolicyServiceImpl;->loge(ZLjava/lang/String;)V

    .line 383
    return v0
.end method

.method private static logd(Ljava/lang/String;)V
    .registers 3
    .param p0, "message"    # Ljava/lang/String;

    .line 413
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "JXNPS: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v1}, Lcom/mediatek/networkpolicyservice/NetworkPolicyServiceImpl;->getMethodName(Z)Ljava/lang/String;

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

    const-string v1, "NetworkPolicyServiceImpl"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 414
    return-void
.end method

.method private static loge(Ljava/lang/String;)V
    .registers 3
    .param p0, "message"    # Ljava/lang/String;

    .line 427
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "JXNPS: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v1}, Lcom/mediatek/networkpolicyservice/NetworkPolicyServiceImpl;->getMethodName(Z)Ljava/lang/String;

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

    const-string v1, "NetworkPolicyServiceImpl"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 428
    return-void
.end method

.method private static loge(ZLjava/lang/String;)V
    .registers 4
    .param p0, "moreDepth"    # Z
    .param p1, "message"    # Ljava/lang/String;

    .line 435
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "JXNPS: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p0}, Lcom/mediatek/networkpolicyservice/NetworkPolicyServiceImpl;->getMethodName(Z)Ljava/lang/String;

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

    const-string v1, "NetworkPolicyServiceImpl"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 436
    return-void
.end method

.method private static logi(Ljava/lang/String;)V
    .registers 3
    .param p0, "message"    # Ljava/lang/String;

    .line 420
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "JXNPS: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v1}, Lcom/mediatek/networkpolicyservice/NetworkPolicyServiceImpl;->getMethodName(Z)Ljava/lang/String;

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

    const-string v1, "NetworkPolicyServiceImpl"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 421
    return-void
.end method

.method private onScreenStateChanged()V
    .registers 5

    .line 110
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 111
    .local v0, "filter":Landroid/content/IntentFilter;
    const-string v1, "android.intent.action.SCREEN_ON"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 112
    const-string v1, "android.intent.action.SCREEN_OFF"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 113
    iget-object v1, p0, Lcom/mediatek/networkpolicyservice/NetworkPolicyServiceImpl;->mContext:Landroid/content/Context;

    if-nez v1, :cond_19

    .line 114
    const-string v1, "onScreenStateChanged register fail, context is null"

    invoke-static {v1}, Lcom/mediatek/networkpolicyservice/NetworkPolicyServiceImpl;->logd(Ljava/lang/String;)V

    .line 115
    return-void

    .line 117
    :cond_19
    iget-object v1, p0, Lcom/mediatek/networkpolicyservice/NetworkPolicyServiceImpl;->mContext:Landroid/content/Context;

    new-instance v2, Lcom/mediatek/networkpolicyservice/NetworkPolicyServiceImpl$1;

    invoke-direct {v2, p0}, Lcom/mediatek/networkpolicyservice/NetworkPolicyServiceImpl$1;-><init>(Lcom/mediatek/networkpolicyservice/NetworkPolicyServiceImpl;)V

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v0, v3, v3}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;)Landroid/content/Intent;

    .line 131
    return-void
.end method


# virtual methods
.method public addFastSwitchListener(Lcom/mediatek/networkpolicymanager/fastswitch/IFastSwitchListener;Landroid/os/Bundle;)V
    .registers 4
    .param p1, "listener"    # Lcom/mediatek/networkpolicymanager/fastswitch/IFastSwitchListener;
    .param p2, "b"    # Landroid/os/Bundle;

    .line 250
    iget-object v0, p0, Lcom/mediatek/networkpolicyservice/NetworkPolicyServiceImpl;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->getInstance(Landroid/content/Context;)Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->addFastSwitchListener(Lcom/mediatek/networkpolicymanager/fastswitch/IFastSwitchListener;Landroid/os/Bundle;)V

    .line 251
    return-void
.end method

.method public configBoosterInfo(Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;)Z
    .registers 9
    .param p1, "info"    # Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;

    .line 184
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    .line 185
    .local v0, "callingUid":I
    iget-object v1, p0, Lcom/mediatek/networkpolicyservice/NetworkPolicyServiceImpl;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/content/pm/PackageManager;->getNameForUid(I)Ljava/lang/String;

    move-result-object v1

    .line 188
    .local v1, "packageName":Ljava/lang/String;
    const/4 v2, 0x0

    .line 190
    .local v2, "ret":Z
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "[Booster]: callingUid: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ", callingPktName: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/mediatek/networkpolicyservice/NetworkPolicyServiceImpl;->logd(Ljava/lang/String;)V

    .line 192
    if-nez p1, :cond_37

    .line 193
    const-string v3, "[Booster]: info: null"

    invoke-static {v3}, Lcom/mediatek/networkpolicyservice/NetworkPolicyServiceImpl;->loge(Ljava/lang/String;)V

    .line 194
    return v2

    .line 197
    :cond_37
    invoke-virtual {p1}, Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;->getGroup()I

    move-result v3

    .line 198
    .local v3, "group":I
    invoke-virtual {p1}, Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;->getAction()I

    move-result v4

    .line 200
    .local v4, "action":I
    if-lez v3, :cond_ac

    if-gtz v4, :cond_44

    goto :goto_ac

    .line 205
    :cond_44
    packed-switch v4, :pswitch_data_ce

    .line 231
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "[Booster]: not support action: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcom/mediatek/networkpolicyservice/NetworkPolicyServiceImpl;->loge(Ljava/lang/String;)V

    .line 232
    const/4 v2, 0x0

    goto :goto_ab

    .line 224
    :pswitch_5f
    invoke-virtual {p1}, Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;->getMoreValue()[I

    move-result-object v5

    if-nez v5, :cond_70

    .line 225
    iget-object v5, p0, Lcom/mediatek/networkpolicyservice/NetworkPolicyServiceImpl;->mContext:Landroid/content/Context;

    invoke-static {v5}, Lcom/mediatek/networkpolicyservice/booster/NPSBooster;->getInstance(Landroid/content/Context;)Lcom/mediatek/networkpolicyservice/booster/NPSBooster;

    move-result-object v5

    invoke-virtual {v5, p1}, Lcom/mediatek/networkpolicyservice/booster/NPSBooster;->isFeatureEnabled(Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;)Z

    move-result v2

    goto :goto_ab

    .line 227
    :cond_70
    iget-object v5, p0, Lcom/mediatek/networkpolicyservice/NetworkPolicyServiceImpl;->mContext:Landroid/content/Context;

    invoke-static {v5}, Lcom/mediatek/networkpolicyservice/booster/NPSBooster;->getInstance(Landroid/content/Context;)Lcom/mediatek/networkpolicyservice/booster/NPSBooster;

    move-result-object v5

    invoke-virtual {v5, p1}, Lcom/mediatek/networkpolicyservice/booster/NPSBooster;->setFeatureEnabled(Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;)Z

    move-result v2

    .line 229
    goto :goto_ab

    .line 221
    :pswitch_7b
    iget-object v5, p0, Lcom/mediatek/networkpolicyservice/NetworkPolicyServiceImpl;->mContext:Landroid/content/Context;

    invoke-static {v5}, Lcom/mediatek/networkpolicyservice/booster/NPSBooster;->getInstance(Landroid/content/Context;)Lcom/mediatek/networkpolicyservice/booster/NPSBooster;

    move-result-object v5

    invoke-virtual {v5, p1}, Lcom/mediatek/networkpolicyservice/booster/NPSBooster;->configBoosterDoExtOperation(Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;)Z

    move-result v2

    .line 222
    goto :goto_ab

    .line 218
    :pswitch_86
    iget-object v5, p0, Lcom/mediatek/networkpolicyservice/NetworkPolicyServiceImpl;->mContext:Landroid/content/Context;

    invoke-static {v5}, Lcom/mediatek/networkpolicyservice/booster/NPSBooster;->getInstance(Landroid/content/Context;)Lcom/mediatek/networkpolicyservice/booster/NPSBooster;

    move-result-object v5

    invoke-virtual {v5, v3, v4}, Lcom/mediatek/networkpolicyservice/booster/NPSBooster;->configBoosterRemoveAll(II)Z

    move-result v2

    .line 219
    goto :goto_ab

    .line 215
    :pswitch_91
    iget-object v5, p0, Lcom/mediatek/networkpolicyservice/NetworkPolicyServiceImpl;->mContext:Landroid/content/Context;

    invoke-static {v5}, Lcom/mediatek/networkpolicyservice/booster/NPSBooster;->getInstance(Landroid/content/Context;)Lcom/mediatek/networkpolicyservice/booster/NPSBooster;

    move-result-object v5

    invoke-virtual {v5, p1}, Lcom/mediatek/networkpolicyservice/booster/NPSBooster;->configBoosterByFiveTuple(Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;)Z

    move-result v2

    .line 216
    goto :goto_ab

    .line 209
    :pswitch_9c
    iget-object v5, p0, Lcom/mediatek/networkpolicyservice/NetworkPolicyServiceImpl;->mContext:Landroid/content/Context;

    invoke-static {v5}, Lcom/mediatek/networkpolicyservice/booster/NPSBooster;->getInstance(Landroid/content/Context;)Lcom/mediatek/networkpolicyservice/booster/NPSBooster;

    move-result-object v5

    .line 210
    invoke-virtual {p1}, Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;->getUid()I

    move-result v6

    .line 209
    invoke-virtual {v5, v3, v4, v6}, Lcom/mediatek/networkpolicyservice/booster/NPSBooster;->configBoosterByUid(III)Z

    move-result v2

    .line 211
    nop

    .line 234
    :goto_ab
    return v2

    .line 201
    :cond_ac
    :goto_ac
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "[Booster]: group: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ", action: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcom/mediatek/networkpolicyservice/NetworkPolicyServiceImpl;->loge(Ljava/lang/String;)V

    .line 202
    return v2

    nop

    :pswitch_data_ce
    .packed-switch 0x1
        :pswitch_9c
        :pswitch_9c
        :pswitch_9c
        :pswitch_91
        :pswitch_91
        :pswitch_91
        :pswitch_86
        :pswitch_7b
        :pswitch_5f
    .end packed-switch
.end method

.method public configFastSwitchInfo(Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;)V
    .registers 6
    .param p1, "info"    # Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;

    .line 260
    invoke-virtual {p1}, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->getAction()I

    move-result v0

    .line 261
    .local v0, "act":I
    invoke-virtual {p1}, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->getNetworkType()I

    move-result v1

    .line 263
    .local v1, "networkType":I
    invoke-direct {p0, p1}, Lcom/mediatek/networkpolicyservice/NetworkPolicyServiceImpl;->isValid(Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;)Z

    move-result v2

    if-nez v2, :cond_f

    .line 264
    return-void

    .line 267
    :cond_f
    packed-switch v0, :pswitch_data_a4

    .line 309
    :pswitch_12
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "[FastSwitch]: configFastSwitchInfo, unsupported act:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/mediatek/networkpolicyservice/NetworkPolicyServiceImpl;->loge(Ljava/lang/String;)V

    goto/16 :goto_a3

    .line 306
    :pswitch_2a
    iget-object v2, p0, Lcom/mediatek/networkpolicyservice/NetworkPolicyServiceImpl;->mContext:Landroid/content/Context;

    invoke-static {v2}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->getInstance(Landroid/content/Context;)Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;

    move-result-object v2

    invoke-virtual {v2, p1}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->setCfgParm(Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;)V

    .line 307
    goto/16 :goto_a3

    .line 299
    :pswitch_35
    iget-object v2, p0, Lcom/mediatek/networkpolicyservice/NetworkPolicyServiceImpl;->mContext:Landroid/content/Context;

    invoke-static {v2}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->getInstance(Landroid/content/Context;)Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;

    move-result-object v2

    invoke-virtual {v2, p1}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->removeAllLinkInfoFromMonitor(Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;)V

    .line 300
    goto :goto_a3

    .line 296
    :pswitch_3f
    iget-object v2, p0, Lcom/mediatek/networkpolicyservice/NetworkPolicyServiceImpl;->mContext:Landroid/content/Context;

    invoke-static {v2}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->getInstance(Landroid/content/Context;)Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;

    move-result-object v2

    invoke-virtual {v2, p1}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->removeLinkInfoFromMonitor(Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;)V

    .line 297
    goto :goto_a3

    .line 293
    :pswitch_49
    iget-object v2, p0, Lcom/mediatek/networkpolicyservice/NetworkPolicyServiceImpl;->mContext:Landroid/content/Context;

    invoke-static {v2}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->getInstance(Landroid/content/Context;)Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;

    move-result-object v2

    invoke-virtual {v2, p1}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->setLinkInfoForMonitor(Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;)V

    .line 294
    goto :goto_a3

    .line 290
    :pswitch_53
    iget-object v2, p0, Lcom/mediatek/networkpolicyservice/NetworkPolicyServiceImpl;->mContext:Landroid/content/Context;

    invoke-static {v2}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->getInstance(Landroid/content/Context;)Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;

    move-result-object v2

    invoke-virtual {v2, p1}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->removeAllUidsFromMonitor(Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;)V

    .line 291
    goto :goto_a3

    .line 287
    :pswitch_5d
    iget-object v2, p0, Lcom/mediatek/networkpolicyservice/NetworkPolicyServiceImpl;->mContext:Landroid/content/Context;

    invoke-static {v2}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->getInstance(Landroid/content/Context;)Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;

    move-result-object v2

    invoke-virtual {v2, p1}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->removeUidFromMonitor(Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;)V

    .line 288
    goto :goto_a3

    .line 284
    :pswitch_67
    iget-object v2, p0, Lcom/mediatek/networkpolicyservice/NetworkPolicyServiceImpl;->mContext:Landroid/content/Context;

    invoke-static {v2}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->getInstance(Landroid/content/Context;)Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;

    move-result-object v2

    invoke-virtual {v2, p1}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->setUidForMonitor(Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;)V

    .line 285
    goto :goto_a3

    .line 281
    :pswitch_71
    iget-object v2, p0, Lcom/mediatek/networkpolicyservice/NetworkPolicyServiceImpl;->mContext:Landroid/content/Context;

    invoke-static {v2}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->getInstance(Landroid/content/Context;)Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;

    move-result-object v2

    invoke-virtual {v2, p1}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->setMonitorSensitivity(Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;)V

    .line 282
    goto :goto_a3

    .line 278
    :pswitch_7b
    iget-object v2, p0, Lcom/mediatek/networkpolicyservice/NetworkPolicyServiceImpl;->mContext:Landroid/content/Context;

    invoke-static {v2}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->getInstance(Landroid/content/Context;)Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;

    move-result-object v2

    invoke-virtual {v2, p1}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->stopMonitor(Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;)V

    .line 279
    goto :goto_a3

    .line 275
    :pswitch_85
    iget-object v2, p0, Lcom/mediatek/networkpolicyservice/NetworkPolicyServiceImpl;->mContext:Landroid/content/Context;

    invoke-static {v2}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->getInstance(Landroid/content/Context;)Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;

    move-result-object v2

    invoke-virtual {v2, p1}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->resumeMonitor(Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;)V

    .line 276
    goto :goto_a3

    .line 272
    :pswitch_8f
    iget-object v2, p0, Lcom/mediatek/networkpolicyservice/NetworkPolicyServiceImpl;->mContext:Landroid/content/Context;

    invoke-static {v2}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->getInstance(Landroid/content/Context;)Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;

    move-result-object v2

    invoke-virtual {v2, p1}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->pauseMonitor(Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;)V

    .line 273
    goto :goto_a3

    .line 269
    :pswitch_99
    iget-object v2, p0, Lcom/mediatek/networkpolicyservice/NetworkPolicyServiceImpl;->mContext:Landroid/content/Context;

    invoke-static {v2}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->getInstance(Landroid/content/Context;)Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;

    move-result-object v2

    invoke-virtual {v2, p1}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->startMonitor(Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;)V

    .line 270
    nop

    .line 312
    :goto_a3
    return-void

    :pswitch_data_a4
    .packed-switch 0x3
        :pswitch_99
        :pswitch_8f
        :pswitch_85
        :pswitch_7b
        :pswitch_12
        :pswitch_71
        :pswitch_12
        :pswitch_67
        :pswitch_5d
        :pswitch_53
        :pswitch_49
        :pswitch_3f
        :pswitch_35
        :pswitch_12
        :pswitch_12
        :pswitch_12
        :pswitch_12
        :pswitch_2a
    .end packed-switch
.end method

.method public configFastSwitchInfoWithIntResult(Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;)I
    .registers 6
    .param p1, "info"    # Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;

    .line 323
    invoke-virtual {p1}, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->getAction()I

    move-result v0

    .line 324
    .local v0, "act":I
    const/4 v1, 0x0

    .line 326
    .local v1, "ret":I
    invoke-direct {p0, p1}, Lcom/mediatek/networkpolicyservice/NetworkPolicyServiceImpl;->isValid(Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;)Z

    move-result v2

    if-nez v2, :cond_c

    .line 327
    return v1

    .line 330
    :cond_c
    packed-switch v0, :pswitch_data_9a

    .line 361
    :pswitch_f
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "[FastSwitch]: configFastSwitchInfoWithIntResult, unsupported act:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/mediatek/networkpolicyservice/NetworkPolicyServiceImpl;->loge(Ljava/lang/String;)V

    goto/16 :goto_98

    .line 353
    :pswitch_27
    invoke-virtual {p1}, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->getBundle()Landroid/os/Bundle;

    move-result-object v2

    .line 354
    .local v2, "b":Landroid/os/Bundle;
    if-eqz v2, :cond_40

    const-string v3, "featurecontroller"

    invoke-virtual {v2, v3}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_40

    .line 355
    iget-object v3, p0, Lcom/mediatek/networkpolicyservice/NetworkPolicyServiceImpl;->mContext:Landroid/content/Context;

    invoke-static {v3}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->getInstance(Landroid/content/Context;)Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;

    move-result-object v3

    invoke-virtual {v3, p1}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->setFeatureEnabled(Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;)I

    move-result v1

    goto :goto_98

    .line 357
    :cond_40
    iget-object v3, p0, Lcom/mediatek/networkpolicyservice/NetworkPolicyServiceImpl;->mContext:Landroid/content/Context;

    invoke-static {v3}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->getInstance(Landroid/content/Context;)Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;

    move-result-object v3

    invoke-virtual {v3, p1}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->isFeatureEnabled(Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;)I

    move-result v1

    .line 359
    goto :goto_98

    .line 350
    .end local v2    # "b":Landroid/os/Bundle;
    :pswitch_4b
    iget-object v2, p0, Lcom/mediatek/networkpolicyservice/NetworkPolicyServiceImpl;->mContext:Landroid/content/Context;

    invoke-static {v2}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->getInstance(Landroid/content/Context;)Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;

    move-result-object v2

    invoke-virtual {v2, p1}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->getCfgParm(Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;)I

    move-result v1

    .line 351
    goto :goto_98

    .line 347
    :pswitch_56
    iget-object v2, p0, Lcom/mediatek/networkpolicyservice/NetworkPolicyServiceImpl;->mContext:Landroid/content/Context;

    invoke-static {v2}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->getInstance(Landroid/content/Context;)Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;

    move-result-object v2

    invoke-virtual {v2, p1}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->getNOSServerCapability(Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;)I

    move-result v1

    .line 348
    goto :goto_98

    .line 344
    :pswitch_61
    iget-object v2, p0, Lcom/mediatek/networkpolicyservice/NetworkPolicyServiceImpl;->mContext:Landroid/content/Context;

    invoke-static {v2}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->getInstance(Landroid/content/Context;)Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;

    move-result-object v2

    invoke-virtual {v2, p1}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->getSignalStrength(Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;)I

    move-result v1

    .line 345
    goto :goto_98

    .line 341
    :pswitch_6c
    iget-object v2, p0, Lcom/mediatek/networkpolicyservice/NetworkPolicyServiceImpl;->mContext:Landroid/content/Context;

    invoke-static {v2}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->getInstance(Landroid/content/Context;)Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;

    move-result-object v2

    invoke-virtual {v2, p1}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->getFullLinkQuality(Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;)I

    move-result v1

    .line 342
    goto :goto_98

    .line 338
    :pswitch_77
    iget-object v2, p0, Lcom/mediatek/networkpolicyservice/NetworkPolicyServiceImpl;->mContext:Landroid/content/Context;

    invoke-static {v2}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->getInstance(Landroid/content/Context;)Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;

    move-result-object v2

    invoke-virtual {v2, p1}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->getLocalLinkQuality(Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;)I

    move-result v1

    .line 339
    goto :goto_98

    .line 335
    :pswitch_82
    iget-object v2, p0, Lcom/mediatek/networkpolicyservice/NetworkPolicyServiceImpl;->mContext:Landroid/content/Context;

    invoke-static {v2}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->getInstance(Landroid/content/Context;)Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;

    move-result-object v2

    invoke-virtual {v2, p1}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->getMonitorSensitivity(Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;)I

    move-result v1

    .line 336
    goto :goto_98

    .line 332
    :pswitch_8d
    iget-object v2, p0, Lcom/mediatek/networkpolicyservice/NetworkPolicyServiceImpl;->mContext:Landroid/content/Context;

    invoke-static {v2}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->getInstance(Landroid/content/Context;)Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;

    move-result-object v2

    invoke-virtual {v2, p1}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->getMonitorState(Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;)I

    move-result v1

    .line 333
    nop

    .line 364
    :goto_98
    return v1

    nop

    :pswitch_data_9a
    .packed-switch 0x7
        :pswitch_8d
        :pswitch_f
        :pswitch_82
        :pswitch_f
        :pswitch_f
        :pswitch_f
        :pswitch_f
        :pswitch_f
        :pswitch_f
        :pswitch_77
        :pswitch_6c
        :pswitch_61
        :pswitch_56
        :pswitch_4b
        :pswitch_27
    .end packed-switch
.end method

.method public onActivityStateChanged(ZIILjava/lang/String;Ljava/lang/String;)V
    .registers 13
    .param p1, "isTop"    # Z
    .param p2, "pid"    # I
    .param p3, "uid"    # I
    .param p4, "actName"    # Ljava/lang/String;
    .param p5, "pkgName"    # Ljava/lang/String;

    .line 148
    iget-object v0, p0, Lcom/mediatek/networkpolicyservice/NetworkPolicyServiceImpl;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->getInstance(Landroid/content/Context;)Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;

    move-result-object v1

    move v2, p1

    move v3, p2

    move v4, p3

    move-object v5, p4

    move-object v6, p5

    invoke-virtual/range {v1 .. v6}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->onActivityStateChanged(ZIILjava/lang/String;Ljava/lang/String;)V

    .line 152
    return-void
.end method

.method public onAppProcessCrash(IILjava/lang/String;)V
    .registers 4
    .param p1, "pid"    # I
    .param p2, "uid"    # I
    .param p3, "pkgName"    # Ljava/lang/String;

    .line 174
    return-void
.end method

.method public versionSupported(Ljava/lang/String;)I
    .registers 5
    .param p1, "feature"    # Ljava/lang/String;

    .line 89
    const/4 v0, 0x0

    .line 90
    .local v0, "ver":I
    if-eqz p1, :cond_50

    .line 91
    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    sparse-switch v1, :sswitch_data_52

    :cond_a
    goto :goto_1f

    :sswitch_b
    const-string v1, "JXNPS_APK_BOOSTER"

    invoke-virtual {p1, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_a

    const/4 v1, 0x0

    goto :goto_20

    :sswitch_15
    const-string v1, "JXNPS_FAST_SWITCH"

    invoke-virtual {p1, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_a

    const/4 v1, 0x1

    goto :goto_20

    :goto_1f
    const/4 v1, -0x1

    :goto_20
    packed-switch v1, :pswitch_data_5c

    .line 99
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "versionSupported, not support feature: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/mediatek/networkpolicyservice/NetworkPolicyServiceImpl;->loge(Ljava/lang/String;)V

    goto :goto_50

    .line 96
    :pswitch_3a
    iget-object v1, p0, Lcom/mediatek/networkpolicyservice/NetworkPolicyServiceImpl;->mContext:Landroid/content/Context;

    invoke-static {v1}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->getInstance(Landroid/content/Context;)Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;

    move-result-object v1

    invoke-virtual {v1}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->getInterfaceVersion()I

    move-result v0

    .line 97
    goto :goto_50

    .line 93
    :pswitch_45
    iget-object v1, p0, Lcom/mediatek/networkpolicyservice/NetworkPolicyServiceImpl;->mContext:Landroid/content/Context;

    invoke-static {v1}, Lcom/mediatek/networkpolicyservice/booster/NPSBooster;->getInstance(Landroid/content/Context;)Lcom/mediatek/networkpolicyservice/booster/NPSBooster;

    move-result-object v1

    invoke-virtual {v1}, Lcom/mediatek/networkpolicyservice/booster/NPSBooster;->getInterfaceVersion()I

    move-result v0

    .line 94
    nop

    .line 102
    :cond_50
    :goto_50
    return v0

    nop

    :sswitch_data_52
    .sparse-switch
        0x1a0f44fb -> :sswitch_15
        0x511a94b1 -> :sswitch_b
    .end sparse-switch

    :pswitch_data_5c
    .packed-switch 0x0
        :pswitch_45
        :pswitch_3a
    .end packed-switch
.end method
