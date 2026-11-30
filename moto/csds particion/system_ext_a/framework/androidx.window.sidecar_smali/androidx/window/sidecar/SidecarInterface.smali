.class public interface abstract Landroidx/window/sidecar/SidecarInterface;
.super Ljava/lang/Object;
.source "SidecarInterface.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroidx/window/sidecar/SidecarInterface$SidecarCallback;
    }
.end annotation

.annotation runtime Ljava/lang/Deprecated;
.end annotation


# virtual methods
.method public abstract getDeviceState()Landroidx/window/sidecar/SidecarDeviceState;
.end method

.method public abstract getWindowLayoutInfo(Landroid/os/IBinder;)Landroidx/window/sidecar/SidecarWindowLayoutInfo;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "windowToken"
        }
    .end annotation
.end method

.method public abstract onDeviceStateListenersChanged(Z)V
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "isEmpty"
        }
    .end annotation
.end method

.method public abstract onWindowLayoutChangeListenerAdded(Landroid/os/IBinder;)V
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "windowToken"
        }
    .end annotation
.end method

.method public abstract onWindowLayoutChangeListenerRemoved(Landroid/os/IBinder;)V
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "windowToken"
        }
    .end annotation
.end method

.method public abstract setSidecarCallback(Landroidx/window/sidecar/SidecarInterface$SidecarCallback;)V
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "callback"
        }
    .end annotation
.end method
