.class public interface abstract Lcom/android/server/power/ITnBatteryServiceEx;
.super Ljava/lang/Object;
.source "ITnBatteryServiceEx.java"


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

.method public abstract isLotxTimeSet()Z
.end method

.method public abstract systemReady()V
.end method

.method public abstract writeLotxTime()Z
.end method
