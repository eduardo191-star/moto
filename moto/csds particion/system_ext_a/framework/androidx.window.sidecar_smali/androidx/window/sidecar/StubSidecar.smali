.class abstract Landroidx/window/sidecar/StubSidecar;
.super Ljava/lang/Object;
.source "StubSidecar.java"

# interfaces
.implements Landroidx/window/sidecar/SidecarInterface;


# static fields
.field private static final TAG:Ljava/lang/String; = "WindowManagerSidecar"


# instance fields
.field private mDeviceStateChangeListenerRegistered:Z

.field private mSidecarCallback:Landroidx/window/sidecar/SidecarInterface$SidecarCallback;

.field final mWindowLayoutChangeListenerTokens:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Landroid/os/IBinder;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>()V
    .registers 2

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 36
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Landroidx/window/sidecar/StubSidecar;->mWindowLayoutChangeListenerTokens:Ljava/util/Set;

    .line 40
    return-void
.end method


# virtual methods
.method getWindowsListeningForLayoutChanges()Ljava/util/Set;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Landroid/os/IBinder;",
            ">;"
        }
    .end annotation

    .line 88
    iget-object v0, p0, Landroidx/window/sidecar/StubSidecar;->mWindowLayoutChangeListenerTokens:Ljava/util/Set;

    return-object v0
.end method

.method protected hasListeners()Z
    .registers 2

    .line 92
    iget-object v0, p0, Landroidx/window/sidecar/StubSidecar;->mWindowLayoutChangeListenerTokens:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_f

    iget-boolean v0, p0, Landroidx/window/sidecar/StubSidecar;->mDeviceStateChangeListenerRegistered:Z

    if-eqz v0, :cond_d

    goto :goto_f

    :cond_d
    const/4 v0, 0x0

    goto :goto_10

    :cond_f
    :goto_f
    const/4 v0, 0x1

    :goto_10
    return v0
.end method

.method public onDeviceStateListenersChanged(Z)V
    .registers 3
    .param p1, "isEmpty"    # Z

    .line 61
    xor-int/lit8 v0, p1, 0x1

    iput-boolean v0, p0, Landroidx/window/sidecar/StubSidecar;->mDeviceStateChangeListenerRegistered:Z

    .line 62
    invoke-virtual {p0}, Landroidx/window/sidecar/StubSidecar;->onListenersChanged()V

    .line 63
    return-void
.end method

.method protected abstract onListenersChanged()V
.end method

.method public onWindowLayoutChangeListenerAdded(Landroid/os/IBinder;)V
    .registers 3
    .param p1, "iBinder"    # Landroid/os/IBinder;

    .line 49
    iget-object v0, p0, Landroidx/window/sidecar/StubSidecar;->mWindowLayoutChangeListenerTokens:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 50
    invoke-virtual {p0}, Landroidx/window/sidecar/StubSidecar;->onListenersChanged()V

    .line 51
    return-void
.end method

.method public onWindowLayoutChangeListenerRemoved(Landroid/os/IBinder;)V
    .registers 3
    .param p1, "iBinder"    # Landroid/os/IBinder;

    .line 55
    iget-object v0, p0, Landroidx/window/sidecar/StubSidecar;->mWindowLayoutChangeListenerTokens:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 56
    invoke-virtual {p0}, Landroidx/window/sidecar/StubSidecar;->onListenersChanged()V

    .line 57
    return-void
.end method

.method public setSidecarCallback(Landroidx/window/sidecar/SidecarInterface$SidecarCallback;)V
    .registers 2
    .param p1, "sidecarCallback"    # Landroidx/window/sidecar/SidecarInterface$SidecarCallback;

    .line 44
    iput-object p1, p0, Landroidx/window/sidecar/StubSidecar;->mSidecarCallback:Landroidx/window/sidecar/SidecarInterface$SidecarCallback;

    .line 45
    return-void
.end method

.method updateDeviceState(Landroidx/window/sidecar/SidecarDeviceState;)V
    .registers 5
    .param p1, "newState"    # Landroidx/window/sidecar/SidecarDeviceState;

    .line 66
    iget-object v0, p0, Landroidx/window/sidecar/StubSidecar;->mSidecarCallback:Landroidx/window/sidecar/SidecarInterface$SidecarCallback;

    if-eqz v0, :cond_12

    .line 68
    :try_start_4
    iget-object v0, p0, Landroidx/window/sidecar/StubSidecar;->mSidecarCallback:Landroidx/window/sidecar/SidecarInterface$SidecarCallback;

    invoke-interface {v0, p1}, Landroidx/window/sidecar/SidecarInterface$SidecarCallback;->onDeviceStateChanged(Landroidx/window/sidecar/SidecarDeviceState;)V
    :try_end_9
    .catch Ljava/lang/AbstractMethodError; {:try_start_4 .. :try_end_9} :catch_a

    .line 71
    goto :goto_12

    .line 69
    :catch_a
    move-exception v0

    .line 70
    .local v0, "e":Ljava/lang/AbstractMethodError;
    const-string v1, "WindowManagerSidecar"

    const-string v2, "App is using an outdated Window Jetpack library"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 73
    .end local v0    # "e":Ljava/lang/AbstractMethodError;
    :cond_12
    :goto_12
    return-void
.end method

.method updateWindowLayout(Landroid/os/IBinder;Landroidx/window/sidecar/SidecarWindowLayoutInfo;)V
    .registers 6
    .param p1, "windowToken"    # Landroid/os/IBinder;
    .param p2, "newLayout"    # Landroidx/window/sidecar/SidecarWindowLayoutInfo;

    .line 77
    iget-object v0, p0, Landroidx/window/sidecar/StubSidecar;->mSidecarCallback:Landroidx/window/sidecar/SidecarInterface$SidecarCallback;

    if-eqz v0, :cond_12

    .line 79
    :try_start_4
    iget-object v0, p0, Landroidx/window/sidecar/StubSidecar;->mSidecarCallback:Landroidx/window/sidecar/SidecarInterface$SidecarCallback;

    invoke-interface {v0, p1, p2}, Landroidx/window/sidecar/SidecarInterface$SidecarCallback;->onWindowLayoutChanged(Landroid/os/IBinder;Landroidx/window/sidecar/SidecarWindowLayoutInfo;)V
    :try_end_9
    .catch Ljava/lang/AbstractMethodError; {:try_start_4 .. :try_end_9} :catch_a

    .line 82
    goto :goto_12

    .line 80
    :catch_a
    move-exception v0

    .line 81
    .local v0, "e":Ljava/lang/AbstractMethodError;
    const-string v1, "WindowManagerSidecar"

    const-string v2, "App is using an outdated Window Jetpack library"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 84
    .end local v0    # "e":Ljava/lang/AbstractMethodError;
    :cond_12
    :goto_12
    return-void
.end method
