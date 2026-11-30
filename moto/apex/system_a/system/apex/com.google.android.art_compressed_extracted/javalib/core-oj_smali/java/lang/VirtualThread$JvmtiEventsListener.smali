.class public interface abstract Ljava/lang/VirtualThread$JvmtiEventsListener;
.super Ljava/lang/Object;
.source "VirtualThread.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljava/lang/VirtualThread;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "JvmtiEventsListener"
.end annotation


# virtual methods
.method public blacklist onJvmtiEnd()V
    .registers 1

    .line 1162
    return-void
.end method

.method public blacklist onJvmtiHideFrames(Z)V
    .registers 2
    .param p1, "hide"    # Z

    .line 1165
    return-void
.end method

.method public blacklist onJvmtiMount(Z)V
    .registers 2
    .param p1, "hide"    # Z

    .line 1163
    return-void
.end method

.method public blacklist onJvmtiStart()V
    .registers 1

    .line 1161
    return-void
.end method

.method public blacklist onJvmtiUnmount(Z)V
    .registers 2
    .param p1, "hide"    # Z

    .line 1164
    return-void
.end method
