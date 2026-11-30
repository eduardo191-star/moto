.class Landroid/health/connect/HealthConnectManager$47;
.super Landroid/health/connect/aidl/IGetMatchingDataSourcesCallback$Stub;
.source "HealthConnectManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Landroid/health/connect/HealthConnectManager;->getMatchingDataSources(Landroid/health/connect/MatchmakingRequest;Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic blacklist val$callback:Landroid/os/OutcomeReceiver;

.field final synthetic blacklist val$executor:Ljava/util/concurrent/Executor;


# direct methods
.method constructor blacklist <init>(Landroid/health/connect/HealthConnectManager;Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)V
    .registers 4
    .param p1, "this$0"    # Landroid/health/connect/HealthConnectManager;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .line 3650
    iput-object p2, p0, Landroid/health/connect/HealthConnectManager$47;->val$executor:Ljava/util/concurrent/Executor;

    iput-object p3, p0, Landroid/health/connect/HealthConnectManager$47;->val$callback:Landroid/os/OutcomeReceiver;

    invoke-direct {p0}, Landroid/health/connect/aidl/IGetMatchingDataSourcesCallback$Stub;-><init>()V

    return-void
.end method

.method static synthetic blacklist lambda$onError$1(Landroid/os/OutcomeReceiver;Landroid/health/connect/aidl/HealthConnectExceptionParcel;)V
    .registers 3
    .param p0, "callback"    # Landroid/os/OutcomeReceiver;
    .param p1, "exception"    # Landroid/health/connect/aidl/HealthConnectExceptionParcel;

    .line 3664
    invoke-virtual {p1}, Landroid/health/connect/aidl/HealthConnectExceptionParcel;->getHealthConnectException()Landroid/health/connect/HealthConnectException;

    move-result-object v0

    invoke-interface {p0, v0}, Landroid/os/OutcomeReceiver;->onError(Ljava/lang/Throwable;)V

    return-void
.end method

.method static synthetic blacklist lambda$onResult$0(Landroid/os/OutcomeReceiver;Ljava/util/Map;)V
    .registers 2
    .param p0, "callback"    # Landroid/os/OutcomeReceiver;
    .param p1, "matchingApps"    # Ljava/util/Map;

    .line 3656
    invoke-interface {p0, p1}, Landroid/os/OutcomeReceiver;->onResult(Ljava/lang/Object;)V

    return-void
.end method


# virtual methods
.method public blacklist onError(Landroid/health/connect/aidl/HealthConnectExceptionParcel;)V
    .registers 5
    .param p1, "exception"    # Landroid/health/connect/aidl/HealthConnectExceptionParcel;

    .line 3662
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    .line 3663
    iget-object v0, p0, Landroid/health/connect/HealthConnectManager$47;->val$executor:Ljava/util/concurrent/Executor;

    iget-object v1, p0, Landroid/health/connect/HealthConnectManager$47;->val$callback:Landroid/os/OutcomeReceiver;

    new-instance v2, Landroid/health/connect/HealthConnectManager$47$$ExternalSyntheticLambda0;

    invoke-direct {v2, v1, p1}, Landroid/health/connect/HealthConnectManager$47$$ExternalSyntheticLambda0;-><init>(Landroid/os/OutcomeReceiver;Landroid/health/connect/aidl/HealthConnectExceptionParcel;)V

    invoke-interface {v0, v2}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 3665
    return-void
.end method

.method public blacklist onResult(Landroid/health/connect/GetMatchingDataSourcesResponse;)V
    .registers 6
    .param p1, "response"    # Landroid/health/connect/GetMatchingDataSourcesResponse;

    .line 3654
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    .line 3655
    invoke-virtual {p1}, Landroid/health/connect/GetMatchingDataSourcesResponse;->getMatchingApps()Ljava/util/Map;

    move-result-object v0

    .line 3656
    .local v0, "matchingApps":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/util/Set<Ljava/lang/String;>;>;"
    iget-object v1, p0, Landroid/health/connect/HealthConnectManager$47;->val$executor:Ljava/util/concurrent/Executor;

    iget-object v2, p0, Landroid/health/connect/HealthConnectManager$47;->val$callback:Landroid/os/OutcomeReceiver;

    new-instance v3, Landroid/health/connect/HealthConnectManager$47$$ExternalSyntheticLambda1;

    invoke-direct {v3, v2, v0}, Landroid/health/connect/HealthConnectManager$47$$ExternalSyntheticLambda1;-><init>(Landroid/os/OutcomeReceiver;Ljava/util/Map;)V

    invoke-interface {v1, v3}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 3657
    return-void
.end method
