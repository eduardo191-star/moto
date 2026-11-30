.class public Lcom/mediatek/net/tethering/TestModeTethering;
.super Ljava/lang/Object;
.source "TestModeTethering.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mediatek/net/tethering/TestModeTethering$TetheringReceiver;,
        Lcom/mediatek/net/tethering/TestModeTethering$NetdAgentWrapper;,
        Lcom/mediatek/net/tethering/TestModeTethering$NetdAgentHidlWrapper;,
        Lcom/mediatek/net/tethering/TestModeTethering$NetdAgentAidlWrapper;
    }
.end annotation


# static fields
.field private static final AUTO_TETHERING_INTENT:Ljava/lang/String; = "com.mediatek.intent.action.TETHERING_CHANGED"

.field private static final TAG:Ljava/lang/String; = "MCSS-Tethering"

.field private static sIsAutoTethering:Z


# instance fields
.field private final mContext:Landroid/content/Context;

.field private final mHandler:Landroid/os/Handler;

.field private final mHandlerThread:Landroid/os/HandlerThread;

.field mTethering:Landroid/net/TetheringManager;


# direct methods
.method static bridge synthetic -$$Nest$fgetmHandler(Lcom/mediatek/net/tethering/TestModeTethering;)Landroid/os/Handler;
    .registers 1

    iget-object p0, p0, Lcom/mediatek/net/tethering/TestModeTethering;->mHandler:Landroid/os/Handler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mcheckEngineerModeSettings(Lcom/mediatek/net/tethering/TestModeTethering;)V
    .registers 1

    invoke-direct {p0}, Lcom/mediatek/net/tethering/TestModeTethering;->checkEngineerModeSettings()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mdisableUsbTethering(Lcom/mediatek/net/tethering/TestModeTethering;)V
    .registers 1

    invoke-direct {p0}, Lcom/mediatek/net/tethering/TestModeTethering;->disableUsbTethering()V

    return-void
.end method

.method static bridge synthetic -$$Nest$menableUsbTethering(Lcom/mediatek/net/tethering/TestModeTethering;)V
    .registers 1

    invoke-direct {p0}, Lcom/mediatek/net/tethering/TestModeTethering;->enableUsbTethering()V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetsIsAutoTethering()Z
    .registers 1

    sget-boolean v0, Lcom/mediatek/net/tethering/TestModeTethering;->sIsAutoTethering:Z

    return v0
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 45
    nop

    .line 46
    const-string v0, "persist.vendor.net.tethering"

    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/mediatek/net/tethering/TestModeTethering;->sIsAutoTethering:Z

    .line 45
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 4
    .param p1, "context"    # Landroid/content/Context;

    .line 53
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 54
    iput-object p1, p0, Lcom/mediatek/net/tethering/TestModeTethering;->mContext:Landroid/content/Context;

    .line 55
    new-instance v0, Landroid/os/HandlerThread;

    const-string v1, "MCSS-Tethering"

    invoke-direct {v0, v1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/mediatek/net/tethering/TestModeTethering;->mHandlerThread:Landroid/os/HandlerThread;

    .line 56
    iget-object v0, p0, Lcom/mediatek/net/tethering/TestModeTethering;->mHandlerThread:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    .line 57
    new-instance v0, Landroid/os/Handler;

    iget-object v1, p0, Lcom/mediatek/net/tethering/TestModeTethering;->mHandlerThread:Landroid/os/HandlerThread;

    invoke-virtual {v1}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/mediatek/net/tethering/TestModeTethering;->mHandler:Landroid/os/Handler;

    .line 58
    iget-object v0, p0, Lcom/mediatek/net/tethering/TestModeTethering;->mContext:Landroid/content/Context;

    const-string v1, "tethering"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/TetheringManager;

    iput-object v0, p0, Lcom/mediatek/net/tethering/TestModeTethering;->mTethering:Landroid/net/TetheringManager;

    .line 59
    return-void
.end method

.method private checkEngineerModeSettings()V
    .registers 5

    .line 207
    nop

    .line 208
    const-string v0, "persist.vendor.radio.bgdata.disabled"

    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    .line 209
    .local v0, "isBgdataDisabled":Z
    if-eqz v0, :cond_22

    .line 210
    invoke-static {}, Lcom/mediatek/net/tethering/TestModeTethering$NetdAgentWrapper;->getNetdAgentWrapper()Lcom/mediatek/net/tethering/TestModeTethering$NetdAgentWrapper;

    move-result-object v1

    .line 211
    .local v1, "netdAgentWrapper":Lcom/mediatek/net/tethering/TestModeTethering$NetdAgentWrapper;
    const-string v2, "MCSS-Tethering"

    if-nez v1, :cond_18

    .line 212
    const-string v3, "No Netagent"

    invoke-static {v2, v3}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 213
    return-void

    .line 215
    :cond_18
    const-string v3, "setIotFirewall"

    invoke-static {v2, v3}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 216
    const-string v2, "netdagent firewall set_nsiot_firewall"

    invoke-virtual {v1, v2}, Lcom/mediatek/net/tethering/TestModeTethering$NetdAgentWrapper;->dispatchNetdagentCmd(Ljava/lang/String;)Z

    .line 218
    .end local v1    # "netdAgentWrapper":Lcom/mediatek/net/tethering/TestModeTethering$NetdAgentWrapper;
    :cond_22
    return-void
.end method

.method private disableUsbTethering()V
    .registers 3

    .line 133
    const-string v0, "MCSS-Tethering"

    const-string v1, "disableUsbTethering"

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 134
    iget-object v0, p0, Lcom/mediatek/net/tethering/TestModeTethering;->mTethering:Landroid/net/TetheringManager;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/net/TetheringManager;->stopTethering(I)V

    .line 135
    return-void
.end method

.method private enableUsbTethering()V
    .registers 5

    .line 108
    const-string v0, "MCSS-Tethering"

    const-string v1, "enableUsbTethering"

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 109
    new-instance v0, Landroid/net/TetheringManager$TetheringRequest$Builder;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/net/TetheringManager$TetheringRequest$Builder;-><init>(I)V

    .line 111
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/net/TetheringManager$TetheringRequest$Builder;->setShouldShowEntitlementUi(Z)Landroid/net/TetheringManager$TetheringRequest$Builder;

    move-result-object v0

    .line 112
    invoke-virtual {v0}, Landroid/net/TetheringManager$TetheringRequest$Builder;->build()Landroid/net/TetheringManager$TetheringRequest;

    move-result-object v0

    .line 114
    .local v0, "tr":Landroid/net/TetheringManager$TetheringRequest;
    iget-object v1, p0, Lcom/mediatek/net/tethering/TestModeTethering;->mTethering:Landroid/net/TetheringManager;

    new-instance v2, Lcom/mediatek/net/tethering/TestModeTethering$2;

    invoke-direct {v2, p0}, Lcom/mediatek/net/tethering/TestModeTethering$2;-><init>(Lcom/mediatek/net/tethering/TestModeTethering;)V

    new-instance v3, Lcom/mediatek/net/tethering/TestModeTethering$3;

    invoke-direct {v3, p0}, Lcom/mediatek/net/tethering/TestModeTethering$3;-><init>(Lcom/mediatek/net/tethering/TestModeTethering;)V

    invoke-virtual {v1, v0, v2, v3}, Landroid/net/TetheringManager;->startTethering(Landroid/net/TetheringManager$TetheringRequest;Ljava/util/concurrent/Executor;Landroid/net/TetheringManager$StartTetheringCallback;)V

    .line 130
    return-void
.end method

.method private setUsbTethering(Z)V
    .registers 4
    .param p1, "enable"    # Z

    .line 78
    iget-object v0, p0, Lcom/mediatek/net/tethering/TestModeTethering;->mContext:Landroid/content/Context;

    const-string v1, "tethering"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/TetheringManager;

    .line 80
    .local v0, "tm":Landroid/net/TetheringManager;
    invoke-virtual {v0, p1}, Landroid/net/TetheringManager;->setUsbTethering(Z)I

    .line 81
    return-void
.end method


# virtual methods
.method public initialize()V
    .registers 5

    .line 62
    const-string v0, "MCSS-Tethering"

    const-string v1, "initialize"

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 63
    iget-object v0, p0, Lcom/mediatek/net/tethering/TestModeTethering;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/mediatek/net/tethering/TestModeTethering$1;

    invoke-direct {v1, p0}, Lcom/mediatek/net/tethering/TestModeTethering$1;-><init>(Lcom/mediatek/net/tethering/TestModeTethering;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 70
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 71
    .local v0, "filter":Landroid/content/IntentFilter;
    const-string v1, "com.mediatek.intent.action.TETHERING_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 72
    sget-boolean v1, Lcom/mediatek/net/tethering/TestModeTethering;->sIsAutoTethering:Z

    if-eqz v1, :cond_24

    .line 73
    const-string v1, "android.intent.action.BOOT_COMPLETED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 75
    :cond_24
    iget-object v1, p0, Lcom/mediatek/net/tethering/TestModeTethering;->mContext:Landroid/content/Context;

    new-instance v2, Lcom/mediatek/net/tethering/TestModeTethering$TetheringReceiver;

    const/4 v3, 0x0

    invoke-direct {v2, p0, v3}, Lcom/mediatek/net/tethering/TestModeTethering$TetheringReceiver;-><init>(Lcom/mediatek/net/tethering/TestModeTethering;Lcom/mediatek/net/tethering/TestModeTethering$TetheringReceiver-IA;)V

    const/4 v3, 0x2

    invoke-virtual {v1, v2, v0, v3}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)Landroid/content/Intent;

    .line 76
    return-void
.end method
