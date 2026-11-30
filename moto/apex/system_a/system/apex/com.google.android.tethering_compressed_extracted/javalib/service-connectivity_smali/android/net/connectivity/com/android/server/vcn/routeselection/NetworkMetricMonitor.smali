.class public abstract Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor;
.super Ljava/lang/Object;
.source "NetworkMetricMonitor.java"

# interfaces
.implements Ljava/lang/AutoCloseable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor$NetworkMetricMonitorCallback;,
        Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor$ExitPenaltyBoxRunnable;,
        Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor$IpSecTransformWrapper;
    }
.end annotation


# static fields
.field public static final PENALTY_TIMEOUT_MINUTES_DEFAULT:[I

.field private static final TAG:Ljava/lang/String;


# instance fields
.field private final mCallback:Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor$NetworkMetricMonitorCallback;

.field private final mCancellationToken:Ljava/lang/Object;

.field private final mCloseGuard:Landroid/util/CloseGuard;

.field private final mHandler:Landroid/os/Handler;

.field private mIsPenalized:Z

.field private mIsSelectedUnderlyingNetwork:Z

.field private mIsStarted:Z

.field private mIsValidationSucceeded:Z

.field private final mNetwork:Landroid/net/Network;

.field private mPenaltyTimeoutIterator:Ljava/util/ListIterator;

.field private final mVcnContext:Landroid/net/connectivity/com/android/server/vcn/VcnContext;


# direct methods
.method static bridge synthetic -$$Nest$fgetmCallback(Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor;)Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor$NetworkMetricMonitorCallback;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor;->mCallback:Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor$NetworkMetricMonitorCallback;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmIsPenalized(Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor;->mIsPenalized:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fputmIsPenalized(Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor;Z)V
    .registers 2

    .line 0
    iput-boolean p1, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor;->mIsPenalized:Z

    return-void
.end method

.method static constructor <clinit>()V
    .registers 4

    .line 51
    const-class v0, Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor;->TAG:Ljava/lang/String;

    const/16 v0, 0x8

    const/16 v1, 0x10

    const/4 v2, 0x2

    const/4 v3, 0x4

    .line 55
    filled-new-array {v2, v3, v0, v1}, [I

    move-result-object v0

    sput-object v0, Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor;->PENALTY_TIMEOUT_MINUTES_DEFAULT:[I

    return-void
.end method

.method protected constructor <init>(Landroid/net/connectivity/com/android/server/vcn/VcnContext;Landroid/net/Network;Landroid/net/connectivity/com/android/server/vcn/VcnCarrierConfig;Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor$NetworkMetricMonitorCallback;)V
    .registers 6

    .line 78
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 58
    new-instance v0, Landroid/util/CloseGuard;

    invoke-direct {v0}, Landroid/util/CloseGuard;-><init>()V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor;->mCloseGuard:Landroid/util/CloseGuard;

    .line 64
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor;->mCancellationToken:Ljava/lang/Object;

    .line 79
    const-string v0, "Missing vcnContext"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor;->mVcnContext:Landroid/net/connectivity/com/android/server/vcn/VcnContext;

    .line 80
    const-string p1, "Missing network"

    invoke-static {p2, p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-object p1, p2

    check-cast p1, Landroid/net/Network;

    iput-object p2, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor;->mNetwork:Landroid/net/Network;

    .line 81
    const-string p1, "Missing callback"

    invoke-static {p4, p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    check-cast p4, Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor$NetworkMetricMonitorCallback;

    iput-object p4, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor;->mCallback:Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor$NetworkMetricMonitorCallback;

    .line 83
    new-instance p1, Landroid/os/Handler;

    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor;->getVcnContext()Landroid/net/connectivity/com/android/server/vcn/VcnContext;

    move-result-object p2

    invoke-virtual {p2}, Landroid/net/connectivity/com/android/server/vcn/VcnContext;->getLooper()Landroid/os/Looper;

    move-result-object p2

    invoke-direct {p1, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor;->mHandler:Landroid/os/Handler;

    const/4 p1, 0x0

    .line 85
    iput-boolean p1, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor;->mIsSelectedUnderlyingNetwork:Z

    .line 86
    iput-boolean p1, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor;->mIsStarted:Z

    const/4 p2, 0x1

    .line 89
    iput-boolean p2, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor;->mIsValidationSucceeded:Z

    .line 91
    invoke-virtual {p3}, Landroid/net/connectivity/com/android/server/vcn/VcnCarrierConfig;->getNwSelectPenaltyTimeoutMillis()Ljava/util/List;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/List;->listIterator()Ljava/util/ListIterator;

    move-result-object p2

    iput-object p2, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor;->mPenaltyTimeoutIterator:Ljava/util/ListIterator;

    .line 92
    iput-boolean p1, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor;->mIsPenalized:Z

    .line 94
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor;->validate()V

    return-void
.end method

.method private getClassName()Ljava/lang/String;
    .registers 1

    .line 336
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method protected static logV(Ljava/lang/String;Ljava/lang/String;)V
    .registers 2

    .line 0
    return-void
.end method

.method private static rewind(Ljava/util/ListIterator;)V
    .registers 2

    .line 143
    :goto_0
    invoke-interface {p0}, Ljava/util/ListIterator;->hasPrevious()Z

    move-result v0

    if-eqz v0, :cond_a

    invoke-interface {p0}, Ljava/util/ListIterator;->previous()Ljava/lang/Object;

    goto :goto_0

    :cond_a
    return-void
.end method

.method private validate()V
    .registers 5

    .line 98
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor;->mPenaltyTimeoutIterator:Ljava/util/ListIterator;

    invoke-interface {v0}, Ljava/util/ListIterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3b

    .line 102
    :goto_8
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor;->mPenaltyTimeoutIterator:Ljava/util/ListIterator;

    invoke-interface {v0}, Ljava/util/ListIterator;->hasNext()Z

    move-result v0

    .line 109
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor;->mPenaltyTimeoutIterator:Ljava/util/ListIterator;

    if-eqz v0, :cond_37

    .line 103
    invoke-interface {v1}, Ljava/util/ListIterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    const-wide/16 v2, 0x1

    cmp-long v2, v0, v2

    if-ltz v2, :cond_23

    goto :goto_8

    .line 105
    :cond_23
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Invalid penalty timeout "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 109
    :cond_37
    invoke-static {v1}, Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor;->rewind(Ljava/util/ListIterator;)V

    return-void

    .line 99
    :cond_3b
    const-string p0, "Penalty Timeout Millis list is empty"

    invoke-static {p0}, Lcom/android/server/thread/ThreadNetworkShellCommand$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public close()V
    .registers 3

    .line 315
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor;->mCloseGuard:Landroid/util/CloseGuard;

    invoke-virtual {v0}, Landroid/util/CloseGuard;->close()V

    .line 316
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor;->mHandler:Landroid/os/Handler;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor;->mCancellationToken:Ljava/lang/Object;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndEqualMessages(Ljava/lang/Object;)V

    .line 318
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor;->stop()V

    return-void
.end method

.method protected finalize()V
    .registers 2

    .line 326
    :try_start_0
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor;->mCloseGuard:Landroid/util/CloseGuard;

    if-eqz v0, :cond_a

    .line 327
    invoke-virtual {v0}, Landroid/util/CloseGuard;->warnIfOpen()V

    goto :goto_a

    :catchall_8
    move-exception v0

    goto :goto_11

    .line 329
    :cond_a
    :goto_a
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor;->close()V
    :try_end_d
    .catchall {:try_start_0 .. :try_end_d} :catchall_8

    .line 331
    invoke-super {p0}, Ljava/lang/Object;->finalize()V

    return-void

    :goto_11
    invoke-super {p0}, Ljava/lang/Object;->finalize()V

    .line 332
    throw v0
.end method

.method protected getLogPrefix()Ljava/lang/String;
    .registers 3

    .line 340
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, " [Network "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor;->mNetwork:Landroid/net/Network;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, "] "

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getNetwork()Landroid/net/Network;
    .registers 1

    .line 309
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor;->mNetwork:Landroid/net/Network;

    return-object p0
.end method

.method public getVcnContext()Landroid/net/connectivity/com/android/server/vcn/VcnContext;
    .registers 1

    .line 304
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor;->mVcnContext:Landroid/net/connectivity/com/android/server/vcn/VcnContext;

    return-object p0
.end method

.method public isPenalized()Z
    .registers 1

    .line 291
    iget-boolean p0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor;->mIsPenalized:Z

    return p0
.end method

.method public isSelectedUnderlyingNetwork()Z
    .registers 1

    .line 295
    iget-boolean p0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor;->mIsSelectedUnderlyingNetwork:Z

    return p0
.end method

.method public isStarted()Z
    .registers 1

    .line 299
    iget-boolean p0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor;->mIsStarted:Z

    return p0
.end method

.method protected logInfo(Ljava/lang/String;)V
    .registers 5

    .line 351
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor;->getClassName()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor;->getLogPrefix()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 352
    sget-object v0, Landroid/net/connectivity/com/android/server/VcnManagementService;->LOCAL_LOG:Landroid/net/connectivity/android/util/LocalLog;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "[INFO ] "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor;->getClassName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor;->getLogPrefix()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/net/connectivity/android/util/LocalLog;->log(Ljava/lang/String;)V

    return-void
.end method

.method protected logV(Ljava/lang/String;)V
    .registers 2

    .line 0
    return-void
.end method

.method protected logW(Ljava/lang/String;)V
    .registers 5

    .line 356
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor;->getClassName()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor;->getLogPrefix()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 357
    sget-object v0, Landroid/net/connectivity/com/android/server/VcnManagementService;->LOCAL_LOG:Landroid/net/connectivity/android/util/LocalLog;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "[WARN ] "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor;->getClassName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor;->getLogPrefix()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/net/connectivity/android/util/LocalLog;->log(Ljava/lang/String;)V

    return-void
.end method

.method protected logWtf(Ljava/lang/String;)V
    .registers 5

    .line 361
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor;->getClassName()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor;->getLogPrefix()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    .line 362
    sget-object v0, Landroid/net/connectivity/com/android/server/VcnManagementService;->LOCAL_LOG:Landroid/net/connectivity/android/util/LocalLog;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "[WTF ] "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor;->getClassName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor;->getLogPrefix()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/net/connectivity/android/util/LocalLog;->log(Ljava/lang/String;)V

    return-void
.end method

.method public abstract onLinkPropertiesOrCapabilitiesChanged()V
.end method

.method protected abstract onSelectedUnderlyingNetworkChanged()V
.end method

.method protected onValidationResultReceivedInternal(Z)V
    .registers 7

    .line 162
    iget-boolean v0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor;->mIsPenalized:Z

    xor-int/lit8 v1, p1, 0x1

    .line 163
    iput-boolean v1, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor;->mIsPenalized:Z

    .line 165
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "#onValidationResultReceivedInternal: isSucceeded "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor;->logV(Ljava/lang/String;)V

    .line 167
    iget-boolean p1, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor;->mIsPenalized:Z

    if-nez p1, :cond_28

    .line 170
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor;->mPenaltyTimeoutIterator:Ljava/util/ListIterator;

    invoke-static {p1}, Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor;->rewind(Ljava/util/ListIterator;)V

    .line 171
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor;->mHandler:Landroid/os/Handler;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor;->mCancellationToken:Ljava/lang/Object;

    invoke-virtual {p1, v1}, Landroid/os/Handler;->removeCallbacksAndEqualMessages(Ljava/lang/Object;)V

    goto :goto_67

    :cond_28
    if-nez v0, :cond_67

    .line 180
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor;->mPenaltyTimeoutIterator:Ljava/util/ListIterator;

    invoke-interface {p1}, Ljava/util/ListIterator;->hasNext()Z

    move-result p1

    .line 182
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor;->mPenaltyTimeoutIterator:Ljava/util/ListIterator;

    if-eqz p1, :cond_3b

    .line 181
    invoke-interface {v1}, Ljava/util/ListIterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    goto :goto_41

    .line 182
    :cond_3b
    invoke-interface {v1}, Ljava/util/ListIterator;->previous()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    .line 180
    :goto_41
    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    .line 184
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor;->mHandler:Landroid/os/Handler;

    new-instance v3, Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor$ExitPenaltyBoxRunnable;

    invoke-direct {v3, p0}, Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor$ExitPenaltyBoxRunnable;-><init>(Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor;)V

    iget-object v4, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor;->mCancellationToken:Ljava/lang/Object;

    invoke-virtual {p1, v3, v4, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;Ljava/lang/Object;J)Z

    .line 186
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v3, "#onValidationResultReceivedInternal: Penalize for "

    invoke-direct {p1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, "ms"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor;->logInfo(Ljava/lang/String;)V

    .line 193
    :cond_67
    :goto_67
    iget-boolean p1, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor;->mIsPenalized:Z

    if-eq v0, p1, :cond_70

    .line 194
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor;->mCallback:Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor$NetworkMetricMonitorCallback;

    invoke-interface {p0}, Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor$NetworkMetricMonitorCallback;->onIsPenalizedChanged()V

    :cond_70
    return-void
.end method

.method public setCarrierConfig(Landroid/net/connectivity/com/android/server/vcn/VcnCarrierConfig;)V
    .registers 2

    .line 277
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/vcn/VcnCarrierConfig;->getNwSelectPenaltyTimeoutMillis()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->listIterator()Ljava/util/ListIterator;

    move-result-object p1

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor;->mPenaltyTimeoutIterator:Ljava/util/ListIterator;

    .line 278
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor;->validate()V

    return-void
.end method

.method public setInboundTransform(Landroid/net/IpSecTransform;)V
    .registers 3

    .line 259
    new-instance v0, Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor$IpSecTransformWrapper;

    invoke-direct {v0, p1}, Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor$IpSecTransformWrapper;-><init>(Landroid/net/IpSecTransform;)V

    invoke-virtual {p0, v0}, Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor;->setInboundTransformInternal(Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor$IpSecTransformWrapper;)V

    return-void
.end method

.method public setInboundTransformInternal(Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor$IpSecTransformWrapper;)V
    .registers 2

    .line 0
    return-void
.end method

.method public setIsSelectedUnderlyingNetwork(Z)V
    .registers 3

    .line 211
    iget-boolean v0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor;->mIsSelectedUnderlyingNetwork:Z

    if-ne v0, p1, :cond_5

    return-void

    .line 215
    :cond_5
    iput-boolean p1, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor;->mIsSelectedUnderlyingNetwork:Z

    .line 216
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor;->onSelectedUnderlyingNetworkChanged()V

    return-void
.end method

.method protected start()V
    .registers 2

    const/4 v0, 0x1

    .line 130
    iput-boolean v0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor;->mIsStarted:Z

    return-void
.end method

.method public stop()V
    .registers 2

    const/4 v0, 0x0

    .line 139
    iput-boolean v0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor;->mIsStarted:Z

    return-void
.end method
