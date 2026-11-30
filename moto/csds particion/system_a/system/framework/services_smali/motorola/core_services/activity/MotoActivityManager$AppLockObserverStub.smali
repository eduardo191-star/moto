.class Lmotorola/core_services/activity/MotoActivityManager$AppLockObserverStub;
.super Landroid/os/IRemoteCallback$Stub;
.source "MotoActivityManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lmotorola/core_services/activity/MotoActivityManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "AppLockObserverStub"
.end annotation


# instance fields
.field final synthetic this$0:Lmotorola/core_services/activity/MotoActivityManager;


# direct methods
.method public static synthetic $r8$lambda$-T4VGiw0Drnkv-uRlgIGxdv-W8E(Lmotorola/core_services/activity/MotoActivityManager$OnAppLockStateChangeListener;Landroid/os/Bundle;)V
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lmotorola/core_services/activity/MotoActivityManager$AppLockObserverStub;->lambda$sendResult$0(Lmotorola/core_services/activity/MotoActivityManager$OnAppLockStateChangeListener;Landroid/os/Bundle;)V

    return-void
.end method

.method private constructor <init>(Lmotorola/core_services/activity/MotoActivityManager;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            null
        }
    .end annotation

    .line 92
    iput-object p1, p0, Lmotorola/core_services/activity/MotoActivityManager$AppLockObserverStub;->this$0:Lmotorola/core_services/activity/MotoActivityManager;

    invoke-direct {p0}, Landroid/os/IRemoteCallback$Stub;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lmotorola/core_services/activity/MotoActivityManager;Lmotorola/core_services/activity/MotoActivityManager$AppLockObserverStub-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lmotorola/core_services/activity/MotoActivityManager$AppLockObserverStub;-><init>(Lmotorola/core_services/activity/MotoActivityManager;)V

    return-void
.end method

.method private static synthetic lambda$sendResult$0(Lmotorola/core_services/activity/MotoActivityManager$OnAppLockStateChangeListener;Landroid/os/Bundle;)V
    .registers 2
    .param p0, "listener"    # Lmotorola/core_services/activity/MotoActivityManager$OnAppLockStateChangeListener;
    .param p1, "data"    # Landroid/os/Bundle;

    .line 97
    invoke-interface {p0, p1}, Lmotorola/core_services/activity/MotoActivityManager$OnAppLockStateChangeListener;->sendResult(Landroid/os/Bundle;)V

    return-void
.end method


# virtual methods
.method public sendResult(Landroid/os/Bundle;)V
    .registers 7
    .param p1, "data"    # Landroid/os/Bundle;

    .line 94
    iget-object v0, p0, Lmotorola/core_services/activity/MotoActivityManager$AppLockObserverStub;->this$0:Lmotorola/core_services/activity/MotoActivityManager;

    invoke-static {v0}, Lmotorola/core_services/activity/MotoActivityManager;->-$$Nest$fgetmAppLockStateChangedListeners(Lmotorola/core_services/activity/MotoActivityManager;)Ljava/util/List;

    move-result-object v0

    monitor-enter v0

    .line 95
    :try_start_7
    iget-object v1, p0, Lmotorola/core_services/activity/MotoActivityManager$AppLockObserverStub;->this$0:Lmotorola/core_services/activity/MotoActivityManager;

    invoke-static {v1}, Lmotorola/core_services/activity/MotoActivityManager;->-$$Nest$fgetmAppLockStateChangedListeners(Lmotorola/core_services/activity/MotoActivityManager;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_11
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_36

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lmotorola/core_services/activity/MotoActivityManager$OnAppLockStateChangeListener;

    .line 96
    .local v2, "listener":Lmotorola/core_services/activity/MotoActivityManager$OnAppLockStateChangeListener;
    invoke-interface {v2}, Lmotorola/core_services/activity/MotoActivityManager$OnAppLockStateChangeListener;->getHandler()Landroid/os/Handler;

    move-result-object v3

    if-eqz v3, :cond_32

    .line 97
    invoke-interface {v2}, Lmotorola/core_services/activity/MotoActivityManager$OnAppLockStateChangeListener;->getHandler()Landroid/os/Handler;

    move-result-object v3

    new-instance v4, Lmotorola/core_services/activity/MotoActivityManager$AppLockObserverStub$$ExternalSyntheticLambda0;

    invoke-direct {v4, v2, p1}, Lmotorola/core_services/activity/MotoActivityManager$AppLockObserverStub$$ExternalSyntheticLambda0;-><init>(Lmotorola/core_services/activity/MotoActivityManager$OnAppLockStateChangeListener;Landroid/os/Bundle;)V

    invoke-virtual {v3, v4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_35

    .line 102
    .end local v2    # "listener":Lmotorola/core_services/activity/MotoActivityManager$OnAppLockStateChangeListener;
    :catchall_30
    move-exception v1

    goto :goto_38

    .line 99
    .restart local v2    # "listener":Lmotorola/core_services/activity/MotoActivityManager$OnAppLockStateChangeListener;
    :cond_32
    invoke-interface {v2, p1}, Lmotorola/core_services/activity/MotoActivityManager$OnAppLockStateChangeListener;->sendResult(Landroid/os/Bundle;)V

    .line 101
    .end local v2    # "listener":Lmotorola/core_services/activity/MotoActivityManager$OnAppLockStateChangeListener;
    :goto_35
    goto :goto_11

    .line 102
    :cond_36
    monitor-exit v0

    .line 103
    return-void

    .line 102
    :goto_38
    monitor-exit v0
    :try_end_39
    .catchall {:try_start_7 .. :try_end_39} :catchall_30

    throw v1
.end method
