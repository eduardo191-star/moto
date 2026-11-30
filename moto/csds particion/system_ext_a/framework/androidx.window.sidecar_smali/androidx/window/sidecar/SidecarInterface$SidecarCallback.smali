.class public interface abstract Landroidx/window/sidecar/SidecarInterface$SidecarCallback;
.super Ljava/lang/Object;
.source "SidecarInterface.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroidx/window/sidecar/SidecarInterface;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "SidecarCallback"
.end annotation

.annotation runtime Ljava/lang/Deprecated;
.end annotation


# virtual methods
.method public abstract onDeviceStateChanged(Landroidx/window/sidecar/SidecarDeviceState;)V
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "newDeviceState"
        }
    .end annotation
.end method

.method public abstract onWindowLayoutChanged(Landroid/os/IBinder;Landroidx/window/sidecar/SidecarWindowLayoutInfo;)V
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "windowToken",
            "newLayout"
        }
    .end annotation
.end method
