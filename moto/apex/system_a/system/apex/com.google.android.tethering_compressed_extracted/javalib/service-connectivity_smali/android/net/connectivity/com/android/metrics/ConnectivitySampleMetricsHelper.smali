.class public Landroid/net/connectivity/com/android/metrics/ConnectivitySampleMetricsHelper;
.super Ljava/lang/Object;
.source "ConnectivitySampleMetricsHelper.java"

# interfaces
.implements Landroid/app/StatsManager$StatsPullAtomCallback;


# static fields
.field private static final TAG:Ljava/lang/String;


# instance fields
.field final mDelegate:Ljava/util/function/Supplier;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 35
    const-class v0, Landroid/net/connectivity/com/android/metrics/ConnectivitySampleMetricsHelper;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Landroid/net/connectivity/com/android/metrics/ConnectivitySampleMetricsHelper;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Ljava/util/function/Supplier;)V
    .registers 2

    .line 64
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 65
    iput-object p1, p0, Landroid/net/connectivity/com/android/metrics/ConnectivitySampleMetricsHelper;->mDelegate:Ljava/util/function/Supplier;

    return-void
.end method

.method public static start(Landroid/content/Context;Landroid/os/Handler;ILjava/util/function/Supplier;)V
    .registers 5

    .line 56
    new-instance v0, Landroid/net/connectivity/com/android/metrics/ConnectivitySampleMetricsHelper;

    invoke-direct {v0, p3}, Landroid/net/connectivity/com/android/metrics/ConnectivitySampleMetricsHelper;-><init>(Ljava/util/function/Supplier;)V

    .line 58
    const-class p3, Landroid/app/StatsManager;

    invoke-virtual {p0, p3}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/StatsManager;

    if-nez p0, :cond_10

    return-void

    .line 60
    :cond_10
    new-instance p3, Landroid/net/connectivity/com/android/modules/utils/HandlerExecutor;

    invoke-direct {p3, p1}, Landroid/net/connectivity/com/android/modules/utils/HandlerExecutor;-><init>(Landroid/os/Handler;)V

    const/4 p1, 0x0

    invoke-virtual {p0, p2, p1, p3, v0}, Landroid/app/StatsManager;->setPullAtomCallback(ILandroid/app/StatsManager$PullAtomMetadata;Ljava/util/concurrent/Executor;Landroid/app/StatsManager$StatsPullAtomCallback;)V

    return-void
.end method


# virtual methods
.method public onPullAtom(ILjava/util/List;)I
    .registers 6

    .line 70
    sget-object v0, Landroid/net/connectivity/com/android/metrics/ConnectivitySampleMetricsHelper;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Sampling data for atom : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 71
    iget-object p0, p0, Landroid/net/connectivity/com/android/metrics/ConnectivitySampleMetricsHelper;->mDelegate:Ljava/util/function/Supplier;

    invoke-interface {p0}, Ljava/util/function/Supplier;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/util/StatsEvent;

    invoke-interface {p2, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 p0, 0x0

    return p0
.end method
