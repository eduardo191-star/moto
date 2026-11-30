.class public final Lcom/android/server/healthconnect/HealthConnectServiceImpl$1;
.super Landroid/health/connect/aidl/IGetMatchingDataSourcesCallback$Stub;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# instance fields
.field public final synthetic val$callback:Landroid/health/connect/aidl/IIsMatchmakingPossibleCallback;


# direct methods
.method public constructor <init>(Landroid/health/connect/aidl/IIsMatchmakingPossibleCallback;)V
    .registers 2

    .line 1
    iput-object p1, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$1;->val$callback:Landroid/health/connect/aidl/IIsMatchmakingPossibleCallback;

    .line 2
    .line 3
    invoke-direct {p0}, Landroid/health/connect/aidl/IGetMatchingDataSourcesCallback$Stub;-><init>()V

    .line 4
    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public final onError(Landroid/health/connect/aidl/HealthConnectExceptionParcel;)V
    .registers 2

    .line 1
    iget-object p0, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$1;->val$callback:Landroid/health/connect/aidl/IIsMatchmakingPossibleCallback;

    .line 2
    .line 3
    invoke-interface {p0, p1}, Landroid/health/connect/aidl/IIsMatchmakingPossibleCallback;->onError(Landroid/health/connect/aidl/HealthConnectExceptionParcel;)V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public final onResult(Landroid/health/connect/GetMatchingDataSourcesResponse;)V
    .registers 3

    .line 1
    iget-object p0, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$1;->val$callback:Landroid/health/connect/aidl/IIsMatchmakingPossibleCallback;

    .line 2
    .line 3
    new-instance v0, Landroid/health/connect/MatchmakingResponse$Builder;

    .line 4
    .line 5
    invoke-virtual {p1}, Landroid/health/connect/GetMatchingDataSourcesResponse;->hasMatchingApps()Z

    .line 6
    .line 7
    .line 8
    move-result p1

    .line 9
    invoke-direct {v0, p1}, Landroid/health/connect/MatchmakingResponse$Builder;-><init>(Z)V

    .line 10
    .line 11
    .line 12
    invoke-virtual {v0}, Landroid/health/connect/MatchmakingResponse$Builder;->build()Landroid/health/connect/MatchmakingResponse;

    .line 13
    .line 14
    .line 15
    move-result-object p1

    .line 16
    invoke-interface {p0, p1}, Landroid/health/connect/aidl/IIsMatchmakingPossibleCallback;->onResult(Landroid/health/connect/MatchmakingResponse;)V

    .line 17
    .line 18
    .line 19
    return-void
.end method
