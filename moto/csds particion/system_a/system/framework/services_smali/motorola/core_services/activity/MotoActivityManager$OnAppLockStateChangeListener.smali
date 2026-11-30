.class public interface abstract Lmotorola/core_services/activity/MotoActivityManager$OnAppLockStateChangeListener;
.super Ljava/lang/Object;
.source "MotoActivityManager.java"


# annotations
.annotation runtime Landroid/annotation/SystemApi;
.end annotation

.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lmotorola/core_services/activity/MotoActivityManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "OnAppLockStateChangeListener"
.end annotation


# virtual methods
.method public abstract getHandler()Landroid/os/Handler;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end method

.method public sendResult(Landroid/os/Bundle;)V
    .registers 2
    .param p1, "bundle"    # Landroid/os/Bundle;

    .line 82
    return-void
.end method
