.class abstract Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers$RequestInfo;
.super Ljava/lang/Object;
.source "NetworkStatsObservers.java"

# interfaces
.implements Landroid/os/IBinder$DeathRecipient;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x40a
    name = "RequestInfo"
.end annotation


# instance fields
.field protected final mAccessLevel:I

.field private final mCallback:Landroid/net/connectivity/android/net/netstats/IUsageCallback;

.field protected final mCallingPackage:Ljava/lang/String;

.field protected final mCallingPid:I

.field protected final mCallingUid:I

.field protected mCollection:Landroid/net/NetworkStatsCollection;

.field protected mRecorder:Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;

.field protected final mRequest:Landroid/net/DataUsageRequest;

.field private final mStatsObserver:Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers;


# direct methods
.method static bridge synthetic -$$Nest$mcallCallback(Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers$RequestInfo;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers$RequestInfo;->callCallback(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$munlinkDeathRecipient(Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers$RequestInfo;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers$RequestInfo;->unlinkDeathRecipient()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mupdateStats(Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers$RequestInfo;Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers$StatsContext;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers$RequestInfo;->updateStats(Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers$StatsContext;)V

    return-void
.end method

.method constructor <init>(Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers;Landroid/net/DataUsageRequest;Landroid/net/connectivity/android/net/netstats/IUsageCallback;IILjava/lang/String;I)V
    .registers 8

    .line 272
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 273
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers$RequestInfo;->mStatsObserver:Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers;

    .line 274
    iput-object p2, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers$RequestInfo;->mRequest:Landroid/net/DataUsageRequest;

    .line 275
    iput-object p3, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers$RequestInfo;->mCallback:Landroid/net/connectivity/android/net/netstats/IUsageCallback;

    .line 276
    iput p4, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers$RequestInfo;->mCallingPid:I

    .line 277
    iput p5, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers$RequestInfo;->mCallingUid:I

    .line 278
    iput-object p6, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers$RequestInfo;->mCallingPackage:Ljava/lang/String;

    .line 279
    iput p7, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers$RequestInfo;->mAccessLevel:I

    .line 282
    :try_start_11
    invoke-interface {p3}, Landroid/net/connectivity/android/net/netstats/IUsageCallback;->asBinder()Landroid/os/IBinder;

    move-result-object p1

    const/4 p2, 0x0

    invoke-interface {p1, p0, p2}, Landroid/os/IBinder;->linkToDeath(Landroid/os/IBinder$DeathRecipient;I)V
    :try_end_19
    .catch Landroid/os/RemoteException; {:try_start_11 .. :try_end_19} :catch_1a

    return-void

    .line 284
    :catch_1a
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers$RequestInfo;->binderDied()V

    return-void
.end method

.method private callCallback(I)V
    .registers 3

    if-eqz p1, :cond_e

    const/4 v0, 0x1

    if-eq p1, v0, :cond_6

    return-void

    .line 337
    :cond_6
    :try_start_6
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers$RequestInfo;->mCallback:Landroid/net/connectivity/android/net/netstats/IUsageCallback;

    iget-object v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers$RequestInfo;->mRequest:Landroid/net/DataUsageRequest;

    invoke-interface {p1, v0}, Landroid/net/connectivity/android/net/netstats/IUsageCallback;->onCallbackReleased(Landroid/net/DataUsageRequest;)V

    return-void

    .line 334
    :cond_e
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers$RequestInfo;->mCallback:Landroid/net/connectivity/android/net/netstats/IUsageCallback;

    iget-object v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers$RequestInfo;->mRequest:Landroid/net/DataUsageRequest;

    invoke-interface {p1, v0}, Landroid/net/connectivity/android/net/netstats/IUsageCallback;->onThresholdReached(Landroid/net/DataUsageRequest;)V
    :try_end_15
    .catch Landroid/os/RemoteException; {:try_start_6 .. :try_end_15} :catch_16

    return-void

    .line 342
    :catch_16
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "RemoteException caught trying to send a callback msg for "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers$RequestInfo;->mRequest:Landroid/net/DataUsageRequest;

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "NetworkStatsObservers"

    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private resetRecorder()V
    .registers 2

    .line 347
    new-instance v0, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;

    invoke-direct {v0}, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;-><init>()V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers$RequestInfo;->mRecorder:Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;

    .line 348
    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;->getSinceBoot()Landroid/net/NetworkStatsCollection;

    move-result-object v0

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers$RequestInfo;->mCollection:Landroid/net/NetworkStatsCollection;

    return-void
.end method

.method private unlinkDeathRecipient()V
    .registers 3

    .line 305
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers$RequestInfo;->mCallback:Landroid/net/connectivity/android/net/netstats/IUsageCallback;

    invoke-interface {v0}, Landroid/net/connectivity/android/net/netstats/IUsageCallback;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    const/4 v1, 0x0

    invoke-interface {v0, p0, v1}, Landroid/os/IBinder;->unlinkToDeath(Landroid/os/IBinder$DeathRecipient;I)Z

    return-void
.end method

.method private updateStats(Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers$StatsContext;)V
    .registers 3

    .line 312
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers$RequestInfo;->mRecorder:Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;

    if-nez v0, :cond_b

    .line 314
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers$RequestInfo;->resetRecorder()V

    .line 315
    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers$RequestInfo;->recordSample(Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers$StatsContext;)V

    return-void

    .line 318
    :cond_b
    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers$RequestInfo;->recordSample(Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers$StatsContext;)V

    .line 320
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers$RequestInfo;->checkStats()Z

    move-result p1

    if-eqz p1, :cond_1b

    .line 321
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers$RequestInfo;->resetRecorder()V

    const/4 p1, 0x0

    .line 322
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers$RequestInfo;->callCallback(I)V

    :cond_1b
    return-void
.end method


# virtual methods
.method public binderDied()V
    .registers 4

    .line 293
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers$RequestInfo;->mStatsObserver:Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers$RequestInfo;->mRequest:Landroid/net/DataUsageRequest;

    const/16 v2, 0x3e8

    invoke-virtual {v0, v1, v2}, Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers;->unregister(Landroid/net/DataUsageRequest;I)V

    const/4 v0, 0x1

    .line 294
    invoke-direct {p0, v0}, Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers$RequestInfo;->callCallback(I)V

    return-void
.end method

.method protected abstract checkStats()Z
.end method

.method protected abstract recordSample(Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers$StatsContext;)V
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 299
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "RequestInfo from pid/uid:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers$RequestInfo;->mCallingPid:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers$RequestInfo;->mCallingUid:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers$RequestInfo;->mCallingPackage:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ") for "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers$RequestInfo;->mRequest:Landroid/net/DataUsageRequest;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " accessLevel:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers$RequestInfo;->mAccessLevel:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
