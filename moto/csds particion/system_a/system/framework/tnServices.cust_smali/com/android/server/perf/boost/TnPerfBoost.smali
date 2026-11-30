.class public Lcom/android/server/perf/boost/TnPerfBoost;
.super Ljava/lang/Object;
.source "TnPerfBoost.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/perf/boost/TnPerfBoost$Request;
    }
.end annotation


# static fields
.field private static final DEBUG:Z

.field private static final TAG:Ljava/lang/String; = "TnPerfBoost"

.field private static mRequest:Lcom/android/server/perf/boost/TnPerfBoost$Request;


# instance fields
.field private final mMtkPowerHal:Lcom/mediatek/powerhalmgr/PowerHalMgr;

.field public mPowerHalWrap:Lcom/mediatek/powerhalwrapper/PowerHalWrapper;


# direct methods
.method static bridge synthetic -$$Nest$mmtkGameModeEnable(Lcom/android/server/perf/boost/TnPerfBoost;II)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/android/server/perf/boost/TnPerfBoost;->mtkGameModeEnable(II)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mperfLockAcquire(Lcom/android/server/perf/boost/TnPerfBoost;Lcom/android/server/perf/boost/TnPerfBoost$Request;)I
    .registers 2

    invoke-direct {p0, p1}, Lcom/android/server/perf/boost/TnPerfBoost;->perfLockAcquire(Lcom/android/server/perf/boost/TnPerfBoost$Request;)I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mperfLockRelease(Lcom/android/server/perf/boost/TnPerfBoost;I)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/android/server/perf/boost/TnPerfBoost;->perfLockRelease(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetDEBUG()Z
    .registers 1

    sget-boolean v0, Lcom/android/server/perf/boost/TnPerfBoost;->DEBUG:Z

    return v0
.end method

.method static constructor <clinit>()V
    .registers 1

    .line 19
    sget-boolean v0, Lcom/android/server/perf/TnPerformanceService;->DEBUG:Z

    sput-boolean v0, Lcom/android/server/perf/boost/TnPerfBoost;->DEBUG:Z

    return-void
.end method

.method private constructor <init>()V
    .registers 2

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 17
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/server/perf/boost/TnPerfBoost;->mPowerHalWrap:Lcom/mediatek/powerhalwrapper/PowerHalWrapper;

    .line 22
    invoke-static {}, Lcom/mediatek/powerhalmgr/PowerHalMgrFactory;->getInstance()Lcom/mediatek/powerhalmgr/PowerHalMgrFactory;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mediatek/powerhalmgr/PowerHalMgrFactory;->makePowerHalMgr()Lcom/mediatek/powerhalmgr/PowerHalMgr;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/perf/boost/TnPerfBoost;->mMtkPowerHal:Lcom/mediatek/powerhalmgr/PowerHalMgr;

    .line 23
    invoke-static {}, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->getInstance()Lcom/mediatek/powerhalwrapper/PowerHalWrapper;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/perf/boost/TnPerfBoost;->mPowerHalWrap:Lcom/mediatek/powerhalwrapper/PowerHalWrapper;

    .line 24
    return-void
.end method

.method public static getRequest()Lcom/android/server/perf/boost/TnPerfBoost$Request;
    .registers 2

    .line 27
    sget-object v0, Lcom/android/server/perf/boost/TnPerfBoost;->mRequest:Lcom/android/server/perf/boost/TnPerfBoost$Request;

    if-nez v0, :cond_10

    .line 28
    new-instance v0, Lcom/android/server/perf/boost/TnPerfBoost$Request;

    new-instance v1, Lcom/android/server/perf/boost/TnPerfBoost;

    invoke-direct {v1}, Lcom/android/server/perf/boost/TnPerfBoost;-><init>()V

    invoke-direct {v0, v1}, Lcom/android/server/perf/boost/TnPerfBoost$Request;-><init>(Lcom/android/server/perf/boost/TnPerfBoost;)V

    sput-object v0, Lcom/android/server/perf/boost/TnPerfBoost;->mRequest:Lcom/android/server/perf/boost/TnPerfBoost$Request;

    .line 30
    :cond_10
    sget-object v0, Lcom/android/server/perf/boost/TnPerfBoost;->mRequest:Lcom/android/server/perf/boost/TnPerfBoost$Request;

    return-object v0
.end method

.method private mtkGameModeEnable(II)V
    .registers 4
    .param p1, "enable"    # I
    .param p2, "pid"    # I

    .line 45
    iget-object v0, p0, Lcom/android/server/perf/boost/TnPerfBoost;->mPowerHalWrap:Lcom/mediatek/powerhalwrapper/PowerHalWrapper;

    invoke-virtual {v0, p1, p2}, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->mtkGameModeEnable(II)V

    .line 46
    return-void
.end method

.method private perfLockAcquire(Lcom/android/server/perf/boost/TnPerfBoost$Request;)I
    .registers 6
    .param p1, "request"    # Lcom/android/server/perf/boost/TnPerfBoost$Request;

    .line 34
    const/high16 v0, 0x3000000

    iget v1, p1, Lcom/android/server/perf/boost/TnPerfBoost$Request;->thermalPolicy:I

    filled-new-array {v0, v1}, [I

    move-result-object v0

    .line 35
    .local v0, "resList":[I
    iget-object v1, p0, Lcom/android/server/perf/boost/TnPerfBoost;->mMtkPowerHal:Lcom/mediatek/powerhalmgr/PowerHalMgr;

    const/4 v2, 0x0

    iget v3, p1, Lcom/android/server/perf/boost/TnPerfBoost$Request;->duration:I

    invoke-virtual {v1, v2, v3, v0}, Lcom/mediatek/powerhalmgr/PowerHalMgr;->perfLockAcquire(II[I)I

    move-result v1

    return v1
.end method

.method private perfLockRelease(I)V
    .registers 3
    .param p1, "handle"    # I

    .line 39
    if-lez p1, :cond_7

    .line 40
    iget-object v0, p0, Lcom/android/server/perf/boost/TnPerfBoost;->mMtkPowerHal:Lcom/mediatek/powerhalmgr/PowerHalMgr;

    invoke-virtual {v0, p1}, Lcom/mediatek/powerhalmgr/PowerHalMgr;->perfLockRelease(I)V

    .line 42
    :cond_7
    return-void
.end method
