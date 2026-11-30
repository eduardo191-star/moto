.class public interface abstract Lcom/android/server/power/ITnPowerManagerServiceEx;
.super Ljava/lang/Object;
.source "ITnPowerManagerServiceEx.java"


# virtual methods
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

.method public abstract shouldBlockWakeUpScreen(ILjava/lang/String;Ljava/lang/String;)Z
.end method

.method public abstract systemReady()V
.end method
