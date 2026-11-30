.class public interface abstract Lcom/android/server/ranging/engine/RangingEngine;
.super Ljava/lang/Object;
.source "RangingEngine.java"


# virtual methods
.method public abstract getTechnologiesToStart()Ljava/util/EnumSet;
.end method

.method public onData(Landroid/ranging/RangingData;)V
    .registers 2

    .line 0
    return-void
.end method

.method public onTechnologyStarted(Lcom/android/server/ranging/RangingTechnology;)V
    .registers 2

    .line 0
    return-void
.end method

.method public onTechnologyStopped(Lcom/android/server/ranging/RangingTechnology;I)V
    .registers 3

    .line 0
    return-void
.end method

.method public abstract start(Ljava/util/Set;)V
.end method
