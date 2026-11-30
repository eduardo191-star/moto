.class public interface abstract Lcom/android/server/policy/ITnWindowManagerPolicyEx;
.super Ljava/lang/Object;
.source "ITnWindowManagerPolicyEx.java"


# virtual methods
.method public abstract finishedGoingToSleepGlobal(I)V
.end method

.method public abstract finishedWakingUpGlobal(I)V
.end method

.method public abstract init(Landroid/content/Context;Landroid/os/Handler;)V
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Landroid/os/Handler;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
.end method

.method public abstract isInPocket()Z
.end method

.method public abstract resolveMediaControl(Landroid/view/KeyEvent;)V
.end method

.method public abstract setInPocket(Z)V
.end method

.method public abstract startedGoingToSleepGlobal(I)V
.end method

.method public abstract startedWakingUpGlobal(I)V
.end method

.method public abstract systemReady()V
.end method
