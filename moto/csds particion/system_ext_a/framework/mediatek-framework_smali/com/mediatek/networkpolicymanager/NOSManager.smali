.class public Lcom/mediatek/networkpolicymanager/NOSManager;
.super Ljava/lang/Object;
.source "NOSManager.java"


# static fields
.field public static final blacklist BK_APK_CAP:Ljava/lang/String; = "apkcapability"

.field public static final blacklist BK_APK_PID:Ljava/lang/String; = "apkpid"

.field public static final blacklist BK_ERR_REASON:Ljava/lang/String; = "errorreason"

.field public static final blacklist BK_IF_INDEX:Ljava/lang/String; = "interfaceindex"

.field public static final blacklist BK_IF_NAME:Ljava/lang/String; = "interfacename"

.field public static final blacklist BK_NW_TYPE:Ljava/lang/String; = "networktype"

.field public static final blacklist BK_PARM_DEBUG:Ljava/lang/String; = "parmdebug"

.field public static final blacklist BK_PARM_L2RTT_IE_THR:Ljava/lang/String; = "parml2rttiethr"

.field public static final blacklist BK_PARM_L2RTT_THR:Ljava/lang/String; = "parml2rttthr"

.field public static final blacklist BK_PARM_L4RTT_THR:Ljava/lang/String; = "parml4rttthr"

.field public static final blacklist BK_PARM_REC_THR:Ljava/lang/String; = "parmreconfirmthr"

.field public static final blacklist BK_PARM_RSSI_LWEI_THR:Ljava/lang/String; = "parmrssilweithr"

.field public static final blacklist BK_PARM_RSSI_THR:Ljava/lang/String; = "parmrssithr"

.field public static final blacklist BK_PF_CAP:Ljava/lang/String; = "platformcapability"

.field public static final blacklist BK_TIMEOUT_INMS:Ljava/lang/String; = "TIMEOUTINMS"

.field public static final blacklist BOOSTER_LEVEL_FAST:I = 0x3

.field public static final blacklist BOOSTER_LEVEL_FASTER:I = 0x2

.field public static final blacklist BOOSTER_LEVEL_FASTEST:I = 0x1

.field public static final blacklist BOOSTER_LEVEL_NORMAL:I = 0x4

.field public static final blacklist BV_PARM_DEF:Ljava/lang/String; = "JXNDEF"

.field public static final blacklist BV_PARM_QRY:Ljava/lang/String; = "JXNQRY"

.field public static final blacklist BV_PARM_SVR:Ljava/lang/String; = "JXNSVR"

.field public static final blacklist JXNPS_APK_BOOSTER:Ljava/lang/String; = "JXNPS_APK_BOOSTER"

.field public static final blacklist JXNPS_FAST_SWITCH:Ljava/lang/String; = "JXNPS_FAST_SWITCH"

.field private static final blacklist TAG:Ljava/lang/String; = "NOSManager"

.field private static blacklist sInstance:Lcom/mediatek/networkpolicymanager/NOSManager;

.field private static volatile blacklist sInstanceWithContext:Lcom/mediatek/networkpolicymanager/NOSManager;

.field private static final blacklist sNOSManagerLock:Ljava/lang/Object;


# instance fields
.field private final blacklist mContext:Landroid/content/Context;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 49
    const/4 v0, 0x0

    sput-object v0, Lcom/mediatek/networkpolicymanager/NOSManager;->sInstanceWithContext:Lcom/mediatek/networkpolicymanager/NOSManager;

    .line 50
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/mediatek/networkpolicymanager/NOSManager;->sNOSManagerLock:Ljava/lang/Object;

    .line 53
    new-instance v0, Lcom/mediatek/networkpolicymanager/NOSManager;

    invoke-direct {v0}, Lcom/mediatek/networkpolicymanager/NOSManager;-><init>()V

    sput-object v0, Lcom/mediatek/networkpolicymanager/NOSManager;->sInstance:Lcom/mediatek/networkpolicymanager/NOSManager;

    return-void
.end method

.method private constructor blacklist <init>()V
    .registers 2

    .line 100
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 101
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/mediatek/networkpolicymanager/NOSManager;->mContext:Landroid/content/Context;

    .line 102
    return-void
.end method

.method private constructor blacklist <init>(Landroid/content/Context;)V
    .registers 2
    .param p1, "context"    # Landroid/content/Context;

    .line 112
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 113
    iput-object p1, p0, Lcom/mediatek/networkpolicymanager/NOSManager;->mContext:Landroid/content/Context;

    .line 114
    return-void
.end method

.method public static blacklist getInstance()Lcom/mediatek/networkpolicymanager/NOSManager;
    .registers 1

    .line 72
    sget-object v0, Lcom/mediatek/networkpolicymanager/NOSManager;->sInstance:Lcom/mediatek/networkpolicymanager/NOSManager;

    return-object v0
.end method

.method public static blacklist getInstance(Landroid/content/Context;)Lcom/mediatek/networkpolicymanager/NOSManager;
    .registers 3
    .param p0, "context"    # Landroid/content/Context;

    .line 82
    sget-object v0, Lcom/mediatek/networkpolicymanager/NOSManager;->sInstanceWithContext:Lcom/mediatek/networkpolicymanager/NOSManager;

    if-nez v0, :cond_17

    .line 83
    sget-object v0, Lcom/mediatek/networkpolicymanager/NOSManager;->sNOSManagerLock:Ljava/lang/Object;

    monitor-enter v0

    .line 84
    :try_start_7
    sget-object v1, Lcom/mediatek/networkpolicymanager/NOSManager;->sInstanceWithContext:Lcom/mediatek/networkpolicymanager/NOSManager;

    if-nez v1, :cond_12

    .line 85
    new-instance v1, Lcom/mediatek/networkpolicymanager/NOSManager;

    invoke-direct {v1, p0}, Lcom/mediatek/networkpolicymanager/NOSManager;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/mediatek/networkpolicymanager/NOSManager;->sInstanceWithContext:Lcom/mediatek/networkpolicymanager/NOSManager;

    .line 87
    :cond_12
    monitor-exit v0

    goto :goto_17

    :catchall_14
    move-exception v1

    monitor-exit v0
    :try_end_16
    .catchall {:try_start_7 .. :try_end_16} :catchall_14

    throw v1

    .line 89
    :cond_17
    :goto_17
    sget-object v0, Lcom/mediatek/networkpolicymanager/NOSManager;->sInstanceWithContext:Lcom/mediatek/networkpolicymanager/NOSManager;

    return-object v0
.end method

.method private static blacklist getMethodName(Z)Ljava/lang/String;
    .registers 3
    .param p0, "moreDepth"    # Z

    .line 711
    const/4 v0, 0x3

    .line 718
    .local v0, "layer":I
    const/4 v1, 0x0

    return-object v1
.end method

.method private static blacklist logd(Ljava/lang/String;)V
    .registers 3
    .param p0, "message"    # Ljava/lang/String;

    .line 725
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "JXNPS: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v1}, Lcom/mediatek/networkpolicymanager/NOSManager;->getMethodName(Z)Ljava/lang/String;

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

    const-string v1, "NOSManager"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 726
    return-void
.end method

.method private static blacklist loge(Ljava/lang/String;)V
    .registers 3
    .param p0, "message"    # Ljava/lang/String;

    .line 739
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "JXNPS: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v1}, Lcom/mediatek/networkpolicymanager/NOSManager;->getMethodName(Z)Ljava/lang/String;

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

    const-string v1, "NOSManager"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 740
    return-void
.end method

.method private static blacklist loge(ZLjava/lang/String;)V
    .registers 4
    .param p0, "moreDepth"    # Z
    .param p1, "message"    # Ljava/lang/String;

    .line 747
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "JXNPS: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p0}, Lcom/mediatek/networkpolicymanager/NOSManager;->getMethodName(Z)Ljava/lang/String;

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

    const-string v1, "NOSManager"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 748
    return-void
.end method

.method private static blacklist logi(Ljava/lang/String;)V
    .registers 3
    .param p0, "message"    # Ljava/lang/String;

    .line 732
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "JXNPS: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v1}, Lcom/mediatek/networkpolicymanager/NOSManager;->getMethodName(Z)Ljava/lang/String;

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

    const-string v1, "NOSManager"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 733
    return-void
.end method


# virtual methods
.method public blacklist addINOSListener(Lcom/mediatek/networkpolicymanager/INOSListener;)V
    .registers 4
    .param p1, "listener"    # Lcom/mediatek/networkpolicymanager/INOSListener;

    .line 421
    invoke-static {}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->getDefaultInstance()Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1, v1}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->addINOSListener(Lcom/mediatek/networkpolicymanager/INOSListener;Ljava/lang/String;Landroid/os/Bundle;)V

    .line 422
    return-void
.end method

.method public blacklist addINOSListener(Lcom/mediatek/networkpolicymanager/INOSListener;Ljava/lang/String;Landroid/os/Bundle;)V
    .registers 5
    .param p1, "listener"    # Lcom/mediatek/networkpolicymanager/INOSListener;
    .param p2, "capability"    # Ljava/lang/String;
    .param p3, "b"    # Landroid/os/Bundle;

    .line 409
    invoke-static {}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->getDefaultInstance()Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->addINOSListener(Lcom/mediatek/networkpolicymanager/INOSListener;Ljava/lang/String;Landroid/os/Bundle;)V

    .line 410
    return-void
.end method

.method public blacklist addLinkInfoToBooster(ILjava/lang/String;Ljava/lang/String;III)Z
    .registers 14
    .param p1, "level"    # I
    .param p2, "srcIp"    # Ljava/lang/String;
    .param p3, "dstIp"    # Ljava/lang/String;
    .param p4, "srcPort"    # I
    .param p5, "dstPort"    # I
    .param p6, "proto"    # I

    .line 215
    invoke-static {}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->getDefaultInstance()Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;

    move-result-object v0

    move v1, p1

    move-object v2, p2

    move-object v3, p3

    move v4, p4

    move v5, p5

    move v6, p6

    invoke-virtual/range {v0 .. v6}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->addLinkInfoToBooster(ILjava/lang/String;Ljava/lang/String;III)Z

    move-result v0

    return v0
.end method

.method public blacklist addUidToBooster(II)Z
    .registers 4
    .param p1, "level"    # I
    .param p2, "uid"    # I

    .line 174
    invoke-static {}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->getDefaultInstance()Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->addUidToBooster(II)Z

    move-result v0

    return v0
.end method

.method public blacklist deleteAllFromBooster(I)Z
    .registers 3
    .param p1, "level"    # I

    .line 256
    invoke-static {}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->getDefaultInstance()Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->deleteAllFromBooster(I)Z

    move-result v0

    return v0
.end method

.method public blacklist deleteAllLinkInfoFromBooster(I)Z
    .registers 3
    .param p1, "level"    # I

    .line 245
    invoke-static {}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->getDefaultInstance()Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->deleteAllLinkInfoFromBooster(I)Z

    move-result v0

    return v0
.end method

.method public blacklist deleteAllUidsFromBooster(I)Z
    .registers 3
    .param p1, "level"    # I

    .line 198
    invoke-static {}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->getDefaultInstance()Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->deleteAllUidsFromBooster(I)Z

    move-result v0

    return v0
.end method

.method public blacklist deleteLinkInfoFromBooster(ILjava/lang/String;Ljava/lang/String;III)Z
    .registers 14
    .param p1, "level"    # I
    .param p2, "srcIp"    # Ljava/lang/String;
    .param p3, "dstIp"    # Ljava/lang/String;
    .param p4, "srcPort"    # I
    .param p5, "dstPort"    # I
    .param p6, "proto"    # I

    .line 233
    invoke-static {}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->getDefaultInstance()Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;

    move-result-object v0

    move v1, p1

    move-object v2, p2

    move-object v3, p3

    move v4, p4

    move v5, p5

    move v6, p6

    invoke-virtual/range {v0 .. v6}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->deleteLinkInfoFromBooster(ILjava/lang/String;Ljava/lang/String;III)Z

    move-result v0

    return v0
.end method

.method public blacklist deleteUidFromBooster(II)Z
    .registers 4
    .param p1, "level"    # I
    .param p2, "uid"    # I

    .line 187
    invoke-static {}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->getDefaultInstance()Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->deleteUidFromBooster(II)Z

    move-result v0

    return v0
.end method

.method public blacklist doBoosterExtOperation(I[Ljava/lang/String;[I)Z
    .registers 5
    .param p1, "level"    # I
    .param p2, "cmd"    # [Ljava/lang/String;
    .param p3, "val"    # [I

    .line 275
    invoke-static {}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->getDefaultInstance()Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->doBoosterExtOperation(I[Ljava/lang/String;[I)Z

    move-result v0

    return v0
.end method

.method public blacklist getCfgParm(ILandroid/os/Bundle;)I
    .registers 4
    .param p1, "networkType"    # I
    .param p2, "b"    # Landroid/os/Bundle;

    .line 696
    invoke-static {}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->getDefaultInstance()Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->getCfgParm(ILandroid/os/Bundle;)I

    move-result v0

    return v0
.end method

.method public blacklist getFullLinkQuality(ILandroid/os/Bundle;)I
    .registers 4
    .param p1, "networkType"    # I
    .param p2, "b"    # Landroid/os/Bundle;

    .line 621
    invoke-static {}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->getDefaultInstance()Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->getFullLinkQuality(ILandroid/os/Bundle;)I

    move-result v0

    return v0
.end method

.method public blacklist getLocalLinkQuality(ILandroid/os/Bundle;)I
    .registers 4
    .param p1, "networkType"    # I
    .param p2, "b"    # Landroid/os/Bundle;

    .line 609
    invoke-static {}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->getDefaultInstance()Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->getLocalLinkQuality(ILandroid/os/Bundle;)I

    move-result v0

    return v0
.end method

.method public blacklist getMonitorSensitivity(ILandroid/os/Bundle;)I
    .registers 4
    .param p1, "networkType"    # I
    .param p2, "b"    # Landroid/os/Bundle;

    .line 519
    invoke-static {}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->getDefaultInstance()Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->getMonitorSensitivity(ILandroid/os/Bundle;)I

    move-result v0

    return v0
.end method

.method public blacklist getMonitorState(ILandroid/os/Bundle;)I
    .registers 4
    .param p1, "networkType"    # I
    .param p2, "b"    # Landroid/os/Bundle;

    .line 495
    invoke-static {}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->getDefaultInstance()Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->getMonitorState(ILandroid/os/Bundle;)I

    move-result v0

    return v0
.end method

.method public blacklist getNOSServerCapability(Landroid/os/Bundle;)Ljava/lang/String;
    .registers 3
    .param p1, "b"    # Landroid/os/Bundle;

    .line 359
    invoke-static {}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->getDefaultInstance()Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->getNOSServerCapability(Landroid/os/Bundle;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public blacklist getSignalStrength(ILandroid/os/Bundle;)I
    .registers 4
    .param p1, "networkType"    # I
    .param p2, "b"    # Landroid/os/Bundle;

    .line 633
    invoke-static {}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->getDefaultInstance()Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->getSignalStrength(ILandroid/os/Bundle;)I

    move-result v0

    return v0
.end method

.method public blacklist isFeatureEnabled(Ljava/lang/String;)Z
    .registers 4
    .param p1, "feature"    # Ljava/lang/String;

    .line 154
    invoke-static {}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->getDefaultInstance()Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;

    move-result-object v0

    iget-object v1, p0, Lcom/mediatek/networkpolicymanager/NOSManager;->mContext:Landroid/content/Context;

    invoke-virtual {v0, v1, p1}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->isFeatureEnabled(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method public blacklist pauseMonitor(ILandroid/os/Bundle;)V
    .registers 4
    .param p1, "networkType"    # I
    .param p2, "b"    # Landroid/os/Bundle;

    .line 463
    invoke-static {}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->getDefaultInstance()Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->pauseMonitor(ILandroid/os/Bundle;)V

    .line 464
    return-void
.end method

.method public blacklist removeAllLinkInfoFromMonitor(ILandroid/os/Bundle;)V
    .registers 4
    .param p1, "networkType"    # I
    .param p2, "b"    # Landroid/os/Bundle;

    .line 597
    invoke-static {}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->getDefaultInstance()Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->removeAllLinkInfoFromMonitor(ILandroid/os/Bundle;)V

    .line 598
    return-void
.end method

.method public blacklist removeAllUidsFromMonitor(ILandroid/os/Bundle;)V
    .registers 4
    .param p1, "networkType"    # I
    .param p2, "b"    # Landroid/os/Bundle;

    .line 552
    invoke-static {}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->getDefaultInstance()Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->removeAllUidsFromMonitor(ILandroid/os/Bundle;)V

    .line 553
    return-void
.end method

.method public blacklist removeINOSListener(Lcom/mediatek/networkpolicymanager/INOSListener;)V
    .registers 3
    .param p1, "listener"    # Lcom/mediatek/networkpolicymanager/INOSListener;

    .line 430
    invoke-static {}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->getDefaultInstance()Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->removeINOSListener(Lcom/mediatek/networkpolicymanager/INOSListener;)V

    .line 431
    return-void
.end method

.method public blacklist removeLinkInfoFromMonitor(ILjava/lang/String;Ljava/lang/String;IIILandroid/os/Bundle;)V
    .registers 16
    .param p1, "networkType"    # I
    .param p2, "srcIp"    # Ljava/lang/String;
    .param p3, "dstIp"    # Ljava/lang/String;
    .param p4, "srcPort"    # I
    .param p5, "dstPort"    # I
    .param p6, "proto"    # I
    .param p7, "b"    # Landroid/os/Bundle;

    .line 586
    invoke-static {}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->getDefaultInstance()Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;

    move-result-object v0

    move v1, p1

    move-object v2, p2

    move-object v3, p3

    move v4, p4

    move v5, p5

    move v6, p6

    move-object v7, p7

    invoke-virtual/range {v0 .. v7}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->removeLinkInfoFromMonitor(ILjava/lang/String;Ljava/lang/String;IIILandroid/os/Bundle;)V

    .line 588
    return-void
.end method

.method public blacklist removeUidFromMonitor(IILandroid/os/Bundle;)V
    .registers 5
    .param p1, "networkType"    # I
    .param p2, "uid"    # I
    .param p3, "b"    # Landroid/os/Bundle;

    .line 542
    invoke-static {}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->getDefaultInstance()Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->removeUidFromMonitor(IILandroid/os/Bundle;)V

    .line 543
    return-void
.end method

.method public blacklist resumeMonitor(ILandroid/os/Bundle;)V
    .registers 4
    .param p1, "networkType"    # I
    .param p2, "b"    # Landroid/os/Bundle;

    .line 473
    invoke-static {}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->getDefaultInstance()Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->resumeMonitor(ILandroid/os/Bundle;)V

    .line 474
    return-void
.end method

.method public blacklist setCfgParm(ILandroid/os/Bundle;)V
    .registers 4
    .param p1, "networkType"    # I
    .param p2, "b"    # Landroid/os/Bundle;

    .line 684
    invoke-static {}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->getDefaultInstance()Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->setCfgParm(ILandroid/os/Bundle;)V

    .line 685
    return-void
.end method

.method public blacklist setFeatureEnabled(Ljava/lang/String;Z)Z
    .registers 5
    .param p1, "feature"    # Ljava/lang/String;
    .param p2, "enabled"    # Z

    .line 139
    invoke-static {}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->getDefaultInstance()Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;

    move-result-object v0

    iget-object v1, p0, Lcom/mediatek/networkpolicymanager/NOSManager;->mContext:Landroid/content/Context;

    invoke-virtual {v0, v1, p1, p2}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->setFeatureEnabled(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method public blacklist setLinkInfoForMonitor(ILjava/lang/String;Ljava/lang/String;IIILandroid/os/Bundle;)V
    .registers 16
    .param p1, "networkType"    # I
    .param p2, "srcIp"    # Ljava/lang/String;
    .param p3, "dstIp"    # Ljava/lang/String;
    .param p4, "srcPort"    # I
    .param p5, "dstPort"    # I
    .param p6, "proto"    # I
    .param p7, "b"    # Landroid/os/Bundle;

    .line 569
    invoke-static {}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->getDefaultInstance()Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;

    move-result-object v0

    move v1, p1

    move-object v2, p2

    move-object v3, p3

    move v4, p4

    move v5, p5

    move v6, p6

    move-object v7, p7

    invoke-virtual/range {v0 .. v7}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->setLinkInfoForMonitor(ILjava/lang/String;Ljava/lang/String;IIILandroid/os/Bundle;)V

    .line 571
    return-void
.end method

.method public blacklist setMonitorSensitivity(IILandroid/os/Bundle;)V
    .registers 5
    .param p1, "networkType"    # I
    .param p2, "sensitivity"    # I
    .param p3, "b"    # Landroid/os/Bundle;

    .line 506
    invoke-static {}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->getDefaultInstance()Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->setMonitorSensitivity(IILandroid/os/Bundle;)V

    .line 508
    return-void
.end method

.method public blacklist setUidForMonitor(IILandroid/os/Bundle;)V
    .registers 5
    .param p1, "networkType"    # I
    .param p2, "uid"    # I
    .param p3, "b"    # Landroid/os/Bundle;

    .line 531
    invoke-static {}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->getDefaultInstance()Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->setUidForMonitor(IILandroid/os/Bundle;)V

    .line 532
    return-void
.end method

.method public blacklist startMonitor(ILandroid/os/Bundle;)V
    .registers 4
    .param p1, "networkType"    # I
    .param p2, "b"    # Landroid/os/Bundle;

    .line 453
    invoke-static {}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->getDefaultInstance()Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->startMonitor(ILandroid/os/Bundle;)V

    .line 454
    return-void
.end method

.method public blacklist stopMonitor(ILandroid/os/Bundle;)V
    .registers 4
    .param p1, "networkType"    # I
    .param p2, "b"    # Landroid/os/Bundle;

    .line 483
    invoke-static {}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->getDefaultInstance()Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->stopMonitor(ILandroid/os/Bundle;)V

    .line 484
    return-void
.end method

.method public blacklist versionSupported(Ljava/lang/String;)I
    .registers 3
    .param p1, "feature"    # Ljava/lang/String;

    .line 123
    invoke-static {}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->getDefaultInstance()Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->versionSupported(Ljava/lang/String;)I

    move-result v0

    return v0
.end method
