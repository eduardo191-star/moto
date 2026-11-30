.class public Lcom/mediatek/networkpolicymanager/booster/NPMBooster;
.super Ljava/lang/Object;
.source "NPMBooster.java"


# static fields
.field private static final blacklist TAG:Ljava/lang/String; = "NPMBooster"

.field private static volatile blacklist sInstance:Lcom/mediatek/networkpolicymanager/booster/NPMBooster;

.field private static final blacklist sNPMBoosterLock:Ljava/lang/Object;


# instance fields
.field private blacklist mContext:Landroid/content/Context;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 51
    const/4 v0, 0x0

    sput-object v0, Lcom/mediatek/networkpolicymanager/booster/NPMBooster;->sInstance:Lcom/mediatek/networkpolicymanager/booster/NPMBooster;

    .line 52
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/mediatek/networkpolicymanager/booster/NPMBooster;->sNPMBoosterLock:Ljava/lang/Object;

    return-void
.end method

.method private constructor blacklist <init>(Landroid/content/Context;)V
    .registers 3
    .param p1, "context"    # Landroid/content/Context;

    .line 57
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 54
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/mediatek/networkpolicymanager/booster/NPMBooster;->mContext:Landroid/content/Context;

    .line 58
    iput-object p1, p0, Lcom/mediatek/networkpolicymanager/booster/NPMBooster;->mContext:Landroid/content/Context;

    .line 59
    return-void
.end method

.method public static blacklist getInstance(Landroid/content/Context;)Lcom/mediatek/networkpolicymanager/booster/NPMBooster;
    .registers 3
    .param p0, "context"    # Landroid/content/Context;

    .line 69
    sget-object v0, Lcom/mediatek/networkpolicymanager/booster/NPMBooster;->sInstance:Lcom/mediatek/networkpolicymanager/booster/NPMBooster;

    if-nez v0, :cond_17

    .line 70
    sget-object v0, Lcom/mediatek/networkpolicymanager/booster/NPMBooster;->sNPMBoosterLock:Ljava/lang/Object;

    monitor-enter v0

    .line 71
    :try_start_7
    sget-object v1, Lcom/mediatek/networkpolicymanager/booster/NPMBooster;->sInstance:Lcom/mediatek/networkpolicymanager/booster/NPMBooster;

    if-nez v1, :cond_12

    .line 72
    new-instance v1, Lcom/mediatek/networkpolicymanager/booster/NPMBooster;

    invoke-direct {v1, p0}, Lcom/mediatek/networkpolicymanager/booster/NPMBooster;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/mediatek/networkpolicymanager/booster/NPMBooster;->sInstance:Lcom/mediatek/networkpolicymanager/booster/NPMBooster;

    .line 74
    :cond_12
    monitor-exit v0

    goto :goto_17

    :catchall_14
    move-exception v1

    monitor-exit v0
    :try_end_16
    .catchall {:try_start_7 .. :try_end_16} :catchall_14

    throw v1

    .line 76
    :cond_17
    :goto_17
    sget-object v0, Lcom/mediatek/networkpolicymanager/booster/NPMBooster;->sInstance:Lcom/mediatek/networkpolicymanager/booster/NPMBooster;

    return-object v0
.end method

.method private static blacklist getMethodName(Z)Ljava/lang/String;
    .registers 3
    .param p0, "moreDepth"    # Z

    .line 136
    const/4 v0, 0x3

    .line 143
    .local v0, "layer":I
    const/4 v1, 0x0

    return-object v1
.end method

.method private blacklist isValid(Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;Lcom/mediatek/networkpolicymanager/INetworkPolicyService;)Z
    .registers 7
    .param p1, "info"    # Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;
    .param p2, "service"    # Lcom/mediatek/networkpolicymanager/INetworkPolicyService;

    .line 112
    const/4 v0, 0x0

    const/4 v1, 0x1

    if-eqz p1, :cond_31

    if-nez p2, :cond_7

    goto :goto_31

    .line 118
    :cond_7
    invoke-virtual {p1}, Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;->getGroup()I

    move-result v2

    const/4 v3, 0x4

    if-gt v2, v3, :cond_16

    .line 119
    invoke-virtual {p1}, Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;->getGroup()I

    move-result v2

    if-gtz v2, :cond_15

    goto :goto_16

    .line 123
    :cond_15
    return v1

    .line 120
    :cond_16
    :goto_16
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "[Booster]: Unsupported group "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {p1}, Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;->getGroup()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/mediatek/networkpolicymanager/booster/NPMBooster;->loge(ZLjava/lang/String;)V

    .line 121
    return v0

    .line 113
    :cond_31
    :goto_31
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "[Booster]: info is null:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    if-nez p1, :cond_40

    move v3, v1

    goto :goto_41

    :cond_40
    move v3, v0

    :goto_41
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ", service is null:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    if-nez p2, :cond_4f

    move v3, v1

    goto :goto_50

    :cond_4f
    move v3, v0

    :goto_50
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/mediatek/networkpolicymanager/booster/NPMBooster;->loge(ZLjava/lang/String;)V

    .line 115
    return v0
.end method

.method private static blacklist logd(Ljava/lang/String;)V
    .registers 3
    .param p0, "message"    # Ljava/lang/String;

    .line 150
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "JXNPS: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v1}, Lcom/mediatek/networkpolicymanager/booster/NPMBooster;->getMethodName(Z)Ljava/lang/String;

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

    const-string v1, "NPMBooster"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 151
    return-void
.end method

.method private static blacklist loge(Ljava/lang/String;)V
    .registers 3
    .param p0, "message"    # Ljava/lang/String;

    .line 164
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "JXNPS: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v1}, Lcom/mediatek/networkpolicymanager/booster/NPMBooster;->getMethodName(Z)Ljava/lang/String;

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

    const-string v1, "NPMBooster"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 165
    return-void
.end method

.method private static blacklist loge(ZLjava/lang/String;)V
    .registers 4
    .param p0, "moreDepth"    # Z
    .param p1, "message"    # Ljava/lang/String;

    .line 172
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "JXNPS: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p0}, Lcom/mediatek/networkpolicymanager/booster/NPMBooster;->getMethodName(Z)Ljava/lang/String;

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

    const-string v1, "NPMBooster"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 173
    return-void
.end method

.method private static blacklist logi(Ljava/lang/String;)V
    .registers 3
    .param p0, "message"    # Ljava/lang/String;

    .line 157
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "JXNPS: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v1}, Lcom/mediatek/networkpolicymanager/booster/NPMBooster;->getMethodName(Z)Ljava/lang/String;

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

    const-string v1, "NPMBooster"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 158
    return-void
.end method


# virtual methods
.method public blacklist configBoosterInfo(Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;Lcom/mediatek/networkpolicymanager/INetworkPolicyService;)Z
    .registers 7
    .param p1, "info"    # Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;
    .param p2, "service"    # Lcom/mediatek/networkpolicymanager/INetworkPolicyService;

    .line 89
    const/4 v0, 0x0

    .line 91
    .local v0, "status":Z
    invoke-direct {p0, p1, p2}, Lcom/mediatek/networkpolicymanager/booster/NPMBooster;->isValid(Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;Lcom/mediatek/networkpolicymanager/INetworkPolicyService;)Z

    move-result v1

    if-nez v1, :cond_9

    .line 92
    const/4 v1, 0x0

    return v1

    .line 96
    :cond_9
    :try_start_9
    invoke-interface {p2, p1}, Lcom/mediatek/networkpolicymanager/INetworkPolicyService;->configBoosterInfo(Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;)Z

    move-result v1
    :try_end_d
    .catch Landroid/os/RemoteException; {:try_start_9 .. :try_end_d} :catch_f

    move v0, v1

    .line 99
    goto :goto_26

    .line 97
    :catch_f
    move-exception v1

    .line 98
    .local v1, "e":Landroid/os/RemoteException;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "[Booster]: configBoosterInfo fail: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/mediatek/networkpolicymanager/booster/NPMBooster;->loge(Ljava/lang/String;)V

    .line 101
    .end local v1    # "e":Landroid/os/RemoteException;
    :goto_26
    return v0
.end method
