.class public Lmotorola/core_services/perf/MotoPerfManagerWrapper;
.super Ljava/lang/Object;
.source "MotoPerfManagerWrapper.java"


# static fields
.field private static final TAG:Ljava/lang/String;

.field private static sInstance:Lmotorola/core_services/perf/MotoPerfManagerWrapper;


# instance fields
.field private final mContext:Landroid/content/Context;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 7
    const-class v0, Lmotorola/core_services/perf/MotoPerfManagerWrapper;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lmotorola/core_services/perf/MotoPerfManagerWrapper;->TAG:Ljava/lang/String;

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;)V
    .registers 3
    .param p1, "context"    # Landroid/content/Context;

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 21
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lmotorola/core_services/perf/MotoPerfManagerWrapper;->mContext:Landroid/content/Context;

    .line 22
    return-void
.end method

.method public static getInstance(Landroid/content/Context;)Lmotorola/core_services/perf/MotoPerfManagerWrapper;
    .registers 3
    .param p0, "context"    # Landroid/content/Context;

    .line 12
    const-class v0, Lmotorola/core_services/perf/MotoPerfManagerWrapper;

    monitor-enter v0

    .line 13
    :try_start_3
    sget-object v1, Lmotorola/core_services/perf/MotoPerfManagerWrapper;->sInstance:Lmotorola/core_services/perf/MotoPerfManagerWrapper;

    if-nez v1, :cond_e

    .line 14
    new-instance v1, Lmotorola/core_services/perf/MotoPerfManagerWrapper;

    invoke-direct {v1, p0}, Lmotorola/core_services/perf/MotoPerfManagerWrapper;-><init>(Landroid/content/Context;)V

    sput-object v1, Lmotorola/core_services/perf/MotoPerfManagerWrapper;->sInstance:Lmotorola/core_services/perf/MotoPerfManagerWrapper;

    .line 16
    :cond_e
    monitor-exit v0
    :try_end_f
    .catchall {:try_start_3 .. :try_end_f} :catchall_12

    .line 17
    sget-object v0, Lmotorola/core_services/perf/MotoPerfManagerWrapper;->sInstance:Lmotorola/core_services/perf/MotoPerfManagerWrapper;

    return-object v0

    .line 16
    :catchall_12
    move-exception v1

    :try_start_13
    monitor-exit v0
    :try_end_14
    .catchall {:try_start_13 .. :try_end_14} :catchall_12

    throw v1
.end method


# virtual methods
.method public perfHintEnd(I)V
    .registers 2
    .param p1, "hintId"    # I

    .line 28
    return-void
.end method

.method public perfHintStart(IILandroid/os/Bundle;)V
    .registers 4
    .param p1, "hintId"    # I
    .param p2, "duration"    # I
    .param p3, "state"    # Landroid/os/Bundle;

    .line 25
    return-void
.end method
