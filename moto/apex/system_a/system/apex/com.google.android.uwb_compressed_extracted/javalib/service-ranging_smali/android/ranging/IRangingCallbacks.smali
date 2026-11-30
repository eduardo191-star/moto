.class public interface abstract Landroid/ranging/IRangingCallbacks;
.super Ljava/lang/Object;
.source "IRangingCallbacks.java"

# interfaces
.implements Landroid/os/IInterface;


# virtual methods
.method public abstract onClosed(Landroid/ranging/SessionHandle;I)V
.end method

.method public abstract onOpenFailed(Landroid/ranging/SessionHandle;I)V
.end method

.method public abstract onOpened(Landroid/ranging/SessionHandle;)V
.end method

.method public abstract onResults(Landroid/ranging/SessionHandle;Landroid/ranging/RangingDevice;Landroid/ranging/RangingData;)V
.end method

.method public abstract onStarted(Landroid/ranging/SessionHandle;Landroid/ranging/RangingDevice;I)V
.end method

.method public abstract onStopped(Landroid/ranging/SessionHandle;Landroid/ranging/RangingDevice;I)V
.end method
