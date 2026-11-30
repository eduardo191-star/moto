.class public Lcom/mediatek/boostfwk/policy/launch/LaunchPolicy;
.super Ljava/lang/Object;
.source "LaunchPolicy.java"


# static fields
.field private static final blacklist MTKPOWER_HINT_PROCESS_CREATE:I = 0x15

.field private static final blacklist MTKPOWER_HINT_PROCESS_CREATE_PERF_MODE:I = 0x39

.field private static final blacklist PERF_RES_POWER_END_HINT_HOLD_TIME:I = 0x3410300

.field private static final blacklist RELEASE_LAUNCH_DURATION:I = 0xbb8

.field private static final blacklist TAG:Ljava/lang/String; = "SBE-LaunchPolicy"


# instance fields
.field private blacklist mPerfLockRsc:[I

.field private blacklist mPowerHalService:Lcom/mediatek/powerhalmgr/PowerHalMgr;

.field private blacklist mPowerHandle:I


# direct methods
.method public constructor blacklist <init>()V
    .registers 5

    .line 57
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 47
    const/4 v0, 0x0

    iput v0, p0, Lcom/mediatek/boostfwk/policy/launch/LaunchPolicy;->mPowerHandle:I

    .line 58
    invoke-static {}, Lcom/mediatek/powerhalmgr/PowerHalMgrFactory;->getInstance()Lcom/mediatek/powerhalmgr/PowerHalMgrFactory;

    move-result-object v0

    .line 59
    invoke-virtual {v0}, Lcom/mediatek/powerhalmgr/PowerHalMgrFactory;->makePowerHalMgr()Lcom/mediatek/powerhalmgr/PowerHalMgr;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/boostfwk/policy/launch/LaunchPolicy;->mPowerHalService:Lcom/mediatek/powerhalmgr/PowerHalMgr;

    .line 61
    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->getLaunchVersion()I

    move-result v0

    const/4 v1, 0x1

    const/16 v2, 0x15

    const v3, 0x3410300

    if-lt v0, v1, :cond_25

    .line 62
    const/16 v0, 0x39

    filled-new-array {v3, v2, v3, v0}, [I

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/boostfwk/policy/launch/LaunchPolicy;->mPerfLockRsc:[I

    goto :goto_2b

    .line 67
    :cond_25
    filled-new-array {v3, v2}, [I

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/boostfwk/policy/launch/LaunchPolicy;->mPerfLockRsc:[I

    .line 70
    :goto_2b
    return-void
.end method

.method private blacklist perfLockAcquire([I)V
    .registers 5
    .param p1, "resList"    # [I

    .line 81
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/launch/LaunchPolicy;->mPowerHalService:Lcom/mediatek/powerhalmgr/PowerHalMgr;

    if-eqz v0, :cond_17

    .line 82
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/launch/LaunchPolicy;->mPowerHalService:Lcom/mediatek/powerhalmgr/PowerHalMgr;

    iget v1, p0, Lcom/mediatek/boostfwk/policy/launch/LaunchPolicy;->mPowerHandle:I

    const/16 v2, 0xbb8

    invoke-virtual {v0, v1, v2, p1}, Lcom/mediatek/powerhalmgr/PowerHalMgr;->perfLockAcquire(II[I)I

    move-result v0

    iput v0, p0, Lcom/mediatek/boostfwk/policy/launch/LaunchPolicy;->mPowerHandle:I

    .line 84
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/launch/LaunchPolicy;->mPowerHalService:Lcom/mediatek/powerhalmgr/PowerHalMgr;

    iget v1, p0, Lcom/mediatek/boostfwk/policy/launch/LaunchPolicy;->mPowerHandle:I

    invoke-virtual {v0, v1}, Lcom/mediatek/powerhalmgr/PowerHalMgr;->perfLockRelease(I)V

    .line 86
    :cond_17
    return-void
.end method


# virtual methods
.method public blacklist boostEnd(Ljava/lang/String;)V
    .registers 5
    .param p1, "pkgName"    # Ljava/lang/String;

    .line 73
    const-string v0, "SBE boost end"

    const-wide/16 v1, 0x40

    invoke-static {v1, v2, v0}, Landroid/os/Trace;->traceBegin(JLjava/lang/String;)V

    .line 75
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/launch/LaunchPolicy;->mPerfLockRsc:[I

    invoke-direct {p0, v0}, Lcom/mediatek/boostfwk/policy/launch/LaunchPolicy;->perfLockAcquire([I)V

    .line 77
    invoke-static {v1, v2}, Landroid/os/Trace;->traceEnd(J)V

    .line 78
    return-void
.end method
