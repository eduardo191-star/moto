.class public Lcom/android/server/devicelock/DeviceLockControllerConnectorStub;
.super Ljava/lang/Object;
.source "DeviceLockControllerConnectorStub.java"

# interfaces
.implements Lcom/android/server/devicelock/DeviceLockControllerConnector;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/devicelock/DeviceLockControllerConnectorStub$DevicePseudoState;
    }
.end annotation


# instance fields
.field private mPseudoState:I


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 50
    const/4 v0, 0x0

    iput v0, p0, Lcom/android/server/devicelock/DeviceLockControllerConnectorStub;->mPseudoState:I

    return-void
.end method

.method private static setException(Landroid/os/OutcomeReceiver;Ljava/lang/String;)V
    .registers 3
    .param p1, "message"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/os/OutcomeReceiver<",
            "*",
            "Ljava/lang/Exception;",
            ">;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 142
    .local p0, "callback":Landroid/os/OutcomeReceiver;, "Landroid/os/OutcomeReceiver<*Ljava/lang/Exception;>;"
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    invoke-interface {p0, v0}, Landroid/os/OutcomeReceiver;->onError(Ljava/lang/Throwable;)V

    .line 143
    return-void
.end method

.method private setExceptionIfDeviceIsCleared(Landroid/os/OutcomeReceiver;)Z
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/os/OutcomeReceiver<",
            "*",
            "Ljava/lang/Exception;",
            ">;)Z"
        }
    .end annotation

    .line 147
    .local p1, "callback":Landroid/os/OutcomeReceiver;, "Landroid/os/OutcomeReceiver<*Ljava/lang/Exception;>;"
    iget v0, p0, Lcom/android/server/devicelock/DeviceLockControllerConnectorStub;->mPseudoState:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_c

    .line 148
    const-string v0, "Device has been cleared!"

    invoke-static {p1, v0}, Lcom/android/server/devicelock/DeviceLockControllerConnectorStub;->setException(Landroid/os/OutcomeReceiver;Ljava/lang/String;)V

    .line 150
    const/4 v0, 0x1

    return v0

    .line 153
    :cond_c
    const/4 v0, 0x0

    return v0
.end method


# virtual methods
.method public clearDeviceRestrictions(Landroid/os/OutcomeReceiver;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/os/OutcomeReceiver<",
            "Ljava/lang/Void;",
            "Ljava/lang/Exception;",
            ">;)V"
        }
    .end annotation

    .line 108
    .local p1, "callback":Landroid/os/OutcomeReceiver;, "Landroid/os/OutcomeReceiver<Ljava/lang/Void;Ljava/lang/Exception;>;"
    monitor-enter p0

    .line 109
    :try_start_1
    invoke-direct {p0, p1}, Lcom/android/server/devicelock/DeviceLockControllerConnectorStub;->setExceptionIfDeviceIsCleared(Landroid/os/OutcomeReceiver;)Z

    move-result v0

    if-eqz v0, :cond_9

    .line 110
    monitor-exit p0

    return-void

    .line 113
    :cond_9
    const/4 v0, 0x3

    iput v0, p0, Lcom/android/server/devicelock/DeviceLockControllerConnectorStub;->mPseudoState:I

    .line 114
    monitor-exit p0
    :try_end_d
    .catchall {:try_start_1 .. :try_end_d} :catchall_12

    .line 115
    const/4 v0, 0x0

    invoke-interface {p1, v0}, Landroid/os/OutcomeReceiver;->onResult(Ljava/lang/Object;)V

    .line 116
    return-void

    .line 114
    :catchall_12
    move-exception v0

    :try_start_13
    monitor-exit p0
    :try_end_14
    .catchall {:try_start_13 .. :try_end_14} :catchall_12

    throw v0
.end method

.method public getDeviceId(Landroid/os/OutcomeReceiver;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/os/OutcomeReceiver<",
            "Ljava/lang/String;",
            "Ljava/lang/Exception;",
            ">;)V"
        }
    .end annotation

    .line 103
    .local p1, "callback":Landroid/os/OutcomeReceiver;, "Landroid/os/OutcomeReceiver<Ljava/lang/String;Ljava/lang/Exception;>;"
    const-string v0, "No registered Device ID found"

    invoke-static {p1, v0}, Lcom/android/server/devicelock/DeviceLockControllerConnectorStub;->setException(Landroid/os/OutcomeReceiver;Ljava/lang/String;)V

    .line 104
    return-void
.end method

.method public isDeviceLocked(Landroid/os/OutcomeReceiver;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/os/OutcomeReceiver<",
            "Ljava/lang/Boolean;",
            "Ljava/lang/Exception;",
            ">;)V"
        }
    .end annotation

    .line 84
    .local p1, "callback":Landroid/os/OutcomeReceiver;, "Landroid/os/OutcomeReceiver<Ljava/lang/Boolean;Ljava/lang/Exception;>;"
    monitor-enter p0

    .line 85
    :try_start_1
    invoke-direct {p0, p1}, Lcom/android/server/devicelock/DeviceLockControllerConnectorStub;->setExceptionIfDeviceIsCleared(Landroid/os/OutcomeReceiver;)Z

    move-result v0

    if-eqz v0, :cond_9

    .line 86
    monitor-exit p0

    return-void

    .line 89
    :cond_9
    iget v0, p0, Lcom/android/server/devicelock/DeviceLockControllerConnectorStub;->mPseudoState:I

    if-nez v0, :cond_14

    .line 90
    const-string v0, "isLocked called before setting the lock state"

    invoke-static {p1, v0}, Lcom/android/server/devicelock/DeviceLockControllerConnectorStub;->setException(Landroid/os/OutcomeReceiver;Ljava/lang/String;)V

    .line 92
    monitor-exit p0

    return-void

    .line 95
    :cond_14
    iget v0, p0, Lcom/android/server/devicelock/DeviceLockControllerConnectorStub;->mPseudoState:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_1b

    const/4 v0, 0x1

    goto :goto_1c

    :cond_1b
    const/4 v0, 0x0

    .line 96
    .local v0, "isLocked":Z
    :goto_1c
    monitor-exit p0
    :try_end_1d
    .catchall {:try_start_1 .. :try_end_1d} :catchall_25

    .line 98
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-interface {p1, v1}, Landroid/os/OutcomeReceiver;->onResult(Ljava/lang/Object;)V

    .line 99
    return-void

    .line 96
    .end local v0    # "isLocked":Z
    :catchall_25
    move-exception v0

    :try_start_26
    monitor-exit p0
    :try_end_27
    .catchall {:try_start_26 .. :try_end_27} :catchall_25

    throw v0
.end method

.method public lockDevice(Landroid/os/OutcomeReceiver;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/os/OutcomeReceiver<",
            "Ljava/lang/Void;",
            "Ljava/lang/Exception;",
            ">;)V"
        }
    .end annotation

    .line 58
    .local p1, "callback":Landroid/os/OutcomeReceiver;, "Landroid/os/OutcomeReceiver<Ljava/lang/Void;Ljava/lang/Exception;>;"
    monitor-enter p0

    .line 59
    :try_start_1
    invoke-direct {p0, p1}, Lcom/android/server/devicelock/DeviceLockControllerConnectorStub;->setExceptionIfDeviceIsCleared(Landroid/os/OutcomeReceiver;)Z

    move-result v0

    if-eqz v0, :cond_9

    .line 60
    monitor-exit p0

    return-void

    .line 63
    :cond_9
    const/4 v0, 0x2

    iput v0, p0, Lcom/android/server/devicelock/DeviceLockControllerConnectorStub;->mPseudoState:I

    .line 64
    monitor-exit p0
    :try_end_d
    .catchall {:try_start_1 .. :try_end_d} :catchall_12

    .line 65
    const/4 v0, 0x0

    invoke-interface {p1, v0}, Landroid/os/OutcomeReceiver;->onResult(Ljava/lang/Object;)V

    .line 66
    return-void

    .line 64
    :catchall_12
    move-exception v0

    :try_start_13
    monitor-exit p0
    :try_end_14
    .catchall {:try_start_13 .. :try_end_14} :catchall_12

    throw v0
.end method

.method public onAppCrashed(ZLandroid/os/OutcomeReceiver;)V
    .registers 4
    .param p1, "isKiosk"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z",
            "Landroid/os/OutcomeReceiver<",
            "Ljava/lang/Void;",
            "Ljava/lang/Exception;",
            ">;)V"
        }
    .end annotation

    .line 138
    .local p2, "callback":Landroid/os/OutcomeReceiver;, "Landroid/os/OutcomeReceiver<Ljava/lang/Void;Ljava/lang/Exception;>;"
    const-string v0, "Device lock controller package is disabled"

    invoke-static {p2, v0}, Lcom/android/server/devicelock/DeviceLockControllerConnectorStub;->setException(Landroid/os/OutcomeReceiver;Ljava/lang/String;)V

    .line 139
    return-void
.end method

.method public onUserSetupCompleted(Landroid/os/OutcomeReceiver;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/os/OutcomeReceiver<",
            "Ljava/lang/Void;",
            "Ljava/lang/Exception;",
            ">;)V"
        }
    .end annotation

    .line 133
    .local p1, "callback":Landroid/os/OutcomeReceiver;, "Landroid/os/OutcomeReceiver<Ljava/lang/Void;Ljava/lang/Exception;>;"
    const/4 v0, 0x0

    invoke-interface {p1, v0}, Landroid/os/OutcomeReceiver;->onResult(Ljava/lang/Object;)V

    .line 134
    return-void
.end method

.method public onUserSwitching(Landroid/os/OutcomeReceiver;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/os/OutcomeReceiver<",
            "Ljava/lang/Void;",
            "Ljava/lang/Exception;",
            ">;)V"
        }
    .end annotation

    .line 121
    .local p1, "callback":Landroid/os/OutcomeReceiver;, "Landroid/os/OutcomeReceiver<Ljava/lang/Void;Ljava/lang/Exception;>;"
    const/4 v0, 0x0

    invoke-interface {p1, v0}, Landroid/os/OutcomeReceiver;->onResult(Ljava/lang/Object;)V

    .line 122
    return-void
.end method

.method public onUserUnlocked(Landroid/os/OutcomeReceiver;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/os/OutcomeReceiver<",
            "Ljava/lang/Void;",
            "Ljava/lang/Exception;",
            ">;)V"
        }
    .end annotation

    .line 127
    .local p1, "callback":Landroid/os/OutcomeReceiver;, "Landroid/os/OutcomeReceiver<Ljava/lang/Void;Ljava/lang/Exception;>;"
    const/4 v0, 0x0

    invoke-interface {p1, v0}, Landroid/os/OutcomeReceiver;->onResult(Ljava/lang/Object;)V

    .line 128
    return-void
.end method

.method public unbind()V
    .registers 1

    .line 54
    return-void
.end method

.method public unlockDevice(Landroid/os/OutcomeReceiver;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/os/OutcomeReceiver<",
            "Ljava/lang/Void;",
            "Ljava/lang/Exception;",
            ">;)V"
        }
    .end annotation

    .line 70
    .local p1, "callback":Landroid/os/OutcomeReceiver;, "Landroid/os/OutcomeReceiver<Ljava/lang/Void;Ljava/lang/Exception;>;"
    monitor-enter p0

    .line 71
    :try_start_1
    invoke-direct {p0, p1}, Lcom/android/server/devicelock/DeviceLockControllerConnectorStub;->setExceptionIfDeviceIsCleared(Landroid/os/OutcomeReceiver;)Z

    move-result v0

    if-eqz v0, :cond_9

    .line 72
    monitor-exit p0

    return-void

    .line 75
    :cond_9
    const/4 v0, 0x1

    iput v0, p0, Lcom/android/server/devicelock/DeviceLockControllerConnectorStub;->mPseudoState:I

    .line 76
    monitor-exit p0
    :try_end_d
    .catchall {:try_start_1 .. :try_end_d} :catchall_12

    .line 77
    const/4 v0, 0x0

    invoke-interface {p1, v0}, Landroid/os/OutcomeReceiver;->onResult(Ljava/lang/Object;)V

    .line 78
    return-void

    .line 76
    :catchall_12
    move-exception v0

    :try_start_13
    monitor-exit p0
    :try_end_14
    .catchall {:try_start_13 .. :try_end_14} :catchall_12

    throw v0
.end method
