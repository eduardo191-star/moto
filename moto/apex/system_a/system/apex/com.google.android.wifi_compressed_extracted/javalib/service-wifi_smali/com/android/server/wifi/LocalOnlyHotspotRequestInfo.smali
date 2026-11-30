.class Lcom/android/server/wifi/LocalOnlyHotspotRequestInfo;
.super Ljava/lang/Object;
.source "LocalOnlyHotspotRequestInfo.java"

# interfaces
.implements Landroid/os/IBinder$DeathRecipient;


# instance fields
.field private final mCallback:Landroid/net/wifi/ILocalOnlyHotspotCallback;

.field private final mCustomConfig:Landroid/net/wifi/SoftApConfiguration;

.field private final mDeathCallback:Lcom/android/server/wifi/LocalOnlyHotspotRequestInfo$RequestingApplicationDeathCallback;

.field private final mHandler:Landroid/os/Handler;

.field private final mPid:I

.field private final mWs:Landroid/os/WorkSource;


# direct methods
.method public static synthetic $r8$lambda$2uW6L4dbTyRCcVJVCDQlnueHaOY(Lcom/android/server/wifi/LocalOnlyHotspotRequestInfo;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/LocalOnlyHotspotRequestInfo;->lambda$binderDied$0()V

    return-void
.end method

.method constructor <init>(Landroid/os/Looper;Landroid/os/WorkSource;Landroid/net/wifi/ILocalOnlyHotspotCallback;Lcom/android/server/wifi/LocalOnlyHotspotRequestInfo$RequestingApplicationDeathCallback;Landroid/net/wifi/SoftApConfiguration;)V
    .registers 7

    .line 60
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 61
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0, p1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/android/server/wifi/LocalOnlyHotspotRequestInfo;->mHandler:Landroid/os/Handler;

    .line 62
    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    move-result p1

    iput p1, p0, Lcom/android/server/wifi/LocalOnlyHotspotRequestInfo;->mPid:I

    .line 63
    invoke-static {p2}, Lcom/android/wifi/x/com/android/internal/util/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/os/WorkSource;

    iput-object p1, p0, Lcom/android/server/wifi/LocalOnlyHotspotRequestInfo;->mWs:Landroid/os/WorkSource;

    .line 64
    invoke-static {p3}, Lcom/android/wifi/x/com/android/internal/util/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/net/wifi/ILocalOnlyHotspotCallback;

    iput-object p1, p0, Lcom/android/server/wifi/LocalOnlyHotspotRequestInfo;->mCallback:Landroid/net/wifi/ILocalOnlyHotspotCallback;

    .line 65
    invoke-static {p4}, Lcom/android/wifi/x/com/android/internal/util/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/android/server/wifi/LocalOnlyHotspotRequestInfo$RequestingApplicationDeathCallback;

    iput-object p2, p0, Lcom/android/server/wifi/LocalOnlyHotspotRequestInfo;->mDeathCallback:Lcom/android/server/wifi/LocalOnlyHotspotRequestInfo$RequestingApplicationDeathCallback;

    .line 66
    iput-object p5, p0, Lcom/android/server/wifi/LocalOnlyHotspotRequestInfo;->mCustomConfig:Landroid/net/wifi/SoftApConfiguration;

    .line 69
    :try_start_2a
    invoke-interface {p1}, Landroid/net/wifi/ILocalOnlyHotspotCallback;->asBinder()Landroid/os/IBinder;

    move-result-object p1

    const/4 p2, 0x0

    invoke-interface {p1, p0, p2}, Landroid/os/IBinder;->linkToDeath(Landroid/os/IBinder$DeathRecipient;I)V
    :try_end_32
    .catch Landroid/os/RemoteException; {:try_start_2a .. :try_end_32} :catch_33

    return-void

    .line 71
    :catch_33
    invoke-virtual {p0}, Lcom/android/server/wifi/LocalOnlyHotspotRequestInfo;->binderDied()V

    return-void
.end method

.method private synthetic lambda$binderDied$0()V
    .registers 2

    .line 87
    iget-object v0, p0, Lcom/android/server/wifi/LocalOnlyHotspotRequestInfo;->mDeathCallback:Lcom/android/server/wifi/LocalOnlyHotspotRequestInfo$RequestingApplicationDeathCallback;

    invoke-interface {v0, p0}, Lcom/android/server/wifi/LocalOnlyHotspotRequestInfo$RequestingApplicationDeathCallback;->onLocalOnlyHotspotRequestorDeath(Lcom/android/server/wifi/LocalOnlyHotspotRequestInfo;)V

    return-void
.end method


# virtual methods
.method public binderDied()V
    .registers 3

    .line 87
    iget-object v0, p0, Lcom/android/server/wifi/LocalOnlyHotspotRequestInfo;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/android/server/wifi/LocalOnlyHotspotRequestInfo$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/android/server/wifi/LocalOnlyHotspotRequestInfo$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/wifi/LocalOnlyHotspotRequestInfo;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public getCustomConfig()Landroid/net/wifi/SoftApConfiguration;
    .registers 1

    .line 130
    iget-object p0, p0, Lcom/android/server/wifi/LocalOnlyHotspotRequestInfo;->mCustomConfig:Landroid/net/wifi/SoftApConfiguration;

    return-object p0
.end method

.method public getPid()I
    .registers 1

    .line 122
    iget p0, p0, Lcom/android/server/wifi/LocalOnlyHotspotRequestInfo;->mPid:I

    return p0
.end method

.method public getWorkSource()Landroid/os/WorkSource;
    .registers 1

    .line 126
    iget-object p0, p0, Lcom/android/server/wifi/LocalOnlyHotspotRequestInfo;->mWs:Landroid/os/WorkSource;

    return-object p0
.end method

.method public sendHotspotFailedMessage(I)V
    .registers 2

    .line 98
    iget-object p0, p0, Lcom/android/server/wifi/LocalOnlyHotspotRequestInfo;->mCallback:Landroid/net/wifi/ILocalOnlyHotspotCallback;

    invoke-interface {p0, p1}, Landroid/net/wifi/ILocalOnlyHotspotCallback;->onHotspotFailed(I)V

    return-void
.end method

.method public sendHotspotStartedMessage(Landroid/net/wifi/SoftApConfiguration;)V
    .registers 2

    .line 109
    iget-object p0, p0, Lcom/android/server/wifi/LocalOnlyHotspotRequestInfo;->mCallback:Landroid/net/wifi/ILocalOnlyHotspotCallback;

    invoke-interface {p0, p1}, Landroid/net/wifi/ILocalOnlyHotspotCallback;->onHotspotStarted(Landroid/net/wifi/SoftApConfiguration;)V

    return-void
.end method

.method public sendHotspotStoppedMessage()V
    .registers 1

    .line 118
    iget-object p0, p0, Lcom/android/server/wifi/LocalOnlyHotspotRequestInfo;->mCallback:Landroid/net/wifi/ILocalOnlyHotspotCallback;

    invoke-interface {p0}, Landroid/net/wifi/ILocalOnlyHotspotCallback;->onHotspotStopped()V

    return-void
.end method

.method public unlinkDeathRecipient()V
    .registers 3

    .line 79
    iget-object v0, p0, Lcom/android/server/wifi/LocalOnlyHotspotRequestInfo;->mCallback:Landroid/net/wifi/ILocalOnlyHotspotCallback;

    invoke-interface {v0}, Landroid/net/wifi/ILocalOnlyHotspotCallback;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    const/4 v1, 0x0

    invoke-interface {v0, p0, v1}, Landroid/os/IBinder;->unlinkToDeath(Landroid/os/IBinder$DeathRecipient;I)Z

    return-void
.end method
