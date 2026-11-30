.class public abstract Lcom/android/server/stats/StatsCompanion;
.super Ljava/lang/Object;
.source "StatsCompanion.java"


# direct methods
.method static enforceStatsdCallingUid()V
    .registers 2

    .line 48
    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    move-result v0

    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v1

    if-ne v0, v1, :cond_b

    goto :goto_13

    .line 51
    :cond_b
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    const/16 v1, 0x42a

    if-ne v0, v1, :cond_14

    :goto_13
    return-void

    .line 52
    :cond_14
    new-instance v0, Ljava/lang/SecurityException;

    const-string v1, "Not allowed to access StatsCompanion"

    invoke-direct {v0, v1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
