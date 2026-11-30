.class public Lcom/android/server/ranging/session/RawResponderRangingSession;
.super Lcom/android/server/ranging/session/BaseRangingSession;
.source "RawResponderRangingSession.java"

# interfaces
.implements Lcom/android/server/ranging/session/RangingSession;


# static fields
.field private static final TAG:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 42
    const-class v0, Lcom/android/server/ranging/session/RawResponderRangingSession;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/server/ranging/session/RawResponderRangingSession;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/AttributionSource;Landroid/ranging/SessionHandle;Lcom/android/server/ranging/RangingInjector;Landroid/ranging/SessionConfig;Lcom/android/server/ranging/RangingServiceManager$SessionListener;Lcom/android/x/ranging/com/google/common/util/concurrent/ListeningExecutorService;)V
    .registers 7

    .line 52
    invoke-direct/range {p0 .. p6}, Lcom/android/server/ranging/session/BaseRangingSession;-><init>(Landroid/content/AttributionSource;Landroid/ranging/SessionHandle;Lcom/android/server/ranging/RangingInjector;Landroid/ranging/SessionConfig;Lcom/android/server/ranging/RangingServiceManager$SessionListener;Lcom/android/x/ranging/com/google/common/util/concurrent/ListeningExecutorService;)V

    return-void
.end method


# virtual methods
.method public appForegroundStateUpdated(Z)V
    .registers 2

    .line 73
    invoke-super {p0, p1}, Lcom/android/server/ranging/session/BaseRangingSession;->appForegroundStateUpdated(Z)V

    return-void
.end method

.method public close()V
    .registers 1

    .line 0
    return-void
.end method

.method public start(Landroid/ranging/RangingConfig;)V
    .registers 5

    .line 57
    instance-of v0, p1, Landroid/ranging/raw/RawResponderRangingConfig;

    if-eqz v0, :cond_19

    check-cast p1, Landroid/ranging/raw/RawResponderRangingConfig;

    .line 65
    invoke-virtual {p1}, Landroid/ranging/raw/RawResponderRangingConfig;->getRawRangingDevice()Landroid/ranging/raw/RawRangingDevice;

    move-result-object p1

    invoke-static {p1}, Ljava/util/Collections;->singleton(Ljava/lang/Object;)Ljava/util/Set;

    move-result-object p1

    iget-object v0, p0, Lcom/android/server/ranging/session/BaseRangingSession;->mSessionConfig:Landroid/ranging/SessionConfig;

    const/4 v1, 0x0

    .line 64
    invoke-static {p1, v0, v1}, Lcom/android/server/ranging/common/ConfigurationUtils;->groupByTechnology(Ljava/util/Collection;Landroid/ranging/SessionConfig;I)Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;

    move-result-object p1

    .line 68
    invoke-super {p0, p1}, Lcom/android/server/ranging/session/BaseRangingSession;->start(Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;)V

    return-void

    .line 58
    :cond_19
    sget-object v0, Lcom/android/server/ranging/session/RawResponderRangingSession;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Unexpected configuration object for raw responder session "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 59
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 58
    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 60
    iget-object p0, p0, Lcom/android/server/ranging/session/BaseRangingSession;->mSessionListener:Lcom/android/server/ranging/RangingServiceManager$SessionListener;

    const/4 p1, 0x6

    invoke-virtual {p0, p1}, Lcom/android/server/ranging/RangingServiceManager$SessionListener;->onSessionClosed(I)V

    return-void
.end method
